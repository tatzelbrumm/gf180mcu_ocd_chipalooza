# Nested .git folders of the run 3 scratch clone

Git cannot track a folder named `.git` inside a repository, so each nested `.git` folder is stored as an archive.

- `slot_15.git.tar.xz`: the `.git` folder of `dependencies/slot_15/` (the clone of the slot 15 project repository, commit bb56245 at the time of packing).
- `slot_16.git.tar.xz`: the `.git` folder of `dependencies/slot_16/` (the clone of the slot 16 project repository, commit e121c2c at the time of packing).

Restore (from the repository root, after checking out this branch):

    tar -xJf dependencies_git/slot_15.git.tar.xz -C dependencies/slot_15
    tar -xJf dependencies_git/slot_16.git.tar.xz -C dependencies/slot_16

Each archive has `.git` as its single top-level entry, so it extracts to `dependencies/slot_N/.git`.
