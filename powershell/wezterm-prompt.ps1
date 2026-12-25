# Portable PowerShell prompt: current folder, Git branch, and WezTerm directory reporting.
function prompt {
  # Report the current directory to WezTerm whenever the prompt is displayed.
  $currentLocation = $executionContext.SessionState.Path.CurrentLocation
  if ($env:WEZTERM_PANE -and $currentLocation.Provider.Name -eq "FileSystem") {
    $directoryUri = [Uri]::new($currentLocation.ProviderPath).AbsoluteUri
    $escape = [char]27
    $Host.UI.Write("${escape}]7;${directoryUri}${escape}\")
  }
  $basename = Split-Path -Path (Get-Location) -Leaf

  # Check if in a git repository
  $gitRepo = try {
    git rev-parse --is-inside-work-tree 2>$null
  } catch {
    $null
  }

  if ($gitRepo -eq "true") {
    # Get the current branch
    $branch = try {
      git branch --show-current 2>$null
    } catch {
      $null
    }

    if ($branch) {
      "$basename (git:$branch)> "
    } else {
      "$basename> " # In git repo, but no branch
    }
  } else {
    "$basename> " # Not in git repo
  }
}
