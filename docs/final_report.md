# Healthcare Operations Intelligence Ireland

**Análise do sistema de cuidados de longa duração na Irlanda: serviços, capacidade, financiamento e cuidadores**

- **Status:** Análises concluídas e resultados apresentados em dashboard público
- **País:** Irlanda
- **Dashboard:** [Healthcare Operations Intelligence Ireland](https://thaiscrtn.github.io/healthcare-operations-intelligence-ireland/)
- **Áreas apresentadas:** Home Care, Nursing Homes, Government Support, Family Carers e Caregiver Wellbeing

---

## 1. Resumo executivo

O projeto reúne e analisa dados públicos sobre diferentes dimensões do sistema de cuidados de longa duração (*long-term care*) na Irlanda. O objetivo é descrever a procura e a prestação de Home Support, a capacidade registada de Nursing Homes, o financiamento público, os cuidados familiares não remunerados e indicadores relacionados à saúde e às condições de trabalho dos cuidadores.

Os resultados são apresentados em cinco páginas interativas. A análise combina dados do Health Service Executive (HSE), Central Statistics Office (CSO), Health Information and Quality Authority (HIQA), Parliamentary Budget Office (PBO) e SIPTU, entre outras fontes documentadas.

Os principais resultados descritivos incluem:

- Em 2025, as horas mensais de Home Support entregues aumentaram entre janeiro e dezembro, enquanto também cresceram as duas categorias de lista de espera analisadas.
- O registo utilizado contém 548 Nursing Homes e 32.661 camas registadas distribuídas pelos 26 counties.
- A despesa registada com Home Support atingiu €786,60 milhões em 2024.
- O Census 2022 identificou 294.369 cuidadores familiares não remunerados; 86.407 declararam prestar 43 ou mais horas de cuidados por semana.
- As fontes sobre bem-estar mostram diferenças entre cuidadores e não cuidadores no Irish Health Survey 2019 e relatam pressão de trabalho entre participantes do SIPTU Nursing Home Workers Survey 2025.

Estes resultados são descritivos. As diferenças observadas não demonstram, por si só, relações causais, nem permitem concluir que os indicadores de diferentes fontes representam a mesma população ou período.

## 2. Pergunta central e objetivos

**Pergunta central:** Como o sistema de cuidados de longa duração da Irlanda responde às necessidades de cuidados por meio de Home Support, Nursing Homes e cuidados familiares não remunerados, e que informação os dados públicos oferecem sobre capacidade, financiamento e bem-estar dos cuidadores?

Objetivos específicos:

1. Descrever a evolução das listas de espera e das horas de Home Support entregues.
2. Comparar a capacidade registada de Nursing Homes entre counties.
3. Examinar tendências de despesa pública associadas a Home Support, cuidados residenciais e apoios a cuidadores.
4. Caracterizar o volume e a intensidade dos cuidados familiares não remunerados.
5. Apresentar indicadores de saúde de cuidadores familiares e resultados de inquéritos sobre as condições de trabalho de profissionais de cuidados.

## 3. Dados e metodologia

### 3.1 Fontes principais

| Fonte | Utilização no projeto |
|---|---|
| HSE — Parliamentary Questions PQ 15085/26 e PQ 15086/26 | Listas de espera e horas de Home Support em 2025 |
| CSO — Population Estimates (PEA01) | Contexto demográfico por idade, 2020–2025 |
| HIQA | Registo de Nursing Homes e capacidade registada |
| CSO — Census 2022 | Número de cuidadores familiares e horas de cuidados não remunerados |
| Department of Social Protection / dados de despesa publicados | Despesa por esquema de apoio a cuidadores |
| Department of Health / dados de despesa do NHSS | Despesa de Home Support e Fair Deal |
| PBO | Série de pagamentos do Carer Support Grant |
| CSO — Irish Health Survey 2019 | Indicadores de saúde de cuidadores e não cuidadores |
| SIPTU — Nursing Home Workers Survey 2025 | Condições de trabalho e pressão sobre profissionais de Nursing Homes |

As referências, períodos, unidades e limitações específicas devem ser consultadas em [docs/data_sources.md](data_sources.md).

### 3.2 Processo analítico

O trabalho foi desenvolvido em etapas:

1. Definição das perguntas analíticas e dos indicadores.
2. Recolha de dados públicos e documentação das fontes.
3. Inspeção, limpeza e preparação dos ficheiros com Python e Pandas.
4. Análise exploratória e estatística descritiva nos notebooks.
5. Organização de tabelas e views analíticas em PostgreSQL.
6. Construção de visualizações interativas para comunicar os resultados.
7. Documentação das definições, limitações e interpretações.

Python foi utilizado para a preparação e exploração dos dados. PostgreSQL e SQL organizam as tabelas e views utilizadas como camada analítica. O objetivo não foi repetir em SQL o trabalho exploratório já realizado em Python.

### 3.3 Dashboard

O dashboard é uma aplicação web estática publicada com GitHub Pages. Foi desenvolvido com HTML, CSS, JavaScript e Chart.js e está organizado em cinco páginas. A aplicação pública apresenta dados incorporados no próprio site; não estabelece uma ligação direta à base de dados PostgreSQL.

## 4. Resultados — Home Care

### 4.1 Listas de espera em 2025

Os dados mensais das respostas parlamentares HSE PQ 15085/26 e PQ 15086/26 distinguem duas categorias: pessoas à espera de um novo pacote de Home Support e pessoas à espera de horas adicionais.

Entre janeiro e dezembro de 2025:

| Indicador | Janeiro | Dezembro | Variação aproximada |
|---|---:|---:|---:|
| À espera de novo pacote | 2.104 | 2.253 | +7,1% |
| À espera de horas adicionais | 2.701 | 3.347 | +23,9% |

As duas categorias devem permanecer separadas. A documentação da fonte não estabelece que sejam mutuamente exclusivas; por isso, a soma não deve ser apresentada como número de pessoas únicas à espera.

### 4.2 Horas de Home Support entregues

O total mensal de horas entregues aumentou de 2.052.567 em janeiro para 2.221.377 em dezembro de 2025, uma variação de aproximadamente 8,2%.

No mesmo período, as horas diretas diminuíram aproximadamente 5,1%, enquanto as horas indiretas aumentaram aproximadamente 15,2%. A evolução das componentes ajuda a contextualizar a mudança no total, mas os dados, isoladamente, não explicam as razões operacionais dessa alteração.

### 4.3 Diferenças regionais

A página Home Care apresenta a distribuição regional das duas categorias de lista de espera em dezembro de 2025, para as seis regiões HSE disponibilizadas na fonte. Os valores permitem comparar a distribuição registada entre regiões, mas não permitem uma comparação regional equivalente das horas entregues, que estão disponíveis em nível nacional no documento selecionado.

### 4.4 Contexto demográfico

A análise demográfica com dados do CSO para 2020–2025 identificou crescimento nas faixas etárias estudadas, com aumento aproximado de 27% na população com 85 anos ou mais. O envelhecimento é relevante para o planeamento dos serviços, mas a idade não determina individualmente a necessidade de cuidados.

A análise de população e de limitações funcionais deve ser interpretada como contexto. Indicadores demográficos ou limitações autorreportadas não equivalem a uma contagem de pessoas que necessitam de Home Support.

### 4.5 Interpretação e limitações

O aumento simultâneo das horas entregues e das duas categorias de espera indica que a atividade do serviço e a procura registada cresceram durante o período observado. Não é possível concluir, apenas com estes dados, se a capacidade total é suficiente, estimar a necessidade não registada ou medir os tempos individuais de espera.

## 5. Resultados — Nursing Homes

### 5.1 Capacidade registada

A análise do registo de Nursing Homes utilizado no projeto inclui:

- **548** registos de estabelecimentos.
- **32.661** camas de capacidade registada.
- **26** counties abrangidos.

A página Nursing Homes apresenta três comparações por county:

1. Capacidade de camas registadas.
2. Camas registadas por 1.000 pessoas com 65 anos ou mais.
3. Número de Nursing Homes.

Os utilizadores podem destacar um county e ordenar as comparações por nome ou valor.

### 5.2 Distribuição territorial

Dublin apresenta o maior número de estabelecimentos e a maior capacidade registada no conjunto analisado: 106 estabelecimentos e 8.596 camas. Outros counties apresentam diferentes níveis de capacidade e rácios por população idosa. O rácio de camas por 1.000 pessoas com 65 anos ou mais permite contextualizar a capacidade pelo tamanho da população idosa, mas não mede a disponibilidade efetiva de vagas.

A média simples dos rácios county-level apresentada no projeto é aproximadamente 36,9 camas por 1.000 pessoas com 65 anos ou mais. Trata-se de uma média não ponderada dos rácios dos counties, não de uma taxa nacional ponderada pela população.

### 5.3 Limitações

A capacidade registada não deve ser interpretada como ocupação real, vagas disponíveis ou número de camas imediatamente acessíveis. Diferenças entre counties também não demonstram, isoladamente, desigualdade de acesso ou adequação dos serviços.

## 6. Resultados — Government Support

A página Government Support reúne séries de despesa pública relacionadas com Home Support, cuidados residenciais e esquemas de apoio a cuidadores.

### 6.1 Despesa com Home Support

A despesa registada aumentou de €441,1 milhões em 2020 para €786,6 milhões em 2024.

| Ano | Despesa (€ milhões) |
|---|---:|
| 2020 | 441,1 |
| 2021 | 528,9 |
| 2022 | 584,2 |
| 2023 | 673,1 |
| 2024 | 786,6 |

Para 2024, os indicadores de atividade apresentados no dashboard incluem 23,76 milhões de horas entregues e 58.546 pessoas apoiadas. O custo médio reportado é €33,10 por hora. Estes valores são indicadores agregados e não representam o custo ou a quantidade de apoio recebida por cada indivíduo.

### 6.2 Fair Deal e cuidados residenciais

A página compara categorias de despesa do Nursing Homes Support Scheme (Fair Deal) em 2023 e 2024. Em 2024, a despesa total de Long-Term Residential Care apresentada na fonte foi de aproximadamente €1.419,29 milhões. A categoria Private Nursing Homes correspondeu a aproximadamente €811,10 milhões, enquanto o custo bruto de Nursing Homes públicas foi de aproximadamente €380,49 milhões.

As categorias têm definições contabilísticas próprias e não devem ser somadas indiscriminadamente: algumas são subtotais ou componentes de agregados mais amplos. A série também contém valores negativos em algumas linhas de ajustamento, que devem ser interpretados de acordo com a fonte.

### 6.3 Apoios a cuidadores

O dashboard apresenta a evolução da despesa com Carer’s Allowance, Carer’s Benefit e Carer’s Support Grant entre 2016 e 2025. Também apresenta a série do PBO para o Carer Support Grant entre 2014 e 2022. Na série do PBO, o valor de 2022 é aproximadamente €327,53 milhões.

Estas séries descrevem despesa pública por esquema e período. Não permitem, por si só, medir a suficiência dos apoios, a elegibilidade individual ou o efeito dos pagamentos sobre o bem-estar dos cuidadores.

## 7. Resultados — Family Carers

### 7.1 Dimensão e intensidade dos cuidados

Com base no Census 2022, a análise identifica **294.369** pessoas na categoria selecionada de cuidadores familiares não remunerados. Destas, **86.407** declararam prestar 43 ou mais horas de cuidados por semana.

A distribuição de horas semanais apresentada no dashboard é:

| Horas de cuidados por semana | Número de cuidadores |
|---|---:|
| 1–14 horas | 133.603 |
| 15–28 horas | 40.239 |
| 29–42 horas | 18.172 |
| 43 ou mais horas | 86.407 |
| Não declarado (*Not stated*) | 15.948 |

A proporção de cuidadores que declarou prestar 43 ou mais horas é aproximadamente 31,0%, calculada excluindo a categoria *Not stated* do denominador. A categoria não declarada permanece visível na distribuição e não é tratada como zero horas.

### 7.2 Situação económica

A página Family Carers apresenta o número de cuidadores intensivos por situação económica principal e a taxa de cuidados intensivos dentro de cada grupo. Na análise, a taxa é mais elevada entre pessoas classificadas como “Others not in labour force” (62,93%) e pessoas “Looking after home/family” (57,09%).

Estas diferenças são descritivas. Não demonstram que a situação económica cause maior intensidade de cuidados, e os grupos têm tamanhos distintos.

## 8. Resultados — Caregiver Wellbeing

Esta página combina duas fontes diferentes, que devem ser interpretadas separadamente: o CSO Irish Health Survey 2019, relativo a cuidadores e não cuidadores, e o SIPTU Nursing Home Workers Survey 2025, relativo a profissionais que responderam ao inquérito.

### 8.1 Saúde de cuidadores familiares — CSO 2019

No Irish Health Survey 2019:

- 82% dos cuidadores reportaram saúde boa ou muito boa, em comparação com 85% dos não cuidadores.
- 30% dos cuidadores reportaram uma condição de saúde de longa duração, em comparação com 25% dos não cuidadores.
- 81% dos cuidadores estavam na categoria de depressão nenhuma ou mínima, em comparação com 87% dos não cuidadores.

Os indicadores mostram diferenças entre os grupos na população e no período abrangidos pelo inquérito. Não devem ser apresentados como estimativas atuais nem interpretados como prova de que prestar cuidados causou essas diferenças.

### 8.2 Condições de trabalho — SIPTU Nursing Home Workers Survey 2025

Os resultados do inquérito SIPTU apresentados no dashboard incluem:

- 80% identificaram a falta de pessoal como causa de stress ou burnout.
- 54% disseram que a falta de pessoal afeta significativamente a qualidade dos cuidados.
- 30% indicaram que regularmente apressam ou saltam tarefas de cuidados.
- 56% indicaram que às vezes apressam ou saltam tarefas.
- 17% disseram ter sempre tempo suficiente para prestar cuidados.
- 40% indicaram estar à procura de trabalho noutro setor.

Estes resultados descrevem respostas dos participantes do inquérito, não uma estimativa representativa de todos os profissionais de cuidados na Irlanda. O inquérito reportado teve 760 participantes, e os resultados devem ser lidos dentro desse âmbito.

### 8.3 Interpretação

Os dados apontam para desafios reportados por cuidadores familiares e por profissionais remunerados, mas as duas populações não são equivalentes. As fontes também diferem em ano, metodologia e cobertura. Por isso, os indicadores não devem ser combinados num único índice de bem-estar.

## 9. Síntese transversal

As cinco páginas mostram dimensões relacionadas, mas distintas, do sistema de cuidados de longa duração:

- **Procura e atividade:** as listas de espera e as horas entregues de Home Support cresceram entre janeiro e dezembro de 2025.
- **Capacidade residencial:** existem diferenças territoriais na distribuição de Nursing Homes e camas registadas.
- **Financiamento:** as séries selecionadas mostram crescimento da despesa com Home Support e valores expressivos de financiamento de cuidados residenciais e apoios a cuidadores.
- **Cuidados informais:** uma parcela relevante dos cuidadores identificados no Census 2022 declarou prestar 43 ou mais horas de cuidados por semana.
- **Bem-estar e condições de trabalho:** os inquéritos selecionados reportam diferenças de saúde entre cuidadores e não cuidadores e pressão de trabalho entre profissionais participantes.

A leitura conjunta reforça a importância de considerar serviços formais, capacidade, financiamento e cuidados familiares na análise do sistema. No entanto, as fontes não formam uma base integrada de indivíduos e não permitem atribuir relações causais entre os indicadores.

## 10. Limitações gerais

1. **Definições diferentes:** as fontes utilizam conceitos, populações e unidades distintas. A comparabilidade depende da definição de cada indicador.
2. **Períodos diferentes:** os dados abrangem anos distintos, incluindo 2019, 2022, 2023–2025 e séries históricas. Não representam uma fotografia simultânea do sistema.
3. **Cobertura geográfica:** as listas de espera têm detalhe regional, mas as horas entregues selecionadas estão em nível nacional.
4. **Categorias de espera:** novo pacote e horas adicionais não têm exclusividade documentada; não devem ser somadas e rotuladas como pessoas únicas.
5. **Capacidade registada:** camas registadas não equivalem a ocupação, vagas ou disponibilidade imediata.
6. **Indicadores demográficos:** idade e limitações funcionais autorreportadas não medem diretamente a necessidade individual de cuidados.
7. **Dados de cuidadores familiares:** a distribuição de horas inclui *Not stated*, que deve ser mantido como categoria separada.
8. **Inquéritos de saúde e trabalho:** o CSO Irish Health Survey é de 2019; os resultados SIPTU descrevem os participantes do inquérito de 2025 e não devem ser generalizados automaticamente a toda a força de trabalho.
9. **Despesa pública:** valores de diferentes programas e categorias podem ter unidades, regras contabilísticas e relações de subtotal diferentes.
10. **Natureza descritiva:** tendências e associações não demonstram causalidade.
11. **Dashboard estático:** o site público não consulta PostgreSQL em tempo real. Os dados apresentados são incorporados na aplicação publicada.

## 11. Conclusão

O projeto desenvolveu uma visão descritiva de cinco dimensões do sistema de cuidados de longa duração da Irlanda: Home Care, Nursing Homes, Government Support, Family Carers e Caregiver Wellbeing. A combinação de fontes oficiais e resultados de inquéritos permite examinar a evolução da atividade de Home Support, a distribuição da capacidade residencial, a despesa pública, a intensidade dos cuidados familiares e alguns indicadores de saúde e condições de trabalho.

Os resultados mostram crescimento das horas de Home Support e das categorias de lista de espera observadas em 2025, diferenças territoriais na capacidade registada de Nursing Homes, aumento da despesa selecionada com Home Support, uma população expressiva de cuidadores familiares e desafios reportados por profissionais participantes no inquérito SIPTU.

A principal contribuição do trabalho é reunir indicadores dispersos numa estrutura analítica documentada e num dashboard interativo, mantendo visíveis as definições e limitações de cada fonte. O projeto não pretende medir toda a necessidade de cuidados nem avaliar causalmente o desempenho do sistema; oferece uma base organizada para exploração, comunicação e investigação adicional.

## 12. Referências e documentação

- Health Service Executive (HSE). Parliamentary Questions PQ 15085/26 e PQ 15086/26, publicadas em 6 de março de 2026.
- Central Statistics Office (CSO). Population Estimates by Age Group, Sex and Year (PEA01). https://data.cso.ie/table/PEA01
- Central Statistics Office (CSO). Census 2022, Profile 4 — Disability, Health and Carers, tabela F4030.
- Central Statistics Office (CSO). Irish Health Survey 2019.
- Health Information and Quality Authority (HIQA). Registo de Nursing Homes.
- Parliamentary Budget Office (PBO). Dados de despesa do Carer Support Grant.
- SIPTU. Nursing Home Workers Survey 2025 (publicado em 2026).

Para detalhes adicionais sobre os conjuntos de dados, definições e limitações, consultar [Data Sources](data_sources.md), os notebooks de análise e os scripts SQL no diretório [sql/](../sql/).
