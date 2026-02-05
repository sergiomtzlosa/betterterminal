# betterterminal 💻

Advanced, highly-customizable, and realistic terminal windows for LaTeX. 

Elevate your technical documentation, tutorials, and presentations with terminal simulations that look like the real thing.

---

## 🛠 Installation

### 1. Extract the Style File
If you have the `.dtx` and `.ins` files, run:
```bash
latex betterterminal.ins
```
This will generate `betterterminal.sty`.

### 2. Move to your TeX Tree
Place `betterterminal.sty` in your local project directory or a directory searched by TeX (e.g., `~/texmf/tex/latex/betterterminal/`).

### 3. Generate Documentation (Optional)
To view the full technical manual:
```bash
pdflatex betterterminal.dtx
```

---

## 📖 Usage

Load the package in your preamble:
```latex
\usepackage{betterterminal}
```

### Primary Commands

The package provides three main commands, each following the same syntax:
`\Command[options][title]{sourcefile}`

| Command | Style |
| :--- | :--- |
| `\MacTerminal` | macOS Dark mode |
| `\MacTerminalLight` | macOS Light mode |
| `\LinuxTerminal` | Linux / Ubuntu style |

#### Example:
```latex
\MacTerminal[width=0.8\linewidth, language=bash][System Update]{scripts/update.sh}
```

---

## ⚙️ Configuration Options

All terminal commands accept a comma-separated list of keys in the first optional argument.

| Key | Description | Default |
| :--- | :--- | :--- |
| `width` | Total width of the terminal window | `\linewidth - 17pt` |
| `height` | Fixed height for the content area (overrides auto) | (Auto-calculated) |
| `bgcolor` | Background color of the terminal | Theme default |
| `headercolor` | Color of the window's title bar | Theme default |
| `bordercolor` | Color of the window frame | `headercolor` |
| `titlecolor` | Color of the title text | Theme default |
| `fontsize` | Font size for the code content | `\small` |
| `titlesize` | Font size for the title text | `\small` |
| `language` | Programming language for syntax highlighting | (None) |
| `lststyle` | Custom `listings` style name to apply | `terminalstyle` |
| `tikzoverlay` | Custom TikZ code to draw on top of the window | (None) |

---

## 🎨 Advanced Features: Overlays

The `tikzoverlay` option allows you to place custom TikZ nodes directly on top of your terminal. This is perfect for "Confidential" watermarks, "Secure" badges, or explanatory arrows.

```latex
\MacTerminal[
    tikzoverlay={\node[fill=red, circle, text=white] {!};}
][Critical Error]{error.log}
```

---

## 📦 Dependencies

- `tikz` (with `calc`, `shadows.blur`, `positioning`)
- `xcolor`
- `listings`
- `xparse`
- `calc`
- `inconsolata` (default font)
- `graphicx`

---

## 📄 License

Copyright (C) 2026 by Sergio Martinez-Losa.

This work may be distributed and/or modified under the conditions of the LaTeX Project Public License, either version 1.3c of this license or (at your option) any later version.
