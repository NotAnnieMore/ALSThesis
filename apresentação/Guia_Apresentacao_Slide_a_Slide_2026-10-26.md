# Guião de apoio à defesa: mensagem e leitura de cada slide

Apresentação de referência: `Defesa_Tese_Ivo_Camacho_atualizada_2026-10-26.pptx`, com 17 slides.

Este guião complementa as notas do PowerPoint. Não é um segundo discurso para decorar. Serve para perceberes o que cada slide está a fazer e saberes onde apontar quando explicas uma figura.

Em cada slide, começa pela mensagem. Mostra apenas os elementos que a sustentam. Não precisas de ler todas as barras, valores ou linhas de uma tabela.

## 1. Capa

**Mensagem:** A dissertação estuda duas tarefas diferentes de prognóstico na ELA e a forma como o protocolo muda a interpretação dos modelos.

**Onde apontar:** Não precisas de apontar. Apresenta o tema e os dois resultados: progressão funcional e sobrevivência.

**Podes dizer:**
> Nesta dissertação trabalhei duas tarefas de prognóstico na ELA. Para além de comparar modelos, procurei perceber como a validação e a escolha do limiar mudam os resultados que obtemos.

Não precisas de ler o título completo, os nomes dos orientadores e todos os dados da capa.

## 2. Why ALS Prognosis Remains Difficult

**Mensagem:** Os doentes podem ter trajetórias muito diferentes. Perda de função e sobrevivência não são o mesmo resultado.

**Onde apontar:** Primeiro, os dois valores à esquerda: sobrevivência mediana de dois a quatro anos e cerca de 10% além dos dez anos. Depois, as duas tarefas à direita.

**Podes dizer:**
> Estes valores dão uma ideia da variabilidade da doença. Além disso, prever a velocidade de perda de função não é o mesmo que prever sobrevivência. Foi por isso que tratei estes resultados em estudos separados.

**Cuidado:** Os dois a quatro anos são uma estimativa populacional, não uma previsão individual para cada doente.

## 3. What Existing Work Leaves Unresolved

**Mensagem:** Uma comparação de algoritmos não chega para avaliar um estudo de prognóstico.

**Onde apontar:** Percorre os cinco fatores, sem os desenvolver todos. Dá um exemplo concreto de separação dos doentes e outro de escolha do limiar.

**Podes dizer:**
> O resultado depende de mais decisões do que a escolha do algoritmo. Por exemplo, é preciso impedir que o mesmo doente entre no treino e no teste. Também é preciso perceber o que acontece quando transformamos os scores em classificações.

**Cuidado:** Esta linha organiza fatores metodológicos. Não é uma cronologia da doença nem prova de que todos foram isolados experimentalmente.

## 4. Research Objectives

**Mensagem:** O objetivo foi construir uma análise original de progressão e examinar uma replicação de sobrevivência, avaliando as decisões metodológicas em ambas.

**Onde apontar:** Objetivo geral em cima, Estudo I à esquerda e Estudo II à direita.

**Podes dizer:**
> No Estudo I, desenvolvi uma classificação da progressão rápida a partir de dados basais. No Estudo II, reconstruí uma tarefa publicada de sobrevivência e examinei o efeito do desequilíbrio e dos limiares. Quis perceber como estas escolhas afetam a interpretação do desempenho.

Este slide explica o que procuraste fazer. Ainda não precisas de apresentar resultados.

## 5. Two Outcomes, One Shared Question

**Mensagem:** Os estudos partilham uma questão metodológica, mas os alvos, características e métricas principais são diferentes.

**Onde apontar:** Compara as duas colunas. No fim, chama a atenção para a pergunta em baixo.

**Podes dizer:**
> O primeiro estudo considera o declínio funcional aos três e seis meses. O segundo considera morte nos 24 meses após o início dos sintomas. As tarefas e as métricas diferem, mas em ambas pergunto se uma boa ordenação se traduz em deteção útil no limiar escolhido.

**Cuidado:** No Estudo II, os 24 meses contam desde o início dos sintomas, não desde o diagnóstico ou a entrada no ensaio.

## 6. Shared Data and Validation Principles

