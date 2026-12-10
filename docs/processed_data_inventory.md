# Organização dos dados para o PostgreSQL — inventário e preparação

Este documento registra os arquivos CSV identificados em `data/processed/`, sua origem e o papel que podem desempenhar no projeto antes da modelagem no PostgreSQL.

## Por que organizar os dados?

Python foi utilizado para extrair, preparar, validar e analisar as fontes. A pasta `data/processed/` reúne arquivos derivados dessas etapas para que possam ser reutilizados no PostgreSQL e, posteriormente, no Power BI, sem repetir a limpeza já realizada.

A existência de um CSV não significa que ele precise virar uma tabela definitiva. Antes da carga, vamos confirmar a granularidade, as chaves, os tipos de dados e a utilidade de cada conjunto para as perguntas analíticas.

## Inventário dos 20 CSVs identificados

Os nomes abaixo correspondem ao inventário realizado em `data/processed/`. A classificação indica o tema principal, não uma decisão final de modelagem.

| Arquivo | Tema / origem | Conteúdo e granularidade |
|---|---|---|
| `population_65_plus.csv` | Demografia / CSO | População nacional com 65 anos ou mais por ano; série agregada. |
| `population_65_plus_by_county.csv` | Demografia / CSO | População 65+ por condado e ano; 26 condados, 2020–2025 (156 registros). |
| `cso_population_age_clean.csv` | Demografia / CSO PEA01 | População por grupo etário, sexo e ano, com colunas padronizadas. |
| `eurostat_functional_limitations_clean.csv` | Demografia / Eurostat | Indicadores de limitações funcionais por idade, sexo, ano e demais dimensões disponíveis; revisar nomes duplicados de colunas antes da carga. |
| `home_support_waiting_lists_by_month.csv` | Home Support / HSE | Pessoas na lista de espera por novas solicitações e solicitações adicionais, por mês. |
| `home_support_hours_by_month.csv` | Home Support / HSE | Horas diretas, indiretas e totais entregues por mês. |
| `home_support_waiting_lists_new_by_region.csv` | Home Support / HSE | Comparação regional das novas solicitações entre janeiro e dezembro de 2025. |
| `home_support_waiting_lists_additional_by_region.csv` | Home Support / HSE | Comparação regional das solicitações adicionais entre janeiro e dezembro de 2025. |
| `home_support_waiting_lists_regional_comparison.csv` | Home Support / HSE | Tabela combinada das duas comparações regionais; derivada das tabelas regionais individuais. |
| `government_home_support_expenditure.csv` | Apoio governamental | Despesa anual com Home Support e variações anuais; série de cinco anos no arquivo inventariado. |
| `government_home_support_activity_2024.csv` | Apoio governamental / HSE | Indicadores agregados de atividade do Home Support para 2024; uma observação anual. |
| `fair_deal_expenditure.csv` | Apoio governamental | Despesas do Fair Deal por categoria, com valores e variações apresentados no arquivo. |
| `pbo_carers_support_grant_2014_2022.csv` | Apoio governamental / PBO | Despesa, beneficiários, taxa de pagamento e pagamentos estimados por ano, 2014–2022. |
| `carer_support_expenditure_2016_2025.csv` | Cuidadores não remunerados | Despesas por esquema em formato largo, com anos em colunas. |
| `carer_support_expenditure_long_2016_2025.csv` | Cuidadores não remunerados | Mesmas despesas em formato longo: esquema, ano e valor; mais conveniente para consultas por período. |
| `unpaid_family_carers.csv` | Cuidadores não remunerados / CSO Census | Contagens de cuidadores por ano censitário e dimensões demográficas/econômicas. |
| `caregiver_health_survey_2019.csv` | Saúde dos cuidadores / CSO Irish Health Survey | Indicadores comparando cuidadores e não cuidadores; dados transcritos no notebook. |
| `nursing_home_workers_siptu_2025.csv` | Nursing homes / SIPTU | Indicadores selecionados de pesquisa com trabalhadores de nursing homes, 2025. |
| `nursing_beds.csv` | Nursing homes / CSO | Série nacional de leitos de cuidados residenciais de longo prazo, 1987–2025. |

### Arquivos derivados ou potencialmente redundantes

