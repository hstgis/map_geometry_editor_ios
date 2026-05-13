# map_geometry_editor_ios

Pre-built Rust native XCFramework cho Flutter plugin [`map_geometry_editor`].
Phân phối qua **Swift Package Manager** dưới dạng binary target.

---

## Yêu cầu

| Thuộc tính | Giá trị |
|---|---|
| iOS deployment target | 13.0+ |
| Xcode | 14+ |

## Slices được hỗ trợ

| Slice | Dùng cho |
|---|---|
| `ios-arm64` | Device thật (iPhone / iPad) |
| `ios-arm64-simulator` | Simulator trên Apple Silicon Mac |

---

## Tích hợp vào Flutter plugin

### Cách 1 — CocoaPods (podspec)

Thêm `prepare_command` vào `ios/map_geometry_editor.podspec`:

```ruby
s.prepare_command = <<-CMD
  set -e
  FRAMEWORK="${PODS_TARGET_SRCROOT}/Frameworks/libmge.xcframework"
  VERSION="1.0.0"
  URL="https://github.com/hstgis/map_geometry_editor_ios/releases/download/${VERSION}/libmge-ios-${VERSION}.xcframework.zip"

  if [ ! -d "$FRAMEWORK" ]; then
    mkdir -p "${PODS_TARGET_SRCROOT}/Frameworks"
    curl -fsSL "$URL" -o /tmp/libmge.zip
    unzip -o /tmp/libmge.zip -d "${PODS_TARGET_SRCROOT}/Frameworks/"
    rm /tmp/libmge.zip
  fi
CMD

s.vendored_frameworks = 'Frameworks/libmge.xcframework'
```

> Framework tải về khi `pod install`. Không cần commit `.xcframework` vào plugin repo.

### Cách 2 — Swift Package Manager

Trong `Package.swift` của app:

```swift
dependencies: [
    .package(
        url: "https://github.com/hstgis/map_geometry_editor_ios",
        from: "1.0.0"
    ),
],
targets: [
    .target(
        dependencies: [
            .product(name: "MapGeometryEditorNative", package: "map_geometry_editor_ios")
        ]
    ),
]
```

---

## Release mới

1. Build XCFramework từ Rust source (trong repo `map_geometry_editor`):
   ```bash
   cd rust && make build-ios
   ```

2. Tạo zip từ xcframework mới:
   ```bash
   cd ios/Frameworks
   zip -r libmge-ios-X.Y.Z.xcframework.zip libmge.xcframework/ -x "*.DS_Store"
   ```

3. Tính checksum:
   ```bash
   swift package compute-checksum libmge-ios-X.Y.Z.xcframework.zip
   ```

4. Copy zip vào repo này, cập nhật `Package.swift` — url + checksum mới

5. Commit + tag + push:
   ```bash
   git add Package.swift
   git commit -m "release: X.Y.Z"
   git tag X.Y.Z
   git push && git push --tags
   ```

6. Upload zip lên GitHub Release:
   ```bash
   gh release create X.Y.Z \
     libmge-ios-X.Y.Z.xcframework.zip \
     --title "X.Y.Z"
   ```

> File `.zip` KHÔNG commit vào git — chỉ upload lên GitHub Release.

---

## Cấu trúc repo

```
map_geometry_editor_ios/
├── Package.swift     ← binaryTarget trỏ vào GitHub Release
├── .gitignore
└── README.md
```
