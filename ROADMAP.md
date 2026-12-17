# Roadmap

> Estado: planejamento. Capacidade, endereçamento, versões e resultados ainda não foram medidos ou validados. Nenhuma etapa autoriza, por si só, mudanças no host.

## Princípios e limites

- Projeto solo e open source; publicar apenas exemplos sintéticos e evidências sanitizadas.
- V0.1 usa Debian homogêneo como baseline. Rocky Linux/RHEL é uma comparação futura explícita, não requisito inicial.
- Host único Proxmox, Ryzen 3600 e 16 GB compartilhados: capacidade disponível e disco são desconhecidos. Orçamentos de vCPU, RAM e disco serão definidos e medidos antes da criação; não são compromissos de alocação.
- PC cliente separado. Gerenciamento Proxmox permanece em rede separada; laboratório não roteia para LAN, rede de gerenciamento ou Internet.
- Sem exploração/ataques, exposição de serviços públicos ou acesso do CI hospedado ao homelab. Criação de recursos e alterações de rede exigem autorização própria.

## Fases e gates

| Fase | Escopo e candidatas | Critério para avançar |
|---|---|---|
| **v0.1.0 — fundação Linux** | Debian, SSH, Ansible, dois web estáticos, HAProxy, dois segmentos isolados e monitoramento básico com health checks e logs. Guardar configuração conhecida e testar uma restauração pequena já aqui. | Capacidade e isolamento aprovados; aplicação repetível; ambos os backends observados; falha de um backend testada; configuração restaurada em destino descartável. |
| **v0.2.0 — redes** | Provar a matriz de conectividade com firewall, roteamento isolado, DNS e DHCP em segmento descartável. Exercitar VLAN/trunk em cenário separado; usar VPN somente para um caso explícito de acesso. | Tráfego permitido/negado conferido nos dois sentidos; incidentes de DNS e rota com evidência, rollback e teste de recuperação. |
| **v0.3.0 — provisionamento IaC** | Transformar instalação conhecida em template e Cloud-init; escolher OpenTofu ou Terraform após validar maturidade, permissões e estado do provider. Organizar roles Ansible quando houver variação real de alvos. | Recriar guests a partir de entrada de exemplo, comprovar ausência de mudanças na segunda aplicação e manter estado/segredos fora do Git. |
| **v0.4.0 — observabilidade** | Evoluir checks e logs locais para métricas/alertas. Candidatos: Prometheus e Alertmanager; Grafana se o painel ajudar a investigação; Loki, Zabbix e OpenTelemetry só com lacuna definida. | Registrar sinal de indisponibilidade, latência, janela, um SLI e um SLO experimental; medir falsos positivos e custo de retenção. |
| **v0.5.0 — backup e recuperação** | Retenção, integridade e restore automatizável com Restic; avaliar Proxmox Backup Server quando houver destino separado. | Restaurar em destino limpo, medir RTO/RPO observados e exercitar falha de backup. Backup no mesmo host não representa DR contra perda do nó. |
| **v0.6.0 — containers e entrega** | Escolher Compose ou Podman para uma carga pequena; empacotar artefato imutável, testar e executar rollback local aprovado. Avaliar o FGTS Simulator após revisar dependências, licença do commit, caminho base e dados de exemplo. | Deploy por versão reproduzível e rollback demonstrado. O CI hospedado valida e empacota; o deploy continua no controlador autorizado. |
| **v0.7.0 — middleware** | Uma aplicação Java leve, com WildFly ou Tomcat e PostgreSQL; introduzir RabbitMQ quando houver fluxo assíncrono a demonstrar. | Datasource e pool medidos; falha de dependência diagnosticada; contrato de comunicação e recuperação documentados. |
| **v0.8.0 — confiabilidade** | Medir carga e capacidade e testar perda de processo, guest e reconstrução. Avaliar HAProxy + Keepalived para failover do serviço em VMs, com limite explícito de nó único. | Resultados reproduzíveis com limites de carga, métricas brutas sanitizadas e classificação por domínio de falha. |
| **v0.9.0 — cloud híbrida (opcional)** | Primeiro modelar VPC, IAM, orçamento, teardown e conectividade; escolher uma nuvem só após autorização explícita, com AWS como candidata inicial. | Validação local do plano. Caso autorizado, comprovar acesso mínimo, custo e remoção. O capstone local independe de conta ou gasto. |
| **v1.0.0 — capstone local** | Consolidar inventário, entry points, arquitetura, operação e evidências. | Uma terceira pessoa consegue reproduzir instalação, operar, simular um incidente e restaurar; changelog, limites e compatibilidade publicados. |

## Fora do escopo

O MVP não inclui cluster, rotas entre segmentos, uplink permanente, workloads reais ou testes de intrusão. Use uma frente futura isolada por vez: IPv6 antes de protocolos dinâmicos; FRRouting/OSPF antes de BGP; pfSense/OPNsense só se acrescentar um exercício de roteador dedicado; K3s/Kubernetes só quando Compose não cobrir o objetivo e a capacidade permitir. Compare LXC, Packer, Rocky/RHEL, Windows Server/PowerShell, Jenkins, Redis, Kafka, JBoss EAP, NFS, Azure e OCI apenas se um marco justificar a alternativa. Priorize Git como fonte do estado desejado desde o início; reconciliação GitOps só quando houver um alvo que se beneficie dela.

## Evidências

Rotular cada item como **planejado**, **simulado** ou **validado**. Só incluir comandos e resultados efetivamente observados; registrar host/ambiente, data, limitações e sanitização. Não publicar segredos, endereços pessoais nem material de empregador/cliente.

Consulte [fundação da arquitetura](docs/architecture/foundation.md) para topologia e decisões da V0.1.
