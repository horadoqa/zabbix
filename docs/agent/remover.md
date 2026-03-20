# Remover Agent

## Verificar qual está instalado

```bash
dpkg -l | grep zabbix
```

> Dependendo do resultado, remova:

## Zabbix Agent 1:

```bash
sudo systemctl stop zabbix-agent
sudo systemctl disable zabbix-agent
sudo apt remove --purge zabbix-agent -y
```

## Zabbix Agent 2:

```bash
sudo systemctl stop zabbix-agent2
sudo systemctl disable zabbix-agent2
sudo apt remove --purge zabbix-agent2 -y
```

## Limpar resíduos após qualquer um:

```bash
sudo apt autoremove -y
sudo rm -rf /etc/zabbix
```

## Verifique se a porta foi liberada:

```bash
ss -tlnp | grep 10050
```