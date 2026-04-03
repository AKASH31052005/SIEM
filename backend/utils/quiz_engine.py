import re
import random
from typing import List, Dict

used_sentences = set()

def generate(text: str, types: List[str], num: int) -> List[Dict]:
    sentences = [s.strip() for s in re.split(r'(?<=[.!?])\s+', text) if len(s.split()) > 6 and s not in used_sentences]
    questions = []

    for _ in range(min(num, len(sentences))):
        sentence = random.choice(sentences)
        used_sentences.add(sentence)
        q_type = random.choice(types)

        if q_type == "mcq":
            questions.append(create_mcq(sentence))
        elif q_type == "short_answer":
            questions.append(create_short_answer(sentence))
        elif q_type == "true_false":
            questions.append(create_true_false(sentence))

    return questions


def create_mcq(sentence: str) -> Dict:
    # Extract capitalized words (assumed to be key concepts)
    concepts = re.findall(r'\b[A-Z][a-zA-Z]+\b', sentence)
    correct = concepts[0] if concepts else "Unknown"
    distractors = get_distractors(correct)
    options = [correct] + distractors
    random.shuffle(options)

    return {
        "type": "mcq",
        "question": f"Which term best fits the sentence below?\n\n{sentence}",
        "options": options,
        "correct": options.index(correct),
        "explanation": f"The correct answer is '{correct}' based on context."
    }


def create_short_answer(sentence: str) -> Dict:
    return {
        "type": "short_answer",
        "question": f"Explain the following statement:\n\n{sentence}",
        "hint": "Focus on the key concept."
    }


def create_true_false(sentence: str) -> Dict:
    return {
        "type": "true_false",
        "question": f"Is the following statement true?\n\n{sentence}",
        "answer": random.choice(["True", "False"])
    }


def get_distractors(correct: str) -> List[str]:
    distractor_pool = ["Algorithm", "System", "Network", "Database", "Protocol", "Module"]
    distractors = random.sample([d for d in distractor_pool if d != correct], 3)
    return distractors
