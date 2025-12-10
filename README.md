# News Reader App - UAS Mobile Programming

Aplikasi pembaca berita berbasis Flutter yang terintegrasi dengan Mock REST API untuk menampilkan berita terkini dari berbagai kategori.

## 📱 Fitur Aplikasi

### Fitur Utama
1. **Berita Terkini** - Menampilkan berita terbaru dari berbagai sumber
2. **Kategori Berita** - Filter berita berdasarkan kategori:
    - General
    - Business
    - Entertainment
    - Health
    - Science
    - Sports
    - Technology

3. **Pencarian Berita** - Cari berita berdasarkan kata kunci
4. **Multi-Negara** - Pilih berita dari berbagai negara (US, Indonesia, UK, dll)
5. **Detail Artikel** - Tampilan lengkap artikel dengan gambar dan konten
6. **Buka di Browser** - Link langsung ke artikel asli

### Fitur Teknis
- ✅ HTTP Request (GET) menggunakan package `http`
- ✅ JSON Serialization ke Dart Model Class
- ✅ Asynchronous UI dengan Loading, Success, Error State
- ✅ State Management menggunakan Provider
- ✅ Search & Filter functionality
- ✅ Pull to Refresh
- ✅ Error Handling
- ✅ Loading Shimmer Effect
- ✅ Cached Network Images

## 🔌 API yang Digunakan

### Mock REST API (My JSON Server)

**Base URL:**
```
https://my-json-server.typicode.com/nelynur/news-api-mock
```

**Endpoint yang Digunakan:**

1. **Get All Articles**
   ```
   GET https://my-json-server.typicode.com/nelynur/news-api-mock/articles
   ```

2. **Filter by Category**
   ```
   GET https://my-json-server.typicode.com/nelynur/news-api-mock/articles?category=technology
   ```

3. **Get Single Article**
   ```
   GET https://my-json-server.typicode.com/nelynur/news-api-mock/articles/1
   ```

4. **Get Categories**
   ```
   GET https://my-json-server.typicode.com/nelynur/news-api-mock/categories
   ```

### Keuntungan Mock API:
- ✅ **No API Key** - Tidak perlu registrasi atau API key
- ✅ **Free Forever** - Gratis tanpa batasan
- ✅ **No Rate Limit** - Tidak ada batasan request
- ✅ **Easy to Use** - Langsung bisa dipakai
- ✅ **Customizable** - Data bisa diubah sesuai kebutuhan

## 🏗️ Arsitektur Aplikasi

```
lib/
├── main.dart                 # Entry point aplikasi
├── models/
│   └── news_article.dart     # Model data untuk Article & Response
├── services/
│   └── news_service.dart     # Service layer untuk HTTP requests
├── providers/
│   └── news_provider.dart    # State management dengan Provider
├── screens/
│   ├── home_screen.dart      # Halaman utama
│   ├── search_screen.dart    # Halaman pencarian
│   └── detail_screen.dart    # Detail artikel
└── widgets/
    ├── news_card.dart        # Widget kartu berita
    ├── category_chip.dart    # Widget chip kategori
    └── loading_shimmer.dart  # Widget loading effect
```

### Layer Architecture

1. **Model Layer** (`models/`)
    - Definisi struktur data
    - JSON serialization/deserialization
    - NewsArticle, Source, NewsResponse

2. **Service Layer** (`services/`)
    - HTTP requests ke API
    - Error handling
    - Singleton pattern

3. **Provider Layer** (`providers/`)
    - State management
    - Business logic
    - Loading, Success, Error states

4. **UI Layer** (`screens/` & `widgets/`)
    - Presentasi data
    - User interaction
    - Visual feedback

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0                      # HTTP client
  provider: ^6.1.1                  # State management
  cached_network_image: ^3.3.0     # Image caching
  shimmer: ^3.0.0                  # Loading effect
  intl: ^0.18.1                    # Date formatting
  url_launcher: ^6.2.1             # Open URLs
```

## 🚀 Cara Instalasi

### 1. Clone Repository
```bash
git clone https://github.com/YOUR_USERNAME/news_reader_app.git
cd news_reader_app
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Verifikasi API (Optional)
Buka di browser untuk test API:
```
https://my-json-server.typicode.com/nelynur/news-api-mock/articles
```

