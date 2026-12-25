# Portable Windows PowerShell prompt

`powershell/wezterm-prompt.ps1` contains the folder and Git branch prompt, plus
directory reporting so WezTerm can update its automatic directory titles.

On another Windows device:

1. Clone or copy this repository to `$HOME\.wezterm`.
2. Add `$HOME\.wezterm\bin` to your user PATH and open a new terminal.
3. Run `wt init`.
4. Open a new PowerShell tab, or run `. $PROFILE` in your current tab.

`wt init` installs the prompt for Windows PowerShell, which this WezTerm setup
uses. It backs up an existing profile before adding a loading line and leaves
the rest of the profile in place. Running it again does not duplicate that line.
Keep the repository at its installed location; the profile loads the prompt
directly from it. To install for PowerShell 7 instead, run this from PowerShell 7:

```powershell
& "$HOME\.wezterm\powershell\install-profile.ps1"
```

This command installs the prompt only. WezTerm's Lua configuration must also
contain the directory title handlers. The active Lua configuration normally
lives at `$HOME\.wezterm.lua`; it is separate from the repository copy.

Tab commands:

```text
wt t "Tab name"      Custom tab title
wt dir               Automatic dir: folder title
wt p "Project name"  proj: project title
wt init              Install the portable PowerShell prompt
```
