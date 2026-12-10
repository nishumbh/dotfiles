#!/usr/bin/env python3
"""Clipboard history (text and images) in rofi.
  rofi-clipboard.sh          pick from history, newest first
  rofi-clipboard.sh watch    background watcher (sleeps until you copy)
  rofi-clipboard.sh clear    forget everything
History lives in $XDG_RUNTIME_DIR: private to you, gone after reboot."""
import hashlib, json, os, shutil, signal, subprocess, sys

DIR = os.path.join(os.environ.get("XDG_RUNTIME_DIR", f"/run/user/{os.getuid()}"), "clipboard-history")
HIST, PID, REQ = (os.path.join(DIR, n) for n in ("history.json", "watch.pid", "request.json"))
MAX, MAX_IMAGES = 100, 30
os.umask(0o077)
os.makedirs(DIR, exist_ok=True)

def read(path, default):
    try:
        with open(path) as f:
            return json.load(f)
    except Exception:
        return default

def write(path, data):
    with open(path + ".tmp", "w") as f:
        json.dump(data, f)
    os.replace(path + ".tmp", path)

def add(entry):
    items, images = [], 0
    for e in [entry] + [e for e in read(HIST, []) if e != entry]:
        if "image" in e:
            images += 1
            if images > MAX_IMAGES:
                continue
        items.append(e)
    items = items[:MAX]
    write(HIST, items)
    keep = {e.get("image") for e in items}
    for n in os.listdir(DIR):
        if n.endswith(".png") and os.path.join(DIR, n) not in keep:
            os.remove(os.path.join(DIR, n))

def watch():
    import gi
    gi.require_version("Gtk", "3.0")
    gi.require_version("Gdk", "3.0")
    from gi.repository import Gdk, GdkPixbuf, GLib, Gtk
    clip = Gtk.Clipboard.get(Gdk.SELECTION_CLIPBOARD)

    def changed(*_):
        ok, targets = clip.wait_for_targets()
        if not ok or "x-kde-passwordManagerHint" in [t.name() for t in targets]:
            return                                   # skip password managers
        text = clip.wait_for_text()
        if text and text.strip():
            if len(text) < 100_000:
                add({"text": text})
            return
        img = clip.wait_for_image()
        if img:
            path = os.path.join(DIR, hashlib.sha1(img.get_pixels()).hexdigest() + ".png")
            img.savev(path, "png", [], [])
            add({"image": path, "size": f"{img.get_width()}x{img.get_height()}"})

    def restore():                                   # the picker asks us, because the owner must stay running
        e = read(REQ, {})
        if "text" in e:
            clip.set_text(e["text"], -1)
        elif os.path.exists(e.get("image", "")):
            clip.set_image(GdkPixbuf.Pixbuf.new_from_file(e["image"]))
        return True

    GLib.unix_signal_add(GLib.PRIORITY_DEFAULT, signal.SIGUSR1, restore)
    with open(PID, "w") as f:
        f.write(str(os.getpid()))
    clip.connect("owner-change", changed)
    Gtk.main()

def pick():
    items = read(HIST, [])
    theme = os.path.expanduser("~/.config/rofi/config-clipboard.rasi")
    if not items:
        subprocess.run(["rofi", "-e", "Nothing copied yet.", "-theme", theme])
        return
    rows = []
    for e in items:
        if "image" in e:
            rows.append(f"Image {e['size']}\0icon\x1f{e['image']}")
        else:
            rows.append(" ".join(e["text"].replace("\n", " ⏎ ").split())[:200])
    r = subprocess.run(["rofi", "-dmenu", "-i", "-p", "Clipboard", "-format", "i", "-no-custom", "-show-icons",
                        "-theme", theme, "-theme-str", "element-icon { size: 3em; }"],
                       input="\n".join(rows), capture_output=True, text=True)
    if r.returncode == 0 and r.stdout.strip():
        write(REQ, items[int(r.stdout)])
        os.kill(int(open(PID).read()), signal.SIGUSR1)

cmd = sys.argv[1] if len(sys.argv) > 1 else ""
{"watch": watch, "clear": lambda: shutil.rmtree(DIR, ignore_errors=True), "": pick}.get(cmd, pick)()
