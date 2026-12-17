# Infrastructure Engineering Lab

Um portfólio prático de engenharia de infraestrutura: colocar um serviço no ar, observar como ele falha e verificar se a recuperação funcionou.

[Read in English](README.md)

## Caso 01 — O servidor estava no ar, mas a página sumiu

O processo do Nginx pode estar rodando mesmo quando o usuário não consegue acessar a página. Neste exercício, o teste moveu a página de lugar em um container Debian descartável. O endpoint de prontidão retornou **HTTP 503**. Ao reaplicar o playbook Ansible, o arquivo foi restaurado, o endpoint voltou a **HTTP 200** e a página servida ficou idêntica à original, byte por byte.

| O que a execução verificou | Resultado observado |
| --- | --- |
| O serviço saudável entrega a página esperada. | HTTP 200 e conteúdo idêntico |
| Reaplicar a mesma configuração não altera o ambiente. | `changed=0` na segunda aplicação |
| A ausência da página sinaliza indisponibilidade, e a automação a restaura. | Prontidão `200 → 503 → 200`; uma tarefa alterada durante a recuperação |

[Ver a execução no GitHub Actions](https://github.com/AndersonTavares0/infrastructure-engineering-lab/actions/runs/50045518088/job/154278408265) · [Reproduzir localmente](docs/runbooks/foundation.md#run-the-http-proof) · [Ver o código do teste](labs/http-foundation/verify.sh)

## O próximo caso

O próximo caso pergunta se dá para operar o mesmo serviço em uma VM Proxmox isolada: configurar por SSH, gerenciar com systemd e verificar quais caminhos de rede são acessíveis. Isso ainda está planejado. A execução no container comprova o comportamento HTTP e a recuperação do conteúdo naquele ambiente.

**Material de apoio:** [Roadmap](ROADMAP.md) · [Arquitetura](docs/architecture/foundation.md) · [Runbook](docs/runbooks/foundation.md) · [Biblioteca de incidentes](incidents/README.md) · [Pesquisa](docs/research/initial-survey.md)

Projeto independente com dados fictícios. [Contribuição](CONTRIBUTING.md) · [Segurança](SECURITY.md) · [Licença MIT](LICENSE)
