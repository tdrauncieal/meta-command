cat << 'EOF' > meta-command/README.md
# 🚀 meta-command

**meta-command** is a Bash terminal utility designed to turn complex shell instructions into **auto-evolving symlinks**.

It converts long command calls (e.g., Docker runs, Oracle SQLPlus connections, Java forms, yt-dlp invocations) into clean, human-readable symlink filenames. When additional flags or arguments are appended during execution, the symlink **automatically renames and evolves itself** in-place to reflect the updated command.

---

## ✨ Key Features

* 🔍 **Clean Encoding:** Replaces spaces with `__` and slashes (`/`) with `¨`, keeping `@` intact for database logins (`user/pass@host`).
* 🔄 **Auto-Evolution:** Appending parameters updates and renames the symlink on disk automatically.
* 🛡️ **Complex Argument Handling:** Safely supports single-quoted strings (`'...'`), redirection operators (`'<'`), and URL parameters (`&`, `?`).
* ⚡ **Seamless Backward Compatibility:** Reads and migrates older symlink formats (`\_`, `++`, `%2F`, `@`, or raw spaces) on the fly.
* 🛠️ **Dry-Run Inspection (`--meta-show`):** Displays the reconstructed underlying command without running it.

---

## 📥 Installation

Install locally to `~/.local/bin` (no root permissions required):

```bash
git clone [https://github.com/your-username/meta-command.git](https://github.com/your-username/meta-command.git)
cd meta-command
chmod +x install.sh
./install.sh
source ~/.bashrc
