# BlockNotary – Công chứng tài liệu số bằng Blockchain

Web giúp ghi nhận và xác minh tính toàn vẹn của tài liệu số bằng mã băm SHA-256 lưu trên Ethereum Sepolia. **File gốc không được đưa lên Blockchain**, chỉ có mã băm.

- Web demo: https://anduc1856.github.io/Blocknotary/
- Smart Contract: `0x8176C5e7d73c365775e9E72E7ef792174AdfAfaB` (Sepolia, Chain ID 11155111)

## Cấu trúc thư mục

| File | Nội dung |
|---|---|
| `index.html` | Toàn bộ giao diện (HTML, CSS, JavaScript) |
| `DocumentNotary.sol` | Mã nguồn Smart Contract (Solidity) |
| `DocumentNotaryABI.json` | ABI của Smart Contract |
| `DEPLOYMENT_INFO.txt` | Địa chỉ contract, Chain ID, thông tin triển khai |
| `README.md` | Hướng dẫn chạy và sử dụng |

## Đối chiếu yêu cầu đề bài

| Yêu cầu | Cách thực hiện |
|---|---|
| 1. Hash file | SHA-256 tính ngay trên trình duyệt (Web Crypto API) |
| 2. Timestamp | Smart Contract ghi `block.timestamp` cho mỗi phiên bản |
| 3. Owner | Ví gọi `registerDocument` là chủ sở hữu; chỉ owner được `addVersion` |
| 4. Verify | `verifyDocument` so hash file với hash đã ghi của phiên bản |
| 5. Lịch sử phiên bản | `addVersion` và `getVersionHistory` |
| 6. Bảo vệ tài liệu gốc | Chỉ gửi `documentId` + hash vào contract, không gửi file |
| 7. Kéo-thả | Vùng kéo-thả ở trang Tiếp nhận và trang Xác minh |

## Hướng dẫn sử dụng

**Chuẩn bị**
1. Cài tiện ích MetaMask trên trình duyệt.
2. Chuyển MetaMask sang mạng **Sepolia**.
3. Nhận Sepolia test ETH từ một faucet để trả phí gas.
4. Mở web demo và bấm kết nối ví.

**Đăng ký tài liệu**
1. Vào mục *Tiếp nhận*, chọn loại tài liệu (bản sao điện tử từ bản chính / bản sao y chữ ký số).
2. Nhập mã hồ sơ, thông tin liên quan, kéo-thả file bản sao điện tử.
3. Web hiển thị SHA-256, bấm đăng ký và xác nhận giao dịch trong MetaMask.

**Thêm phiên bản mới**: đăng ký lại với **cùng mã hồ sơ** bằng ví chủ sở hữu và file mới.

**Xác minh**: vào mục *Xác minh*, nhập mã hồ sơ, tra cứu, kéo-thả file cần kiểm tra, chọn phiên bản và bấm xác minh. Kết quả khớp nghĩa là file chưa bị thay đổi.

**Lịch sử phiên bản**: vào mục *Lịch sử phiên bản*, nhập mã hồ sơ và đồng bộ.

## Triển khai lại Smart Contract (tùy chọn)
1. Mở https://remix.ethereum.org, tạo file `DocumentNotary.sol` và dán mã.
2. Biên dịch với Solidity 0.8.20 trở lên.
3. Mục Deploy, chọn *Injected Provider – MetaMask* (mạng Sepolia) rồi Deploy.
4. Dán địa chỉ mới vào ô *Địa chỉ Smart Contract* ở mục Blockchain & IPFS của web.

## Hạn chế
- Web chỉ băm file, không tự thẩm định chữ ký số bên trong file.
- Owner là địa chỉ ví, chưa chứng minh thẩm quyền chứng thực.
- IPFS là tùy chọn và mặc định tắt; CID chỉ lưu cục bộ trong trình duyệt.