- `home_support_waiting_lists_regional_comparison.csv` reúne informações também presentes nos dois arquivos regionais separados. Não precisamos necessariamente carregar as três versões como tabelas independentes.
- `carer_support_expenditure_2016_2025.csv` e `carer_support_expenditure_long_2016_2025.csv` representam o mesmo tema em formatos diferentes. O formato longo tende a ser mais prático para SQL e Power BI.
- `population_65_plus.csv` é uma série nacional agregada. A versão por condado permite análises geográficas mais detalhadas.

## Validações já documentadas

### Nursing homes

O cadastro da HIQA tem 548 registros. O campo `centre_id` tem 548 valores únicos e não apresenta valores nulos. É um candidato a chave primária da tabela de instituições.

O arquivo original contém campos de contato e nomes de pessoas. Para o modelo analítico, devemos aplicar minimização de dados e manter apenas os atributos necessários às perguntas do projeto, como identificador, nome do centro, condado, capacidade e informações de registro relevantes.

### População 65+ por condado

O conjunto tem 156 registros: 26 condados ao longo de seis anos, de 2020 a 2025. A combinação `county + year` não apresentou duplicidades nem valores nulos nas verificações documentadas. Essa combinação é candidata a chave composta.

### Nursing beds

A série tem 39 registros, de 1987 a 2025. Ela representa o indicador nacional `Beds in residential long-term care facilities`, com a categoria `Long-term care nursing bed`. Como não possui dimensão de condado, não deve ser ligada diretamente ao cadastro de instituições por localização.

### Eurostat

O inventário identificou nomes de colunas duplicados (`sex`, entre outros campos com código e descrição). Antes de criar a tabela no PostgreSQL, precisamos renomear ou selecionar explicitamente as colunas para garantir nomes únicos e inequívocos.

## Exportação nos notebooks

Foram acrescentadas células de exportação nos notebooks 01 a 06 para salvar DataFrames selecionados em `data/processed/`. O código utiliza `Path` para criar a pasta, se necessário, e `to_csv(..., index=False)` para não adicionar o índice do DataFrame como coluna.

A presença da célula de exportação não comprova, por si só, que o CSV foi atualizado. A execução depende de todas as células anteriores necessárias terem sido executadas com sucesso e de os DataFrames estarem disponíveis na memória.

No histórico de revisão, os notebooks 02 e 04 tiveram interrupções antes da etapa final de exportação. Portanto, os CSVs correspondentes devem ser conferidos no diretório `data/processed/` antes da carga no banco. Trate o inventário de arquivos como evidência de existência no momento da inspeção, não como prova de que cada arquivo foi gerado pela última execução.

No notebook 03 foi identificada uma célula de exportação duplicada. A versão corrigida mantém apenas uma seção final de exportação para os três arquivos: `nursing_beds.csv`, `nursing_homes.csv` e `population_65_plus_by_county.csv`.

## Cuidados antes da carga no PostgreSQL

Para cada CSV selecionado, vamos confirmar:

- O que representa uma linha (granularidade).
- Qual coluna ou combinação de colunas identifica cada linha.
- Quais colunas são medidas e quais são categorias.
- Tipos de dados, valores ausentes e duplicidades.
- Se existe uma chave legítima para relacioná-lo a outro conjunto.
- Se o arquivo é uma fonte independente ou uma tabela derivada/redundante.

Exemplos: `centre_id` identifica uma instituição; `county + year` identifica um registro populacional. São chaves diferentes porque os conjuntos representam entidades e eventos diferentes.

Não devemos criar relacionamentos apenas porque duas tabelas possuem colunas com nomes parecidos. A relação precisa fazer sentido do ponto de vista dos dados e da pergunta analítica.

## Próxima etapa

Depois de validar a presença e a qualidade dos CSVs, vamos definir as perguntas analíticas que realmente exigem integração entre fontes. A partir delas, desenharemos um modelo relacional enxuto e criaremos consultas SQL e views para o Power BI.

O objetivo não é repetir em SQL a limpeza, a EDA ou os testes estatísticos já realizados em Python. O PostgreSQL será usado para organizar os dados, relacionar fontes com granularidades compatíveis e disponibilizar consultas reutilizáveis.
