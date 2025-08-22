# 📂 System Info File Organizer

A simple yet powerful **shell script** that organizes files in a given folder (or multiple folders) into categorized subdirectories based on file extensions.  

It supports **custom rules** via a config file (`rules.txt`) or falls back to sensible defaults (e.g., images → `images/`, documents → `docs/`, etc.).  

All operations are logged in `organizer.log` for tracking.

---

## 🚀 Features
- Organizes files into categories (images, docs, scripts, etc.)
- Supports **custom rules** via `rules.txt`
- Handles files without extensions
- Prevents overwriting: adds a timestamp if a file with the same name already exists
- Works with **multiple folders at once**
- Maintains a detailed **log file** (`organizer.log`)

---

## ⚙️ Usage
```bash
./system_info.sh <folder_path1> [folder_path2] ...
