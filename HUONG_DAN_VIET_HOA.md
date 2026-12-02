# pyVideoTrans (Bản Việt Hóa Giao Diện)

Bản fork từ [`jianchang512/pyvideotrans`](https://github.com/jianchang512/pyvideotrans) đã Việt hóa đầy đủ giao diện Desktop (`videotrans/language/vi_VN.json`) và WebUI (`videotrans/webui_languages/vi_VN.json`), mặc định khởi động bằng **Tiếng Việt (`vi_VN`)**.

## Cách cài đặt trên máy mới (Windows)

1. Cài **`uv`** và **`ffmpeg`** (chạy 1 lần trong PowerShell):
   ```powershell
   powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
   winget install --id Gyan.FFmpeg -e --source winget
   ```
2. Clone repo và nháy đúp **`Mo_pyVideoTrans.bat`** (hoặc **`Mo_WebUI.bat`**) — lần đầu nó sẽ tự chạy `uv sync --no-dev` để tải Python 3.10 + thư viện, các lần sau mở thẳng giao diện:
   ```powershell
   git clone https://github.com/hanssamapro/pyvideotrans.git pyVideoTrans-VietHoa
   ```
3. *(Hoặc nếu tải bản `.exe` đóng gói sẵn v4.20 từ trang release gốc, chạy **`Cai_Tieng_Viet_Cho_Ban_EXE.bat`** để chép giao diện tiếng Việt vào thư mục đã giải nén.)*
