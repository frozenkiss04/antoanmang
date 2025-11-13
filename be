# Laptop Store - Hệ thống quản lý bán laptop

## Yêu cầu hệ thống

- **Java**: JDK 17 trở lên
- **Maven**: 3.6+ 
- **MySQL**: 8.0+
- **Redis**: 6.0+
- **IDE**: IntelliJ IDEA, Eclipse hoặc VS Code với Java Extension Pack

## Cài đặt

### 1. Clone dự án

```bash
git clone <repository-url>
cd web-an-toan
```

### 2. Cài đặt MySQL

- Cài đặt MySQL Server 8.0+
- Tạo database mới:

```sql
CREATE DATABASE laptop_store CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 3. Cài đặt Redis

#### Windows:
- Download Redis từ: https://github.com/microsoftarchive/redis/releases
- Cài đặt và chạy Redis server
- Hoặc sử dụng Docker:
```bash
docker run -d -p 6379:6379 redis
```

#### Linux/MacOS:
```bash
# Ubuntu/Debian
sudo apt-get install redis-server
sudo systemctl start redis

# MacOS
brew install redis
brew services start redis
```

### 4. Cấu hình ứng dụng

Chỉnh sửa file `src/main/resources/application.properties`:

```properties
# Cấu hình Database
spring.datasource.url=jdbc:mysql://localhost:3306/laptop_store?allowPublicKeyRetrieval=true&useSSL=false
spring.datasource.username=root
spring.datasource.password=your_password_here

# Cấu hình Redis
spring.data.redis.host=localhost
spring.data.redis.port=6379

# Cấu hình Email (nếu sử dụng chức năng gửi email)
spring.mail.username=your_email@gmail.com
spring.mail.password=your_app_password

# Cấu hình Cloudinary (nếu sử dụng upload ảnh)
cloudinary.cloud-name=your_cloud_name
cloudinary.api-key=your_api_key
cloudinary.api-secret=your_api_secret
```

## Chạy ứng dụng

### Cách 1: Sử dụng Maven Wrapper (Khuyến nghị)

#### Windows:
```bash
.\mvnw.cmd spring-boot:run
```

#### Linux/MacOS:
```bash
./mvnw spring-boot:run
```

### Cách 2: Sử dụng Maven đã cài sẵn

```bash
mvn spring-boot:run
```

### Cách 3: Build và chạy file JAR

```bash
# Build project
.\mvnw.cmd clean package

# Chạy file JAR
java -jar target/LaptopStore-0.0.1-SNAPSHOT.jar
```

### Cách 4: Chạy từ IDE

1. Mở dự án trong IntelliJ IDEA hoặc Eclipse
2. Tìm file `LaptopStoreApplication.java` trong package `org.example.laptopstore`
3. Click chuột phải và chọn `Run 'LaptopStoreApplication'`

## Truy cập ứng dụng

Sau khi chạy thành công, ứng dụng sẽ khởi động tại:

- **URL**: http://localhost:8081
- **API Base URL**: http://localhost:8081/api

## Kiểm tra các service

### Kiểm tra MySQL
```bash
mysql -u root -p
USE laptop_store;
SHOW TABLES;
```

### Kiểm tra Redis
```bash
redis-cli ping
# Kết quả: PONG
```

### Kiểm tra API
```bash
curl http://localhost:8081/api/health
```

## Các API endpoints chính

- **Authentication**: `/api/auth/*`
- **Products**: `/api/products/*`
- **Categories**: `/api/categories/*`
- **Brands**: `/api/brands/*`
- **Cart**: `/api/cart/*`
- **Orders**: `/api/orders/*`
- **Users**: `/api/users/*`
- **Reviews**: `/api/reviews/*`
- **Payment**: `/api/payment/*`
- **Chat**: WebSocket endpoint `/ws`

## Xử lý lỗi thường gặp

### Lỗi kết nối Database
```
Error: Could not connect to MySQL
```
**Giải pháp**: 
- Kiểm tra MySQL đã chạy: `mysql -u root -p`
- Kiểm tra username/password trong `application.properties`
- Đảm bảo database `laptop_store` đã được tạo

### Lỗi kết nối Redis
```
Error: Unable to connect to Redis
```
**Giải pháp**:
- Kiểm tra Redis đã chạy: `redis-cli ping`
- Kiểm tra port 6379 không bị chiếm dụng

### Lỗi Port đã được sử dụng
```
Error: Port 8081 is already in use
```
**Giải pháp**:
- Thay đổi port trong `application.properties`: `server.port=8082`
- Hoặc tắt ứng dụng đang chạy ở port 8081

### Lỗi Java version
```
Error: Unsupported class file major version
```
**Giải pháp**:
- Đảm bảo sử dụng Java 17: `java -version`
- Cài đặt JDK 17 nếu chưa có

## Testing

Chạy unit tests:
```bash
.\mvnw.cmd test
```

## Build Production

```bash
# Clean và build
.\mvnw.cmd clean package -DskipTests

# File JAR sẽ được tạo tại: target/LaptopStore-0.0.1-SNAPSHOT.jar
```

## Công nghệ sử dụng

- **Spring Boot 3.4.5**
- **Spring Security** với JWT Authentication
- **Spring Data JPA** với Hibernate
- **MySQL** - Database chính
- **Redis** - Caching và Session
- **WebSocket** - Chat real-time
- **Cloudinary** - Upload và quản lý ảnh
- **ModelMapper** - Object mapping
- **JavaMail** - Gửi email

## Cấu trúc dự án

```
src/
├── main/
│   ├── java/org/example/laptopstore/
│   │   ├── config/           # Cấu hình Spring Security, JWT, WebSocket
│   │   ├── controller/       # REST API Controllers
│   │   ├── dto/              # Data Transfer Objects
│   │   ├── entity/           # JPA Entities
│   │   ├── exception/        # Exception Handlers
│   │   ├── mapper/           # Object Mappers
│   │   ├── payment/          # Payment Integration
│   │   ├── repository/       # JPA Repositories
│   │   ├── service/          # Business Logic
│   │   └── util/             # Utilities
│   └── resources/
│       ├── application.properties
│       └── static/
└── test/                     # Unit Tests
```

## Liên hệ & Hỗ trợ

Nếu gặp vấn đề, vui lòng tạo issue trên repository hoặc liên hệ team phát triển.

## License

[Thêm thông tin license của bạn ở đây]
