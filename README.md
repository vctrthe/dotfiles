# dotfiles: Arch Linux ARM + Hyprland (UTM, Apple Silicon)

## for reproducible purposes

## Components

- Hyprland 0.57 (Lua config)
- waybar
- foot
- wofi
- mako
- hyprlock/hypridle
- zsh + powerlevel10k
- neovim (kickstart, vim.pack)
- Go
- Node (fnm)
- lazygit
- yazi
- nftables
- systemd user timer

## VM (UTM)

- Virtualize -> Linux, backend **QEMU** (not Apple Virtualization), UEFI.
- Display: `virtio-gpu-gl-pci`, **Retina Mode** active.
- ISO: archboot aarch64.

## Installation

1. Manual base install: partition (EFI 1G + root), `pacstrap`, locale/hostname, user `victor` in `wheel` group, sudo, NetworkManager, sshd, systemd-boot.
2. From Mac: `ssh-copy-id` to VM (before bootstrap, so SSH hardening can be set).
3. From VM:

```bash
sudo pacman -S --needed git stow
git clone https://github.com/<user>/dotfiles ~/dotfiles
~/dotfiles/bootstrap.sh
```

1. Reboot -> Login to TTY1

## Structure

- Level-1 folder (except `system/`) = GNU Stow packages, symlink-ed to `$HOME`.
- `system/` = files for `/etc`, installed by `bootstrap.sh`.
- `pkglist.txt`/`aurlist.txt` updated automatically by pacman hook.

## Routines

- `up`: system udpate + AUR + plugin zsh, then display `.pacnew`
- `sys-check.timer`: daily notification if there are any updates or dotfiles haven't been commited.

## Keybinds

> `Opt` = tombol Option di Mac (modifier Hyprland adalah ALT).
> Setiap menambah keybind Hyprland, update juga `hypr/.config/hypr/keybinds.txt` (cheat sheet `Opt + /`).

### Hyprland

