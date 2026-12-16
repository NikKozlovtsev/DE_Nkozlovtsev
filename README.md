# JFrog Artifactory

Две лабораторные работы по курсу «Инструменты промышленной разработки». В каталогах заданий лежат скрипты, вывод команд и снимки экрана.

[Условия и стартовые файлы](https://github.com/vladoky/artifactory-lab-students/tree/2d0aabcf80079340dd1a598292f8c48ec0d40d64)

## Запуск

Нужны Docker Compose, Bash, curl, jq, tar, shasum и Python 3. Команды запускаю из корня проекта.

```bash
# Создаю .env один раз, до первого запуска PostgreSQL
test -f .env || (umask 077; echo "POSTGRES_PASSWORD=$(openssl rand -hex 24)" > .env)
docker compose config -q
docker compose up -d
docker compose ps
./task02-health/check.sh
```

## ДЗ 1

- [task1](task01-run/) — запуск стенда
- [task2](task02-health/) — готовность API и интерфейса
- [task3](task03-login/) — сменить пароль администратора и проверить вход
- [task4](task04-repo-ui/) — создать локальный репозиторий Generic
- [task5](task05-repo-api/) — проверить тип репозитория через REST API
- [task6](task06-build-app/) — собрать и проверить архив myapp 1.0.0
- [task7](task07-upload/) — опубликовать архив 1.0.0 в myapp-local
- [task8](task08-ui-artifact/) — сверить контрольные суммы в интерфейсе
- [task9](task09-download/) — скачать и проверить содержимое архива
- [task10](task10-verify/) — сравнить SHA-256 до и после изменения файла
- [task11](task11-new-version/) — выпустить версию 1.0.1 рядом с 1.0.0
- [task12](task12-file-info/) — получить метаданные файла и список версий
- [task13](task13-pipe/) — извлечь уникальную SHA-256 конвейером Bash
- [task14](task14-checksum/) — проверить приём архива с верной и неверной суммой
- [task15](task15-aql/) — найти артефакт 1.0.0 запросом AQL

## ДЗ 2

- [pro1](pro01-cleanup/) — оставить две последние версии приложения
- [pro2](pro02-publish/) — автоматизировать публикацию и обратную проверку архива
- [pro3](pro03-deploy/) — развернуть последний релиз и проверить VERSION
- [pro4](pro04-permissions/) — проверить права developer на загрузку и удаление
- [pro5](pro05-secrets/) — проверить передачу пароля через окружение и netrc
- [pro6](pro06-remote/) — измерить загрузку JUnit через кэш Maven Central
- [pro7](pro07-virtual/) — проверить загрузку JUnit через виртуальный myapp-all
- [pro8](pro08-promotion/) — перенести проверенный архив из dev в prod без пересборки
- [pro9](pro09-pipeline/) — связать публикацию с деплоем и проверкой версии
- [pro10](pro10-ci/) — проверка и публикация в GitHub Actions

## Проверки

```bash
./pro10-ci/check.sh                       # локально, без сети и паролей
shellcheck task*/*.sh pro*/*.sh           # если установлен ShellCheck
actionlint .github/workflows/publish.yml  # если установлен actionlint
```

Для проверки на [стенде](http://localhost:8082/ui/) я сначала прохожу task3–task4. После pro1 старые версии удалены, поэтому для повтора task9–task15 нужно снова опубликовать обе сборки.

```bash
# В Bash
read -rs -p "Пароль admin: " ART_PASSWORD
export ART_PASSWORD
./task05-repo-api/list.sh
./task06-build-app/build.sh
./task07-upload/upload.sh
./task09-download/download.sh
./task10-verify/verify.sh
./task11-new-version/release.sh
./task14-checksum/checked-upload.sh
./task15-aql/search.sh
./pro09-pipeline/pipeline.sh 1.3.0
```
