# Happy Farm

## Clone nhẹ với Git LFS

Cài [Git LFS](https://git-lfs.com/) và chạy `git lfs install` một lần trên máy.
Để lấy bản mới nhất mà chưa tải model và texture qua LFS:

```sh
GIT_LFS_SKIP_SMUDGE=1 git clone --depth 1 <repo-url>
cd happy-farm
git lfs pull
```

Chạy `git lfs pull` trước khi mở project Godot. Bỏ `--depth 1` nếu cần lịch sử
đầy đủ. Các commit cũ vẫn chứa dữ liệu asset trước khi chuyển sang LFS.

Khi thêm model hoặc texture từ 1 MiB trở lên, chạy
`git lfs track --filename "assets/đường-dẫn-file"` trước khi thêm file vào Git.
Đưa cả `.gitattributes` vào cùng thay đổi. Code, scene, file `.import`, UID và
giấy phép tiếp tục được lưu trong Git thường.
