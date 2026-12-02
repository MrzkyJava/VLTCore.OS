# VLTCore.OS — Proyek Pembuatan Distribusi Linux

Repository ini berisi seluruh konfigurasi sistem, skrip otomatisasi *build*, aset *branding*, dan daftar paket untuk pengembangan distribusi Linux kustom **VLTCore.OS** menggunakan metode *remastering* dengan Cubic.

## Informasi Kelompok
* **Topik Proyek:** [isi topik proyek]
* **Nama Distro:** VLTCore.OS 1.0
* **Repositori:** `mrzkyjava/Tersier.OS`
* **Anggota Kelompok:**
1. [Rasya] — [25101122] *(Koordinator Git & Rilis)*
2. [Muhammad Rziky Ramli] — [251011013] *(Login Manager LightDM)*
3. [reza Saskia Aprilia] — [251011016] *(Desktop Environment XFCE)*
4. [Ahmad Muqsit Rahman] — [251011085] *(Skrip first-login.sh)*
5. [Arif Rahman Hakim] — [251011083] *(Skrip Pemasangan Chroot)*
6. [Muhammad Rizky Bachri] — [251011154] *(Boot Splash Plymouth)*
7. [Aprian Adhi Nugraha] — [251011114] *(Aset Visual)*
8. [M.Walil Arham Azhar] — [251011116] *(Daftar Paket)*
9. [Apriyansa Mahru Lestari] — [251011004] *(Dokumentasi)*
10. [Meidy Aprilia Tjan] — [251011025] *(QA / Pengujian)*

---

## Struktur Repository

```text
VLTCore.OS/
├── README.md                 # Dokumentasi utama proyek
└── tahap1/                   # Artefak pembangunan Tahap 1 (Cubic Remastering)
    ├── docs/
    │   └── README.md         # Dokumentasi teknis khusus Tahap 1
    ├── assets/               # Aset visual (wallpaper, logo, tema Plymouth)
    │   ├── wallpaper-distro.jpg
    │   ├── logo-distro.png
    │   ├── distro-splash.plymouth
    │   └── distro-splash.script
    ├── configs/              # Konfigurasi LightDM, XFCE4, dan daftar paket
    │   ├── lightdm-gtk-greeter.conf
    │   ├── xfce4-desktop.xml
    │   └── installed-packages.txt
    └── scripts/              # Skrip pemasangan chroot & skrip login pertama
        ├── apply-to-chroot.sh
        └── first-login.sh
```

---

## Ringkasan Tahap 1 (Cubic Remastering — x86_64)

Pada **Tahap 1**, distribusi dibangun menggunakan metode *remastering* berbasis **Ubuntu 22.04.5 LTS (Jammy Jellyfish)** dengan **Cubic (Custom Ubuntu ISO Creator)**. Lingkungan desktop yang digunakan adalah **XFCE4** dengan **LightDM**, dilengkapi tema *boot splash* **Plymouth**, wallpaper, dan logo kustom.

### Spesifikasi Sistem Tahap 1
* **Base ISO:** Ubuntu 22.04.5 (amd64)
* **Arsitektur:** `x86_64` (AMD64)
* **Desktop Environment:** XFCE4
* **Display Manager:** LightDM (`lightdm-gtk-greeter`)
* **Alat Build:** Cubic
* **Kolaborasi:** Git + GitHub (branch per anggota, merge via Pull Request)

### Komponen Kustomisasi Tahap 1

| No | Komponen | Berkas | Fungsi Utama |
| :--- | :--- | :--- | :--- |
| 1 | Login Manager | `lightdm-gtk-greeter.conf` | Mengatur tampilan layar login (background & tema greeter). |
| 2 | Desktop | `xfce4-desktop.xml` | Menerapkan wallpaper bawaan XFCE lewat `/etc/skel/`. |
| 3 | Skrip Login Pertama | `first-login.sh` | Konfigurasi awal yang berjalan sekali saja. |
| 4 | Skrip Pemasangan | `apply-to-chroot.sh` | Menyalin seluruh berkas ke `custom-root` secara otomatis. |
| 5 | Boot Splash | `distro-splash.plymouth` / `.script` | Tema animasi saat booting. |
| 6 | Wallpaper | `wallpaper-distro.jpg` | Gambar latar desktop dan layar login. |
| 7 | Logo | `logo-distro.png` | Identitas visual distro (boot splash & sistem). |
| 8 | Daftar Paket | `installed-packages.txt` | Ekspor paket terpasang dari chroot Cubic. |
| 9 | Dokumentasi | `docs/README.md` | Panduan struktur, pemasangan, dan kendala umum. |

---

