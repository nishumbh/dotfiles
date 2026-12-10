One-time installers. Each needs admin rights (`pkexec <full path>`), and none are run by `install.sh`.

| Script | Does | Undo |
|---|---|---|
| `power-auto-setup` | switch power settings when the charger is plugged in or out | `--undo` |
| `gpu-mode-setup` | saved GPU on/off setting (off at boot until chosen) | `--undo` |
| `login-theme/install.sh` | LightDM login screen | `--undo` |
