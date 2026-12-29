# ResForce (iOS 16.3, roothide Dopamine)

Tweak Theos rootless cho iPhone XS Max. Ép Metal drawable size của app xuống tối đa từ 480p đến 2K, có bật/tắt và chọn độ phân giải trong Settings.

## Cài đặt

1. Build bằng Theos trên máy tính hoặc Theos trên iOS:
   ```sh
   make package THEOS_PACKAGE_SCHEME=rootless
   ```
2. Cài file `.deb` bằng Sileo/Zebra.
3. Mở Settings, kéo xuống tìm **ResForce**, bật **Bật ResForce**, chọn độ phân giải.

## Ghi chú

- Chỉ hook `CAMetalLayer.drawableSize` nên UI hệ thống không bị phóng to/thu nhỏ.
- Chỉ giảm độ phân giải, không upscale.
- Nếu app dùng OpenGL ES thay vì Metal, tweak này có thể không tác dụng.
- iPhone XS Max màn hình gốc 1242×2688; chọn 1080p/720p/480p sẽ giảm tải GPU rõ nhất.
