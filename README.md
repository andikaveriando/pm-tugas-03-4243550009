# Tugas Rutin 3 - Kalkulator IP Semester (Console)

## Identitas
- **Nama** : Andika Veriando Saragih
- **NIM** : 4243550009
- **Kelas** : Ilmu Komputer / Pemrograman Mobile

---

## Tangkapan Layar Sesi Program
*(Lampirkan tangkapan layar terminal Anda saat berhasil menjalankan program, termasuk saat menguji input salah/exception)*

---

## Penjelasan Higher-Order Function & Error Handling

Pada program ini, penerapan **Higher-Order Function** dan **Error Handling** mencakup:

1. **Error Handling (`throw` & `try-catch`)**:
   - Fungsi `validasiSks()` dan `validasiNilai()` melempar (*throw*) `FormatException` jika masukan pengguna di luar rentang SKS (1–6) atau bukan nilai huruf yang valid (A–E).
   - Di dalam fungsi `main()`, blok `try-catch` menangkap exception tersebut sehingga program tidak *crash*, melainkan menampilkan pesan peringatan dan mengabaikan data yang salah.

2. **Higher-Order Function**:
   - **`fold()`** digunakan untuk mengakumulasi total SKS dan total bobot nilai dalam perhitungan IP[cite: 18].
   - **`sort()`** menggunakan fungsi pembanding (*closure*) untuk mengurutkan daftar KHS secara otomatis dari nilai prestasi tertinggi[cite: 18].
   - **`where()`** dan **`map()`** dipakai untuk menyaring mata kuliah yang memiliki bobot di bawah 2.0 (huruf D atau E) ke dalam daftar "Perlu diperbaiki"[cite: 18].

---

## Pernyataan Penggunaan AI
*(Tuliskan jika Anda menggunakan bantuan AI untuk merancang struktur kodenya)*