# utils/file_parser.py

import fitz  # PyMuPDF
import docx
from typing import BinaryIO

def parse_file(filename: str, file: bytes) -> str:
    if filename.endswith('.pdf'):
        return extract_pdf_text(file)
    elif filename.endswith('.docx'):
        return extract_docx_text(file)
    return ""

def extract_pdf_text(file: bytes) -> str:
    text = ""
    with fitz.open(stream=file, filetype="pdf") as doc:
        for page in doc:
            text += page.get_text()
    return text

def extract_docx_text(file: BinaryIO) -> str:
    text = ""
    doc = docx.Document(file)
    for para in doc.paragraphs:
        text += para.text + "\n"
    return text
