# Infrastructure Engineering Lab

Um laboratório local e reproduzível de infraestrutura para uma empresa fictícia. O objetivo é demonstrar como implementar, operar e recuperar serviços Linux usando automação versionada, falhas controladas e resultados verificáveis.

[Read in English](README.md)

## Estado atual

A governança do repositório e as verificações hospedadas estão configuradas. O primeiro marco de infraestrutura, `v0.1.0`, está **planejado**. Provisionamento, failover, restauração e medições de capacidade estão pendentes.

O desenho inicial coloca HAProxy e dois servidores web Linux pequenos em um host Proxmox, com um controlador Ansible e redes de teste isoladas. O host tem 16 GB de RAM compartilhados com outras cargas; o orçamento do desenho é provisório. Dois backends permitem testar failover de serviço. Todas as VMs ainda compartilham o mesmo domínio de falha.

## Explore o laboratório

- [Roadmap](ROADMAP.md) — marcos, prioridades e critérios de conclusão.
- [Pesquisa inicial](docs/research/initial-survey.md) — referências públicas, requisitos de vagas e decisões técnicas.
- [Arquitetura da fundação](docs/architecture/foundation.md) — topologia, fronteiras de confiança, endereçamento e planejamento de capacidade.
- [Runbook da fundação](docs/runbooks/foundation.md) — sequência planejada de implementação, verificação e rollback.
- [Biblioteca de incidentes](incidents/README.md) — exercícios planejados e formato de evidências.
- [Contribuição](CONTRIBUTING.md) e [política de segurança](SECURITY.md) — fluxo de mudanças e reporte privado.

Revise o desenho e as premissas de capacidade antes de testar o laboratório. O repositório usa exemplos fictícios e é independente de qualquer empregador ou ambiente de produção.

Distribuído sob a [licença MIT](LICENSE).
