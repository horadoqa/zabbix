# Opções para simplificar/otimizar o docker-compose

---

## 1️⃣ Centralizar variáveis com `.env` (principal ganho)

Crie um arquivo **`.env`** na mesma pasta:

```env
MYSQL_ROOT_PASSWORD=root
MYSQL_DATABASE=zabbix
MYSQL_USER=zabbix
MYSQL_PASSWORD=zabbix

TZ=America/Sao_Paulo
```

👉 Isso elimina repetição e facilita trocar senha/ambiente.

---

## 2️⃣ Usar `env_file` nos serviços

Assim você não precisa repetir variáveis em cada container.

---

## 3️⃣ Remover o que é implícito

* `depends_on` **não precisa listar tudo sempre**
* Nomes de serviços já viram **DNS automaticamente**
* Pode padronizar imagens e restart

---

# ✅ docker-compose.yml simplificado (recomendado)

```yaml
version: "3.9"

services:
  mysql:
    image: mysql:8.0
    container_name: zabbix-mysql
    env_file: .env
    volumes:
      - mysql_data:/var/lib/mysql
    restart: unless-stopped

  zabbix-server:
    image: zabbix/zabbix-server-mysql:alpine-latest
    container_name: zabbix-server
    env_file: .env
    environment:
      DB_SERVER_HOST: mysql
    depends_on:
      - mysql
    ports:
      - "10051:10051"
    restart: unless-stopped

  zabbix-web:
    image: zabbix/zabbix-web-nginx-mysql:alpine-latest
    container_name: zabbix-web
    env_file: .env
    environment:
      DB_SERVER_HOST: mysql
      ZBX_SERVER_HOST: zabbix-server
      PHP_TZ: ${TZ}
    depends_on:
      - zabbix-server
    ports:
      - "8080:8080"
    restart: unless-stopped

  zabbix-agent:
    image: zabbix/zabbix-agent:alpine-latest
    container_name: zabbix-agent
    environment:
      ZBX_HOSTNAME: container-agent
      ZBX_SERVER_HOST: zabbix-server
    depends_on:
      - zabbix-server
    restart: unless-stopped

volumes:
  mysql_data:
```

---

## 🧠 O que melhorou de verdade

✔️ Menos duplicação
✔️ Troca de senha sem mexer no compose
✔️ Mais legível
✔️ Pronto para versionar
✔️ Fácil de adaptar para **dev / prod**

---

## 🔥 Quer deixar ainda mais profissional?

Posso te mostrar:

* uso de **profiles** (`docker compose --profile`)
* separar **agent opcional**
* healthcheck no MySQL/Zabbix
* versão **production hardening**
* integrar isso direto com o **Makefile**

Se quiser, diz como você pretende usar (lab, prod, estudo, empresa) que eu ajusto fino 👌