Jika muncul data JSON, API sudah siap digunakan! ✅

### 4. Run Aplikasi
```bash
flutter run
```

## 📸 Screenshots

### Home Screen
- Loading State: Shimmer loading saat data diambil dari server
- Success State: List berita dengan gambar, judul, dan deskripsi
- Category Filter: Horizontal scroll dengan 7 kategori

### Search Screen
- Search Bar: TextField untuk input keyword
- Search Results: Filtered articles berdasarkan query
- Empty State: Message saat tidak ada hasil

### Detail Screen
- Full Image: Hero animation dengan image fullscreen
- Article Content: Title, author, date, description, dan content
- Read More Button: Buka artikel asli di browser

### Error & Loading States
- Error State: Icon error dengan message dan retry button
- Empty State: Informative message saat data kosong
- Loading State: Shimmer effect dengan card skeleton

## 🧪 Pengujian

### Test Case 1: Loading Data
- ✅ Shimmer loading muncul saat request
- ✅ Data berhasil dimuat dan ditampilkan
- ✅ Tidak terjadi crash

### Test Case 2: Error Handling
- ✅ Error message muncul saat koneksi gagal
- ✅ Tombol retry berfungsi
- ✅ Aplikasi tidak crash

### Test Case 3: Search Feature
- ✅ Pencarian berdasarkan keyword berfungsi
- ✅ Empty state muncul jika tidak ada hasil
- ✅ Loading state ditampilkan saat search

### Test Case 4: Category Filter
- ✅ Filter kategori berfungsi dengan baik
- ✅ Visual feedback (selected state) bekerja
- ✅ Data berubah sesuai kategori

### Test Case 5: Navigation
- ✅ Navigation ke detail screen berfungsi
- ✅ Detail menampilkan data lengkap
- ✅ Link ke artikel asli dapat dibuka

## 🎨 UI/UX Design

### Design Principles
- **Clean & Modern** - Desain minimalis yang mudah dipahami
- **Responsive** - Layout menyesuaikan ukuran layar
- **Visual Feedback** - Loading, error, dan success states yang jelas
- **Smooth Animations** - Transisi yang halus antar screens

### Color Scheme
- Primary: Blue (#2196F3)
- Background: White
- Card: White dengan elevation
- Text: Dark grey untuk readability

## 📝 Catatan Pengembangan

### Pemisahan Concern
- **Service Layer**: Bertanggung jawab untuk komunikasi dengan API
- **Provider Layer**: Mengelola state dan business logic
- **UI Layer**: Hanya fokus pada presentasi

### State Management
Menggunakan Provider dengan 5 state:
1. `initial` - State awal sebelum ada data
2. `loading` - Data sedang diambil
3. `success` - Data berhasil dimuat
4. `error` - Terjadi error
5. `empty` - Data kosong

### Best Practices
- ✅ Singleton pattern untuk Service
- ✅ Error handling di setiap HTTP request
- ✅ Loading indicator untuk UX yang baik
- ✅ Cached images untuk performa
- ✅ Pull to refresh untuk update data
- ✅ Responsive design

## 🔧 Configuration

Jika ingin menggunakan API sendiri, edit file `lib/services/news_service.dart`:

```dart
static const String _baseUrl = 'YOUR_API_URL_HERE';
```

## 🚀 Deployment

### Build APK (Android)
```bash
flutter build apk --release
```

### Build iOS
```bash
flutter build ios --release
```

## 📄 Lisensi

Project ini dibuat untuk keperluan UAS Mobile Programming.

## 👨‍💻 Developer

**Nama**: [Nama Anda]
**NIM**: [NIM Anda]
**Mata Kuliah**: Mobile Programming
**Ujian**: UAS - Take Home Exam

## 🙏 Acknowledgments

- Flutter Team untuk framework yang powerful
- My JSON Server untuk free API hosting
- Picsum Photos untuk placeholder images

---

## 📞 Contact & Support

Jika ada pertanyaan atau issue:
1. Cek dokumentasi lengkap di repository
2. Test API endpoint di browser
3. Lihat console output untuk error details

---

**Built with ❤️ using Flutter**