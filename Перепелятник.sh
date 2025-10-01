#!/bin/bash

echo "Начало выполнения скрипта..."

echo "1. Создание testfile.sh..."
cat > testfile.sh << 'EOF'
#!/bin/bash
# Тестовый скрипт
echo "Hello from test script!"
ls -la
EOF
chmod +x testfile.sh

echo -e "\n2. Содержимое текущего каталога:"
ls -la

echo -e "\n3. Системная информация:"
echo "Версия ядра: $(uname -r)"
echo "Полная информация: $(uname -a)"

echo -e "\n4. Смена каталога на /tasks/template..."
mkdir -p /tasks/template
cd /tasks/template
echo "Текущий каталог: $(pwd)"

echo -e "\n5. Информация о пользователе:"
echo "Имя пользователя: $(whoami)"
echo "ID пользователя: $(id -u)"

echo -e "\n6. Загрузка страницы fa.ru..."
curl -s -L "https://fa.ru" -o "Перепелятник.txt" --connect-timeout 10
echo "Страница сохранена в Перепелятник.txt"

echo -e "\n Конец"