**Mensagem:** Os dados têm uma origem comum, mas cada estudo constrói a sua coorte e reserva o teste antes da seleção dos modelos.

**Onde apontar:** Percorre a sequência da esquerda para a direita. Detém-te na diferença entre DEV e TEST.

**Podes dizer:**
> Os dois estudos partem das mesmas 16 tabelas PRO-ACT, mas aplicam critérios diferentes. Os modelos são selecionados no desenvolvimento. O teste fica fora dessas decisões e serve para avaliar as configurações selecionadas.

**Cuidado:** Um teste interno reservado não é uma validação externa. No Estudo II, a escala e a reamostragem são ajustadas apenas nos dados de treino de cada fold.

## 7. Study I: Task, Cohort, and Design

**Mensagem:** O Estudo I transforma a velocidade de declínio funcional num alvo de classificação, mantendo os dados de teste fora da estimação dos cortes usados na avaliação.

**Como ler o histograma:** O eixo horizontal mostra o declive de ALSFRS-R. Valores mais negativos correspondem a perda funcional mais rápida. O eixo vertical conta participantes. A região rosa, à esquerda, representa os declives classificados como rápidos nesta ilustração.

**Onde apontar:** Região rosa, linha tracejada e indicação dos 1.392 participantes. Não precisas de descrever cada barra.

**Podes dizer:**
> A progressão rápida corresponde aos 30% de declives com maior perda funcional. Aqui vemos a distribuição na coorte completa. Na avaliação, o corte foi estimado apenas no desenvolvimento e, durante a validação cruzada, em cada fold de treino.

**Cuidado:** O corte ilustrativo da figura, aproximadamente -1,25, usa a coorte completa. O corte final de DEV é -1,243 pontos por 30 dias. Nenhum destes valores é o limiar de decisão de 0,21 que aparece depois.

## 8. Study I: Model Ranking Was Not Decisive

**Mensagem:** XGBoost teve a maior média no desenvolvimento, mas a diferença para Random Forest não demonstrou superioridade.

**Como ler o gráfico:** Cada barra é uma configuração. Mais à direita significa maior PR-AUC média. As linhas pretas mostram desvio-padrão entre folds, não intervalos de confiança de 95%.

**Onde apontar:** As duas primeiras barras: XGBoost sem ponderação, 0,434, e Random Forest sem ponderação, 0,431. Depois, o valor de Friedman, 0,053.

**Podes dizer:**
> O XGBoost ficou em primeiro pela média definida como critério de seleção. Mas a vantagem sobre a Random Forest foi pequena. Os resultados não estabelecem que seja um classificador intrinsecamente superior.

**Cuidado:** Não digas que os modelos são equivalentes, nem que o resultado foi “quase significativo”. O teste não rejeitou a hipótese de igualdade de ranks ao nível de 0,05. A análise repetida do slide 16 ajuda a contextualizar esta ordenação.

## 9. Study I: Threshold Choice Mattered

**Mensagem:** O limiar escolhido detetou muitos progressores rápidos, mas produziu também muitos falsos positivos.

**Como ler a matriz:** As linhas representam a classe observada e as colunas a classe prevista. Positivo significa progressão rápida, não presença de ELA.

**Onde apontar:** Começa no 72, canto inferior direito: rápidos corretamente detetados. Mostra o 12, canto inferior esquerdo: rápidos não detetados. Depois, o 133, canto superior direito: classificados como rápidos, embora pertencessem à classe lenta.

**Podes dizer:**
> Detetámos 72 dos 84 progressores rápidos. Isto dá uma sensibilidade de 85,7%. No entanto, houve 133 falsos positivos. Das 205 classificações positivas, apenas 72 eram verdadeiras, o que dá uma precisão de 35,1%.

**Cuidado:** 85,7% não é a percentagem global de acerto. O limiar 0,21 veio do desenvolvimento, por maximização de F1, e não de uma definição de custos clínicos. Não é um limiar clinicamente validado.

## 10. Study I: Signals and Subgroup Errors

**Mensagem:** ALSFRS-R basal e FVC tiveram as maiores atribuições globais. A deteção de progressores rápidos foi menor no grupo com função basal mais preservada.

