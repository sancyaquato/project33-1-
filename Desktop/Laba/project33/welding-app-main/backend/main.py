from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()

# Модель данных, которую пришлет приложение
class User(BaseModel) :
    username: str
    password: str

@app.post("/register")
async def register(user: User):
    # Пока просто выводим в консоль, что данные пришли
    print(f"Попытка регистрации: {user.username}")
    return {"status": "ok", "message": "Вы зарегистрированы!"}

# Чтобы запустить сервер, напиши в терминале: uvicorn main:app --reload --host 0.0.0.0
