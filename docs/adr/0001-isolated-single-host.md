# Usar VMs homogêneas em um host isolado

**Decisão de projeto; implementação pendente.** O primeiro exercício usa VMs Debian, Ansible dentro do laboratório e um HAProxy na fronteira entre a rede de teste e a rede de aplicação. Um sistema homogêneo reduz a variação de pacotes e controles enquanto estudamos SSH, rede e operação; a separação por VMs permite praticar o ciclo de vida de cada guest. A escolha evita ligar o ambiente de testes à rede de gerenciamento de um Proxmox compartilhado.

**Alternativas.** LXC reduz o consumo, mas compartilha o kernel do host e muda o exercício de administração. Rocky Linux/RHEL é uma comparação útil de SELinux, gestão de serviços e pacotes em fase posterior; começar com dois sistemas dobraria parte da matriz de diagnóstico. Uma bridge ligada à LAN facilitaria acesso e atualizações, mas ampliaria a superfície de alcance; os pacotes entram por um fluxo controlado documentado antes do provisionamento.

**Consequência.** O proxy e o host são pontos únicos de falha. O exercício demonstra recuperação de backend em um nó; falha do host requer outra estratégia, como reconstrução/restore em destino independente. Ver [topologia e gate](../architecture/foundation.md).
