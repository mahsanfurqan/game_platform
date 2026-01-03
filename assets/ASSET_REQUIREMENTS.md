# Asset Requirements untuk Platformer Adventure Game

## 📁 Struktur Folder
```
assets/
├── images/
│   ├── player/          # Sprite sheets karakter pemain
│   ├── enemies/         # Sprite sheets musuh
│   ├── tiles/           # Tileset untuk platform dan ground
│   ├── backgrounds/     # Background layers untuk parallax
│   └── collectibles/    # Item yang bisa dikumpulkan (koin, gems, dll)
└── audio/               # Sound effects dan musik
```

---

## 🎮 PLAYER SPRITES (assets/images/player/)

### **player_idle.png**
- **Ukuran**: 64x64 pixels per frame
- **Format**: PNG dengan transparency
- **Sprite Sheet**: 4-6 frames horizontal
- **Total ukuran**: 256x64 atau 384x64 pixels
- **Deskripsi**: Animasi karakter diam/berdiri

### **player_run.png**
- **Ukuran**: 64x64 pixels per frame
- **Format**: PNG dengan transparency
- **Sprite Sheet**: 6-8 frames horizontal
- **Total ukuran**: 384x64 atau 512x64 pixels
- **Deskripsi**: Animasi karakter berlari

### **player_jump.png**
- **Ukuran**: 64x64 pixels per frame
- **Format**: PNG dengan transparency
- **Sprite Sheet**: 4 frames horizontal
- **Total ukuran**: 256x64 pixels
- **Deskripsi**: Animasi karakter melompat

---

## 👾 ENEMY SPRITES (assets/images/enemies/)

### **enemy_walk.png**
- **Ukuran**: 48x48 pixels per frame
- **Format**: PNG dengan transparency
- **Sprite Sheet**: 4-6 frames horizontal
- **Total ukuran**: 192x48 atau 288x48 pixels
- **Deskripsi**: Animasi musuh berjalan

### **enemy_idle.png** (opsional)
- **Ukuran**: 48x48 pixels per frame
- **Format**: PNG dengan transparency
- **Sprite Sheet**: 2-4 frames horizontal
- **Deskripsi**: Animasi musuh diam

---

## 🧱 TILES (assets/images/tiles/)

### **tileset.png**
- **Ukuran**: 16x16 atau 32x32 pixels per tile
- **Format**: PNG dengan transparency
- **Grid**: 8x8 tiles (128x128 atau 256x256 total)
- **Deskripsi**: Berbagai jenis tiles untuk platform, ground, dinding, dll
- **Contoh tiles yang dibutuhkan**:
  - Ground/grass tiles (top, middle, bottom)
  - Platform tiles
  - Spikes/hazards
  - Decorative tiles (rocks, plants, dll)

---

## 🌄 BACKGROUNDS (assets/images/backgrounds/)

### **bg_layer_1.png** (Background jauh)
- **Ukuran**: 800x600 pixels atau lebih besar
- **Format**: PNG atau JPG
- **Deskripsi**: Layer paling belakang (gunung, langit, awan)

### **bg_layer_2.png** (Middle ground)
- **Ukuran**: 800x600 pixels atau lebih besar
- **Format**: PNG dengan transparency
- **Deskripsi**: Layer tengah (pohon jauh, bangunan, dll)

### **bg_layer_3.png** (Foreground - opsional)
- **Ukuran**: 800x600 pixels atau lebih besar
- **Format**: PNG dengan transparency
- **Deskripsi**: Layer depan untuk efek parallax tambahan

---

## 💎 COLLECTIBLES (assets/images/collectibles/)

### **coin.png**
- **Ukuran**: 16x16 atau 32x32 pixels per frame
- **Format**: PNG dengan transparency
- **Sprite Sheet**: 4-8 frames horizontal (untuk animasi berputar)
- **Deskripsi**: Koin yang bisa dikumpulkan

### **gem.png** atau **star.png** (opsional)
- **Ukuran**: 16x16 atau 32x32 pixels
- **Format**: PNG dengan transparency
- **Deskripsi**: Item bonus/power-up

---

## 🔊 AUDIO (assets/audio/)

### Sound Effects (format .mp3 atau .wav)
- **jump.mp3** - Suara saat karakter melompat
- **coin.mp3** - Suara saat mengambil koin
- **hurt.mp3** - Suara saat terkena damage
- **enemy_hit.mp3** - Suara saat musuh dikalahkan
- **game_over.mp3** - Suara game over

### Background Music (opsional)
- **bgm_level1.mp3** - Musik background (loop)

---

## 🎨 REKOMENDASI SUMBER ASSET GRATIS

### Sprite Sheets & Graphics:
1. **OpenGameArt.org** - https://opengameart.org/
2. **Itch.io** - https://itch.io/game-assets/free
3. **Kenney.nl** - https://kenney.nl/assets (sangat direkomendasikan!)
4. **CraftPix** - https://craftpix.net/freebies/
5. **GameArt2D** - https://www.gameart2d.com/freebies.html

### Sound Effects:
1. **Freesound.org** - https://freesound.org/
2. **OpenGameArt.org** - https://opengameart.org/
3. **Mixkit** - https://mixkit.co/free-sound-effects/game/

---

## 📝 CATATAN PENTING

1. **Semua sprite harus memiliki background transparan** (PNG format)
2. **Ukuran bisa disesuaikan**, yang penting konsisten untuk semua frame
3. **Sprite sheet** harus memiliki spacing yang sama antar frame
4. **Naming convention** sangat penting - ikuti nama file yang sudah ditentukan
5. Jika tidak ada asset, game akan menggunakan **placeholder shapes** yang bisa diganti nanti

---

## 🚀 ALTERNATIF: Tanpa Asset Images

Jika Anda belum punya asset, saya bisa membuat game dengan:
- **Geometric shapes** (kotak, lingkaran untuk karakter)
- **Gradient colors** untuk visual yang menarik
- **Particle effects** untuk efek spesial
- Game tetap **fully playable** dan bisa diganti asset-nya nanti!

---

**Status**: Siap untuk menerima asset. Letakkan file sesuai folder yang ditentukan!
