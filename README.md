# Tugas Rutin 3 - Kalkulator IP Semester (Console)

## Identitas
- **Nama**: Andika Veriando Saragih
- **NIM**: 4243550009
- **Kelas**: Ilmu Komputer / Pemrograman Mobile

---

## Tangkapan Layar Sesi Program

Berikut adalah tangkapan layar hasil eksekusi program di terminal VS Code:

![Hasil Program Kalkulator IP](hasil-program.png)

---

## Penjelasan Higher-Order Function & Error Handling

Pada program Kalkulator IP Semester ini, saya menggunakan beberapa higher-order function untuk mengolah data mata kuliah. Fungsi `fold()` digunakan untuk menghitung total SKS dan total mutu nilai yang kemudian digunakan dalam perhitungan Indeks Prestasi (IP). Fungsi `where()` digunakan untuk mencari mata kuliah yang memiliki bobot nilai kurang dari 2 sehingga dapat diketahui mata kuliah yang perlu diperbaiki. Selain itu, fungsi `sort()` digunakan untuk mengurutkan mata kuliah berdasarkan bobot nilai tertinggi.

Untuk menangani kesalahan input, saya menggunakan error handling berupa `try-catch`. Fungsi `validasiSks()` dan `validasiNilai()` akan melempar `FormatException` apabila pengguna memasukkan data yang tidak sesuai. Kesalahan tersebut kemudian ditangkap oleh blok `catch` di dalam fungsi `main()`. Dengan demikian, program tetap berjalan meskipun pengguna memasukkan data yang salah, dan data yang tidak valid tidak akan disimpan ke dalam daftar mata kuliah.

---

## Pernyataan Penggunaan AI

Saya menggunakan AI sebagai alat bantu dalam memahami materi Dart, menyusun kode program, serta membantu proses pemeriksaan dan pengujian program. Kode yang digunakan dipelajari dan disesuaikan dengan ketentuan tugas yang diberikan.