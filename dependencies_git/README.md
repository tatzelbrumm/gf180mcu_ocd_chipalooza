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

Commits at the time of packing: slot 15 = 467b572, slot 16 = d5da800 (gf180_cm_slot16, hand-over commit d5da800).
