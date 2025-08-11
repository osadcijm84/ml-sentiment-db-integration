# ML Sentiment Analysis CI/CD Pipeline

Этот проект демонстрирует полный жизненный цикл разработки модели машинного обучения с использованием CI/CD pipeline для анализа тональности отзывов Amazon.

## Описание проекта

Проект включает в себя:
- Модель машинного обучения для анализа тональности текста
- REST API для предсказаний
- Полное покрытие тестами
- Контейнеризация с Docker
- CI/CD pipeline с GitHub Actions
- Управление данными с DVC

## Структура проекта

```
├── ml_sentiment_api/          # Flask API приложение
│   ├── src/                   # Исходный код API
│   ├── simple_app.py          # Упрощенное API приложение
│   ├── requirements.txt       # Зависимости для API
│   ├── sentiment_model.pkl    # Обученная модель
│   └── tfidf_vectorizer.pkl   # TF-IDF векторизатор
├── test_model.py              # Тесты для модели
├── test_api.py                # Тесты для API
├── preprocess_data.py         # Скрипт предобработки данных
├── train_model.py             # Скрипт обучения модели
├── Dockerfile                 # Docker конфигурация
├── docker-compose.yml         # Docker Compose конфигурация
├── config.ini                 # Конфигурационный файл
├── .github/workflows/         # GitHub Actions workflows
│   ├── ci.yml                 # CI pipeline
│   └── cd.yml                 # CD pipeline
└── requirements.txt           # Основные зависимости
```

## Установка и запуск

### Локальный запуск

1. Клонируйте репозиторий:
```bash
git clone <repository-url>
cd <repository-name>
```

2. Установите зависимости:
```bash
pip install -r requirements.txt
```

3. Запустите API:
```bash
python ml_sentiment_api/simple_app.py
```

### Запуск с Docker

1. Соберите Docker образ:
```bash
docker build -t ml-sentiment-model .
```

2. Запустите контейнер:
```bash
docker run -p 5000:5000 ml-sentiment-model
```

### Запуск с Docker Compose

```bash
docker-compose up -d
```

## Использование API

### Проверка здоровья сервиса
```bash
curl http://localhost:5000/api/health
```

### Предсказание тональности
```bash
curl -X POST http://localhost:5000/api/predict \
  -H "Content-Type: application/json" \
  -d '{"text": "This product is amazing!"}'
```

Ответ:
```json
{
  "text": "This product is amazing!",
  "sentiment": "positive",
  "confidence": 0.9996784154360977
}
```

## Тестирование

Запуск всех тестов:
```bash
pytest test_model.py test_api.py -v
```

Запуск тестов с покрытием:
```bash
pytest test_model.py test_api.py --cov=. --cov-report=term-missing
```

## CI/CD Pipeline

### Continuous Integration (CI)
- Автоматически запускается при push в main/master ветку
- Выполняет тесты модели и API
- Собирает и публикует Docker образ в DockerHub
- Генерирует отчет о покрытии кода

### Continuous Deployment (CD)
- Запускается после успешного завершения CI
- Выполняет функциональные тесты
- Развертывает приложение в целевую среду
- Проводит пост-деплойментные проверки

## Конфигурация

Основные параметры настраиваются в файле `config.ini`:

- **MODEL**: Гиперпараметры модели логистической регрессии
- **VECTORIZER**: Параметры TF-IDF векторизатора
- **DATA**: Параметры обработки данных
- **API**: Настройки API сервера
- **DOCKER**: Конфигурация Docker
- **LOGGING**: Настройки логирования

## Управление данными с DVC

Проект использует DVC для версионирования данных:

```bash
# Добавление данных в DVC
dvc add processed_reviews.jsonl

# Отправка данных в удаленное хранилище
dvc push

# Получение данных из удаленного хранилища
dvc pull
```

## Модель машинного обучения

### Алгоритм
Используется логистическая регрессия для бинарной классификации тональности.

### Признаки
- TF-IDF векторизация текста
- N-граммы (1-2)
- Удаление стоп-слов
- Ограничение по частоте слов

### Метрики
- Точность (Accuracy): ~93%
- Покрытие тестами: 74%

## Требования к системе

- Python 3.11+
- Docker 20.10+
- Git 2.0+
- 4GB RAM (рекомендуется)
- 2GB свободного места на диске

## Лицензия

MIT License

## Авторы

- Maxim

## Поддержка

Для вопросов и предложений создайте issue в репозитории.

