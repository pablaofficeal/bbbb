#!/usr/bin/env python3
import json
import requests
from datetime import datetime

WEATHER_CODES = {
    '113': '☀️',
    '116': '⛅',
    '119': '☁️',
    '122': '☁️',
    '143': '🌫',
    '176': '🌦',
    '179': '🌧',
    '182': '🌧',
    '185': '🌧',
    '200': '⛈',
    '227': '🌨',
    '230': '❄️',
    '248': '🌫',
    '260': '🌫',
    '263': '🌦',
    '266': '🌦',
    '281': '🌧',
    '284': '🌧',
    '293': '🌦',
    '296': '🌦',
    '299': '🌧',
    '302': '🌧',
    '305': '🌧',
    '308': '🌧',
    '311': '🌧',
    '314': '🌧',
    '317': '🌧',
    '320': '🌨',
    '323': '🌨',
    '326': '🌨',
    '329': '❄️',
    '332': '❄️',
    '335': '❄️',
    '338': '❄️',
    '350': '🌧',
    '353': '🌦',
    '356': '🌧',
    '359': '🌧',
    '362': '🌧',
    '365': '🌧',
    '368': '🌨',
    '371': '❄️',
    '374': '🌧',
    '377': '🌧',
    '386': '⛈',
    '389': '⛈',
    '392': '⛈',
    '395': '❄️'
}

try:
    # Получаем данные о погоде
    response = requests.get('https://wttr.in/?format=j1', timeout=5)
    data = response.json()
    
    # Текущая погода
    current = data['current_condition'][0]
    temp = current['temp_C']
    weather_code = current['weatherCode']
    weather_icon = WEATHER_CODES.get(weather_code, '🌈')
    
    # Формируем вывод
    output = {
        'text': f'{weather_icon} {temp}°C',
        'tooltip': f"{current['weatherDesc'][0]['value']}\nFeels like: {current['FeelsLikeC']}°C\nHumidity: {current['humidity']}%\nWind: {current['windspeedKmph']} km/h",
        'class': 'weather'
    }
    
    print(json.dumps(output))
    
except Exception as e:
    print(json.dumps({'text': '🌐', 'tooltip': f'Error: {str(e)}'}))
