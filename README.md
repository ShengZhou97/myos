# myos

从 MCU 出发，从零写一个 x86-64 操作系统的学习项目。

- `docs/`：学习笔记网站，由 GitHub Pages 发布。直接用浏览器打开 `docs/index.html` 也能看。
- `01-bootsector/`：第 1 课，512 字节的启动程序。在 WSL 里进入该目录，执行 `make run`。

路线：启动 → 中断 → 内存 → 多任务 → 用户态 → 文件系统和 Shell → 上真机
