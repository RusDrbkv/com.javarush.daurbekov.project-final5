## [REST API](http://localhost:8080/doc)

## Концепция:

- Spring Modulith
    - [Spring Modulith: достигли ли мы зрелости модульности](https://habr.com/ru/post/701984/)
    - [Introducing Spring Modulith](https://spring.io/blog/2022/10/21/introducing-spring-modulith)
    - [Spring Modulith - Reference documentation](https://docs.spring.io/spring-modulith/docs/current-SNAPSHOT/reference/html/)

```
  url: jdbc:postgresql://localhost:5432/jira
  username: jira
  password: JiraRush
```

- Есть 2 общие таблицы, на которых не fk
    - _Reference_ - справочник. Связь делаем по _code_ (по id нельзя, тк id привязано к окружению-конкретной базе)
    - _UserBelong_ - привязка юзеров с типом (owner, lead, ...) к объекту (таска, проект, спринт, ...). FK вручную будем
      проверять

## Аналоги

- https://java-source.net/open-source/issue-trackers

## Тестирование

- https://habr.com/ru/articles/259055/

## Список выполненных задач:

### ✅ Основные задачи из ТЗ:

1. **Удаление социальных сетей VK и Yandex**
   - Удалены OAuth2 клиенты из `application.yaml`
   - Удалены кнопки VK и Yandex из HTML шаблонов (`login.html`, `register.html`)
   - Остались только Google, GitHub и GitLab

2. **Перенос чувствительных данных в переменные окружения**
   - Создан файл `config/sensitive.properties` с переменными окружения
   - Вынесены: пароли БД, OAuth ключи, настройки почты
   - Добавлен импорт: `spring.config.import: optional:file:./config/sensitive.properties`

3. **Переход тестов на H2 вместо PostgreSQL**
   - Добавлена зависимость H2 в `pom.xml`
   - Обновлен `application-test.yaml` для использования H2
   - Создан `TestDataSourceConfig.java` для конфигурации H2
   - Создан `data-h2.sql` с тестовыми данными

4. **Написание тестов для ProfileRestController**
   - Создан `ProfileRestControllerTest.java` с полным покрытием
   - Тесты для методов `get()` и `update()`
   - Покрыты успешные и неуспешные сценарии

5. **Рефакторинг FileUtil#upload с использованием NIO.2**
   - Заменен `java.io` на `java.nio.file`
   - Использованы `Files.createDirectories()` и `Files.copy()`
   - Улучшена обработка ошибок

6. **Добавление функциональности тегов для задач**
   - REST API: `GET/POST/DELETE /api/tasks/{id}/tags`
   - Реализованы методы в `TaskService`: `getTags()`, `addTag()`, `removeTag()`
   - Используется существующая таблица `task_tag`

7. **Добавление функциональности расчета времени выполнения задач**
   - Методы `getInProgressTime()` и `getTestingTime()` в `TaskService`
   - Расчет времени на основе изменений статуса в таблице `ACTIVITY`
   - Обработка хронологического порядка событий

8. **Создание Dockerfile для основного сервера**
   - Базовый образ: `openjdk:17-jdk-slim`
   - Копирование JAR и конфигурационных файлов
   - Настройка точки входа

9. **Создание docker-compose.yml**
   - Сервисы: PostgreSQL, Spring Boot приложение, Nginx
   - Настроены зависимости и сети
   - Используется `config/nginx.conf` для проксирования

10. **Добавление локализации для email шаблонов**
    - Созданы английские версии: `email-confirmation_en.html`, `password-reset_en.html`
    - Переименованы русские версии: `email-confirmation_ru.html`, `password-reset_ru.html`
    - Поддержка многоязычности в email уведомлениях

### 🚀 Как запустить приложение:

#### Способ 1: Docker Compose (рекомендуемый)
```bash
# Запуск всех сервисов одной командой
docker-compose up --build

# Приложение будет доступно на http://localhost:80
```

#### Способ 2: Ручной запуск (как в ТЗ)
```bash
# 1. Запустить PostgreSQL
docker run -d -p 5432:5432 --name postgres-db \
  -e POSTGRES_USER=jira \
  -e POSTGRES_PASSWORD=JiraRush \
  -e POSTGRES_DB=jira \
  postgres:15

# 2. Загрузить тестовые данные
Get-Content src/main/resources/data4dev/data.sql | docker exec -i postgres-db psql -U jira -d jira

# 3. Собрать приложение
mvn clean package -DskipTests

# 4. Запустить приложение
java -jar target/jira-1.0.jar --spring.profiles.active=prod

# Приложение будет доступно на http://localhost:8080
```

#### Способ 3: Только для разработки
```bash
# Запуск с профилем по умолчанию (без Docker)
mvn spring-boot:run

# Приложение будет доступно на http://localhost:8080
```

### 🔑 Данные для входа:
- **Email:** `admin@gmail.com`
- **Пароль:** `admin`

### 📊 База данных:
- **Одна БД PostgreSQL** (`postgres-db`) используется для всех профилей
- **Порт:** 5432
- **База:** jira
- **Пользователь:** jira
- **Пароль:** JiraRush

### 🌐 Доступные эндпоинты:
- **Основное приложение:** http://localhost:8080
- **Swagger API:** http://localhost:8080/doc
- **Nginx (если через docker-compose):** http://localhost:80

### 🛠️ Дополнительные возможности:
- **Теги задач:** REST API для управления тегами
- **Расчет времени:** Автоматический расчет времени выполнения задач
- **Локализация:** Поддержка русского и английского языков
- **Кэширование:** Использование Caffeine для повышения производительности
- **Безопасность:** OAuth2 интеграция с Google, GitHub, GitLab