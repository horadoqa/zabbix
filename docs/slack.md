# 💬 Integração com SLACK

> Fluxo mental:
> Trigger → Action → Media type → Mensagem chega no Slack

## 1️⃣ Criar Incoming Webhook no Slack

No Slack:

1. **Apps → Build**
2. Crie um app
3. Ative **Incoming Webhooks**
4. Gere o webhook

Vai ficar algo assim:

```
https://hooks.slack.com/services/T000/B000/XXXX
```

---

## 2️⃣ Criar Media Type no Zabbix

**Administration → Media types → Create**

* **Name:** Slack
* **Type:** Webhook
* **Script:** Slack (já vem pronto no Zabbix)

### Parâmetros:

* `webhook_url` → URL do Slack
* `message` → `{ALERT.MESSAGE}`
* `subject` → `{ALERT.SUBJECT}`

Salve.

---

## 3️⃣ Configurar usuário

**Administration → Users → Media**

* Type: Slack
* Send to: (pode deixar em branco ou nome do canal)
* Severity: marque as desejadas

---

## 4️⃣ Action para Slack

Crie uma nova Action ou reutilize:

**Operations**

* Send message to users
* Send only to: Slack

---

# 🧪 Testar integração

No Zabbix:

* **Administration → Media types**
* Clique em **Test**

Ou force um Trigger (ex: parar um container).

---

# 🧠 Boas práticas (vale ouro)

✔️ Use **Tags nos Triggers**
✔️ Separe Actions por severidade
✔️ Telegram → alertas críticos
✔️ Slack → alertas operacionais
✔️ Use **Recovery message** (avisa quando normaliza)

---

## Quer ir além?

Posso te entregar:

* 📜 **Mensagem customizada** (bonita, com emojis)
* 🐳 Alertas específicos para **Zabbix Docker**
* 🚦 Alertas diferentes para **dev / prod**
* 🔕 Silenciar alertas fora do horário

Me diz qual você quer que eu aprofundo 👌
