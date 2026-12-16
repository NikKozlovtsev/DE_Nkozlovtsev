# Кэш Maven Central

Я создал Maven Remote `maven-central` с адресом `https://repo1.maven.org/maven2/`. Первый запрос JUnit 4.13.2 занял 0,675380 с, повторный — 0,010856 с. Оба раза получил 384 581 байт. Наличие файла в кэше я проверил в дереве и через [Storage API](cached.json).

В local я сам загружаю свои сборки. Remote получает зависимость из внешнего источника по запросу и сохраняет локальную копию.

![JUnit в maven-central-cache](cache.png)