## KONFIGURASI & SKRIP (PEMBAGIAN KONTRIBUSI ANGGOTA)

> **Catatan:** isi blok kode di bawah adalah contoh rancangan. Ganti dengan isi berkas final di repositori sebelum dikumpulkan.

### 1. (Rasya — Koordinator Git & Rilis)
- Cakupan: seluruh direktori `tahap1/`
  + Target eksekusi: repositori lokal / GitHub

```bash
git checkout main
git pull origin main
git checkout -b tahap1/anggota-1-koordinator
# ... review PR anggota lain, selesaikan konflik ...
git checkout main
git merge --no-ff tahap1/anggota-x-nama-bagian
git push origin main
```
**Keterangan:** Mengatur *branch* dan *Pull Request*, memeriksa konflik antarberkas, menyatukan hasil *review*, serta melakukan *push* final ke `main`.

---

### 2. (Muhammad Rizky Ramli — Login Manager LightDM)
- `tahap1/configs/lightdm-gtk-greeter.conf`
  + Target di chroot: `/etc/lightdm/lightdm-gtk-greeter.conf`

```ini
[greeter]
background=/usr/share/backgrounds/distro/wallpaper-distro.jpg
theme-name=Adwaita-dark
font-name=Ubuntu 11
xft-antialias=true
xft-dpi=96
indicators=~host;~spacer;~clock;~spacer;~session;~a11y;~power
clock-format=%H:%M
```
**Keterangan:** Merapikan konfigurasi *greeter* LightDM dan memastikan *path* background serta tema sesuai di dalam *chroot*.

---

### 3. (Reza Saskia Aprilia — Desktop Environment XFCE)
- `tahap1/configs/xfce4-desktop.xml`
  + Target di chroot: `/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml`

```xml
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-desktop" version="1.0">
  <property name="backdrop" type="empty">
    <property name="screen0" type="empty">
      <property name="monitor0" type="empty">
        <property name="workspace0" type="empty">
          <property name="color-style" type="int" value="0"/>
          <property name="image-style" type="int" value="5"/>
          <property name="last-image" type="string" value="/usr/share/backgrounds/distro/wallpaper-distro.jpg"/>
        </property>
      </property>
    </property>
  </property>
</channel>
```
**Keterangan:** Merapikan struktur XML `xfconf` dan memverifikasi konfigurasi *backdrop* bawaan pada `/etc/skel/`.

---

### 4. (Ahmad Muqsit Rahman — Skrip first-login.sh)
- `tahap1/scripts/first-login.sh`
  + Target di chroot: `/usr/local/bin/first-login.sh` (izin `755`)

```bash
#!/bin/bash
MARKER="$HOME/.config/vltcore-first-login.done"
[ -f "$MARKER" ] && exit 0

echo "=============================================="
echo "      Selamat Datang di VLTCore.OS 1.0        "
echo "=============================================="

mkdir -p "$(dirname "$MARKER")"
touch "$MARKER"
```
**Keterangan:** Meninjau, menguji, dan merapikan skrip login pertama, termasuk berkas penanda agar tidak berjalan berulang dan izin eksekusi `755`.

---

### 5. (Arif Rahman Hakim — Skrip Pemasangan Chroot)
- `tahap1/scripts/apply-to-chroot.sh`
  + Target eksekusi: terminal *chroot* Cubic (`root@cubic:~#`)

```bash
#!/bin/bash
set -e
SRC="$(cd "$(dirname "$0")/.." && pwd)"

install -D -m 644 "$SRC/configs/lightdm-gtk-greeter.conf" /etc/lightdm/lightdm-gtk-greeter.conf
install -D -m 644 "$SRC/configs/xfce4-desktop.xml" /etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml
install -D -m 644 "$SRC/assets/wallpaper-distro.jpg" /usr/share/backgrounds/distro/wallpaper-distro.jpg
install -D -m 644 "$SRC/assets/logo-distro.png" /usr/share/pixmaps/logo-distro.png
install -D -m 755 "$SRC/scripts/first-login.sh" /usr/local/bin/first-login.sh

mkdir -p /usr/share/plymouth/themes/distro-splash
cp "$SRC"/assets/distro-splash.* /usr/share/plymouth/themes/distro-splash/
cp "$SRC/assets/logo-distro.png" /usr/share/plymouth/themes/distro-splash/logo.png
```
**Keterangan:** Mengaudit dan menyempurnakan skrip agar penyalinan berkas ke `custom-root` berjalan otomatis dan bebas galat *path*.

---

