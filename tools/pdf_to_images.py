import fitz
from pathlib import Path

# List of new transcript PDFs for each sister
pdf_files = [
    'Final_MaryamHaque_7A.pdf',
    'Final_MariaHaque_6D.pdf',
    'Final_FariaHaque_4B.pdf',
    'Final_HadiaHaque_2M.pdf',
]

for pdf_name in pdf_files:
    pdf_path = Path('assets/transcripts') / pdf_name
    if not pdf_path.exists():
        print(f'PDF not found: {pdf_path}')
        continue
    out_dir = pdf_path.parent
    print(f'Opening {pdf_path}...')
    doc = fitz.open(pdf_path)
    print(f'Pages: {len(doc)}')
    for i, page in enumerate(doc, start=1):
        pix = page.get_pixmap(dpi=200)
        out_path = out_dir / f"{pdf_path.stem}_page{i}.jpg"
        pix.save(str(out_path))
        print(f'Saved: {out_path}')
