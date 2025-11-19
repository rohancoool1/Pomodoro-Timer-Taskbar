# Minimalist Taskbar Timer

Aplikasi Timer "Zen Mode" yang sangat ringan, bersih, dan tertanam langsung (Native) di dalam Taskbar Windows 10 & 11.

![Idle](idle.png)
![Input](input.png)
![Starting](starting.png)

## 💻 System Requirements (Prasyarat Sistem)

Sebelum menginstall, pastikan komputer Anda memenuhi syarat berikut:

- **Operating System:** Windows 10 atau Windows 11.
- **Architecture:** x64 (64-bit) sangat disarankan.
- **Framework:** [.NET Framework 4.7.2 Runtime](https://dotnet.microsoft.com/en-us/download/dotnet-framework/net472) (Biasanya sudah bawaan Windows 10/11).
- **Permission:** Akses **Administrator** (Diperlukan untuk mendaftarkan DLL ke Taskbar Windows).

## 🛠️ Build Requirements (Untuk Developer)

Jika Anda ingin memodifikasi source code dan melakukan build ulang, Anda memerlukan:

- **IDE:** Visual Studio 2022 (Community/Pro/Enterprise).
- **Workload:** .NET Desktop Development.
- **Target Framework:** .NET Framework 4.7.2.
- **Dependencies (NuGet):**
  - `CSDeskBand` (versi 2.x)
  - `CSDeskBand.Win`

## ✨ Fitur Utama

- **Native Deskband:** Bukan aplikasi window biasa, melainkan menyatu dengan shell Windows.
- **Zen Mode / Invisible:** Saat diam (idle), tidak ada ikon atau tombol yang terlihat. Hanya ruang kosong yang bersih.
- **Minimalis:** Cukup klik area kosong, ketik angka menit, lalu Enter.
- **Custom Sound:** Menggunakan file `.wav` yang bisa Anda ganti sesuka hati.
- **Portable:** Tidak perlu install wizard yang ribet, cukup script satu klik.

## 📦 Cara Install (Untuk Pengguna)

1.  **Download** file release terbaru.
2.  **Ekstrak** folder ke lokasi yang aman (Disarankan: `Documents` atau `C:\Program Files`).
    - _Penting: Jangan jalankan dari Flashdisk atau folder Temporary._
3.  Pastikan file `alarm.wav` ada di dalam folder yang sama dengan file `.dll`.
4.  Klik kanan pada file **`Setup.bat`**, lalu pilih **Run as administrator**.
5.  Jika muncul pesan sukses, **Klik Kanan pada Taskbar** (bagian kosong).
6.  Pilih menu **Toolbars** -> Klik **Timer Dekstop Saya**.
7.  Selesai! Timer siap digunakan.

## 🎮 Cara Menggunakan

1.  **Mulai Timer:**
    - Klik area kosong (atau area hitam kecil) di Taskbar tempat timer berada.
    - Ketik angka (contoh: `25` untuk 25 menit).
    - Tekan **ENTER** di keyboard.
2.  **Berhenti/Reset:**
    - Saat timer berjalan, klik angka hitung mundur tersebut.
    - Timer akan berhenti dan kembali ke mode input.

## ⚙️ Mengganti Suara

Anda bisa mengganti suara alarm dengan suara apapun yang Anda suka:

1.  Siapkan file suara dengan format **`.wav`**.
2.  Ubah nama file tersebut menjadi **`alarm.wav`**.
3.  Timpa/Replace file `alarm.wav` yang ada di folder aplikasi.

## 🗑️ Cara Uninstall (Hapus)

1.  Matikan Timer dari Taskbar (Klik Kanan Taskbar -> Toolbars -> Uncheck "Timer Dekstop Saya").
2.  Klik kanan pada file **`Setup.bat`**, pilih **Run as administrator**.
3.  Script akan otomatis mendeteksi instalasi lama dan menghapusnya dari sistem (Unregister).
4.  Sekarang Anda aman untuk menghapus folder aplikasi.

## 🛠️ Tech Stack

- **Language:** C# (.NET Framework 4.7.2)
- **Library:** [CSDeskBand](https://github.com/dsafa/CSDeskBand)
- **Type:** Windows Forms UserControl (WinForms)

---

**Catatan:** Jika Taskbar terkunci atau "File in use" saat uninstall, script mungkin akan me-restart Windows Explorer sesaat. Ini normal.
