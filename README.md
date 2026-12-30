<p align="center"><img src="docs/img/finch.png" width="86" alt=""></p>
<h1 align="center">Branchfinch</h1>
<p align="center">A native Git client, fully written in <a href="https://github.com/anomalyco/blood">Blood</a>.<br>
<b>Entirely Hallucinated.</b> A project by <a href="https://github.com/FelipeMartz">FelipeMartz</a>, built with AI by Claude and Codex.</p>
<p align="center"><b><a href="https://github.com/FelipeMartz/bloodline/releases/latest/download/Branchfinch-Setup-x64.exe">Download for Windows x64</a></b> &middot; <a href="https://felipemartz.github.io/bloodline/">Website</a> &middot; <a href="docs/platforms.md">macOS and Linux</a> &middot; <a href="docs/teams.md">Team setup</a></p>

![Branchfinch displaying a repository and its commit graph](docs/img/main.png)

## Get started

1. Install [Git for Windows](https://git-scm.com/downloads/win) 2.40 or newer and run the [installer](https://github.com/FelipeMartz/bloodline/releases/latest). Windows may warn because the installer is unsigned.
2. Open **Start > Branchfinch** or right-click a folder in Explorer and choose **Open in Branchfinch**. On Windows 11, check **Show more options**. Use **Ctrl O** to switch folders or paste a path.
3. Choose a clone or a folder inside one. For a new project, select **Create Git repository here** to initialize main. Opening a plain folder alone leaves it untouched.
4. Review your changes. Stage a file or choose **Stage hunk** on a text diff. Enter a summary and press **Ctrl Enter**. Set your local author through **Ctrl P** if Git has no identity.
5. Use **Fetch**, **Pull** or **Push** with your Git credentials. For a new repository, create an empty remote on your Git host and use **Ctrl P > Add remote origin** before the first push.

Formerly Bloodline. The repository and website URLs are unchanged. Branchfinch imports recent folders on first launch and leaves the old list intact.

## Compare before integrating

![A preview showing a conflicting file for three strategies](docs/img/conflict.png)

Right-click a branch and choose **Preview merge**. Compare conflicts and changed paths before applying a strategy. Merge preserves the branch history. Squash stages a combined change for review. Rebase replays eligible local commits and saves a backup branch. The app verifies the tips and preview result again before applying. See [guardrails and recovery](docs/teams.md).

## Speed

Measured on the full history of [git/git](https://github.com/git/git) (86,839 commits) with an earlier Bloodline build on one Windows 11 PC, December 2026:

| | |
|---|---|
| First 400 commits on screen | 0.2 s |
| Every branch, tag and commit | 2.0 s |
| Window open | 0.6 s (1.6 s the first time) |
| Processor time per scroll step | 3.4 ms |
| Processor time while idle | 0 ms in 10 s |
| Memory with everything loaded | 195 MB |

Load times are the middle of four runs. Other Git clients were not measured.

## Features

- **Commit graph** with branches, remotes, tags, authors and uncommitted changes. Only the rows in view are drawn.
- **Diffs** that mark the characters that changed inside a line.
- **Search** through messages, authors, emails and commit names. Filter with `author:`, `msg:` or `sha:`. Matches are marked along the scrollbar.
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
| `Ctrl O` | Open a folder |
| `Ctrl B` | Create a branch |
| `Ctrl Enter` | Commit |
| `Ctrl H` | Go to the checked-out commit |
| `F5` | Refresh |

## Build

You need Git 2.40 or newer, Blood 0.0.28 and LLVM 16 or newer (built here with 23). Blood's Windows support is experimental; see its [Windows guide](https://github.com/anomalyco/blood/blob/main/docs/windows-bootstrap.md).

```sh
blood build branchfinch.main -o branchfinch.exe
./branchfinch.exe C:/path/to/your/repo
```

Package a Windows release with NSIS 3 using `makensis installer.nsi` after building. To include the Visual C++ runtime, pass `/DVC_RUNTIME=PATH_TO_REDISTRIBUTABLE_X64_VCRUNTIME140_DLL` before the script name. Otherwise install the x64 Visual C++ Redistributable separately.

Use `--pick` to open the folder chooser. Without a path, Branchfinch opens the current folder if it is a repository, or else the last one you used.

## Test

```sh
blood check
blood test core_tests.blood app_tests.blood git_tests.blood review_tests.blood preview_tests.blood platform_tests.blood
```

`git_tests.blood` runs real Git commands in repositories it creates under the temporary folder, then removes.

## Limits

- Resolve conflicts in your editor and stage the result with the checkmark. No interactive rebase, blame, file history or individual line staging.
- Pull only moves a branch forward. If it has diverged, fetch and merge the remote branch.
- Force-push, hard reset and discarding changes are left out on purpose, because they lose work.
- Windows 11 x64 tested. macOS and Linux source builds are experimental.
- Keeps the newest 300,000 commits.

## Where things are

| File | Holds |
|---|---|
| `main.blood` | The window, and what happens between frames |
| `app.blood` | State, and what each message does to it |
| `view.blood`, `commits.blood`, `panel.blood`, `diffview.blood`, `overlays.blood`, `theme.blood` | Drawing |
| `work.blood` | Worker threads, so the window never waits for Git |
| `git.blood`, `review.blood`, `preview.blood` | Git commands, branch rules, partial staging and previews |
| `model.blood`, `parse.blood`, `graph.blood` | History, Git's output, and the layout of the graph |

The [project page](docs/index.html) can be served with GitHub Pages from the `docs` folder.

## License

[MIT](LICENSE). Not affiliated with OpenAI, Anthropic, GitKraken, GitHub or the Git project.
