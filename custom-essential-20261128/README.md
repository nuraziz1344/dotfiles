# Kustomisasi penting LinuxBeginnings

Snapshot ringkas 28 November 2026, diperbarui 30 November 2026. Hanya file personal penting, bukan seluruh dotfiles.
Path tujuan relatif terhadap `~/.config/hypr/`, kecuali yang ditulis lengkap.

| File backup | Tujuan | Perubahan |
| --- | --- | --- |
| UserConfigs/user_decorations.lua | sama | Rounded 12, border 2, gradasi mint/biru/ungu, gap dalam 3; luar atas 6, kanan/kiri 8, bawah 12 |
| UserConfigs/user_keybinds.lua | sama | Keybind personal, Super+Space memakai config Rofi yang sama dengan Waybar |
| UserConfigs/user_window_rules.lua | sama | CopyQ center = true |
| UserConfigs/user_animations.lua | sama | Borderangle speed 100 agar valid |
| UserScripts/CustomScreenshot.sh | sama | Script screenshot personal yang dirujuk keybind |
| waybar/TOP-Default-Laptop | waybar/configs/TOP-Default-Laptop | Bar sederhana, judul window dan workspace angka di kiri |
| waybar/Dark-Half-Moon.css | waybar/style/Dark-Half-Moon.css | Item tray transparan, ikon simbolik terang |
| waybar/ModulesGroups | sama | Entri app drawer dan hardware drawer disederhanakan |
| waybar/Modules | sama | Format 24 jam, dengan detik pada jam utama |
| rofi/config.rasi | sama | Relevance sorting: sort true, metode fzf; pilihan tema saat snapshot |
| swaync/config.json | `~/.config/swaync/config.json` | Batas tinggi popup notifikasi 180 px |

## Restore

- Backup konfigurasi baru terlebih dahulu.
- Setelah update besar, bandingkan file lalu pindahkan perubahan personal; jangan otomatis menimpa semuanya, karena API Lua/module upstream dapat berubah.
- Keybind mungkin merujuk script upstream yang tidak disertakan. Periksa path tersebut pada instalasi baru.
- Rofi masih memerlukan tema/import bawaan pada instalasi baru.
- Waybar masih memerlukan ModulesCustom, ModulesWorkspaces, UserModules dan aset dari instalasi baru. Jika suatu module dihapus upstream, sesuaikan susunan bar.
- Pastikan `waybar/config` menunjuk ke `waybar/configs/TOP-Default-Laptop` dan `waybar/style.css` ke `waybar/style/Dark-Half-Moon.css` bila ingin memakai preset ini.
- Verifikasi: `hyprctl reload`, lalu `hyprctl configerrors`. Reload Waybar: `pkill -USR2 -x waybar`.
- Setelah restore konfigurasi SwayNC, jalankan `swaync-client -R`.

File helper layout D/S/M/m sengaja tidak disertakan karena modulenya tidak lagi dipakai di bar.
Backup ini merupakan referensi kustomisasi, bukan paket dotfiles mandiri.

## CopyQ, keybind, dan screenshot

- `UserConfigs/user_startup.lua`: autostart CopyQ (`copyq --start-server`), tujuan `~/.config/hypr/UserConfigs/user_startup.lua`. Tinjau startup lain sebelum restore.
- `UserConfigs/user_keybinds.lua`: Super+V membuka CopyQ; Print memilih area; Ctrl+Print menangkap window aktif; Shift+Print menangkap layar.
- `UserConfigs/user_window_rules.lua`: aturan floating/center CopyQ.
- `UserScripts/CustomScreenshot.sh`: menyimpan gambar di direktori Pictures/Screenshots, menyalin ke clipboard, lalu membuka Swappy.
- `copyq/copyq.conf`: tujuan `~/.config/copyq/copyq.conf`, di luar folder hypr. Hanya konfigurasi; database/riwayat clipboard tidak disalin. Tutup CopyQ sebelum restore konfigurasinya. File ini tetap dapat memuat command/path personal, jangan dipublikasikan tanpa ditinjau.
- `swappy/config`: tujuan `~/.config/swappy/config`, di luar folder hypr.
- Dependensi yang perlu tersedia: copyq, grim, slurp, jq, wl-copy (wl-clipboard), swappy, xdg-user-dir (xdg-user-dirs).
- Suara screenshot bersifat opsional, memakai script upstream `~/.config/hypr/scripts/Sounds.sh` jika tersedia.
