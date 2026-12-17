# Fundação da arquitetura

> **Estado: planejamento, não validado.** Endereços abaixo são fictícios; dimensionamento, disponibilidade de disco e capacidade livre ainda precisam ser medidos. A topologia não autoriza criação de VMs ou alteração de rede.

## Decisões V0.1

- O [ADR inicial](../adr/0001-isolated-single-host.md) explica a escolha de uma base Debian homogênea e uma topologia de nó único isolada.
- Uma VM leve de operações/teste executa Ansible e ferramentas de validação; três VMs de serviço compõem o exercício: HAProxy e dois web Linux com fixture estático sintético.
- Duas bridges virtuais sem uplink e sem gateway: `front-ops` e `app`. Controlador e proxy têm uma NIC em cada rede; os servidores web têm uma NIC somente em `app`. Desabilitar o encaminhamento IPv4 e IPv6 no controlador e no proxy. Não há roteamento entre redes.
- O gerenciamento do Proxmox é separado e não participa do laboratório. O cliente PC é separado; não se presume que alcance as bridges isoladas.
- Host único significa domínio único de falha: sem HA real, redundância de host ou garantia de recuperação contra falha física.

## Diagrama físico

```mermaid
flowchart LR
  PC["PC cliente separado"]
  PVE["Host Proxmox único<br/>Ryzen 3600 · 16 GB compartilhados<br/>disco e capacidade livre desconhecidos"]
  MGMT["Rede de gerenciamento Proxmox<br/>separada do laboratório"]
  PVE --- MGMT
  PVE -. "console/gestão autorizada; caminho não definido" .- PC
  PVE --> LAB["VMs e bridges isoladas<br/>sem uplink"]
```

## Topologia lógica

```mermaid
flowchart TB
  subgraph PVE["Proxmox — nó único"]
    subgraph FO["bridge front-ops — sem uplink/gateway"]
      CTRL["VM ops/teste<br/>cliente HTTP · NIC front-ops"]
      PX["VM HAProxy<br/>NIC front-ops"]
    end
    subgraph APP["bridge app — sem uplink/gateway"]
      PX2["HAProxy<br/>segunda NIC app"]
      CTRL2["VM ops/teste<br/>Ansible · segunda NIC app"]
      WEB1["VM web-1<br/>fixture estático"]
      WEB2["VM web-2<br/>fixture estático"]
    end
    PX -. "mesma VM" .- PX2
    CTRL -. "mesma VM" .- CTRL2
  end
  CTRL -->|"SSH/Ansible, porta 22"| PX
  CTRL -->|"HTTP, porta 80"| PX
  CTRL2 -->|"SSH/Ansible, porta 22"| WEB1
  CTRL2 -->|"SSH/Ansible, porta 22"| WEB2
  PX2 -->|"HTTP, porta 80"| WEB1
  PX2 -->|"HTTP, porta 80"| WEB2
```

A VM de operações também é o cliente HTTP. O PC pode abrir o console autorizado na interface de gerenciamento já existente; ele não precisa de rota para as bridges. Se não houver acesso autorizado ao console das VMs, interrompa a etapa antes de mudar a rede.

## Fluxos e dependências

| Origem → destino | Fluxo previsto | Limite |
|---|---|---|
| VM ops/teste → HAProxy | SSH/Ansible, TCP 22 em `front-ops` | Restringir ao IP da NIC de operações. |
| VM ops/teste → web-1/web-2 | SSH/Ansible, TCP 22 em `app` | Restringir ao IP da NIC de operações; não expor SSH pelo proxy. |
| VM ops/teste → HAProxy | HTTP, TCP 80 em `front-ops` | Cliente executa os testes nesta VM; sem acesso externo. |
| HAProxy → web-1/web-2 | HTTP, TCP 80 em `app` | Backends acessíveis apenas na rede `app`. |
| VMs → fontes de pacotes | Nenhum fluxo permanente | Preparar dependências por download controlado fora das bridges isoladas; verificar origem/checksum conforme disponibilidade e transferir por meio aprovado. Não abrir uplink temporário sem plano/autorização e remoção comprovada. |

Allowlist mínima a validar antes do uso: SSH do controlador para os alvos; HTTP do proxy para os web; HTTP do cliente para o proxy somente se existir caminho aprovado. Negar os demais fluxos. Documentar como dependências e artefatos entram e como se confirma que não há rota, gateway, forwarding ou acesso à LAN/gerência. O mecanismo exato de transferência e as regras de firewall ficam pendentes de validação no ambiente.

## Endereçamento de exemplo

IPs RFC 5737 fictícios, não para configurar. Substituir apenas após verificar sobreposição com LAN, VPN, redes do host e inventários existentes. Máscaras representam redes isoladas sem gateway.

| Rede/bridge | Exemplo | Interfaces |
|---|---|---|
| front/ops — `front-ops` | `192.0.2.0/24` | controlador/cliente `192.0.2.10`; HAProxy `192.0.2.20` |
| app — `app` | `198.51.100.0/24` | HAProxy `198.51.100.10`; web-1 `198.51.100.21`; web-2 `198.51.100.22`; controlador `198.51.100.30` |
| gerenciamento Proxmox | Não especificado | Rede existente, separada; nunca reutilizar os exemplos acima como indicação de endereço real. |

## Dimensionamento e validação pendentes

Hipótese inicial: 1 vCPU, 1 GiB de RAM e 8–12 GiB de disco virtual por VM. São 4 GiB de RAM dos guests e 32–48 GiB de disco virtual no total, antes de overhead, snapshots e backup. Meça carga e espaço físico do host no horário de uso, preserve a reserva necessária às VMs existentes e valide primeiro a VM de operações e um backend antes de subir os demais. Se não houver folga, execute menos componentes simultaneamente e não declare o teste de failover concluído.

Checklist de gate: confirmar ausência de sobreposição IP; bridges sem uplink e sem gateway; NICs conforme diagrama; forwarding desabilitado; allowlist observada; nenhuma rota para LAN/gerenciamento; caminho de dependências sem conectividade permanente; deploy e restore testados; fixtures e evidências sintéticos. Registrar comandos e resultados somente depois de executados. Até lá, marcar tudo como **planejado**.

Referências para a etapa: [requisitos do Proxmox VE](https://pve.proxmox.com/wiki/System_Requirements), [rede do Proxmox VE](https://pve.proxmox.com/pve-docs/pve-network-plain.html), [guia Debian amd64](https://www.debian.org/releases/stable/amd64/ch03s04.en.html), [requisitos Ansible](https://docs.ansible.com/projects/ansible/latest/installation_guide/intro_installation.html) e [health checks HAProxy](https://www.haproxy.com/documentation/haproxy-configuration-tutorials/reliability/health-checks/).
