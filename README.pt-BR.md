# Infrastructure Engineering Lab

Um laboratório local e reproduzível de infraestrutura para uma empresa fictícia. O objetivo é demonstrar como implementar, operar e recuperar serviços Linux usando automação versionada, falhas controladas e resultados verificáveis.

[Read in English](README.md)

## Estado atual

A [prova HTTP executável](docs/runbooks/foundation.md#run-the-http-proof) aplica a configuração Ansible, verifica a resposta real do Nginx, confirma que a segunda aplicação não muda nada e verifica a recuperação de conteúdo ausente em um Debian descartável. O [GitHub Actions](https://github.com/AndersonTavares0/infrastructure-engineering-lab/actions/workflows/ci.yml) registra cada execução.

A implantação no Proxmox permanece **planejada**. Comece com um backend após medir a capacidade. Evolua para HAProxy e um segundo servidor web se os recursos e o experimento justificarem. O host tem 16 GB de RAM compartilhados com outras cargas, e todas as VMs compartilham o mesmo domínio de falha.

## Explore o laboratório

- [Roadmap](ROADMAP.md) — primeira demonstração e experimentos opcionais.
- [Pesquisa inicial](docs/research/initial-survey.md) — referências públicas, requisitos de vagas e decisões técnicas.
- [Arquitetura da fundação](docs/architecture/foundation.md) — topologia, fronteiras de confiança, endereçamento e planejamento de capacidade.
- [Runbook da fundação](docs/runbooks/foundation.md) — sequência planejada de implementação, verificação e rollback.
- [Biblioteca de incidentes](incidents/README.md) — exercícios planejados e formato de evidências.
- [Contribuição](CONTRIBUTING.md) e [política de segurança](SECURITY.md) — fluxo de mudanças e reporte privado.

Revise o desenho e as premissas de capacidade antes de testar o laboratório. O repositório usa exemplos fictícios e é independente de qualquer empregador ou ambiente de produção.

Distribuído sob a [licença MIT](LICENSE).
