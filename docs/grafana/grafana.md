# Instalar o plugin do Zabbix no Grafana

## Instalar o plugin alexanderzobnin-zabbix-app

Execute dentro do container do Grafana:

```bash
docker exec -it zabbix-grafana grafana-cli plugins install alexanderzobnin-zabbix-app
```

Resposta:

```bash
Deprecation warning: The standalone 'grafana-cli' program is deprecated and will be removed in the future. Please update all uses of 'grafana-cli' to 'grafana cli'
INFO [03-21|14:51:09] Starting Grafana                         logger=settings version=12.4.1 commit=46a02dc12a085445ab105b72fa159248f7d1dc9d branch=release-12.4.1 compiled=2026-03-21T14:51:09Z
INFO [03-21|14:51:09] Unified migration configs enforced       logger=settings
INFO [03-21|14:51:09] Enforcing mode 5 for resource in unified storage logger=settings resource=playlists.playlist.grafana.app
INFO [03-21|14:51:09] Config loaded from                       logger=settings file=/usr/share/grafana/conf/defaults.ini
INFO [03-21|14:51:09] Config overridden from Environment variable logger=settings var="GF_PATHS_DATA=/var/lib/grafana"
INFO [03-21|14:51:09] Config overridden from Environment variable logger=settings var="GF_PATHS_LOGS=/var/log/grafana"
INFO [03-21|14:51:09] Config overridden from Environment variable logger=settings var="GF_PATHS_PLUGINS=/var/lib/grafana/plugins"
INFO [03-21|14:51:09] Config overridden from Environment variable logger=settings var="GF_PATHS_PROVISIONING=/etc/grafana/provisioning"
INFO [03-21|14:51:09] Target                                   logger=settings target=[all]
INFO [03-21|14:51:09] Path Home                                logger=settings path=/usr/share/grafana
INFO [03-21|14:51:09] Path Data                                logger=settings path=/var/lib/grafana
INFO [03-21|14:51:09] Path Logs                                logger=settings path=/var/log/grafana
INFO [03-21|14:51:09] Path Plugins                             logger=settings path=/var/lib/grafana/plugins
INFO [03-21|14:51:09] Path Provisioning                        logger=settings path=/etc/grafana/provisioning
INFO [03-21|14:51:09] App mode production                      logger=settings
✔ Downloaded and extracted alexanderzobnin-zabbix-app v6.3.0 zip successfully to /var/lib/grafana/plugins/alexanderzobnin-zabbix-app

Please restart Grafana after installing or removing plugins. Refer to Grafana documentation for instructions if necessary.
```

## Reiniciar o container para carregar o plugin

```bash
docker restart zabbix-grafana
zabbix-grafana
```

## Habilitar o plugin na interface

Acesse http://localhost:3000 → login admin admin → mude a senha quando solicitado.

No menu lateral: Administration → Plugins → pesquise Zabbix → clique em Enable.


## Adicionar o Zabbix como Data Source

Abrir configuração de Data Sources
Menu lateral → Connections → Data sources → Add new data source → selecione Zabbix.

## Configurar a URL da API do Zabbix

No campo URL, use o nome do serviço Docker (não localhost):
http://zabbix-web:8080/api_jsonrpc.php

OBS.: Use o nome do serviço zabbix-web pois ambos os containers estão na mesma rede Docker.

## Configurar as credenciais
Preencha os campos de autenticação:
Username: Admin Password: zabbix
Se você alterou a senha do Zabbix, use a nova senha aqui.

## Testar e salvar
Clique em Save & test. 

Deve aparecer a mensagem:
"Zabbix API version 7.4.8
Next, you can start to visualize data by building a dashboard, or by querying data in the Explore view." em verde.


## Criar o primeiro Dashboard

Importar dashboard pronto (recomendado)
Menu lateral → Dashboards → Import → no campo Grafana.com dashboard ID, use um dos IDs abaixo e clique em Load:
ID 7484 — Zabbix System Overview ID 10169 — Host metrics
Selecione o Data Source Zabbix criado no passo 5 e clique em Import.

## Ou criar um painel manualmente
Menu lateral → Dashboards → New → Add visualization → selecione o Data Source Zabbix → configure:
Group: Linux servers Host: DESKTOP-059018K Application: CPU Item: system.cpu.load




Aqui está o passo a passo completo e visual para documentar a configuração do Grafana com Zabbix:

O passo mais importante é o **passo 5** — usar `http://zabbix-web:8080/api_jsonrpc.php` como URL em vez de `localhost`, porque o Grafana precisa alcançar o Zabbix pela rede interna do Docker.

E o **passo do docker-compose** no final é recomendado para que o plugin seja instalado automaticamente sempre que o container subir, sem precisar rodar o `grafana-cli` manualmente.


## Alternativa — persistir o plugin via docker-compose
💡
Instalar o plugin automaticamente no compose
Para não precisar reinstalar o plugin após docker compose down, adicione a variável de ambiente no serviço do Grafana:

grafana:
  image: grafana/grafana:latest
  container_name: zabbix-grafana
  environment:
    GF_INSTALL_PLUGINS: alexanderzobnin-zabbix-app
    GF_PLUGINS_ALLOW_LOADING_UNSIGNED_PLUGINS: alexanderzobnin-zabbix-datasource
  ports:
    - "3000:3000"
  volumes:
    - grafana_data:/var/lib/grafana
  restart: unless-stopped