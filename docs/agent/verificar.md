# Verificar se o processo está rodando

```bash
ps aux | grep zabbix
```

## Verificar se o serviço existe (systemd)

```bash
systemctl status zabbix-agent
systemctl status zabbix-agent2
```

## Verificar se o binário está instalado

```bash
which zabbix_agent
which zabbix_agent2
zabbix_agentd --version
```

## Verificar se a porta 10050 está escutando

```bash
ss -tlnp | grep 10050
```