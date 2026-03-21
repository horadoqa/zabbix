# 1️⃣ Instalar o Zabbix Agent

## Ubuntu 22.04 / Debian

### Adiciona o repositório do Zabbix

```bash
cd install-agent
```

### Instala o repositório para Ubuntu 22.04

```bash
wget https://repo.zabbix.com/zabbix/7.4/release/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest_7.4+ubuntu22.04_all.deb
sudo dpkg -i zabbix-release_latest_7.4+ubuntu22.04_all.deb
sudo apt update
```

### Instalar o agent

```bash
sudo apt update
sudo apt install zabbix-agent2 -y
```

## Ubuntu atualizado / Debian

### Adiciona o repositório do Zabbix

```bash
cd install-agent
```

### Adiciona o repositório do Zabbix

```bash
wget https://repo.zabbix.com/zabbix/7.4/release/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest_7.4+ubuntu24.04_all.deb
sudo dpkg -i zabbix-release_latest_7.4+ubuntu24.04_all.deb
```

### Instalar o agent

```bash
sudo apt update
sudo apt install zabbix-agent2 -y
```

Verifique:

```bash
zabbix_agent2 --version
```

Resposta:

```bash
zabbix_agent2 (Zabbix) 7.4.8
Revision 6b0f6b25da0 13 March 2026, compilation time: Mar 13 2026 09:38:02, built with: go1.24.10
Plugin communication protocol version is 6.4.0

Copyright (C) 2026 Zabbix SIA
License AGPLv3: GNU Affero General Public License version 3 <https://www.gnu.org/licenses/>.
This is free software: you are free to change and redistribute it according to
the license. There is NO WARRANTY, to the extent permitted by law.

This product includes software developed by the OpenSSL Project
for use in the OpenSSL Toolkit (http://www.openssl.org/).

Compiled with OpenSSL 3.0.2 15 Mar 2022
Running with OpenSSL 3.0.2 15 Mar 2022

We use the library Eclipse Paho (eclipse/paho.mqtt.golang), which is
distributed under the terms of the Eclipse Distribution License 1.0 (The 3-Clause BSD License)
available at https://www.eclipse.org/org/documents/edl-v10.php

We use the library go-modbus (goburrow/modbus), which is
distributed under the terms of the 3-Clause BSD License
available at https://github.com/goburrow/modbus/blob/master/LICENSE
```

---

## 2️⃣ Configurar o Agent

Edite o arquivo:

```bash
sudo vi /etc/zabbix/zabbix_agent2.conf
```

Pesquise por essas linhas estas linhas 👇


```ini
Server=127.0.0.1          # mude para: Server=localhost
ServerActive=127.0.0.1    # mude para: ServerActive=localhost
Hostname=DESKTOP-059018K  # nome que aparecerá no Zabbix
```

> Utilizando a barra: / abre a opção de pesquisa.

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
sudo systemctl enable zabbix-agent2
sudo systemctl start zabbix-agent2
sudo systemctl status zabbix-agent2
```

Resposta:

```bash
● zabbix-agent2.service - Zabbix Agent 2
     Loaded: loaded (/lib/systemd/system/zabbix-agent2.service; enabled; vendor preset: enabled)
     Active: active (running) since Sat 2026-03-21 09:15:53 -03; 6min ago
   Main PID: 9008 (zabbix_agent2)
      Tasks: 13 (limit: 9433)
     Memory: 13.8M
     CGroup: /system.slice/zabbix-agent2.service
             └─9008 /usr/sbin/zabbix_agent2 -c /etc/zabbix/zabbix_agent2.conf

Mar 21 09:15:53 DESKTOP-059018K systemd[1]: Started Zabbix Agent 2.
Mar 21 09:15:53 DESKTOP-059018K zabbix_agent2[9008]: Starting Zabbix Agent 2 (7.4.8)
Mar 21 09:15:53 DESKTOP-059018K zabbix_agent2[9008]: Zabbix Agent2 hostname: [Zabbix server]
Mar 21 09:15:53 DESKTOP-059018K zabbix_agent2[9008]: Press Ctrl+C to exit.
```

Porta usada:

```
10050
```

### Verificar as informações no arquivo de configuração

```bash
grep -E "^Server|^ServerActive|^Hostname" /etc/zabbix/zabbix_agent2.conf
```

Server=localhost
ServerActive=localhost
Hostname=Desktop-059018K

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

### Cadastre no Zabbix:

- Configuration → Hosts → Create host
- Host name: DESKTOP-059018K
- Interface → Agent: IP 127.0.0.1 ou DNS host.docker.internal, porta 10050
- Template: Linux by Zabbix agent