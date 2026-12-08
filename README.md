# ARMDD_26-27_1250512_1261954

## Tratamento dos clientes

O fluxo segue a separação de registos descrita nos Tutoriais 4/5 e 8:

- Os problemas de qualidade são encaminhados para `customers_dqp`.
- A deteção exata identifica os registos redundantes para rejeição. `stg_customer_dedup` é um controlo interno dessa deteção, sem obrigação de remapear faturas.
- O Fuzzy Grouping separa sobreviventes (`_key_in = _key_out`) e candidatos duplicados (`_key_in <> _key_out`). Os últimos ficam em `customer_fuzzy_candidates`, na Staging Area, como quarentena para análise.
- Se um grupo fuzzy contiver NIF diferentes e não vazios, a tarefa `Quarantine conflicting customer NIFs` copia todos os seus membros, incluindo o representante, para `customers_dqp`, com os dados originais e o motivo `CUST_NIF_CONFLICT`. Um representante técnico não certifica qual NIF é correto. A repetição da tarefa não duplica registos já em quarentena.
- A origem de `Load DimCustomer` exclui os registos presentes nas duas tabelas de quarentena.
- Não existem pares fixos para consolidar clientes, nem correção dos NIF ou remapeamento das faturas neste fluxo. Os dados originais permanecem na SA.

A calibração da amostra, conforme o Tutorial 8, pp. 85-86, foi verificada com mínimo global 0,70, mínimo do nome 0,65, morada/localidade 0 e Exhaustive=False. Depois da exclusão do duplicado exato, as 25 entradas produziram 23 representantes técnicos e dois candidatos: 8 (representante 22) e 26 (representante 5), sem outros candidatos. Como os NIF divergem nos dois grupos, a regra acordada envia os quatro registos 5/8/22/26 para a DQP, sem escolher o NIF de um deles. Após a rejeição do duplicado exato 18, ficam 21 clientes elegíveis e cinco clientes distintos em quarentena no ciclo completo. No conjunto completo, o nome do par 5/26 teve pontuação 0,6720, abaixo do mínimo anterior de 0,70. Os valores foram ajustados a esta amostra; não demonstram cobertura de dados diferentes.

Mantêm-se SCD1 do nome, SCD2 de segmento/tipo e a hipótese documentada de validade inicial em 2025-01-01. As alterações posteriores usam a data de deteção, com precisão diária.

## Execução e integração

Executar `Load Staging Area` (ou `SA Preparation` quando a extração já estiver atualizada) antes de `Load DimCustomer`. Esta preparação limpa o controlo antigo e recalcula a deteção; as remissões manuais 22→8 e 26→5 deixam de ser recriadas.

Em bases já carregadas com versões anteriores, conferir os membros da dimensão que agora ficam em quarentena antes de migrar dados. Não apagar histórico ou membros referenciados por factos sem uma migração própria. O Git guarda os ficheiros, não o estado do SQL Server.

A carga de factos é uma frente distinta. Deve tratar referências a clientes rejeitados segundo as regras de qualidade acordadas; este fluxo não exige a sua substituição por um cliente mestre.
