# 《计算机组成原理（第2版）》LaTeX 重建

> **最新修正版 [v1.0.3](https://github.com/ai-npee/computer-organization-tang-shuofei/releases/tag/v1.0.3)**：已更正信息页 QQ 群邀请链接及二维码，其他内容保持原样。旧 Release 保留。

唐朔飞编著。高等教育出版社，2008年第2版。ISBN：978-7-04-022390-3。

这是可编辑的排版重建工程，不是出版社制作的电子版。

## 下载与编译

- [PDF（GitHub Release）](https://github.com/ai-npee/computer-organization-tang-shuofei/releases/tag/v1.0.3)
- 发布文件的 SHA-256 见 [`PDF-SHA256.txt`](PDF-SHA256.txt)；重编可能因 PDF 元数据或字体版本不同产生不同的文件哈希。

使用 TeX Live（XeLaTeX、fontspec、TikZ、hyperref 以及常用表格、数学、版式包）。请先在系统安装 Noto Serif CJK SC、Noto Sans CJK SC。本仓库不附带字体二进制或原始扫描 PDF。可复编参考字体为 Noto Sans CJK 2.004、Noto Serif CJK 2.003 的简体中文静态 OTF。[Noto CJK 官方发布](https://github.com/notofonts/noto-cjk/releases)。

在 Windows PowerShell 中，从项目根目录执行：

~~~powershell
.\build.ps1
~~~

默认输出 `dist/计算机组成原理（第2版）.pdf`；不想覆盖本地已有成品时，用 `.\build.ps1 -OutputDirectory .\dist-local`，中间文件保存在 `build/`。 如不打算把字体装入系统，也可用 `.\build.ps1 -FontDirectory D:\typesetting-fonts`，将先准备好的上述字体放在该目录，脚本只在本次构建读取它们。也可进入 `latex/`，运行三次 `xelatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex`。无需网络、Python 或包外的工作目录。

## 复编验证

Windows TeX Live 2026 三遍复编保留440页、页签、209条书签的落页和1189个有效内链。与发布 PDF 比较，96 dpi 下 433 页像素一致；其余7页的断行、软连字符或公式间距略有差异，源码不包含另改的教材正文。发布 PDF 使用原成品字节。

## 范围与资源

物理440页。原 PDF 物理第2页为重复内封，未重排；原有四张空白页保留。源码逐叶位置见 [原页对照](latex/physical-page-map.csv)。封面保留一处插画裁片，无整页扫描底图。原书提到而输入未包含的“表6.32”不补造。

`latex/main.tex` 是整册入口；同目录保留样式、逐页源码和编译所需图片。`dist/` 和中间编译产物不进入 Git。原版教材的文字、图表、封面、标识等属于相应权利人；本仓库未对原教材内容或重排 PDF 另授再分发许可，也未附加通用开源许可。字体按各自的上游许可使用。

## 开源信息与交流（v1.0.1）

仍用 `build.ps1` 一键编译。Windows 下需 XeLaTeX 以及 Python 3 和 PyMuPDF（`python -m pip install PyMuPDF`）。脚本先用当前 LaTeX 源码编译正文，再编译 `book-info/book-info.tex` 并加入同纸型的信息页；不读取或下载历史 PDF。

发行附件用上一版正式 PDF 加入同一张新编译的信息页，保留旧页画面、原有页签、书签与内部链接。末页是真封底，因此信息页放在封底前。

| 文件 | v1.0.0 | v1.0.1 发行 PDF | 本机从源码重编（含信息页） |
| --- | ---: | ---: | ---: |
| 计算机组成原理（第2版）.pdf | 440 | 441 | 441 |

如需用自己已下载的 v1.0.0 PDF 复现保留原正文的发行组合，可在工程根运行：

```powershell
python .\book-info\merge.py .\v1.0.0.pdf .\with-project-info.pdf
```

## 卷前信息页（v1.0.2）

本版将唯一的「开源信息与交流」页放在原版真封面之后，即 PDF 第 2 页；原卷前页、正文、页签、书签和链接保持原样。有真封底的版本仍将其放在最后。信息页版式、二维码、地址与 v1.0.1 相同。

仍按本页说明运行 `build.ps1`。复编直接使用 TeX 源码和新位置，并不需要下载旧 PDF。发行附件使用 v1.0.0 原文件与一张新编译的信息页合成；若自己手动合成，请用不带信息页的 v1.0.0 PDF，而非已带书末信息页的 v1.0.1。

| 文件 | 发行 PDF 页数 | Windows 从源码重编页数 |
| --- | ---: | ---: |
| 计算机组成原理（第2版）.pdf | 441 | 441 |