| Keybind                          | Aksi                                               |
| -------------------------------- | -------------------------------------------------- |
| `Opt + Q`                        | Terminal (foot)                                    |
| ``Opt + ` ``                     | Terminal dropdown (toggle)                         |
| `Opt + R`                        | App launcher (wofi)                                |
| `Opt + E`                        | File manager (thunar)                              |
| `Opt + Shift + E`                | File manager terminal (yazi)                       |
| `Opt + C`                        | Tutup window aktif                                 |
| `Opt + L`                        | Kunci layar                                        |
| `Opt + Esc`                      | Power menu (lock / logout / reboot / shutdown)     |
| `Opt + M`                        | Keluar dari Hyprland                               |
| `Opt + Panah`                    | Pindah fokus window                                |
| `Opt + V`                        | Toggle floating                                    |
| `Opt + P`                        | Pseudo-tile                                        |
| `Opt + J`                        | Toggle arah split                                  |
| `Opt + Klik kiri` / `Klik kanan` | Geser / Resize window                              |
| `Opt + 1..0`                     | Pindah ke workspace                                |
| `Opt + Shift + 1..0`             | Pindahkan window ke workspace                      |
| `Opt + S` / `Opt + Shift + S`    | Toggle scratchpad / pindahkan window ke scratchpad |
| `Opt + Scroll`                   | Workspace berikut / sebelumnya                     |
| `Opt + Ctrl + 3`                 | Screenshot layar penuh                             |
| `Opt + Ctrl + 4`                 | Screenshot area                                    |
| `Opt + Shift + V`                | Riwayat clipboard                                  |
| `Opt + W`                        | Ganti wallpaper (desktop + lock screen)            |
| `Opt + N` / `Opt + Shift + N`    | Tutup notifikasi / tutup semua                     |
| `Opt + /`                        | Cheat sheet keybind                                |
| `Ctrl + Opt + F2`                | Pindah ke TTY2 (darurat)                           |

### Neovim (`Space` = leader)

**File & Navigation**

| Keybind                           | Aksi                                                   |
| --------------------------------- | ------------------------------------------------------ |
| `Space + E`                       | Buka / tutup explorer (neo-tree)                       |
| `Space + O`                       | Fokus ke explorer                                      |
| `Space + S + F`                   | Cari file (tanpa yang gitignored)                      |
| `Space + S + Shift + F`           | Cari semua file (termasuk gitignored & hidden)         |
| `Space + S + G`                   | Grep teks di project                                   |
| `Space + Space`                   | Daftar buffer terbuka                                  |
| `Shift + H` / `Shift + L`         | Tab buffer sebelum / berikutnya                        |
| `Space + B + P`                   | Pilih tab buffer dengan huruf                          |
| `Space + B + D` / `Space + B + O` | Tutup buffer / tutup semua kecuali aktif               |
| `Alt + ,` / `Alt + .`             | Geser posisi tab ke kiri / kanan                       |
| `Ctrl + H/J/K/L`                  | Pindah fokus antar window (explorer, editor, terminal) |

**Neo-tree (kursor di explorer)**

| Keybind           | Aksi                                       |
| ----------------- | ------------------------------------------ |
| `Enter`           | Buka file / expand folder                  |
| `A`               | File baru (akhiri dengan `/` untuk folder) |
| `R` / `D`         | Rename / hapus                             |
| `C` / `M`         | Copy / Move                                |
| `S` / `Shift + S` | Buka di split vertikal / horizontal        |
| `Shift + H`       | Tampilkan / sembunyikan file tersaring     |
| `?`               | Semua shortcut neo-tree                    |

**Kode & LSP**

| Keybind        | Aksi                                                    |
| -------------- | ------------------------------------------------------- |
| `G D`          | Go to definition                                        |
| `G R R`        | Cari references                                         |
| `Shift + K`    | Dokumentasi di bawah kursor                             |
| `Tab`          | Terima saran completion / lompat ke placeholder snippet |
| `Ctrl + Space` | Buka menu completion manual                             |
| `:w`           | Simpan (otomatis format: goimports, prettier, rustfmt)  |

**Terminal, git, debut**

| Keybind                 | Aksi                             |
| ----------------------- | -------------------------------- |
| `Ctrl + \`              | Panel terminal di bawah (toggle) |
| `2 Ctrl + \`            | Terminal kedua                   |
| `Space + T + F`         | Terminal _floating_              |
| `Esc Esc`               | Keluar dari mode terminal        |
| `Space + G + G`         | lazygit (_floating_)             |
| `Space + D + B`         | Toggle breakpoint                |
| `Space + D + Shift + B` | Breakpoint dengan kondisi        |
| `F5`                    | Start / continue debug           |
| `F1` / `F2` / `F3`      | Step into / over / out           |
| `F7`                    | Buka / tutup dap-ui              |

### Neovim (Lazyvim, `Space` = leader)

> Daftar lengkap: tekan `Space` lalu tunggu (menu which-key), atau `Space + S + K`
> Config lama (kickstart) masih tersedia lewat perintah `nvk`.

| Keybind                                                 | Aksi                                    |
| ------------------------------------------------------- | --------------------------------------- |
| `Space + E`                                             | Explorer                                |
| `Space + Space` / `Space + F + F`                       | Cari file                               |
| `Space + /`                                             | Grep text di project                    |
| `Space + ,`                                             | Daftar buffer                           |
| `Shift + H` / `Shift + L`                               | Buffer sebelum/sesudah                  |
| `Space + B + D`                                         | Tutup buffer                            |
| `Alt + H` / `Alt + I` (di picker)                       | Tampilkan file tersembunyi / gitignored |
| `Space + G + D` / `Space + G + R` / `Space + Shift + K` | Definition / references / dokumentasi   |
| `Tab`                                                   | Terima saran completion                 |
| `Ctrl + /`                                              | Terminal                                |
| `Space + G + G`                                         | lazygit                                 |
| `Space + D + B` / `F5`                                  | Breakpoint / start debug                |
| `Ctrl + H/J/K/L`                                        | Pindah fokus antar window               |

### Shell (zsh)

| Command                                            | Aksi                                                  |
| -------------------------------------------------- | ----------------------------------------------------- |
| `Ctrl + R`                                         | Cari history (fzf)                                    |
| `Ctrl + T`                                         | Cari file (fzf)                                       |
| `Alt + C`                                          | cd (_change directory_) ke folder (fzf)               |
| `Tab`                                              | Completion dengan menu fzf-tab                        |
| `→`                                                | Terima saran autosuggestion                           |
| `Ctrl + L` / `clear`                               | Bersihkan layar + tampilkan fastfetch                 |
| `z <nama>` / `zi`                                  | Lompat ke folder (zoxide) / pilih interaktif          |
| `y`                                                | yazi (shell pindah ke folder terakhir saat keluar)    |
| `lg`                                               | lazygit                                               |
| `ll` / `la` / `lt`                                 | List detail / termasuk tersembunyi / tree             |
| `up`                                               | Update sistem + AUR + plugin zsh, tampilkan `.pacnew` |
| `orphans`                                          | Daftar paket orphan                                   |
| `errors`                                           | Service gagal + error sejak boot                      |
| `hyprlog`                                          | 50 baris terakhir log Hyprland                        |
| `gs`, `ga`, `gaa`, `gcm`, `gp`, `gl`, `gd`, `glog` | Alias git                                             |

### qutebrowser

| Keybind           | Aksi                                   |
| ----------------- | -------------------------------------- |
| `o` / `O`         | Buka URL atau car (tab ini / tab baru) |
| `j` / `k`         | Scroll turun / naik                    |
| `f`               | Klik link lewat label huruf            |
| `H` / `L`         | Kembali / maju                         |
| `J` / `K`         | Tab berikutnya / sebelumnya            |
| `d` / `u`         | Tutup tab / buka lagi tab yang ditutup |
| `/`               | Cari di halaman                        |
| `i` / `Esc`       | Mode ketik / kembali ke mode normal    |
| `:config-source`  | Muat ulang config                      |
| `:adblock-update` | Perbarui daftar adblock                |
