#!/bin/bash
set -euo pipefail
. /var/tmp/env_run13.sh
C=/home/user/run13/gf180mcu_ocd_chipalooza; W=/var/tmp/wt_run13_tree; B=custom_padframe_run13_tree
GIT="git -c user.name=Claude -c user.email=noreply@anthropic.com"
T0=$(date -u +%FT%TZ)
git -C $C worktree add -q -b $B $W c66d733
cd $W
# part 1: slots 15 and 16 (all files, without their .git entries) + the archived .git data
mkdir -p dependencies dependencies_git
for n in 15 16; do mkdir -p dependencies/slot_$n; tar -C $C/dependencies/slot_$n --exclude=./.git -cf - . | tar -C dependencies/slot_$n -xf -
  tar -cJf dependencies_git/slot_$n.git.tar.xz -C $C/dependencies/slot_$n .git
  tar -cJf dependencies_git/slot_$n.module_git_dir.tar.xz -C $C/.git/modules/dependencies slot_$n; done
cat > dependencies_git/README.md <<'R'
# Nested .git folders of the run 13 scratch clone

Git cannot track a path named `.git` inside a repository, so the nested `.git` entries are stored as archives.

In the scratch clone, `dependencies/slot_15/.git` and `dependencies/slot_16/.git` are not folders but one-line files, `gitdir: ../../.git/modules/dependencies/slot_N` (these clones are git submodules of the scratch clone). The real repository data is in the scratch clone's `.git/modules/dependencies/slot_N`, so both are archived.

- `slot_15.git.tar.xz`, `slot_16.git.tar.xz`: the `.git` entry (the one-line pointer file) of `dependencies/slot_N/`. Single top-level entry `.git`.
- `slot_15.module_git_dir.tar.xz`, `slot_16.module_git_dir.tar.xz`: the directories `.git/modules/dependencies/slot_15` and `.../slot_16` of the scratch clone. Single top-level entry `slot_N`.

Restore (from the repository root, after checking out this branch):

    tar -xJf dependencies_git/slot_15.git.tar.xz -C dependencies/slot_15
    tar -xJf dependencies_git/slot_16.git.tar.xz -C dependencies/slot_16
    mkdir -p .git/modules/dependencies
    tar -xJf dependencies_git/slot_15.module_git_dir.tar.xz -C .git/modules/dependencies
    tar -xJf dependencies_git/slot_16.module_git_dir.tar.xz -C .git/modules/dependencies

Commits at the time of packing: slot 15 = $(git -C $C/dependencies/slot_15 rev-parse --short HEAD), slot 16 = $(git -C $C/dependencies/slot_16 rev-parse --short HEAD) (gf180_cm_slot16, hand-over commit d5da800).
R
sed -i "s|\$(git -C \$C/dependencies/slot_15 rev-parse --short HEAD)|$(git -C $C/dependencies/slot_15 rev-parse --short HEAD)|; s|\$(git -C \$C/dependencies/slot_16 rev-parse --short HEAD)|$(git -C $C/dependencies/slot_16 rev-parse --short HEAD)|" dependencies_git/README.md
git add -f dependencies dependencies_git
$GIT commit -q -m "Run 13 scratch clone, part 1: slots 15 and 16

dependencies/slot_15/ and dependencies/slot_16/ (all files, without their .git entries, which are archived in dependencies_git/ together with the git data they point to; dependencies/slot_16 is the hand-over repository gf180_cm_slot16 at d5da800). Taken at $T0 while chain 2 (extraction/LVS/drc-final) was running in the clone.

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01XU3KH9uWGxoKnnseoNHaqr"
# part 2: the rest, without any dependencies/ directory and without the clone's .git
find $W -mindepth 1 -maxdepth 1 ! -name .git ! -name dependencies ! -name dependencies_git -exec rm -rf {} +
tar -C $C --exclude=./.git --exclude=./dependencies --exclude=./dependencies_git -cf - . | tar -C $W -xf -
git add -A; git add -f magic gds validate netlist 2>/dev/null || true
find . -path ./.git -prune -o -type f -size +95M -print > /var/tmp/runs13/tree13_big.txt
$GIT commit -q -m "Run 13 scratch clone, part 2: the rest of the changed and generated files

magic/ (including extfiles/), archive/, gds/ (pre-fill and final GDS of run 13), validate/, netlist/, scripts/, custom_pads/gf180_cm_io (the new pad views), config.txt (all hand edits in fixes of the artifacts branch / RUN13_CHANGES.md), .gitmodules. Taken at $(date -u +%FT%TZ) while chain 2 was running: files written by the steps after that (extract-padframe, lvs-padframe, lvs-top, drc-final) are not complete here.
Not included: the other slots' dependencies/ directories (1, 2, 4, 5, 6, 7, 8, 11, 13, 14, 17, 18) and the clone's own .git data.

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01XU3KH9uWGxoKnnseoNHaqr"
git log --oneline | head -3
cat /var/tmp/runs13/tree13_big.txt
git push "$PUSH_URL" $B:refs/heads/$B 2>&1 | sed "s#$PUSH_URL#URL#" | tail -4
echo TREE13_DONE $(date -u +%T)
