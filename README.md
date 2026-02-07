# Zabbix

Monitoramento de ambiente

[ROADMAP](https://www.zabbix.com/roadmap)

---

## 🔎 O que é o Zabbix?

O **Zabbix** é uma ferramenta **open source de monitoramento**. Ele serve para acompanhar, em tempo real, a saúde e o desempenho de:

* Servidores (Linux, Windows)
* Aplicações
* Bancos de dados
* Redes (switches, roteadores)
* Containers, VMs, serviços cloud, etc.

Ele coleta métricas, gera **gráficos**, **dashboards** e dispara **alertas** quando algo sai do esperado (CPU alta, disco cheio, serviço fora do ar…).

---

## 🎯 Pra que o Zabbix serve na prática?

Em ambientes reais, o Zabbix é usado para:

* 📊 Monitorar CPU, memória, disco, rede
* 🚨 Receber alertas (email, Slack, Telegram, etc.)
* 📈 Analisar histórico e tendência de problemas
* 🧠 Antecipar falhas antes que virem incidentes
* 🛠 Centralizar o monitoramento de toda a infra

Ele é muito comum em **DevOps, SRE e Infra**.

---

## 🧱 Componentes principais do Zabbix

Quando você sobe o Zabbix, normalmente tem:

* **Zabbix Server** – núcleo do sistema
* **Banco de dados** – MySQL / PostgreSQL
* **Frontend Web** – interface gráfica (PHP)
* **Zabbix Agent** – instalado nos hosts monitorados (opcional em lab)

No Docker, tudo isso vira containers 🚀

---

## 🐳 Guia: Subindo o Zabbix com Docker (ambiente local)

### 📌 Pré-requisitos

* Docker
* Docker Compose

Verifique:

```bash
docker --version
docker compose version
```

---

## 📁 Estrutura básica

Crie uma pasta:

```bash
mkdir zabbix-docker && cd zabbix-docker
```

Crie o arquivo **docker-compose.yml**:

```yaml
version: '3.8'

services:
  mysql:
    image: mysql:8.0
    container_name: zabbix-mysql
    environment:
      MYSQL_ROOT_PASSWORD: root
      MYSQL_DATABASE: zabbix
      MYSQL_USER: zabbix
      MYSQL_PASSWORD: zabbix
    volumes:
      - mysql_data:/var/lib/mysql
    restart: unless-stopped

  zabbix-server:
    image: zabbix/zabbix-server-mysql:alpine-latest
    container_name: zabbix-server
    environment:
      DB_SERVER_HOST: mysql
      MYSQL_DATABASE: zabbix
      MYSQL_USER: zabbix
      MYSQL_PASSWORD: zabbix
    depends_on:
      - mysql
    ports:
      - "10051:10051"
    restart: unless-stopped

  zabbix-web:
    image: zabbix/zabbix-web-nginx-mysql:alpine-latest
    container_name: zabbix-web
    environment:
      DB_SERVER_HOST: mysql
      MYSQL_DATABASE: zabbix
      MYSQL_USER: zabbix
      MYSQL_PASSWORD: zabbix
      ZBX_SERVER_HOST: zabbix-server
      PHP_TZ: America/Sao_Paulo
    depends_on:
      - mysql
      - zabbix-server
    ports:
      - "8080:8080"
    restart: unless-stopped

volumes:
  mysql_data:
```

---

## ▶️ Subindo o ambiente

Execute:

```bash
make menu
```

Acompanhe os logs (opcional):

```bash
docker compose logs -f
```

---

## 🌐 Acessando o Zabbix

Abra o navegador:

```
http://localhost:8080
```

Credenciais padrão:

* **Usuário:** `Admin`
* **Senha:** `zabbix`

⚠️ *Admin com A maiúsculo*

---

## 🧪 Primeiro teste rápido

Depois de logado:

1. Vá em **Monitoring → Hosts**
2. O host **Zabbix server** já vem cadastrado
3. Aguarde alguns minutos e veja gráficos em **Monitoring → Latest data**

---

## 🚀 Próximos passos (se quiser evoluir)

* [Instalar **Zabbix Agent** na sua máquina](./docs/agent.md)
* [Instalar **Zabbix Agent** no container](./docs/container.md)
* [Criar alertas (Triggers)](./docs/triggers.md)
* [Integrar com Slack](./docs/slack.md)
* [Integrar com Telegram](./docs/telegram.md)
* [Monitorar containers Docker](./docs/monitor-docker.md)
* Ensinar a monitorar o próprio Docker
* [Simplificar ainda mais esse compose](./zabbix-docker/docker-compose.yml)
* [Criar dashboards personalizados](./docs/dashboards.md)
* [Criar templates](./docs/templates.md)
* Explicar alertas e triggers com exemplos reais
* [Usar em produção](./docs/prod.md)
* [Nomeclatura Servidor/Instância](./docs/nome-servidor.md)
* [AWS](./docs/aws.md)