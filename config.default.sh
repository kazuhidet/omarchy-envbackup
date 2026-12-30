# envbackup の設定（~/.config/envbackup/config.sh にコピーして使う）
# bash として読み込まれる。

# USB: このラベルのボリュームの中に restic のリポジトリを作る。挿していなければ飛ばす。
USB_LABEL=Transfer
USB_DIR=restic-omarchy

# ネットワーク: restic のリポジトリ URL。空なら使わない。例:
#   NET_REPO="sftp:kazu@nas.example:/srv/restic/omarchy"
#   NET_REPO="rest:https://user:pass@backup.example:8000/omarchy"
NET_REPO=""

# ホームから除外するもの（restic の --exclude パターン）
HOME_EXCLUDES=(
  "$HOME/.cache"
  "$HOME/.local/share/Trash"
  "$HOME/envbackup-restore"
  "$HOME/envbackup-mount"
  "$HOME/.config/chromium/*/Cache"
  "$HOME/.config/chromium/*/Code Cache"
  "$HOME/.config/chromium/*/GPUCache"
  "$HOME/.config/chromium/*/DawnGraphiteCache"
  "$HOME/.config/chromium/*/DawnWebGPUCache"
  "$HOME/.config/chromium/*/Service Worker/CacheStorage"
  "*.sock"
)

# 追加の作業ディレクトリ: ホームの外にあるものを絶対パスで並べる。タグ include で保存する。空なら保存しない。例:
#   INCLUDE_PATHS=(/Users /srv/work)
# ホームと重なる場所、/、/proc・/sys・/dev・/run、シンボリックリンクは指定できない。
# 指定した場所が見つからないとき（ディスクが外れているなど）は、失敗として通知する。
INCLUDE_PATHS=()
# 追加の作業ディレクトリから除外するもの（restic の --exclude パターン）。例: "node_modules" "/Users/Shared/tmp"
INCLUDE_EXCLUDES=()

# システム: / からの相対パス。root の tar でまとめて 1 つのファイル（system.tar）として保存する。
SYSTEM_PATHS=(
  etc root opt usr/local
  var/lib/j715 var/lib/bluetooth var/lib/NetworkManager var/lib/iwd var/lib/fprint
)

# 起動領域: / からの相対パス。システムとは別の tar（boot.tar）にして、タグ boot で保存する。
# /boot（カーネル、initramfs、GRUB・systemd-boot の設定、DTB）、ESP（/boot/efi または /efi）、
# Windows から取り出したファームウェア（/usr/lib/firmware/updates）。空にすると保存しない。
# 変えたら sudoers/envbackup-backup の 2 本目の envbackup-systar の行も同じ順序で変える。
BOOT_PATHS=(boot efi usr/lib/firmware/updates)

# pacman のキャッシュ（/var/cache/pacman/pkg）も保存する（1/0）。版を合わせて戻すときに使う。
PKGCACHE=1

# 古いスナップショットの整理
KEEP=(--keep-daily 7 --keep-weekly 4 --keep-monthly 6)
# 不要になったデータの削除（prune）は重いので、この曜日だけ行う（1=月 … 7=日）
PRUNE_WEEKDAY=7
