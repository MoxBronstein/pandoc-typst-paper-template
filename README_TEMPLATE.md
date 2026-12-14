# Pandoc + Typst 公开研究记录模板

将本压缩包内的所有文件直接解压到你的 GitHub 仓库根目录即可使用。

## 目录结构

- `template/report.typ`：锁死的 Typst 预印本模板（A4 单栏、中英文字体回退、自动编号定理与证明框、三线表）。
- `template/theorems.lua`：Pandoc Lua 过滤器，将 `::: {.theorem}` 等块语法映射为 Typst 环境。
- `template/build.sh`：一键编译脚本。
- `.github/workflows/build-pdf.yml`：GitHub Actions 自动编译与 Release 发布工作流。
- `AGENTS.md`：给 Antigravity / AI Agent 的写作与排版契约。
- `paper_zh.md` / `paper_en.md`：中文版与英文版稿件（YAML 头的 `lang` 分别为 `zh` / `en`，控制定理与摘要的中英前缀）。
- `example.md`：最小示例文档，不参与批量编译，可用来手动测试。

## 本地快速测试

安装 `pandoc`（3.x）和 `typst`（0.12+）后执行：

```bash
chmod +x template/build.sh
./template/build.sh paper_zh.md      # 中文版 → paper_zh.pdf
./template/build.sh paper_en.md      # 英文版 → paper_en.pdf
./template/build.sh                  # 批量：所有 paper*.md
```

## GitHub Actions 自动编译与发布

- **日常提交**：只要 `paper*.md`、`figures/` 或 `template/` 有改动并推送到 `main`，会自动编译所有 `paper*.md` 并将 PDF 上传为 Actions Artifact（可在仓库 Actions 页面下载）。
- **正式发版**：打版本标签并推送时，自动创建 GitHub Release 并附带编译好的 PDF：

```bash
git tag v2.3
git push origin v2.3
```
