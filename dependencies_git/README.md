# Nested .git folders of the run 3 scratch clone

Git cannot track a path named `.git` inside a repository, so the nested `.git` entries are stored as archives.

In the scratch clone, `dependencies/slot_15/.git` and `dependencies/slot_16/.git` are not folders but one-line files, `gitdir: ../../.git/modules/dependencies/slot_N` (these clones are git submodules of the scratch clone). The real repository data is in the scratch clone's `.git/modules/dependencies/slot_N`, so both are archived.

- `slot_15.git.tar.xz`: the `.git` entry (the one-line pointer file) of `dependencies/slot_15/` (the clone of the slot 15 project repository, commit bb56245 at the time of packing).
- `slot_16.git.tar.xz`: the `.git` entry (the one-line pointer file) of `dependencies/slot_16/` (the clone of the slot 16 project repository, commit e121c2c at the time of packing).

Restore (from the repository root, after checking out this branch):

    tar -xJf dependencies_git/slot_15.git.tar.xz -C dependencies/slot_15
    tar -xJf dependencies_git/slot_16.git.tar.xz -C dependencies/slot_16

- `slot_15.module_git_dir.tar.xz`, `slot_16.module_git_dir.tar.xz`: the directories `.git/modules/dependencies/slot_15` and `.../slot_16` of the scratch clone (the repository data the pointers refer to). Each has `slot_N` as its single top-level entry.

Restore the module directories into a clone of this repository with `mkdir -p .git/modules/dependencies && tar -xJf dependencies_git/slot_N.module_git_dir.tar.xz -C .git/modules/dependencies`.

The pointer archives each have `.git` as its single top-level entry, so it extracts to `dependencies/slot_N/.git`.
