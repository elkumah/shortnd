from typing import Annotated

from pydantic import BaseModel, Field, HttpUrl, UrlConstraints


# Define the maximum URL length supported by the database
ShortndURL = Annotated[
    HttpUrl,
    UrlConstraints(max_length=2048),
]


# Define a Pydantic model for the request body
class URLRequest(BaseModel):
    url: ShortndURL


class URLResponse(BaseModel):
    short_code: str = Field(
        min_length=6,
        max_length=20,
    )
    shortened_url: str


# Define a Pydantic model for the response when retrieving the original URL
class OriginalURLResponse(BaseModel):
    short_code: str = Field(
        min_length=6,
        max_length=20,
    )
    original_url: ShortndURL


# Define health check response model
class HealthCheckResponse(BaseModel):
    status: str
    database: str