
## Testa se o server está acessível na porta 10051

nc -zv localhost 10051
Connection to localhost (127.0.0.1) 10051 port [tcp/zabbix-trapper] succeeded!

# Testa se o agent responde
zabbix_agent2 -t system.cpu.load
system.cpu.load                               [s|0.533691]

# Verifica se a porta está aberta
ss -tlnp | grep 10050

LISTEN 0      4096                *:10050            *:*   


## 

grep -i "listenport\|listenip" /etc/zabbix/zabbix_agent2.conf
#   If left empty or not set will disable passive checks, and Zabbix agent 2 will not listen on the ListenPort.
### Option: ListenPort
# ListenPort=10050
### Option: ListenIP
# ListenIP=0.0.0.0


sudo sed -i 's/# ListenPort=10050/ListenPort=10050/' /etc/zabbix/zabbix_agent2.conf
sudo sed -i 's/# ListenIP=0.0.0.0/ListenIP=0.0.0.0/' /etc/zabbix/zabbix_agent2.conf

grep -i "listenport\|listenip" /etc/zabbix/zabbix_agent2.conf
#   If left empty or not set will disable passive checks, and Zabbix agent 2 will not listen on the ListenPort.
### Option: ListenPort
ListenPort=10050
### Option: ListenIP
ListenIP=0.0.0.0

## Verificando IP

```bash
ip route | grep default
default via 172.24.80.1 dev eth0 proto kernel 
```

```bash
ip addr show eth0 | grep "inet "
inet 172.24.85.247/20 brd 172.24.95.255 scope global eth0
```

## Testando conectividade

```bash
docker exec zabbix-server sh -c "timeout 3 bash -c 'cat < /dev/null > /dev/tcp/172.24.85.247/10050' && echo OK || echo FAILED"
OK
```