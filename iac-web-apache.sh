#!/bin/bash

echo "Atualizando o servidor Linux"
apt-get update
apt-get upgrade -y

echo "Instalando o Apache"
apt-get install apache2 -y

echo "Instalando o unzip"
apt-get install unzip -y

echo "Baixando e copiando os arquivos da aplicação"
cd /tmp
wget https://github.com/LuccasGarcia/poc-script-web-apache/assets/linux-site-dio-main.zip
unzip linux-site-dio-main.zip
cd linux-site-dio-main
cp -R * /var/www/html/