**Como ler o gráfico:** O comprimento representa a média do valor absoluto de SHAP. Mede a magnitude da contribuição para o modelo, não a direção do efeito.

**Onde apontar:** As duas primeiras barras, ALSFRS-R e FVC. Depois, os dois resultados à esquerda: 35/36 detetados e 6/11 detetados.

**Podes dizer:**
> O ALSFRS-R basal foi a variável com maior atribuição global, seguido da FVC. Mas a deteção não foi uniforme: identificámos 35 dos 36 progressores rápidos no grupo com ALSFRS-R até 35, e apenas seis dos onze no grupo acima de 42.

**Cuidado:** ALSFRS-R mais alto significa função mais preservada. Não significa ausência de progressão futura. A comparação é exploratória e o segundo grupo tem apenas onze casos positivos. A FVC faltava em 43,7% da coorte e foi imputada.

## 11. Study I: Patient-Level Report

**Mensagem:** O código consegue apresentar uma classificação e uma explicação local num relatório, mas este exemplo demonstra o funcionamento do sistema, não a sua validade clínica.

**Onde apontar:** “Fictitious profile”, depois 30,7%, depois o limiar de 0,21. Na tabela, usa apenas ALSFRS-R, com sinal positivo, e pulso, com sinal negativo, para explicar a direção das contribuições.

**Podes dizer:**
> Este é um perfil fictício. O modelo devolveu 30,7%, acima do limiar de 21%, pelo que o classificou como rápido. A tabela mostra cinco contribuições locais: algumas aumentam a saída do modelo e outras reduzem-na, relativamente à referência usada pelo SHAP.

**Cuidado:** As contribuições estão em log-odds. +0,2966 não significa mais 29,66 pontos percentuais de probabilidade. Não apresentes 30,7% como risco individual clinicamente validado. O relatório usa o modelo reajustado na coorte completa após a avaliação, não uma nova previsão de teste independente.

**Passagem para o Estudo II:**
> Até aqui considerei perda de função. Passo agora à sobrevivência curta, onde a classe que queremos detetar é ainda menos frequente.

## 12. Study II: Retrospective Replication

**Mensagem:** O Estudo II reconstrói uma tarefa publicada numa coorte desequilibrada, mas a referência principal é retrospetiva, não uma previsão feita no diagnóstico.

**Onde apontar:** Os 174 Short Survivors entre 1.502 participantes. Depois, os blocos à direita: partição, seleção dentro do treino e avaliação final.

**Podes dizer:**
> Apenas 11,6% desta coorte pertence à classe Short Survivor. Comparei sete classificadores e dez estratégias de desequilíbrio, com seleção limitada ao treino. A maioria das avaliações clínicas usadas ocorreu depois do diagnóstico, por isso apresento estes resultados como referência retrospetiva.

**Cuidado:** Não digas que estes modelos estimam sobrevivência no momento do diagnóstico. Separar treino e teste não resolve, por si só, a disponibilidade temporal dos preditores.

## 13. Study II: BalancedBagging Replication

**Mensagem:** A replicação recuperou um padrão qualitativo de melhoria de balanced accuracy em quatro das cinco famílias diretamente comparáveis.

**Como ler a tabela:** A coluna cinzenta mostra o classificador individual e a coluna à direita o BalancedBagging. São médias de balanced accuracy em validação cruzada, não ROC-AUC no teste.

**Onde apontar:** SVM, de 0,500 para 0,793, como exemplo de ganho. Depois, Naive Bayes, de 0,797 para 0,809, como exceção sem diferença estatisticamente significativa.

**Podes dizer:**
> Entre as cinco famílias comparáveis, quatro reproduziram o padrão de melhoria do estudo de referência. A exceção foi o Naive Bayes. Considerando as sete famílias desta dissertação, houve aumentos numéricos em todas e diferenças significativas em seis.

**Cuidado:** Isto é replicação parcial do padrão, não reprodução exata do protocolo ou dos valores. A sensibilidade aumentou e a especificidade diminuiu. Os testes usam folds com treino sobreposto, não experiências independentes. Melhor balanced accuracy não implica necessariamente melhor ROC-AUC.

