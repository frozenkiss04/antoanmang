# Laptop E-commerce Frontend

Ứng dụng web bán laptop với đầy đủ tính năng quản lý và mua hàng trực tuyến.

## 📋 Yêu cầu hệ thống

- Node.js (phiên bản 14.x trở lên)
- npm hoặc yarn
- Backend API đang chạy (mặc định tại `http://localhost:8080`)

## 🚀 Hướng dẫn cài đặt và chạy

### 1. Cài đặt dependencies

```bash
npm install
```

Hoặc nếu sử dụng yarn:

```bash
yarn install
```

### 2. Cấu hình môi trường

Tạo file `.env` trong thư mục gốc của dự án và cấu hình các biến môi trường cần thiết:

```env
REACT_APP_API_URL=http://localhost:8080/api
```

### 3. Chạy ứng dụng ở chế độ development

```bash
npm start
```

Hoặc:

```bash
yarn start
```

Ứng dụng sẽ tự động mở tại [http://localhost:3000](http://localhost:3000)

### 4. Build cho production

```bash
npm run build
```

Hoặc:

```bash
yarn build
```

Các file build sẽ được tạo trong thư mục `build/`

## 🧪 Chạy tests

```bash
npm test
```

## 📁 Cấu trúc thư mục

```
src/
├── assets/          # Hình ảnh, fonts và tài nguyên tĩnh
├── components/      # Các component tái sử dụng
│   ├── card/        # Card components
│   ├── header/      # Header components
│   ├── footer/      # Footer components
│   ├── sidebar/     # Sidebar components
│   └── ModalComponents/  # Modal components
├── config/          # Cấu hình routing và routes
├── layouts/         # Layout components (Admin, Client)
├── page/            # Các trang chính
│   ├── account/     # Đăng nhập, đăng ký, đổi mật khẩu
│   ├── admin/       # Trang quản trị
│   └── client/      # Trang người dùng
├── Redux/           # Redux store và state management
├── Service/         # API service layer
├── scss/            # Styles và variables
└── Utils/           # Utilities và helpers
```

## ✨ Tính năng chính

### Dành cho khách hàng:
- 🛍️ Xem danh sách sản phẩm laptop
- 🔍 Tìm kiếm và lọc sản phẩm
- 🛒 Thêm vào giỏ hàng
- 💳 Thanh toán đơn hàng
- 📦 Theo dõi lịch sử mua hàng
- ⭐ Đánh giá và nhận xét sản phẩm
- 💬 Chat hỗ trợ với chatbot Dialogflow

### Dành cho quản trị viên:
- 📊 Dashboard thống kê
- 👥 Quản lý người dùng
- 📦 Quản lý sản phẩm
- 🏷️ Quản lý thương hiệu
- 📁 Quản lý danh mục
- 💰 Quản lý đơn hàng
- 🎟️ Quản lý voucher/discount
- 💬 Quản lý tin nhắn chat
- 💵 Quản lý yêu cầu rút tiền

## 🔧 Scripts có sẵn

- `npm start` - Chạy app ở chế độ development
- `npm run build` - Build app cho production
- `npm test` - Chạy test suite
- `npm run eject` - Eject từ Create React App (không thể hoàn tác)

## 📦 Công nghệ sử dụng

- **React** - Library UI chính
- **Redux** - State management
- **React Router** - Routing
- **Axios** - HTTP client
- **Ant Design** - UI component library
- **Material-UI** - UI components
- **Chart.js** - Biểu đồ thống kê
- **React Quill** - Rich text editor
- **STOMP.js** - WebSocket cho real-time chat
- **React Toastify** - Thông báo
- **jsPDF** - Xuất PDF

## 🌐 API Endpoints

Ứng dụng kết nối với backend API. Đảm bảo backend đang chạy trước khi khởi động frontend.

Các service chính:
- UserService - Quản lý người dùng
- ProductService - Quản lý sản phẩm
- CartItemService - Quản lý giỏ hàng
- OrderItemService - Quản lý đơn hàng
- PaymentService - Xử lý thanh toán
- ChatService - Tin nhắn chat
- RatingService - Đánh giá sản phẩm
- VoucherService - Quản lý voucher

## 🔐 Xác thực

Ứng dụng sử dụng JWT token để xác thực. Token được lưu trong localStorage sau khi đăng nhập thành công.

## 🐛 Xử lý lỗi

Nếu gặp lỗi khi cài đặt hoặc chạy:

1. Xóa thư mục `node_modules` và file `package-lock.json`
2. Chạy lại `npm install`
3. Đảm bảo backend API đang hoạt động
4. Kiểm tra console để xem thông báo lỗi chi tiết

## 📝 Lưu ý

- Đảm bảo backend API đang chạy trước khi sử dụng ứng dụng
- Cấu hình CORS trên backend để cho phép frontend kết nối
- Kiểm tra file `.env` để đảm bảo các biến môi trường được cấu hình đúng

## 👨‍💻 Phát triển

Để đóng góp vào dự án:

1. Fork repository
2. Tạo branch mới (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Tạo Pull Request

## 📄 License

Dự án này được phát triển cho mục đích học tập và thương mại.

---

**Chúc bạn code vui vẻ! 🚀**

### Analyzing the Bundle Size

This section has moved here: [https://facebook.github.io/create-react-app/docs/analyzing-the-bundle-size](https://facebook.github.io/create-react-app/docs/analyzing-the-bundle-size)

### Making a Progressive Web App

This section has moved here: [https://facebook.github.io/create-react-app/docs/making-a-progressive-web-app](https://facebook.github.io/create-react-app/docs/making-a-progressive-web-app)

### Advanced Configuration

This section has moved here: [https://facebook.github.io/create-react-app/docs/advanced-configuration](https://facebook.github.io/create-react-app/docs/advanced-configuration)

### Deployment

This section has moved here: [https://facebook.github.io/create-react-app/docs/deployment](https://facebook.github.io/create-react-app/docs/deployment)

### `npm run build` fails to minify

This section has moved here: [https://facebook.github.io/create-react-app/docs/troubleshooting#npm-run-build-fails-to-minify](https://facebook.github.io/create-react-app/docs/troubleshooting#npm-run-build-fails-to-minify)
