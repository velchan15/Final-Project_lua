# 🌌 Orbital Dodge - Lua Final Project

Selamat datang di **Orbital Dodge**, sebuah game arkade minimalis yang dibangun menggunakan **Lua** dan **LÖVE (Love2D) framework**. Proyek ini merupakan tugas akhir (*Final Project*) saya untuk menyelesaikan modul pembelajaran Lua di **Codédex**.

## 🚀 Overview
Game ini menguji ketangkasan pemain dalam mengendalikan sebuah objek orbital. Sebagai mahasiswi **Sistem Telekomunikasi**, saya mengintegrasikan konsep matematika trigonometri (Sinus dan Cosinus) untuk mensimulasikan gerakan orbit yang halus dan presisi.

## 🛠️ Tech Stack & Concepts
- **Language:** Lua
- **Framework:** LÖVE 11.5
- **Key Concepts:**
  - **Trigonometric Motion:** Menggunakan `math.sin` dan `math.cos` untuk menghitung posisi orbital pemain.
  - **Object-Oriented Logic:** Manajemen state untuk pemain dan rintangan menggunakan *Lua Tables*.
  - **Collision Detection:** Implementasi deteksi tabrakan berbasis jarak (Euclidean distance) antar objek lingkaran.
  - **Game Loop:** Pemanfaatan `love.update` dan `love.draw` untuk sinkronisasi logika dan visual secara real-time.

## 🎮 How to Play
1. Pastikan kamu sudah menginstal [LÖVE](https://love2d.org/).
2. Clone repositori ini: `git clone https://github.com/evelynanastasia/orbital-dodge-lua.git`
3. Tarik folder proyek ke aplikasi LÖVE atau jalankan via terminal.
4. **Controls:**
   - `Panah Kiri`: Putar berlawanan arah jarum jam.
   - `Panah Kanan`: Putar searah jarum jam.
5. **Goal:** Hindari objek merah yang bergerak menuju pusat dan kumpulkan skor setinggi mungkin!

---
*Submitted as the Final Project for the Lua Course on Codédex.*
