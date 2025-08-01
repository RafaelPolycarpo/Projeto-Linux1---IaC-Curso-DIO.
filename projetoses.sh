#!/bin/bash
echo "criando diretórios..."

mkdir /rafael
mkdir /kauane
mkdir /gabriela

echo "criando grupos de usuários..."

groupadd GRP_FIN
groupadd GRP_CLK
groupadd GRP_CLG

echo "criando usuários..."

useradd rafael -m -s /bin/bash -p $(openssl passwd 3575) -G GRP_FIN
useradd estagiarior -m -s /bin/bash -p $(openssl passwd 3575) -G GRP_FIN

useradd kauane -m -s /bin/bash -p $(openssl passwd 3575) -G GRP_CLK
useradd estagiariok -m -s /bin/bash -p $(openssl passwd 3575) -G GRP_CLK

useradd gabriela -m -s /bin/bash -p $(openssl passwd 3575) -G GRP_CLG
useradd estagiariog -m -s /bin/bash -p $(openssl passwd 3575) -G GRP_CLG

echo "adicionando usuários aos grupos..."

chown rafael:GRP_FIN /rafael
chown kauane:GRP_CLK /kauane
chown gabriela:GRP_CLG /gabriela

chmod 777 /rafael
chmod 770 /kauane
chmod 770 /gabriela

echo "fim..."