### 6. (Muhammad Rizky Bachri — Boot Splash Plymouth)
- `tahap1/assets/distro-splash.plymouth` dan `tahap1/assets/distro-splash.script`
  + Target di chroot: `/usr/share/plymouth/themes/distro-splash/`

```ini
[Plymouth Theme]
Name=VLTCore
Description=Tema Boot VLTCore.OS
ModuleName=script

[script]
ImageDir=/usr/share/plymouth/themes/distro-splash
ScriptFile=/usr/share/plymouth/themes/distro-splash/distro-splash.script
```

```c
Window.SetBackgroundTopColor(0.08, 0.09, 0.12);
Window.SetBackgroundBottomColor(0.04, 0.05, 0.07);

logo.image = Image("logo.png");
logo.sprite = Sprite(logo.image);
logo.sprite.SetX(Window.GetWidth() / 2 - logo.image.GetWidth() / 2);
logo.sprite.SetY(Window.GetHeight() / 2 - logo.image.GetHeight() / 2);
```
Pembaruan *initramfs* setelah tema dipasang:

```bash
update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth /usr/share/plymouth/themes/distro-splash/distro-splash.plymouth 100
update-alternatives --set default.plymouth /usr/share/plymouth/themes/distro-splash/distro-splash.plymouth
update-initramfs -u
```
**Keterangan:** Merapikan berkas tema Plymouth serta mendokumentasikan langkah `update-initramfs -u`.

---

### 7. (Aprian Adhi Nugraha — Aset Visual)
- `tahap1/assets/wallpaper-distro.jpg` dan `tahap1/assets/logo-distro.png`
  + Target di chroot: `/usr/share/backgrounds/distro/` dan `/usr/share/pixmaps/`

| Aset | Format | Resolusi |
| :--- | :--- | :--- |
| `wallpaper-distro.jpg` | JPEG | [isi, mis. 1920×1080] |
| `logo-distro.png` | PNG (transparan) | [isi, mis. 256×256] |

**Keterangan:** Menyiapkan serta memverifikasi resolusi dan format aset gambar yang dipakai LightDM, XFCE, dan Plymouth.

---

### 8. (M.Walil Arham Azhar — Daftar Paket)
- `tahap1/configs/installed-packages.txt`
  + Target eksekusi: terminal *chroot* Cubic (`root@cubic:~#`)

```bash
dpkg --get-selections > /root/installed-packages.txt
```
**Keterangan:** Memperbarui dan memvalidasi daftar paket langsung dari lingkungan *chroot* Cubic menggunakan `dpkg`, bukan dari sistem host.

---

### 9. (Apriyansa Mahru Lestari— Dokumentasi)
- `tahap1/docs/README.md`

**Keterangan:** Melengkapi dokumentasi mengenai struktur direktori, langkah pemasangan ke Cubic, dan catatan penanganan kendala umum.

---

### 10. (Meidy Aprilia Tjan — QA / Pengujian Chroot & VM)
- Cakupan: hasil pemasangan `tahap1/` di chroot Cubic dan VM/ISO uji

| No | Pengujian | Hasil |
| :--- | :--- | :--- |
| 1 | Berkas tersalin ke path yang benar di chroot | [ ] |
| 2 | `apply-to-chroot.sh` berjalan tanpa galat | [ ] |
| 3 | Boot splash Plymouth tampil | [ ] |
| 4 | Layar login LightDM sesuai (background & tema) | [ ] |
| 5 | Wallpaper XFCE terterapkan | [ ] |
| 6 | `first-login.sh` hanya berjalan sekali | [ ] |

**Keterangan:** Menguji hasil pemasangan di dalam *chroot* Cubic maupun VM/ISO uji, serta mencatat temuan perbaikan yang diperlukan.

---

## Alur Kerja Git (Tanpa Konflik)

```bash
git checkout main && git pull origin main
git checkout -b tahap1/anggota-x-nama-bagian
git add tahap1/
git commit -m "tahap1: perbarui bagian [nama bagian]"
git push -u origin tahap1/anggota-x-nama-bagian
```
Setelah itu buat *Pull Request* ke `main`, tinjau bersama, dan Koordinator Git (Anggota 1) melakukan *merge*.

## Checklist Sebelum Push Final
- [ ] Subdirektori `configs/`, `scripts/`, `assets/`, dan `docs/` hanya berisi berkas final.
- [ ] `first-login.sh` dan `apply-to-chroot.sh` sudah berizin eksekusi (`chmod +x` / `755`).
- [ ] `installed-packages.txt` adalah ekspor langsung dari chroot Cubic, bukan paket host.

---

## Rencana Target Tahap 2
* [isi sesuai rencana kelompok: use case, arsitektur, sistem init, modifikasi kernel]
