# 🐳 Formas de monitorar Docker no Zabbix

## 🟢 Opção 1 — Docker via Zabbix Agent (recomendada)

👉 **Mais completa, oficial e escalável**

![Image](https://miro.medium.com/v2/resize%3Afit%3A2000/1%2Ah1MYqh2M45luW8x0nPJ1jw.png)

![Image](https://miro.medium.com/1%2AvssUE-znjV0e6G3xnJ3zQQ.png)

![Image](https://www.researchgate.net/publication/315724481/figure/fig1/AS%3A481838650138624%401491890694707/Docker-container-monitoring-and-decision-making-approach.png)

### O que você monitora

* Containers **UP / DOWN**
* CPU / memória por container
* I/O de disco
* Rede
* Quantidade de containers
* Status do Docker daemon

---

### 1️⃣ Pré-requisitos

* Docker instalado
* Zabbix Agent **2** (importante!)
* Acesso ao socket:

```
/var/run/docker.sock
```

---

### 2️⃣ Habilitar Docker no Zabbix Agent 2

Edite o arquivo:

```bash
/etc/zabbix/zabbix_agent2.conf
```

Garanta:

```ini
Plugins.Docker.Endpoint=unix:///var/run/docker.sock
```

Depois:

```bash
systemctl restart zabbix-agent2
```

⚠️ O usuário `zabbix` precisa ter acesso ao socket:

```bash
usermod -aG docker zabbix
```

(Logout/login ou restart do agent)

---

### 3️⃣ Importar template oficial

No Zabbix Web:

**Configuration → Templates → Import**

Use o template:

```
Template App Docker
```

📌 Ele já vem por padrão no Zabbix 6+.

---

### 4️⃣ Associar o template ao host

**Configuration → Hosts → seu host → Templates**

* Adicione: **Template App Docker**

✔️ Pronto. O Zabbix começa a descobrir os containers automaticamente.

---

## 🟡 Opção 2 — Monitorar containers individualmente

👉 Útil quando você quer algo bem específico

### Exemplos de checks

* Container rodando:

```bash
docker inspect -f '{{.State.Running}}' meu_container
```

* Healthcheck:

```bash
docker inspect -f '{{.State.Health.Status}}' meu_container
```

Com `UserParameter` no agent:

```ini
UserParameter=docker.container.running[*],docker inspect -f '{{.State.Running}}' $1
```

---

## 🔴 Opção 3 — cAdvisor + Zabbix

👉 Mais complexa, só vale se já existir

![Image](https://learncloudnative.com/assets/posts/img/cadvisor-ui.png)

![Image](https://media.licdn.com/dms/image/v2/D5612AQH-1cPNdVSiLQ/article-cover_image-shrink_720_1280/B56ZdMIjyqHoAM-/0/1749329002343?e=2147483647\&t=vUMCiBcaicor01a0IiJbSOOWCf8MqLCyLSqaDBTx9nY\&v=beta)

![Image](https://miro.medium.com/v2/resize%3Afit%3A1200/1%2ABmMry9z3Y8LLRoKgbIRi1Q.png)

* cAdvisor coleta métricas
* Zabbix consome via HTTP/Prometheus

📌 Hoje em dia, o **Agent 2 já resolve tudo** — eu só recomendo essa se você já usa Prometheus.

---

# 🚨 Triggers úteis para Docker

### Container parado

```text
last(/Docker/docker.container.status[{#CONTAINER.NAME}])<>1
```

---

### Uso de CPU alto

```text
avg(/Docker/docker.container.cpu.util[{#CONTAINER.NAME}],5m) > 80
```

---

### Memória quase cheia

```text
last(/Docker/docker.container.mem.usage[{#CONTAINER.NAME}]) > 90
```

---

### Docker daemon fora

```text
last(/Docker/docker.ping)=0
```

---

# 🧠 Boas práticas (experiência real)

✔️ Use **Agent 2**
✔️ Templates oficiais
✔️ Tags nos triggers (`service: docker`)
✔️ Recovery expressions
✔️ Não crie trigger por container manualmente — use **LLD**

---

## Quer algo mais específico?

Posso te ajudar a:

* Monitorar **docker compose**
* Criar alertas só para containers críticos
* Ignorar containers temporários
* Monitorar **Zabbix rodando em Docker**
* Integrar alertas Docker → Telegram/Slack (bonito 😄)

Me diz como está seu ambiente que eu adapto certinho 👌
