<h1 align="center">Bloodline</h1>
<p align="center">A native Git client for Windows that keeps up with huge repositories.<br><b>Fully written in <a href="https://github.com/anomalyco/blood">Blood</a>.</b></p>
<p align="center"><a href="https://felipemartz.github.io/bloodline/">Website</a></p>
<p align="center"><b>Entirely Hallucinated.</b> A project by <a href="https://github.com/FelipeMartz">FelipeMartz</a>, with every line written by Claude.</p>

![Bloodline showing a commit graph, branches and the selected commit](docs/img/main.png)

Bloodline is one 2.5 MB program. All 3,600 lines of the app, and its tests, are Blood, with no code in any other language. It draws its own window on the GPU, runs the Git you already have, and has no browser engine, account or telemetry.

## Speed

Measured on the full history of [git/git](https://github.com/git/git) (86,839 commits) with a release build on one Windows 11 PC, December 2026:

| | |
|---|---|
| First 400 commits on screen | 0.2 s |
| Every branch, tag and commit | 2.0 s |
| Window open | 0.6 s (1.6 s the first time) |
| Processor time per scroll step | 3.4 ms |
| Processor time while idle | 0 ms in 10 s |
| Memory with everything loaded | 195 MB |

Load times are the middle of four runs. Other Git clients were not measured.

## Merges are rehearsed first

![A merge stopped before changing anything, naming the file that would conflict](docs/img/conflict.png)

Before a merge, cherry-pick, revert or stash restore, Bloodline joins the two sides in memory with `git merge-tree`. If they would conflict, it stops and names the files. Your branch, index and folder stay as they were.

## Features

- **Commit graph** with branches, remotes, tags, authors and uncommitted changes. Only the rows in view are drawn.
- **Diffs** that mark the characters that changed inside a line.
- **Search** through messages, authors, emails and commit names. Matches are marked along the scrollbar.
- **Command palette** for branches, tags, commits and commands.
- **Commit panel** to stage, unstage and commit files.
- **Fetch, pull, push, branch, check out, merge, cherry-pick, revert, stash and restore.** Right-click a commit or a branch.
- Refreshes by itself when something else changes the repository.

## Keyboard

| Key | Action |
|---|---|
| `↑` `↓` | Move through commits |
| `←` `→` | Move through changed files |
| `Ctrl P` | Go to a branch, commit or command |
| `Ctrl F` | Search; `Enter` and `Shift Enter` step through matches |
| `Ctrl O` | Open a repository |
| `Ctrl B` | Create a branch |
| `Ctrl Enter` | Commit |
| `Ctrl H` | Go to the checked-out commit |
| `F5` | Refresh |

## Build

You need Git 2.40 or newer, Blood 0.0.28 and LLVM 16 or newer (built here with 23). Blood's Windows support is experimental; see its [Windows guide](https://github.com/anomalyco/blood/blob/main/docs/windows-bootstrap.md).

```sh
blood build bloodline.main -o bloodline.exe
./bloodline.exe C:/path/to/your/repo
```

Without a path, Bloodline opens the current folder if it is a repository, or else the last one you used.

## Test

```sh
blood check
blood test core_tests.blood app_tests.blood git_tests.blood
```

`git_tests.blood` runs real Git commands in repositories it creates under the temporary folder, then removes.

## Limits

- No conflict editor, rebase, blame, file history, or staging of single lines.
- Pull only moves a branch forward. If it has diverged, fetch and merge the remote branch.
- Force-push, hard reset and discarding changes are left out on purpose, because they lose work.
- Only run on Windows 11 so far.
- Keeps the newest 300,000 commits.

## Where things are

| File | Holds |
|---|---|
| `main.blood` | The window, and what happens between frames |
| `app.blood` | State, and what each message does to it |
| `view.blood`, `commits.blood`, `panel.blood`, `diffview.blood`, `overlays.blood`, `theme.blood` | Drawing |
| `work.blood` | Worker threads, so the window never waits for Git |
| `git.blood` | Git commands |
| `model.blood`, `parse.blood`, `graph.blood` | History, Git's output, and the layout of the graph |

The [project page](docs/index.html) can be served with GitHub Pages from the `docs` folder.

## License

[MIT](LICENSE). Not affiliated with Anthropic, GitKraken, GitHub or the Git project.
