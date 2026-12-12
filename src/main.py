from fastapi import FastAPI
from pydantic import BaseModel, Field

app = FastAPI()


class Greeting(BaseModel):
    name: str
    age: int = Field(..., ge=0, le=120)


@app.get("/")
def home():
    return {"message": "Hello World"}


@app.post("/greet")
def greet(greeting: Greeting):
    return {
        "message": f"Hello {greeting.name}, you are {greeting.age} years old!"
    }
