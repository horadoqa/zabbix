# 🐳 Instalando Zabbix Agent em OUTRO CONTAINER (Docker)

Agora a parte legal 😎

---

## 1️⃣ Adicionar o Agent no `docker-compose.yml`

No mesmo compose do Zabbix, adicione este serviço:

```yaml
  zabbix-agent:
    image: zabbix/zabbix-agent:alpine-latest
    container_name: zabbix-agent
    environment:
      ZBX_HOSTNAME: container-agent
      ZBX_SERVER_HOST: zabbix-server
    depends_on:
      - zabbix-server
    restart: unless-stopped
```

📌 **O que isso faz:**

* `ZBX_HOSTNAME` → nome que aparecerá no Zabbix
* `ZBX_SERVER_HOST` → nome do container do Zabbix Server
* Comunicação ocorre pela **rede interna do Docker**

---

## 2️⃣ Subir o novo container

```bash
docker compose up -d
```

Verifique:

```bash
docker ps
```

---

## 3️⃣ Adicionar o container como Host no Zabbix

No painel web:

1. **Configuration → Hosts → Create host**
2. Preencha:

   * **Host name:** `container-agent`
   * **Agent interface**

     * IP: pode usar qualquer valor (ex: `zabbix-agent`)
3. **Templates**

   * `Linux by Zabbix agent`
4. **Add**

⏱ Em 1–2 minutos o status fica **verde**.

---

# 🧪 Testes rápidos

### Ver logs do Agent (container)

```bash
docker logs zabbix-agent
```

### Ver se o Server enxerga o Agent

```bash
docker logs zabbix-server | grep agent
```

---

# 🧠 Dicas importantes (mundo real)

✔ Para **Docker**, sempre use:

```text
ZBX_SERVER_HOST = nome do serviço
```

❌ Não use IP fixo de container

✔ Para **host físico**, sempre confirme firewall:

```bash
sudo ufw allow 10050
```

---

# 🚀 Próximos passos

* Monitorar **containers Docker automaticamente**
* Criar **alertas reais** (CPU, memória, disco)
* Usar **Zabbix Agent 2** (mais moderno)
* Monitorar serviços (Nginx, MySQL, APIs)

