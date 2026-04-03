from fastapi import FastAPI, File, Form, UploadFile
from fastapi.middleware.cors import CORSMiddleware
from utils import file_parser, quiz_engine
import json

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.post("/generate")
async def generate_questions(
    text: str = Form(""),
    file: UploadFile = File(None),
    types: str = Form(...),
    num_questions: int = Form(...)
):
    try:
        content = text

        if file is not None:
            file_data = await file.read()
            extracted_text = file_parser.parse_file(file.filename, file_data)
            content += "\n" + extracted_text

        selected_types = json.loads(types)

        questions = quiz_engine.generate(content, selected_types, num_questions)

        return {"questions": questions}

    except Exception as e:
        return {"detail": str(e)}
