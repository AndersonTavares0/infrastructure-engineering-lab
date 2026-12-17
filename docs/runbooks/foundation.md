# Roteiro de prática: fundação Linux

**Estado:** planejado. Os comandos abaixo são verificações de leitura para executar em uma sessão autorizada do laboratório, depois que a etapa correspondente existir. Use os nomes/endpoints do inventário local e registre os resultados reais.

| Passo | Problema e tarefa prática | Verificação / critério de conclusão |
| --- | --- | --- |
| 1. Capacidade e alcance | Estimar folga no host e espaço para VMs, backups e rollback. Desenhar caminhos e aprovar a mudança. Preferir ambiente isolado antes de configurar serviços. | Registrar orçamento, rede aprovada e rollback. Confirmar que cliente de teste alcança apenas o que o desenho autoriza e não alcança o gerenciamento do host nem a rede doméstica. |
| 2. Primeiro guest | Instalar uma VM mínima, criar conta administrativa do lab, validar chave de host pelo console e habilitar acesso com chave. Replicar só depois que o primeiro guest passar. | `ip -br addr` mostra a interface e IP esperados; `ip route` mostra somente as rotas planejadas; `ssh -o BatchMode=yes "$LAB_SSH_TARGET" true` confirma acesso não interativo sem alterar o guest. |
| 3. Dois serviços web | Servir uma página estática identificável em cada backend e um endpoint de saúde simples. Automatizar configuração e restart/reload somente após validação. | `systemctl is-active "$LAB_SERVICE"` e `journalctl -u "$LAB_SERVICE" -n 30 --no-pager` confirmam estado/logs. `curl --fail --silent --show-error "$LAB_HEALTH_URL"` verifica o código HTTP e permite comparar a resposta esperada. |
| 4. Proxy | Encaminhar para os backends saudáveis e medir a identidade devolvida por múltiplas requisições sem cache. Configurar o proxy depois dos dois backends. | `haproxy -c -f "$LAB_HAPROXY_CONFIG"` valida sintaxe no guest do proxy. Pelo cliente, consultar a entrada, observar ambas as identidades e confirmar que acesso direto aos backends segue o plano. |
| 5. Automação e evidência | Aplicar a mesma revisão duas vezes. Exportar apenas uma configuração sanitizada e restaurá-la em destino descartável. Executar os primeiros cenários do [catálogo](../../incidents/README.md) após autorização. | Segunda aplicação sem mudança inesperada, operação de restauração verificada e evidência antes/durante/depois. Registrar saídas, tempos reais e limitações, com segredos e endereços reais removidos. |

## Diagnóstico e rollback

Para erro de acesso, confirme rota e serviço antes de mudar regras. Para 503, confira estado dos dois backends e seus endpoints a partir do proxy. Uma requisição com sucesso após recuperação não basta: confirme ambos os backends no pool, respostas de saúde e ausência de mudanças que ficaram pendentes. O proxy e as VMs compartilham um único host.

Antes da mudança, guarde a última configuração validada e preserve acesso pelo console do lab. Se uma alteração versionada falhar, reverta seu commit via PR e reaplique a revisão boa pelo controlador autorizado; se o serviço tiver caído, restaure primeiro a configuração validada preservada no lab e confirme a recuperação antes de reconciliar o Git. Se a rede bloquear o acesso SSH, use o console da VM de teste para recuperar a configuração anterior. Mudanças no hipervisor exigem autorização e rollback próprios.
