# 🌩️ Visão geral: Zabbix na Cloud

![Image](https://media.licdn.com/dms/image/v2/D5612AQEINPgvwOKVCw/article-inline_image-shrink_1000_1488/article-inline_image-shrink_1000_1488/0/1706197802902?e=2147483647\&t=FtKmc6o6Z1V8UlI2FWa8WJ-jBerCzSdw8IPAHo8-a4Y\&v=beta)

![Image](https://camo.githubusercontent.com/87e2d45c5f2f9a569f02b442d3591da6ed4c22a80715fcbd23f74b2c2e0a7682/687474703a2f2f63646e2d616b2e662e73742d686174656e612e636f6d2f696d616765732f666f746f6c6966652f742f7473756261756161612f32303137303132322f32303137303132323233343231392e706e67)

![Image](https://newserverlife.com/upload/iblock/341/zabbix_nsl.jpg)

![Image](https://user-images.githubusercontent.com/10071498/27811911-8601d08e-609d-11e7-95a5-bb3eb76cdab0.png)

O Zabbix pode monitorar cloud de **3 formas principais** (que normalmente se combinam):

1️⃣ **Agent dentro da VM**
2️⃣ **APIs nativas da cloud (sem agent)**
3️⃣ **Auto discovery + automação**

---

# 🧠 Arquitetura típica

```
Zabbix Server
   |
   +-- Zabbix Agent (EC2 / VM / Compute Engine)
   |
   +-- Cloud API (AWS / Azure / GCP)
```

👉 Você monitora:

* Infra (VMs, discos, rede)
* Serviços cloud (RDS, Load Balancer, etc.)
* Custos / consumo (em alguns cenários)
* Containers (ECS, AKS, GKE)

---

# ☁️ Opção 1 — Zabbix Agent nas VMs (mais comum)

Funciona igual on-premise.

### Como identifica cada instância?

* Hostname definido no agent
* Tags e macros no Zabbix
* IP privado ou DNS interno

Exemplo de hostname:

```
prd-api-backend-01
```

📌 Mesmo que a VM seja recriada, **o nome lógico permanece**.

---

### Boas práticas

✔️ Agent via **user-data / cloud-init**
✔️ Auto Registration habilitado
✔️ Templates padrão por tipo de VM

---

# 🔌 Opção 2 — Monitorar via API da Cloud (sem agent)

Aqui entra o poder real da cloud 💥

---

## 🟧 AWS (CloudWatch)

![Image](https://miro.medium.com/1%2AhtGbrgcp8qaN_a_jl5rYJQ.png)

![Image](https://d2908q01vomqb2.cloudfront.net/761f22b2c1593d0bb87e0b606f990ba4974706de/2024/06/21/figure-1-1.png)

Você monitora:

* EC2 (CPU, Network, Status)
* RDS
* ELB / ALB
* S3
* Lambda

### Como funciona

* Zabbix consome métricas do **CloudWatch**
* Usa **Access Key + Secret**
* Não precisa agent na VM

📌 Ideal para:

* Serviços gerenciados
* Ambientes restritos

---

## 🟦 Azure (Azure Monitor)

![Image](https://opengraph.githubassets.com/7c512a0896f3695f0fc49ed47b777dcaf6ef481ca9973f89b83f34ca41c91b5b/digiaiiris/zabbix-azure-monitoring)

![Image](https://learn.microsoft.com/en-us/azure/azure-monitor/fundamentals/media/enterprise-monitoring-architecture/architecture-diagram.png)

Você monitora:

* Virtual Machines
* App Services
* SQL Azure
* Load Balancer

Usa:

* Tenant ID
* Client ID
* Secret
* Subscription ID

---

## 🟨 GCP (Cloud Monitoring)

![Image](https://image.slidesharecdn.com/gcp-monitoring-public-v24-160902090945/75/Google-Cloud-Platform-monitoring-with-Zabbix-18-2048.jpg)

![Image](https://storage.googleapis.com/gweb-cloudblog-publish/images/2_GKE_metric_data_collection.max-1000x1000.jpg)

Você monitora:

* Compute Engine
* Cloud SQL
* Load Balancer
* Storage

Usa:

* Service Account
* JSON Key

---

# 🔁 Opção 3 — Auto Discovery & Auto Registration (escala real)

### Auto Registration (Agent)

Quando uma VM sobe:

* Agent inicia
* Se registra
* Recebe template automaticamente

Regra típica:

```
Se HostMetadata contém "prd"
→ Template Linux Prod
→ Group: Production
```

---

### Descoberta via API

Zabbix descobre automaticamente:

* Novas instâncias
* Remove instâncias deletadas
* Atualiza tags

📌 Muito usado em **autoscaling**.

---

# 🏷️ Tags e Macros (ESSENCIAL em cloud)

Cloud sem tags = caos 😅

Exemplo de tags no host:

```
env: prod
cloud: aws
region: us-east-1
service: api
```

Isso permite:

* Alertas diferentes por ambiente
* Dashboards por região
* Silenciar dev fora do horário

---

# 🚨 Alertas inteligentes em cloud

Exemplos:

### EC2 parada

```
StatusCheckFailed > 0
```

### VM sem agent

```
Zabbix agent unreachable
```

### CPU alta (API)

```
avg(cpu.utilization,5m) > 80
```

---

# 🔐 Segurança (muito importante)

✔️ Use **IAM com mínimo privilégio**
✔️ Nunca coloque credenciais hardcoded
✔️ Prefira **roles / managed identity**
✔️ Separe contas (prod / dev)

---

# 📌 Comparativo rápido

| Item                 | Agent | API              |
| -------------------- | ----- | ---------------- |
| Métricas detalhadas  | ✅     | ⚠️               |
| Serviços gerenciados | ❌     | ✅                |
| Dependência de VM    | ✅     | ❌                |
| Custo                | Baixo | Pode gerar custo |

👉 **Melhor prática:** usar **os dois juntos**.

---

# 🧠 Arquitetura recomendada (real)

✔️ Agent nas VMs
✔️ API para serviços cloud
✔️ Auto Registration
✔️ Tags bem definidas
✔️ Templates oficiais

---

## Quer aprofundar?

Posso te mostrar:

* Zabbix + **AWS na prática** (IAM + Template)
* Zabbix em **EKS / AKS / GKE**
* Monitorar **autoscaling**
* Zabbix multi-account
* Desenhar uma **arquitetura enterprise**

Me diz qual cloud você usa hoje (AWS, Azure ou GCP) que eu vou direto ao ponto 👌
