# 🧠 Como o Zabbix identifica cada servidor

No Zabbix, cada máquina é um **Host**.
Ele é identificado principalmente por **3 coisas**:

## 1️⃣ Host name (ID interno)

* Identificador **único**
* Usado em triggers, items, ações
* **Não deve mudar com frequência**

Exemplo:

```
prod-app-01
```

📌 Esse é o nome mais importante tecnicamente.

---

## 2️⃣ Visible name (nome amigável)

* Nome que aparece na interface
* Pode ser mais descritivo
* Pode mudar sem quebrar nada

Exemplo:

```
App Server 01 (Produção)
```

---

## 3️⃣ Interface / IP / DNS

* Define **como o Zabbix se conecta**
* Pode ser:

  * IP fixo
  * DNS
  * Nome interno (cloud)

Exemplo:

```
prod-app-01.internal
```

---

# 🏷️ Padrão de nomenclatura (boas práticas)

Uma boa nomenclatura responde 4 perguntas:

1. Ambiente
2. Função
3. Sistema
4. Número

### Exemplo recomendado

```
<ambiente>-<sistema>-<função>-<número>
```

### Exemplos reais

```
prd-zbx-db-01
prd-zbx-app-01
hml-api-backend-02
dev-web-frontend-01
```

---

# 🌍 Em ambientes cloud / autoscaling

### O que NÃO usar

❌ IP no nome
❌ Nome aleatório
❌ Hostname da cloud (muda muito)

### O que usar

✔️ Nome lógico
✔️ Tags para complementar
✔️ Macros para diferenciar

---

## Exemplo com Tags (muito importante)

No host:

```
env: prod
service: api
role: backend
region: us-east-1
```

Isso permite:

* Ações diferentes
* Dashboards por ambiente
* Alertas filtrados

---

# ⚙️ Como o host é criado na prática

## 🔹 Manual

**Configuration → Hosts → Create host**

---

## 🔹 Auto Registration (muito usado)

* Agent se registra automaticamente
* Nome vem de:

```ini
HostnameItem=system.hostname
```

Ou definido no agent:

```ini
Hostname=prd-api-01
```

---

## 🔹 Descoberta (LLD / Network Discovery)

* Usado pra IPs dinâmicos
* Pode renomear automaticamente

---

# 🧩 Dica de ouro (infra grande)

### Use Macros no Host

```text
{$ENV}=prod
{$APP}=api
```

E o hostname:

```
{$ENV}-{$APP}-01
```

---

# 🚨 Impacto nos alertas

Uma boa nomenclatura garante:

* Alertas claros
* Menos erro humano
* Facilidade de troubleshooting
* Escalabilidade

Exemplo de alerta ruim:

```
CPU alta em ip-172-31-45-22
```

Exemplo bom:

```
CPU alta em prd-api-backend-02
```

---

## 📌 Resumo rápido

✔️ **Host name** = ID técnico
✔️ **Visible name** = nome amigável
✔️ **Tags + macros** complementam
✔️ Padrão consistente > nome bonito
✔️ Nunca use IP como identidade

---

Se quiser, posso:

* montar um **padrão oficial de nomenclatura** pra sua empresa
* mostrar **exemplo real com Auto Registration**
* explicar **Zabbix + Cloud (AWS/Azure/GCP)**
* ou adaptar isso pra **containers / Kubernetes**

Me diz como é sua infra hoje que eu deixo redondo 👌
