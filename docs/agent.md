# 🖥️ Instalando o Zabbix Agent na sua máquina (host local)

## 🔹 O que o Agent faz?

O **Zabbix Agent** coleta métricas da máquina (CPU, memória, disco, processos…) e envia para o **Zabbix Server**.

---

## 1️⃣ Instalar o Zabbix Agent

### Ubuntu / Debian

```bash
sudo apt update
sudo apt install zabbix-agent -y
```

Verifique:

```bash
zabbix_agentd --version
```

Resposta:

```bash
zabbix_agentd (daemon) (Zabbix) 5.0.17
Revision 0a4ac3dabc 18 October 2021, compilation time: Nov 19 2021 00:15:32

Copyright (C) 2021 Zabbix SIA
License GPLv2+: GNU GPL version 2 or later <http://gnu.org/licenses/gpl.html>.
This is free software: you are free to change and redistribute it according to
the license. There is NO WARRANTY, to the extent permitted by law.

Compiled with GnuTLS 3.7.2
Running with GnuTLS 3.7.3
```

---

## 2️⃣ Configurar o Agent

Edite o arquivo:

```bash
sudo vi /etc/zabbix/zabbix_agentd.conf
```

Pesquise por essas linhas estas linhas 👇


```ini
/Server=127.0.0.1
/ServerActive=127.0.0.1
/Hostname=Minha-Maquina
```

Utilizando a barra: / abre a opção de pesquisa.

⚠️ **Importante:**
Se o Zabbix Server estiver em Docker, `127.0.0.1` **não funciona**.
Use o IP da sua máquina (exemplo):

```ini
Server=192.168.0.100
ServerActive=192.168.0.100
```

Descubra o IP:

```bash
ip a
```

---

## 3️⃣ Subir o Agent

```bash
sudo systemctl restart zabbix-agent
sudo systemctl enable zabbix-agent
```

Resposta:

```bash
Synchronizing state of zabbix-agent.service with SysV service script with /lib/systemd/systemd-sysv-install.
Executing: /lib/systemd/systemd-sysv-install enable zabbix-agent
```

Teste:

```bash
systemctl status zabbix-agent
```

Porta usada:

```
10050
```

---

## 4️⃣ Cadastrar o host no Zabbix Web

No painel web:

1. **Configuration → Hosts**
2. **Create host**
3. Preencha:

   * **Host name:** `Minha-Maquina`
   * **Agent interface:** IP da máquina
4. **Templates → Add**

   * `Linux by Zabbix agent`
5. **Add**

Após alguns minutos → **Monitoring → Latest data** 🎉

---