## 14. Study II: ROC-AUC Hid a Threshold Problem

**Mensagem:** No MLP, a boa ordenação não se traduziu em deteção da classe positiva no limiar de 0,50. Mudar o limiar alterou a classificação sem mudar a ordenação.

**Como ler o gráfico:** As barras turquesa mostram ROC-AUC de validação cruzada. As rosa mostram sensibilidade no teste. São métricas e amostras de avaliação diferentes. O valor 0,918 à esquerda é a ROC-AUC do MLP no teste, enquanto a barra turquesa do MLP mostra 0,915 em validação cruzada.

**Onde apontar:** Primeiro, o par de barras do MLP, segundo a contar da direita: barra turquesa alta e rosa quase nula. Depois, os valores à esquerda, 0,918 e 0,029. Termina na alteração de um para 27 dos 35 casos detetados.

**Podes dizer:**
> O MLP ordenava os doentes com ROC-AUC de 0,918 no teste, mas no limiar de 0,50 detetou apenas um dos 35 Short Survivors. Com o limiar de 0,078, escolhido apenas no desenvolvimento, detetou 27. A ordenação não mudou nesta comparação. Mudou a regra que transforma o score numa classificação.

**Cuidado:** 0,918 de ROC-AUC não significa 91,8% de doentes corretamente classificados. As barras não mostram uma “queda de desempenho” entre a mesma métrica no treino e no teste. O objetivo de pelo menos 90% de sensibilidade no desenvolvimento resultou em 77,1% no teste, não numa garantia de 90%.

## 15. Study II: Model Explanations

**Mensagem:** Os modelos deram destaque ao atraso no diagnóstico e ao declínio funcional, mas estas associações descrevem a coorte e o comportamento dos modelos, não causas de sobrevivência.

**Como ler os gráficos:** À direita estão distribuições de características, não barras SHAP. Rosa representa Short Survivors e turquesa Standard Survival. As percentagens são calculadas dentro de cada grupo de sobrevivência.

**Onde apontar:** No gráfico do atraso no diagnóstico, compara as primeiras barras: 66,7% dos Short Survivors e 28,1% dos Standard Survival tinham atraso até oito meses. No gráfico da marcha, compara a categoria rápida: 47,7% e 5,0%.

**Podes dizer:**
> O atraso no diagnóstico teve a maior atribuição no LightGBM. Nesta coorte, um atraso curto e declínio rápido na marcha eram mais frequentes entre os Short Survivors. Estes padrões ajudam a perceber os sinais que o modelo utilizou.

**Cuidado:** Não concluas que diagnosticar mais cedo causa menor sobrevivência. Os grupos são definidos por um alvo contado desde o início dos sintomas, e os dados foram geralmente recolhidos depois do diagnóstico. O atraso foi o primeiro preditor nos dois modelos, mas isso não significa concordância em toda a ordenação das variáveis.

## 16. Validation and Timing Sensitivity

**Mensagem:** A ordenação dos modelos do Estudo I e os resultados do Estudo II dependem das partições e das regras temporais usadas.

**Onde apontar, Estudo I:** A tabela da esquerda: Random Forest balanceada com 0,422 e XGBoost sem ponderação com 0,414 na validação estratificada repetida. Relaciona com a pequena vantagem original do XGBoost no slide 8.

**Onde apontar, Estudo II:** As três linhas à direita, lendo também os tamanhos do teste e os eventos. Referência: 301/35; entrada até ao mês 18: 91/34; landmark: 33/5.

**Podes dizer:**
> Ao repetir a validação do Estudo I com os parâmetros guardados, a Random Forest balanceada passou a ter a maior média. No Estudo II, o LightGBM teve ROC-AUC de 0,923 na referência, 0,828 com restrição de entrada e 0,693 no landmark de 18 meses. Isto mostra que não podemos separar os valores do protocolo que os produziu.

