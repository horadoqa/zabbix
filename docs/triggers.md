# Criar alertas (Triggers)

Boa — agora entramos no **coração do Zabbix** 😄
Vou te explicar **como criar alertas (Triggers)** de forma **prática**, do zero, e com exemplos reais.

---

## O que é um Trigger no Zabbix

Um **Trigger** é uma **expressão lógica** que avalia dados coletados (**Items**) e decide:

* 🟢 OK (normal)
* 🔴 PROBLEM (alerta)

> **Item coleta dado → Trigger avalia → Evento é gerado → Ação envia alerta**

---

## Caminho no Zabbix Web

1. Acesse o Zabbix
2. Vá em
   **Configuration → Hosts**
3. Clique no **host**
4. Aba **Triggers**
5. Clique em **Create trigger**

---

## Campos principais (importantes mesmo)

### 🔹 Name

Nome do alerta (seja claro!):

```
CPU acima de 80%
```

---

### 🔹 Severity

Gravidade do problema:

* Not classified
* Information
* Warning
* Average
* High
* Disaster

💡 Exemplo comum:

* CPU alta → **Average**
* Serviço parado → **High**
* Banco fora → **Disaster**

---

### 🔹 Expression (parte mais importante)

Aqui você define **a regra do alerta**.

Clique em **Add** → selecione:

* Host
* Item
* Função
* Parâmetro

---

## Exemplos práticos de Triggers

---

### ✅ CPU acima de 80%

Item:
`CPU utilization`

Expressão:

```text
last(/MeuHost/system.cpu.util) > 80
```

➡️ Se o último valor for maior que 80%, dispara.

---

### ✅ Memória livre abaixo de 20%

```text
last(/MeuHost/vm.memory.size[pavailable]) < 20
```

---

### ✅ Serviço parado (ex: Apache)

Item:
`net.tcp.service[http]`

Expressão:

```text
last(/MeuHost/net.tcp.service[http])=0
```

0 = serviço indisponível

---

### ✅ Host sem responder (ping)

Item:
`icmpping`

Expressão:

```text
max(/MeuHost/icmpping,5m)=0
```

Se não respondeu ping nos últimos 5 minutos → alerta.

---

### ✅ Disco quase cheio (menos de 10%)

```text
last(/MeuHost/vfs.fs.size[/,pused]) > 90
```

---

## Evitando falsos alertas (MUITO IMPORTANTE)

### 🔹 Usar média ao invés de último valor

```text
avg(/MeuHost/system.cpu.util,5m) > 80
```

Só alerta se ficar alto por 5 minutos.

---

### 🔹 Usar contagem

```text
count(/MeuHost/icmpping,5m,"eq",0) > 3
```

Evita alertas por falhas momentâneas.

---

## Recovery expression (opcional, mas profissional)

Define quando o alerta **volta ao normal**.

Exemplo:

```text
avg(/MeuHost/system.cpu.util,5m) < 70
```

Evita “pisca-pisca” de alerta.

---

## Tags (recomendado)

Use tags para organizar alertas e ações:

```
service: cpu
environment: prod
```

Isso facilita **Actions** depois.

---

## Testar o Trigger

Depois de criar:

1. Vá em **Monitoring → Problems**
2. Force a condição (ex: estressar CPU)
3. Veja se o alerta aparece

---

## Próximos passos  🚀

Triggers **não enviam alerta sozinhas**.

Você ainda precisa:

* **Actions** (email, Telegram, Slack, etc.)
* **Media types**
* **Usuários**
* 🔔 Como enviar alerta por **Telegram**
* 📧 Email
* 📊 Triggers prontas para **Zabbix Docker**
* 🧠 Boas práticas de severidade