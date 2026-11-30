# Kustomisasi penting LinuxBeginnings

Backup ini berisi konfigurasi personal yang dipilih. Folder di root repo mengikuti struktur `~/.config/`: misalnya `hypr/hypridle.conf` dipulihkan ke `~/.config/hypr/hypridle.conf`, dan `swaync/config.json` ke `~/.config/swaync/config.json`. Tidak ada file yang dipulihkan langsung ke `~/`.

| File backup (relatif ke `~/.config/`) | Kustomisasi |
| --- | --- |
| `hypr/UserConfigs/user_decorations.lua` | Rounded 12, border 2, gradasi mint/biru/ungu, gap dalam 3; luar atas 6, kanan/kiri 8, bawah 12 |
| `hypr/UserConfigs/user_keybinds.lua` | Keybind personal, Super+Space memakai config Rofi yang sama dengan Waybar |
| `hypr/UserConfigs/user_startup.lua` | Autostart CopyQ dan monitor daya |
| `hypr/UserConfigs/user_window_rules.lua` | CopyQ center = true |
| `hypr/UserConfigs/user_animations.lua` | Borderangle speed 100 agar valid |
| `hypr/UserScripts/CustomScreenshot.sh` | Script screenshot personal yang dirujuk keybind |
| `hypr/UserScripts/PowerStateMonitor.sh` | Reset kedua switch saat beralih ke baterai |
| `hypr/hypridle.conf` | Timeout lock dan layar memakai guard Never Lock dan Never Sleep |
| `hypr/scripts/KeepAwake.sh` | Status dan logika kedua switch |
| `hypr/scripts/hypridle-launch.sh` | Jalankan Hypridle dengan profil daya jika tersedia, atau dengan `hypridle.conf` |
| `hypr/waybar/configs/TOP-Default-Laptop` | Judul window dan workspace angka di kiri; dua switch sebelum tombol power |
| `hypr/waybar/style/Dark-Half-Moon.css` | Item tray transparan dan dua switch dengan lebar sama serta ikon di tengah |
| `hypr/waybar/ModulesGroups` | Entri app drawer dan hardware drawer disederhanakan |
| `hypr/waybar/Modules` | Format 24 jam, dengan detik pada jam utama |
| `hypr/waybar/UserModules` | Definisi switch Never Lock dan Never Sleep |
| `hypr/rofi/config.rasi` | Relevance sorting: sort true, metode fzf, dan tema Rofi pilihan |
| `copyq/copyq.conf` | Pengaturan CopyQ |
| `swappy/config` | Pengaturan Swappy untuk screenshot |
| `swaync/config.json` | Batas tinggi popup notifikasi 180 px |
| `systemd/user/hypridle.service` | Jalankan launcher Hypridle sebagai service pengguna |

## Restore

- Backup konfigurasi baru terlebih dahulu.
- Setelah update besar, bandingkan file lalu pindahkan perubahan personal; jangan otomatis menimpa semuanya, karena API Lua/module upstream dapat berubah.
- Keybind mungkin merujuk script upstream yang tidak disertakan. Periksa path tersebut pada instalasi baru.
- Rofi masih memerlukan tema/import bawaan pada instalasi baru.
- Waybar masih memerlukan ModulesCustom, ModulesWorkspaces dan aset dari instalasi baru. Jika suatu module dihapus upstream, sesuaikan susunan bar.
- Di `~/.config/hypr/waybar/`, pastikan `config` menunjuk ke `configs/TOP-Default-Laptop` dan `style.css` ke `style/Dark-Half-Moon.css` bila ingin memakai preset ini.
- Verifikasi: `hyprctl reload`, lalu `hyprctl configerrors`. Reload Waybar: `pkill -USR2 -x waybar`.
- Setelah restore konfigurasi SwayNC, jalankan `swaync-client -R`.

File helper layout D/S/M/m sengaja tidak disertakan karena modulenya tidak lagi dipakai di bar.
Backup ini merupakan referensi kustomisasi, bukan paket dotfiles mandiri.

## Never Lock dan Never Sleep

- Kedua switch tersedia saat charger terpasang. Menyalakan Never Lock juga menyalakan Never Sleep; mematikan Never Lock membiarkan status Never Sleep tetap seperti sebelumnya. Ikon Never Sleep adalah bulan sabit saat OFF dan matahari saat ON.
- Pertahankan izin eksekusi pada `hypr/scripts/KeepAwake.sh`, `hypr/scripts/hypridle-launch.sh`, dan `hypr/UserScripts/PowerStateMonitor.sh`. Monitor daya dimulai saat login Hyprland.
- Jika direktori home atau konfigurasi berubah, sesuaikan path absolut di `ExecStart` pada unit Hypridle. Dari sesi Hyprland, jalankan `systemctl --user daemon-reload`, `systemctl --user enable hypridle.service`, lalu `systemctl --user restart hypridle.service`.
- Jika masih ada proses Hypridle di luar service, gunakan `~/.config/hypr/scripts/HypridleStartup.sh --dedupe-only` dari instalasi LinuxBeginnings, lalu restart service agar instance yang tersisa mendaftarkan antarmuka ScreenSaver di D-Bus.

## CopyQ, keybind, dan screenshot

- `hypr/UserConfigs/user_startup.lua`: autostart CopyQ (`copyq --start-server`). Tinjau startup lain sebelum restore.
- `hypr/UserConfigs/user_keybinds.lua`: Super+V membuka CopyQ; Print memilih area; Ctrl+Print menangkap window aktif; Shift+Print menangkap layar.
- `hypr/UserConfigs/user_window_rules.lua`: aturan floating/center CopyQ.
- `hypr/UserScripts/CustomScreenshot.sh`: menyimpan gambar di direktori Pictures/Screenshots, menyalin ke clipboard, lalu membuka Swappy.
- `copyq/copyq.conf`: hanya konfigurasi; database/riwayat clipboard tidak disalin. Tutup CopyQ sebelum restore konfigurasinya. File ini tetap dapat memuat command/path personal, jangan dipublikasikan tanpa ditinjau.
- Dependensi yang perlu tersedia: copyq, grim, slurp, jq, wl-copy (wl-clipboard), swappy, xdg-user-dir (xdg-user-dirs).
- Suara screenshot bersifat opsional, memakai script upstream `~/.config/hypr/scripts/Sounds.sh` jika tersedia.
