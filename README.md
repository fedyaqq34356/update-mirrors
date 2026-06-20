# 🪞 update-mirrors

A simple Bash script for Arch Linux that automatically fetches the fastest HTTPS mirrors using [Reflector](https://wiki.archlinux.org/title/reflector) and refreshes the Pacman database — all with desktop notifications.

---

## ✨ Features

- Finds the 20 latest mirrors and sorts them by download speed
- Uses HTTPS-only mirrors for security
- Sends desktop notifications (via `notify-send`) at start and finish
- Designed to run without a terminal — from app launchers, Waybar, or autostart

---

## 📦 Dependencies

| Tool | Purpose |
|------|---------|
| `reflector` | Fetches and ranks mirrors |
| `pacman` | Refreshes the package database |
| `libnotify` | Desktop notifications (`notify-send`) |

Install dependencies:
```bash
sudo pacman -S reflector libnotify
```

---

## 🚀 Usage

```bash
chmod +x update-mirrors.sh
./update-mirrors.sh
```

### Running without a password prompt (recommended)

Since `reflector` and `pacman` require root, allow them via sudoers:

```bash
sudo nano /etc/sudoers.d/mirrorlist-update
```

Add (replace `your_user` with your username):
```
your_user ALL=(ALL) NOPASSWD: /usr/bin/reflector, /usr/bin/pacman
```

Then add `sudo` before `reflector` and `pacman` in the script. After this, the script works silently from any launcher or keybind.

---

## 🔧 How It Works

1. Sends a "Updating mirrors..." desktop notification
2. Runs `reflector` — picks the 20 latest mirrors, sorts by speed, saves to `/etc/pacman.d/mirrorlist`
3. Runs `pacman -Syy` to force-refresh all package databases
4. Sends a "Done!" desktop notification

---

## 📁 File Structure

```
update-mirrors/
└── update-mirrors.sh   # Main script
```

---

## 💡 Tip

You can bind this script to a Waybar button or a keybind in Hyprland:

```ini
# hyprland.conf
bind = $mainMod, F5, exec, ~/scripts/update-mirrors.sh
```

---

<p align="center">Made with ❤️ and a warm heart</p>
<p align="center">If you find this useful — consider leaving a ⭐ on the repo, it means a lot!</p>