**Cuidado:** Não são três avaliações emparelhadas da mesma tarefa e da mesma população. Mudam as coortes e, no landmark, também o alvo. A diferença não quantifica isoladamente o viés temporal. A restrição de entrada não limita, por si só, as datas de todos os preditores. O landmark limita a informação ao momento de previsão e avalia mortes entre os meses 18 e 24, mas só tem cinco eventos no teste. No Estudo I não houve novo Optuna nem substituição da análise principal.

## 17. Conclusion

**Mensagem:** O contributo está no desenvolvimento e exame dos protocolos, incluindo o efeito dos limiares, e não na identificação de um classificador universalmente superior.

**Onde apontar:** 72/84 no Estudo I e a passagem de 1/35 para 27/35 no MLP do Estudo II. Termina com os repositórios, sem ler os endereços completos.

**Podes dizer:**
> No Estudo I, o limiar permitiu detetar grande parte dos progressores rápidos, com muitos falsos positivos. No Estudo II, a alteração do limiar mudou muito a deteção pelo MLP. A dissertação mostra por que razão a validação, o momento de observação e o ponto de operação fazem parte da interpretação do modelo. O código dos dois estudos está disponível nos repositórios indicados.

**Cuidado:** Não apresentes os resultados como validação de duas ferramentas prontas para uso clínico.

## Distinções que convém saber explicar

### Corte do alvo e limiar de decisão

O corte do alvo define a classe observada: no Estudo I, um declive suficientemente negativo pertence à classe rápida. O limiar de decisão aplica-se à saída do classificador: se o score for pelo menos 0,21, o modelo prevê a classe rápida. Definem coisas diferentes e usam unidades diferentes.

### Sensibilidade e precisão

Sensibilidade pergunta: entre os casos verdadeiramente positivos, quantos detetei? No Estudo I, 72/84 = 85,7%.

Precisão pergunta: entre os que classifiquei como positivos, quantos eram positivos? No mesmo teste, 72/(72+133) = 35,1%.

### AUC e percentagem de acerto

ROC-AUC e PR-AUC avaliam a ordenação ao longo de vários limiares. Não são a percentagem de classificações corretas num limiar. Neste projeto, PR-AUC é calculada como average precision. Um score elevado numa dessas métricas não escolhe automaticamente um limiar útil.

### Balanced accuracy

É a média entre sensibilidade e especificidade. Uma melhoria pode decorrer de maior deteção da classe minoritária no ponto de operação, mesmo sem melhoria de ROC-AUC.

### SHAP global e local

No gráfico global do slide 10, o valor absoluto médio mostra a magnitude da contribuição, sem a direção. No relatório local do slide 11, o sinal mostra se cada contribuição aumenta ou reduz a saída do modelo relativamente à referência. Nenhum estabelece causalidade.

### Landmark de 18 meses

Define um momento comum de previsão. Nesta análise, usa apenas informação permitida até ao mês 18 em participantes vivos e observados nessa altura, para classificar morte entre os meses 18 e 24. É uma pergunta diferente da referência retrospetiva original.

## Como ensaiar com este guião

1. Abre um slide e lê apenas a mensagem principal deste guião.
2. Fecha o guião e tenta explicar o slide em duas ou três frases. Podes consultar números exatos.
3. Volta a abrir o guião e confirma os pontos de interpretação assinalados.
4. Treina primeiro os slides 7, 8, 9, 10, 14 e 16, que exigem mais cuidado na leitura dos resultados.
5. Só depois faz o ensaio completo e cronometrado. As notas não são uma medição do tempo real de apresentação.

Se te perderes, regressa ao elemento concreto do slide: “O que interessa aqui é a diferença entre estes dois valores.” Identifica os valores e explica o que representam. Não avances uma interpretação que não consigas justificar.

## Fontes usadas para preparar este guião

- Apresentação de 26 de outubro de 2026, incluindo as notas e as figuras efetivamente apresentadas.
- `overleaf/images/tables/review_s1_repeated_cv.tex`, para o âmbito da validação complementar com parâmetros fixos.
- `overleaf/images/tables/review_s2_entry_restricted.tex`, para distinguir restrição da entrada e restrição das datas dos preditores.

O PowerPoint, a tese e os resultados não foram alterados ao preparar este guião. Este ficheiro fica na pasta local da apresentação, excluída do Git.
