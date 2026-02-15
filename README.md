# SWGoH Launcher with EA Desktop Cleanup

This project provides a clean way to launch Star Wars: Galaxy of Heroes and automatically close the EA Desktop application once you've finished playing.

## Components

- **`run-script.vbs`**: A VBScript wrapper that launches the PowerShell script in a hidden window (preventing console flickering) and forwards any command-line arguments.
- **`run-swgoh.ps1`**: The core logic file. It:
    1. Starts the game executable specified via the `$GamePath` parameter.
    2. Monitors the game process to ensure it has fully exited.
    3. Forcefully closes the `EADesktop` process to clean up your system.

## Setup & Usage

### 1. Create a Shortcut
Create a shortcut to `run-script.vbs`.

### 2. Configure the Game Path
Right-click your shortcut, go to **Properties**, and in the **Target** field, add the path to your game executable as an argument after the script path:

```text
run-script.vbs -GamePath "D:\Path\To\SWGoH.exe"
```

### 3. Run
Launch the game using your new shortcut. The PowerShell window will remain hidden, and once you close the game, the EA Desktop app will be closed automatically in the background.

## Technical Details
The script is tested without the EA Desktop app running in the background. Launching the game like this starts the game process twice. Seemingly as a sort of loader first and as the game proper second. The script checks for the existence of the game process twice due to this so as to ensure that the EA Desktop app is not closed prematurely.