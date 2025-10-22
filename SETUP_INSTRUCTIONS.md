# Hướng dẫn cài đặt Recipe Manager App

## Giới thiệu
Ứng dụng Quản lý Công Thức Nấu Ăn được xây dựng theo kiến trúc Clean Architecture với Flutter và Firebase.

## Cấu trúc dự án

```
lib/
├── core/
│   ├── constants/        # Hằng số
│   ├── di/              # Dependency Injection
│   └── errors/          # Error handling
├── data/
│   ├── datasources/     # Firebase datasources
│   ├── models/          # Data models
│   └── repositories/    # Repository implementations
├── domain/
│   ├── entities/        # Domain entities
│   ├── repositories/    # Repository interfaces
│   └── usecases/        # Business logic
└── presentation/
    ├── bloc/            # BLoC state management
    └── pages/           # UI screens
```

## Yêu cầu hệ thống

- Flutter SDK >= 3.9.0
- Dart SDK >= 3.9.0
- Firebase account
- Android Studio / VS Code

## Các bước cài đặt

### 1. Clone dự án và cài đặt dependencies

```bash
flutter pub get
```

### 2. Cấu hình Firebase

#### Cách 1: Sử dụng FlutterFire CLI (Khuyến nghị)

1. Cài đặt Firebase CLI:
```bash
npm install -g firebase-tools
```

2. Đăng nhập Firebase:
```bash
firebase login
```

3. Cài đặt FlutterFire CLI:
```bash
dart pub global activate flutterfire_cli
```

4. Cấu hình Firebase cho dự án:
```bash
flutterfire configure
```

Lệnh này sẽ:
- Tạo Firebase project (hoặc chọn project có sẵn)
- Tạo file `firebase_options.dart` với cấu hình
- Thêm các file cấu hình cho Android và iOS

#### Cách 2: Cấu hình thủ công

1. Tạo Firebase project tại [Firebase Console](https://console.firebase.google.com/)

2. **Cho Android:**
   - Download `google-services.json`
   - Đặt vào thư mục `android/app/`
   - Cập nhật `android/build.gradle.kts` và `android/app/build.gradle.kts`

3. **Cho iOS:**
   - Download `GoogleService-Info.plist`
   - Thêm vào `ios/Runner/` qua Xcode

4. Cập nhật file `lib/firebase_options.dart` với thông tin từ Firebase Console

### 3. Kích hoạt Firebase Authentication

1. Vào Firebase Console
2. Chọn **Authentication** → **Sign-in method**
3. Enable **Email/Password**

### 4. Tạo Firestore Database

1. Vào Firebase Console
2. Chọn **Firestore Database** → **Create database**
3. Chọn **Start in test mode** (hoặc production mode nếu muốn)
4. Chọn location phù hợp

### 5. Cấu hình Firestore Rules (Tùy chọn)

Thêm rules bảo mật cho Firestore:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /recipes/{recipeId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null;
    }
  }
}
```

### 6. Chạy ứng dụng

```bash
# Chạy trên Android
flutter run

# Hoặc chạy trên iOS
flutter run -d ios

# Hoặc chạy trên Web
flutter run -d chrome
```

## Chức năng

### 1. Authentication
- ✅ Đăng ký tài khoản mới
- ✅ Đăng nhập với email/password
- ✅ Đăng xuất
- ✅ Kiểm tra trạng thái đăng nhập

### 2. Quản lý Món ăn (CRUD)
- ✅ Xem danh sách món ăn
- ✅ Thêm món ăn mới
- ✅ Sửa thông tin món ăn
- ✅ Xóa món ăn
- ✅ Xem chi tiết món ăn

### 3. Tìm kiếm & Lọc
- ✅ Tìm kiếm theo tên món ăn
- ✅ Lọc theo danh mục (Món chính, Tráng miệng, Ăn sáng, Thức uống)
- ✅ Sắp xếp theo thời gian nấu (ngắn nhất trước)

### 4. Hiển thị
- ✅ Hiển thị ảnh món ăn (với cache)
- ✅ Hiển thị video hướng dẫn (YouTube)
- ✅ Hiển thị nguyên liệu
- ✅ Hiển thị các bước thực hiện

## Cấu trúc dữ liệu Firestore

Collection: `recipes`

```json
{
  "id": "string",
  "name": "string",
  "category": "string",
  "time": "number",
  "imageUrl": "string",
  "videoUrl": "string",
  "ingredients": "string",
  "steps": "string"
}
```

**Categories:**
- Món chính
- Tráng miệng
- Ăn sáng
- Thức uống

## Thư viện sử dụng

- **firebase_core** & **firebase_auth** & **cloud_firestore**: Firebase integration
- **flutter_bloc**: State management
- **get_it**: Dependency injection
- **dartz**: Functional programming (Either type)
- **equatable**: Value equality
- **cached_network_image**: Image caching
- **youtube_player_flutter**: YouTube video player

## Kiến trúc Clean Architecture

### Domain Layer
- **Entities**: Recipe
- **Use Cases**: GetRecipes, AddRecipe, UpdateRecipe, DeleteRecipe, SignIn, SignUp, etc.
- **Repositories**: Abstract interfaces

### Data Layer
- **Models**: RecipeModel extends Recipe
- **Data Sources**: Firebase Remote Data Sources
- **Repositories**: Implementations of domain repositories

### Presentation Layer
- **BLoC**: AuthBloc, RecipeBloc
- **Pages**: LoginPage, RecipeListPage, RecipeFormPage, RecipeDetailPage

## Troubleshooting

### Lỗi Firebase initialization
```
Đảm bảo đã chạy: flutterfire configure
Hoặc đã thêm google-services.json và GoogleService-Info.plist
```

### Lỗi dependencies
```bash
flutter clean
flutter pub get
```

### Lỗi build Android
```bash
cd android
./gradlew clean
cd ..
flutter build apk
```

## Ghi chú

- Ứng dụng sử dụng Firebase Authentication nên cần kết nối internet
- Hình ảnh và video sử dụng URL (cần URL hợp lệ)
- Video hỗ trợ YouTube URLs
- Để test, cần tạo tài khoản Firebase trước

## Liên hệ

Nếu có vấn đề hoặc câu hỏi, vui lòng tạo issue trên GitHub hoặc liên hệ qua email.

