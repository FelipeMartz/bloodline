# Branchfinch for teams

## Deploy on Windows

Use a Windows 11 x64 workstation with a recent CPU (x86-64-v3), Git for Windows 2.40 or newer on PATH and a graphics driver with Direct3D 12. The installer runs as the current user. It writes to `%LOCALAPPDATA%\Programs\Branchfinch`, adds a Start menu shortcut and registers **Open in Branchfinch** for folders and folder backgrounds under HKCU. On Windows 11 the command may be under **Show more options**.

Download the installer and SHA256SUMS.txt from the [same release](https://github.com/FelipeMartz/bloodline/releases/latest). Compare the installer digest with the expected value from an approved source. The installer and app are unsigned. Follow your organization's software approval policy. A checksum alone does not establish publisher identity.

```powershell
Get-FileHash .\Branchfinch-Setup-x64.exe -Algorithm SHA256
Start-Process -FilePath .\Branchfinch-Setup-x64.exe -ArgumentList /S -Wait
```

Close Branchfinch before upgrading. Run the new installer under the same account. To uninstall, use Windows Settings → Apps → Installed apps. Repository data and the recent list are retained. [macOS and Linux build and installation instructions](platforms.md) are available for evaluation.

## Connect a private repository

Open a trusted local clone or worktree. Branchfinch runs Git from PATH and uses its existing remotes. Test access first with `git ls-remote origin HEAD` in the clone. Set up the organization's credential helper, SSH agent, proxy, CA certificates and signing key with Git and the OS. Make sure GUI sessions have the same PATH and agent environment. Use a graphical credential prompt or pinentry when needed. Interactive terminal-only authentication and hooks may fail in the GUI.

For a new folder, select **Create Git repository here**, review the untracked files and set up a .gitignore before staging. Use **Ctrl P → Add remote origin** with the URL of an existing empty remote, then commit and push. Use a plain HTTPS URL, `ssh://git@host:port/group/project.git` or `git@host:group/project.git`. Never paste credentials into a URL. The command adds origin without replacing an existing remote or publishing anything. **Ctrl P → Set commit author and email** writes only the current repository's Git configuration. Commit metadata is visible to readers.

## Branch rules

Set one rule per protected branch or prefix. Use `--global` for all repositories in a user's account or `--local` for this checkout.

```sh
git config --local --add branchfinch.protectedBranch main
git config --local --add branchfinch.protectedBranch 'release/*'
git config --get-all branchfinch.protectedBranch
```

Branchfinch checks the current branch before a commit, push, merge, squash, rebase, cherry-pick or revert. Only a trailing asterisk is a wildcard. Fast-forward pulls remain available. These local checks can be changed by the user and do not enforce server-side policy. Configure protected destinations, review requirements, signed commits and audit logging on the Git host. Review push refspecs and remote URLs, especially in repositories with custom push settings.

## Review and recovery

- Preview uses Git's object database and may create unreferenced tree objects. It leaves branches, the index and the working tree alone. Application checks both tips again. Hooks, merge drivers, concurrent edits and repository settings may affect the final operation.
- Fetch first. Rebase requires a clean full checkout, including ignored files, and up to 40 linear commits absent from local remote-tracking branches and tags. Unfetched publication cannot be detected. A local `branchfinch/backup-…` branch records the original tip. Keep that branch until you verify the result.
- For an existing conflict, open the file, resolve it in your editor and save. The checkmark checks common conflict markers and stages the file. Review the staged diff. Handle binary, empty or deleted files, custom markers and continuing or aborting a stopped rebase with Git.
- Branchfinch keeps up to eight repository paths locally. See [storage locations](platforms.md). Close the app and empty the new recent.txt file to clear it without importing the old list again. Network commands, configured hooks, filters, Git LFS, partial clones and credential helpers may contact other systems. Open only repositories you trust.

This release has no centralized administration, remote policy discovery or compliance certification.
