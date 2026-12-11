# My AI Journey

Nơi mình ghi chú, chạy code và làm bài tập trong hành trình học AI. Site được build bằng [Quarto](https://quarto.org) và đăng lên GitHub Pages.

## Cấu trúc

| Thư mục | Nội dung |
|---|---|
| `notes/` | Ghi chú lý thuyết theo chủ đề (`math/`, `ml/`, `dl/`, `llm/`...) |
| `exercises/` | Bài tập theo khóa học / sách |
| `projects/` | Dự án lớn |
| `blog/` | Nhật ký học, bài viết |
| `templates/` | Mẫu cho từng loại trang (không render) |
| `data/` | Dữ liệu (không commit) |
| `_freeze/` | Kết quả chạy code đã lưu (**cần commit**) |

## Bắt đầu

```bash
uv sync                      # cài môi trường Python
cp .env.example .env         # điền API key nếu dùng LLM
uv run quarto preview        # xem trang, tự reload khi sửa
```

Luôn chạy Quarto qua `uv run` để code dùng đúng môi trường `.venv`.

## Thêm trang mới

```bash
scripts/new.sh note ml/gradient-descent "Gradient Descent" ml
scripts/new.sh exercise cs229/ps1 "CS229 Problem Set 1" cs229
scripts/new.sh project mnist-classifier "MNIST Classifier" dl
scripts/new.sh blog week-01 "Week 1 recap"
```

Có thể dùng file `.ipynb` thay cho `.qmd`, đặt trong các thư mục trên là được.

## Đăng lên GitHub Pages

1. Trước khi commit, chạy `uv run quarto render` để cập nhật `_freeze/` (CI không chạy lại code).
2. Push lên `main`, GitHub Actions sẽ build và đăng site.
3. Lần đầu: vào **Settings → Pages → Source**, chọn **GitHub Actions**.

## Thêm thư viện

```bash
uv add <package>
```

PyTorch được cấu hình dùng bản CPU (xem `pyproject.toml`).
