Reference copies of files that live in /usr/local/bin and /etc and run as root.
They are deliberately **not** symlinked: a root script must not be editable without a password.
After editing one here, install it with e.g. `sudo install -m 755 cpu-mode /usr/local/bin/cpu-mode`.
