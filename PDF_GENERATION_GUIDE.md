# How to Generate PDF from Documentation / Sidee Loo Sameeyo PDF Dukumiintada

## Option 1: Using Pandoc (Recommended)

### Installation
```bash
# Install Pandoc
# Windows: Download from https://pandoc.org/installing.html
# Or use: choco install pandoc
# Mac: brew install pandoc
# Linux: sudo apt-get install pandoc
```

### Generate PDF
```bash
pandoc DOCUMENTATION.md -o DOCUMENTATION.pdf --pdf-engine=pdflatex
```

Or with better formatting:
```bash
pandoc DOCUMENTATION.md -o DOCUMENTATION.pdf --pdf-engine=xelatex -V geometry:margin=1in
```

## Option 2: Online Converters

1. Go to: https://www.markdowntopdf.com/
2. Upload `DOCUMENTATION.md`
3. Click "Convert"
4. Download PDF

Other options:
- https://dillinger.io/ (Export as PDF)
- https://www.markdowntopdf.com/
- https://md2pdf.netlify.app/

## Option 3: Using VS Code Extension

1. Install "Markdown PDF" extension in VS Code
2. Open `DOCUMENTATION.md`
3. Right-click → "Markdown PDF: Export (pdf)"
4. PDF will be generated

## Option 4: Using Browser Print

1. Open `DOCUMENTATION.md` in a Markdown viewer
2. Press Ctrl+P (Cmd+P on Mac)
3. Select "Save as PDF"
4. Save the file

## Option 5: Using GitBook / Notion

1. Import `DOCUMENTATION.md` to GitBook or Notion
2. Export as PDF

---

## For Code Comments with Somali

The code files with Somali comments are in:
- `backend/config/database_soomaali.php` (example)
- `backend/auth/login_soomaali.php` (example)

These are examples showing how to add Somali comments. You can apply the same pattern to other files.

---

## Complete Documentation Structure

The `DOCUMENTATION.md` file contains:
- ✅ Full project overview (English & Somali)
- ✅ All features explained
- ✅ Database schema
- ✅ API endpoints documentation
- ✅ Installation guide
- ✅ How it works section
- ✅ User guide
- ✅ Admin guide
- ✅ Troubleshooting

This can be converted to PDF using any of the methods above.

