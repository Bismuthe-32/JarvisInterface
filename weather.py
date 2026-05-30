import openmeteo_requests
import requests_cache
import json
from retry_requests import retry

# Create cached session
cache_session = requests_cache.CachedSession(
    ".cache",
    expire_after=3600
)

retry_session = retry(
    cache_session,
    retries=5,
    backoff_factor=0.2
)

openmeteo = openmeteo_requests.Client(
    session=retry_session
)

params = {
    "latitude": 29.7499,
    "longitude": -95.3584,
    "current": [
        "temperature_2m",
        "apparent_temperature",
        "weather_code"
    ],
    "temperature_unit": "celsius"
}

responses = openmeteo.weather_api(
    "https://api.open-meteo.com/v1/forecast",
    params=params
)

response = responses[0]
current = response.Current()

temperature = current.Variables(0).Value()
feels_like = current.Variables(1).Value()
weather_code = int(current.Variables(2).Value())

# WMO weather code mapping
weather_conditions = {
    0: "Clear Sky",
    1: "Mainly Clear",
    2: "Partly Cloudy",
    3: "Overcast",
    45: "Fog",
    48: "Depositing Rime Fog",
    51: "Light Drizzle",
    53: "Moderate Drizzle",
    55: "Dense Drizzle",
    61: "Light Rain",
    63: "Moderate Rain",
    65: "Heavy Rain",
    71: "Light Snow",
    73: "Moderate Snow",
    75: "Heavy Snow",
    77: "Snow Grains",
    80: "Light Rain Showers",
    81: "Moderate Rain Showers",
    82: "Violent Rain Showers",
    85: "Light Snow Showers",
    86: "Heavy Snow Showers",
    95: "Thunderstorm",
    96: "Thunderstorm with Light Hail",
    99: "Thunderstorm with Heavy Hail"
}

condition = weather_conditions.get(weather_code, "Unknown")

print(f"Temperature: {temperature:.1f}°C")
print(f"Feels Like: {feels_like:.1f}°C")
print(f"Condition: {condition}")

weather_data = {
    "temperature": int(round(temperature, 0)),
    "feels_like": int(round(feels_like, 0)),
    "condition": condition
}


with open("weather.json", "w") as file:
    json.dump(weather_data, file, indent=4)