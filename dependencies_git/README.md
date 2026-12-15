# Nested .git folders of the run 14 scratch clone

Git cannot track a path named `.git` inside a repository, so the nested `.git` entries are stored as archives.

In the scratch clone, `dependencies/slot_14/.git` and `dependencies/slot_16/.git` are not folders but one-line files, `gitdir: ../../.git/modules/dependencies/slot_N` (these clones are git submodules of the scratch clone). The real repository data is in the scratch clone's `.git/modules/dependencies/slot_N`, so both are archived.

- `slot_14.git.tar.xz`, `slot_16.git.tar.xz`: the `.git` entry (the one-line pointer file) of `dependencies/slot_N/`. Single top-level entry `.git`.
- `slot_14.module_git_dir.tar.xz`, `slot_16.module_git_dir.tar.xz`: the directories `.git/modules/dependencies/slot_14` and `.../slot_16` of the scratch clone. Single top-level entry `slot_N`.

Restore (from the repository root, after checking out this branch):

    tar -xJf dependencies_git/slot_14.git.tar.xz -C dependencies/slot_14
    tar -xJf dependencies_git/slot_16.git.tar.xz -C dependencies/slot_16
    mkdir -p .git/modules/dependencies
    tar -xJf dependencies_git/slot_14.module_git_dir.tar.xz -C .git/modules/dependencies
    tar -xJf dependencies_git/slot_16.module_git_dir.tar.xz -C .git/modules/dependencies

Commits at the time of packing: slot 14 = 9f1934d, slot 16 = 197fb68 (gf180_cm_slot16, hand-over commit 197fb68).
