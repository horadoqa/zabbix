# 🧱 Arquitetura básica (o que vamos montar)

![Image](https://d2908q01vomqb2.cloudfront.net/972a67c48192728a34979d9a35164c1295401b71/2022/03/10/AWS-CW-Grafana15-Page-1-5.jpg)

![Image](https://miro.medium.com/v2/resize%3Afit%3A1358/format%3Awebp/1%2A5lB4OvoA845rva4N0pCQbw.jpeg)

![Image](https://miro.medium.com/1%2AhtGbrgcp8qaN_a_jl5rYJQ.png)

```
Zabbix Server
   |
   └── AWS CloudWatch API
         ├─ EC2
         ├─ RDS
         ├─ ELB / ALB
         └─ EBS
```

👉 **Sem agent**
👉 Usa **API da AWS (CloudWatch)**
👉 Ideal para serviços gerenciados

---

# 1️⃣ Criar usuário ou role IAM (recomendado)

## ✅ Melhor prática

* EC2 com Zabbix → **IAM Role**
* Zabbix fora da AWS → **IAM User**

Vou mostrar com **IAM User** (mais comum).

---

## 1.1 Criar policy IAM

AWS → **IAM → Policies → Create policy (JSON)**

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "cloudwatch:GetMetricData",
        "cloudwatch:ListMetrics",
        "ec2:DescribeInstances",
        "ec2:DescribeVolumes",
        "ec2:DescribeRegions",
        "rds:DescribeDBInstances",
        "elasticloadbalancing:DescribeLoadBalancers",
        "elasticloadbalancing:DescribeTargetGroups"
      ],
      "Resource": "*"
    }
  ]
}
```

Nome sugerido:

```
ZabbixCloudWatchReadOnly
```

---

## 1.2 Criar usuário IAM

IAM → Users → Create user

* Nome: `zabbix-monitoring`
* Access type: **Programmatic access**
* Attach policy: `ZabbixCloudWatchReadOnly`

Guarde:

* **Access Key**
* **Secret Key**

---

# 2️⃣ Configurar o Template AWS no Zabbix

O Zabbix **já vem com templates prontos** 🎯

## Templates principais:

* **Template AWS EC2**
* **Template AWS RDS**
* **Template AWS ELB**
* **Template AWS by HTTP**

📌 O mais usado:

```
Template AWS EC2 by HTTP
```

---

## 2.1 Criar Host AWS no Zabbix

Zabbix Web → **Configuration → Hosts → Create host**

### Aba Host

* Host name: `AWS-EC2`
* Groups: `Cloud / AWS`

---

### Aba Macros (🔑 parte crítica)

Adicione:

```
{$AWS.ACCESS.KEY} = AKIAxxxx
{$AWS.SECRET.KEY} = xxxxxxxxx
{$AWS.REGION}     = us-east-1
```

💡 Se quiser multi-região:

```
{$AWS.REGION} = us-east-1,us-west-2
```

---

### Aba Templates

Adicione:

```
Template AWS EC2 by HTTP
```

Salve.

---

# 3️⃣ O que o Zabbix começa a monitorar

Automaticamente (via LLD):

✔️ EC2 Instances
✔️ CPU Utilization
✔️ Network In / Out
✔️ Status Check Failed
✔️ EBS I/O
✔️ Estado da instância

Tudo **sem agent**.

---

# 4️⃣ Triggers prontas (exemplos reais)

### 🚨 EC2 com problema

```
StatusCheckFailed > 0
```

---

### 🔥 CPU alta

```
avg(CPUUtilization,5m) > 80
```

---

### 📴 Instância parada

```
InstanceState != running
```

---

# 5️⃣ Boas práticas (experiência de produção)

### 🔐 Segurança

✔️ Use IAM com mínimo privilégio
✔️ Nunca commite Access Key
✔️ Prefira **IAM Role** se o Zabbix estiver na AWS

---

### 🏷️ Tags no Zabbix (ESSENCIAL)

No host:

```
cloud: aws
service: ec2
env: prod
region: us-east-1
```

Isso permite:

* Actions diferentes
* Dashboards filtrados
* Alertas inteligentes

---

# 6️⃣ Monitorar RDS / ELB / outros serviços

Repete o mesmo padrão:

| Serviço | Template                 |
| ------- | ------------------------ |
| RDS     | Template AWS RDS by HTTP |
| ELB     | Template AWS ELB by HTTP |
| EBS     | Template AWS EBS by HTTP |

Mesmo IAM, mesmas macros.

---

# 7️⃣ Quando usar Agent + API juntos

👉 **Cenário ideal**

* API → visão cloud (status, rede, health)
* Agent → visão OS (disco, processos, logs)

Resultado: **observabilidade completa** 👌

---

# 📌 Checklist rápido

✔️ IAM criado
✔️ Policy mínima
✔️ Template oficial
✔️ Macros configuradas
✔️ Tags no host
✔️ Triggers prontas

---

## Quer o próximo nível?

Posso te mostrar:

* Zabbix + **AWS multi-account**
* IAM Role (sem access key)
* Alertas por **Tag da AWS**
* Monitorar **Auto Scaling Groups**
* Custo AWS + Zabbix
