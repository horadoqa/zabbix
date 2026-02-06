# 🔔 Integração com TELEGRAM

> Fluxo mental:
> Trigger → Action → Media type → Mensagem chega no Telegram

## 1️⃣ Criar um Bot no Telegram

No Telegram, procure por **@BotFather**.

Comandos:

```
/start
/newbot
```

* Nome do bot: `Zabbix Alerts`
* Username: `zabbix_alerts_bot`

👉 Ele vai te devolver um **TOKEN**, algo como:

```
123456789:AAHxxxxxxx
```

👉 **Guarde isso.**

---

## 2️⃣ Pegar o CHAT ID

Você precisa do **chat_id** para onde o alerta vai.

### Opção rápida

1. Inicie conversa com o bot
2. Envie qualquer mensagem (ex: `teste`)
3. No navegador, acesse:

```
https://api.telegram.org/bot<TOKEN>/getUpdates
```

Procure por:

```json
"chat":{"id":123456789}
```

📌 Esse número é o **CHAT ID**.

---

## 3️⃣ Configurar Media Type no Zabbix

No Zabbix Web:

**Administration → Media types → Telegram → Create**

Preencha:

* **Name:** Telegram
* **Type:** Script
* **Script name:** `telegram.sh`

📌 Esse script **já vem pronto** no Zabbix moderno (6.x+).

Em **Parameters**:

* `{ALERT.SENDTO}` → CHAT ID
* `{ALERT.SUBJECT}`
* `{ALERT.MESSAGE}`

Salve.

---

## 4️⃣ Criar Usuário ou adicionar mídia

**Administration → Users**

* Edite o usuário
* Aba **Media**
* Add:

  * Type: Telegram
  * Send to: `CHAT_ID`
  * Severity: marque todas
  * Enabled ✔️

---

## 5️⃣ Criar Action (regra de envio)

**Configuration → Actions → Trigger actions → Create action**

### Nome

```
Alertas Telegram
```

### Conditions

Exemplo:

* Trigger severity >= Warning

### Operations

* Send message to users: seu usuário
* Send only to: Telegram

Salve.

✅ **Pronto!**
Quando um Trigger disparar → mensagem chega no Telegram 📲

---

