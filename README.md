# Homework 2 — Estatística para Engenheiros

<p align="center">
  <strong>Um serviço web, quatro perguntas: da contagem de requisições à temperatura da CPU, modelado com probabilidade, simulado em R e documentado em LaTeX.</strong>
</p>

<p align="center">
  <img alt="Status: concluído" src="https://img.shields.io/badge/status-conclu%C3%ADdo-276DC3?style=flat-square&labelColor=143C53">
  <img alt="Disciplina TI0111" src="https://img.shields.io/badge/disciplina-TI0111-276DC3?style=flat-square&labelColor=143C53">
  <img alt="R base, sem pacotes externos" src="https://img.shields.io/badge/R-base%2C%20sem%20pacotes-276DC3?style=flat-square&logo=r&logoColor=white&labelColor=143C53">
  <img alt="Relatórios em LaTeX" src="https://img.shields.io/badge/relat%C3%B3rios-LaTeX-276DC3?style=flat-square&logo=latex&logoColor=white&labelColor=143C53">
  <img alt="Semente fixa 581706" src="https://img.shields.io/badge/semente-581706-276DC3?style=flat-square&labelColor=143C53">
  <img alt="4 questões e 18 itens" src="https://img.shields.io/badge/escopo-4%20quest%C3%B5es%20%C2%B7%2018%20itens-276DC3?style=flat-square&labelColor=143C53">
</p>

<p align="center">
  <a href="#visão-geral">Visão geral</a> •
  <a href="#resultados-em-destaque">Resultados</a> •
  <a href="#o-fio-condutor">Fio condutor</a> •
  <a href="#questão-1--distribuição-binomial-e-máxima-verossimilhança">Questão 1</a> •
  <a href="#questão-2--alertas-críticos-e-aproximação-de-poisson">Questão 2</a> •
  <a href="#questão-3--temperatura-da-cpu-e-boxmuller">Questão 3</a> •
  <a href="#questão-4--correlação-e-regressão-linear">Questão 4</a> •
  <a href="#relatório-final">Relatório final</a> •
  <a href="#reprodutibilidade">Reprodutibilidade</a> •
  <a href="#estrutura-de-pastas">Estrutura</a> •
  <a href="#como-executar">Como executar</a> •
  <a href="#decisões-metodológicas">Decisões metodológicas</a> •
  <a href="#equipe">Equipe</a>
</p>

---

## Visão geral

Este repositório reúne o **Homework 2** da disciplina **TI0111 — Estatística para Engenheiros**. O trabalho acompanha um mesmo cenário do começo ao fim: um **serviço web** que recebe requisições, gera alertas críticos e aquece a CPU do servidor. Cada questão parte dos resultados da anterior:

| Questão | Pergunta central | Ferramentas estatísticas |
| --- | --- | --- |
| **1** | Quantas requisições de um lote de 50 exigem processamento adicional? | Distribuição binomial, PMF e CDF, momentos, máxima verossimilhança |
| **2** | Quantos alertas críticos o servidor registra por dia? | Binomial com $N$ grande, aproximação de Poisson, simulação de 10.000 dias |
| **3** | Como simular a temperatura da CPU e definir uma temperatura crítica? | Transformação de Box–Muller, distribuição normal, quantis |
| **4** | A carga de requisições está associada à temperatura? | Correlação de Pearson, regressão linear (OLS), $R^2$ e resíduos |

Cada item tem um **script em R** (apenas R base) que calcula ou simula os resultados e um **relatório em LaTeX** que apresenta a dedução teórica, compara teoria e simulação e interpreta os números. Cada questão também tem um **relatório consolidado**, com sumário e conclusão, e o trabalho completo está reunido no **[relatório final](#relatório-final)**.

## Resultados em destaque

| Item | Resultado | Valor |
| --- | --- | --- |
| 1.1 | Probabilidade da equipe | $p = 0{,}08$ |
| 1.2 | Modelo da contagem de requisições | $X \sim \text{Binomial}(50;\ 0{,}08)$ |
| 1.4 | Valor esperado, variância e desvio padrão | $E[X] = 4$, $\text{Var}(X) = 3{,}68$, $DP(X) \approx 1{,}9183$ |
| 1.5 | Probabilidade auxiliar usada na Questão 3 | $r = P(X \ge 4) \approx 0{,}5747$ |
| 1.6 | Estimador de máxima verossimilhança | $\hat p = X/n$ |
| 1.7 | Erro do MLE de $n = 50$ para $n = 50.000$ | de $0{,}020$ para $0{,}00076$ |
| 2.1 | Volume diário e probabilidade de alerta | $N = 4.000.000$, $p_{\text{alerta}} \approx 4{,}80 \times 10^{-7}$ |
| 2.1 | Aproximação de Poisson | $\lambda = \sqrt{3{,}68} \approx 1{,}9183$, erro máximo $\approx 6{,}8 \times 10^{-8}$ |
| 2.2 | Diferença entre as variâncias binomial e Poisson | $9{,}2 \times 10^{-7}$ |
| 3.1 | Tamanho da amostra de temperaturas | $n_T = 400$ |
| 3.3 | Temperatura crítica | $T_{\text{crit}} \approx 61{,}34\ ^\circ\text{C}$ |
| 4.2 | Correlação de Pearson entre $X$ e $T$ | $r \approx 0{,}529$ (positiva e moderada) |
| 4.3 | Reta de regressão | $\hat T = 57{,}92 + 1{,}06\,X$ |
| 4.4 | Coeficiente de determinação | $R^2 \approx 0{,}280$ |

## O fio condutor

Todo o trabalho deriva de um único número: a **maior matrícula da equipe**, $M = 581706$. Ela define $p$, que define a binomial da Questão 1, cujos momentos parametrizam as Questões 2, 3 e 4. A mesma matrícula é usada como semente aleatória.

```mermaid
flowchart LR
    M["Maior matrícula<br/>M = 581706"] --> P["p = 0,05 + (M mod 100)/200<br/>p = 0,08"]
    P --> X["Q1 · X ~ Binomial(50; 0,08)"]
    X --> MC["m = E[X] = 4<br/>c = DP(X) ≈ 1,918"]
    X --> R["r = P(X ≥ 4) ≈ 0,575"]
    MC --> Y["Q2 · N = 4.000.000<br/>Y ≈ Poisson(λ = c)"]
    MC --> T["Q3 · n_T = 400 temperaturas<br/>T ~ N(62; 3,5²)"]
    R --> TC["Q3 · T_crit ≈ 61,34 °C"]
    X --> Q4["Q4 · 100 pares (X, T)<br/>correlação e regressão"]
    T --> Q4
```

---

## Questão 1 — Distribuição binomial e máxima verossimilhança

📄 Relatório consolidado: [`relatorio_questao-1.tex`](Questão-1/relatorio_questao-1.tex)

Seja $X$ o número de requisições, em um lote de $n = 50$, que exigem processamento adicional. Como há um número fixo de ensaios independentes, com dois resultados possíveis e probabilidade constante, $X$ segue uma **distribuição binomial**:

$$
P(X = x) = \binom{50}{x}(0{,}08)^x(0{,}92)^{50-x}, \qquad x \in \{0, 1, \ldots, 50\}.
$$

| Item | Conteúdo | Arquivos |
| --- | --- | --- |
| 1.1 | Cálculo de $p$ a partir da maior matrícula: $p = 0{,}05 + 6/200 = 0{,}08$ | [`.tex`](Questão-1/1.1.Calculo_de_p/1.1.calculo_de_p.tex) |
| 1.2 | Justificativa do modelo binomial, parâmetros, PMF e suporte; a PMF pela fórmula é conferida contra `dbinom()` | [`.r`](Questão-1/1.2.Dist_PMF/1.2.dist_PMF.r) · [`.tex`](Questão-1/1.2.Dist_PMF/1.2.dist_PMF.tex) |
| 1.3 | Gráficos da PMF (hastes) e da CDF (escada), com análise de moda, assimetria e caudas | [`.r`](Questão-1/1.3.Graf_PMF_CDF/1.3.graf_pmf_cdf.r) · [`.tex`](Questão-1/1.3.Graf_PMF_CDF/1.3.graf_pmf_cdf.tex) |
| 1.4 | $E[X] = 4$, $\text{Var}(X) = 3{,}68$ e $DP(X) \approx 1{,}9183$, pela teoria e em R | [`.r`](Questão-1/1.4.Esperanca_Variancia/1.4.calculo_esperan_vari_desvpad.r) · [`.tex`](Questão-1/1.4.Esperanca_Variancia/1.4.calculo_esperan_vari_desvpad.tex) |
| 1.5 | $P(X \ge 20)$, $P(30 < X < 43)$, $P(X = 31)$ e o parâmetro auxiliar $r$ | [`.R`](Questão-1/1.5.Calculos_Probabilidades/1.5.probabilidades_em_r.R) · [`.tex`](Questão-1/1.5.Calculos_Probabilidades/1.5.calculo_probabilidades.tex) |
| 1.6 | Verossimilhança, log-verossimilhança e dedução do MLE $\hat p = X/n$, incluindo os casos de fronteira $k = 0$ e $k = 50$ | [`.r`](Questão-1/1.6.Verossi_MLE/1.6.verossi_MLE.r) · [`.tex`](Questão-1/1.6.Verossi_MLE/1.6.verossi_MLE.tex) |
| 1.7 | Simulação de uma amostra Bernoulli, cálculo de $\hat p$ e convergência com o aumento de $n$ | [`.r`](Questão-1/1.7.Bernolli_MLE/1.7.mle_bernoulli.r) · [`.tex`](Questão-1/1.7.Bernolli_MLE/1.7.c_d.mle_bernoulli.tex) |

**Destaques**

- A moda está em $x = 4$, com $P(X = 4) \approx 0{,}2037$. O intervalo $2 \le X \le 6$ concentra cerca de **81,5%** da probabilidade, e a distribuição tem assimetria positiva.
- Os eventos com muitas requisições adicionais são praticamente impossíveis: $P(X \ge 20) \approx 5{,}08 \times 10^{-10}$ e $P(30 < X < 43) \approx 6{,}51 \times 10^{-22}$.
- Na amostra simulada ($n = 50$), saíram $k = 5$ sucessos, logo $\hat p = 0{,}10$. A diferença de $0{,}02$ fica abaixo de um erro padrão ($\approx 0{,}0384$). Com $n = 50.000$, o erro cai para $0{,}00076$, o que ilustra a **consistência** do estimador.

<p align="center">
  <img src="Questão-1/imagens/pmf_binomial.png" width="49%" alt="Gráfico de hastes da PMF da Binomial(50; 0,08), com pico em x = 4 e probabilidades praticamente nulas a partir de x = 15">
  <img src="Questão-1/imagens/cdf_binomial.png" width="49%" alt="Gráfico em escada da CDF da Binomial(50; 0,08), que sobe rapidamente entre x = 2 e x = 6 e se aproxima de 1 a partir de x = 10">
</p>

<p align="center">
  <img src="Questão-1/imagens/mle_convergencia.png" width="70%" alt="Estimativas do MLE para n = 50, 500, 5000 e 50000 em escala logarítmica, aproximando-se da linha tracejada vermelha em p = 0,08">
</p>

---

## Questão 2 — Alertas críticos e aproximação de Poisson

📄 Relatório consolidado: [`relatorio_questao-2.tex`](Questão-2/relatorio_questao-2.tex)

Seja $Y$ o número de alertas críticos em um dia. A partir de $m = E[X] = 4$ e $c = DP(X) = \sqrt{3{,}68}$:

$$
N = \text{round}(m \cdot 10^6) = 4.000.000, \qquad p_{\text{alerta}} = \frac{c}{N} \approx 4{,}7958 \times 10^{-7}, \qquad Y \sim \text{Binomial}(N,\ p_{\text{alerta}}) \approx \text{Poisson}(\lambda = c).
$$

| Item | Conteúdo | Arquivos |
| --- | --- | --- |
| 2.1 | Cálculo de $N$ e $p_{\text{alerta}}$, formulação da aproximação de Poisson e comparação ponto a ponto das PMFs para $k = 0, \ldots, 6$ | [`.r`](Questão-2/2.1.Aproximacao_Poisson/2.1.aproximacao_poisson.r) · [`.tex`](Questão-2/2.1.Aproximacao_Poisson/2.1.aproximacao_poisson.tex) |
| 2.2 | Valor esperado e variância pelo modelo exato e pela aproximação, com a diferença quantificada | [`.r`](Questão-2/2.2.Exata_Poisson/2.2.Exata_Poisson.r) · [`.tex`](Questão-2/2.2.Exata_Poisson/2.2.Exata_Poisson.tex) |
| 2.3 | Simulação de 10.000 dias com `rbinom()` e comparação gráfica com a PMF de Poisson | [`.r`](Questão-2/2.3.Simulacao_Dias/2.3.Simulacao_Dias.r) · [`.tex`](Questão-2/2.3.Simulacao_Dias/2.3.Simulacao_Dias.tex) |

**Destaques**

- As PMFs binomial e de Poisson coincidem até a 6ª casa decimal. A maior diferença absoluta é $\approx 6{,}76 \times 10^{-8}$, em $k = 0$.
- As médias são **idênticas** por construção ($\lambda = N p_{\text{alerta}}$). As variâncias diferem por $N p_{\text{alerta}}^2 = 9{,}2 \times 10^{-7}$, uma diferença relativa de apenas $p_{\text{alerta}} \approx 0{,}000048\%$.
- Na simulação de 10.000 dias, a média foi $1{,}9026$ e a variância $1{,}8719$, contra o valor teórico de $1{,}9183$ para ambas.

<p align="center">
  <img src="Questão-2/imagens/2.3.grafico_binomial_poisson.png" width="85%" alt="Barras da frequência relativa de alertas diários em 10.000 dias simulados com a binomial exata, sobrepostas pela PMF de Poisson com lambda ≈ 1,9183; as barras e os pontos praticamente coincidem, com pico em 1 e 2 alertas">
</p>

---

## Questão 3 — Temperatura da CPU e Box–Muller

📄 Relatório consolidado: [`relatorio_questao-3.tex`](Questão-3/relatorio_questao-3.tex)

Em operação normal, a temperatura da CPU segue $T \sim \mathcal{N}(62;\ 3{,}5^2)$. A questão implementa a **transformação de Box–Muller** do zero e a compara com o gerador nativo do R:

$$
Z_1 = \sqrt{-2\ln U_1}\,\cos(2\pi U_2), \qquad Z_2 = \sqrt{-2\ln U_1}\,\sin(2\pi U_2), \qquad T = 62 + 3{,}5\,Z.
$$

| Item | Conteúdo | Arquivos |
| --- | --- | --- |
| 3.1 | Função `box_muller()` em R base e $n_T = \text{round}(100m) = 400$ temperaturas | [`.r`](Questão-3/3.1.Funcao_Box_Muller/3.1.Funcao_Box_Muller.r) · [`.tex`](Questão-3/3.1.Funcao_Box_Muller/3.1.Funcao_Box_Muller.tex) |
| 3.2 | Geração sequencial de dois conjuntos (Box–Muller e `rnorm()`) com uma única semente | [`.R`](Questão-3/3.2.Geracao_dados_temperatura/3.2.Geracao_dados_temp.R) · [`.tex`](Questão-3/3.2.Geracao_dados_temperatura/3.2.dados_temp.tex) |
| 3.3 | Temperatura crítica, estatísticas amostrais e probabilidades teóricas vs. empíricas | [`.R`](<Questão-3/3.3.Temperatura crítica e estatísticas/3.3.Temperatura crítica e estatísticas.R>) · [`.tex`](<Questão-3/3.3.Temperatura crítica e estatísticas/3.3.Temperatura crítica e estatísticas.tex>) |
| 3.4 | Histogramas de densidade sobrepostos à PDF normal teórica | [`.R`](Questão-3/3.4.Histogramas_Temperaturas/3.4.histogramas_temperaturas.R) · [`.tex`](Questão-3/3.4.Histogramas_Temperaturas/3.4.histogramas_temperaturas.tex) |

**Destaques**

- A temperatura crítica vem da inversão da normal com a probabilidade $r$ da Questão 1: $T_{\text{crit}} = 62 + 3{,}5\,\Phi^{-1}(1 - r) \approx 61{,}34\ ^\circ\text{C}$.
- As duas amostras reproduzem bem os parâmetros teóricos, com desvios abaixo de um erro padrão:

| Método | Média (°C) | Desvio padrão (°C) | $P(T > 68)$ | $P(60 < T < 65)$ | $P(T > T_{\text{crit}})$ |
| --- | --- | --- | --- | --- | --- |
| Teórico | 62,000 | 3,500 | 4,32% | 52,05% | 57,47% |
| Box–Muller | 61,982 | 3,392 | 5,00% | 51,00% | 54,00% |
| `rnorm()` | 62,136 | 3,572 | 5,00% | 49,25% | 60,75% |

<p align="center">
  <img src="Questão-3/imagens/3.4.histogramas_comparacao.png" width="100%" alt="Dois histogramas de densidade lado a lado, Box-Muller em azul e rnorm em verde, ambos com 400 temperaturas, sobrepostos à curva normal teórica vermelha e à linha tracejada da média em 62 °C">
</p>

---

## Questão 4 — Correlação e regressão linear

📄 Relatório consolidado: [`relatorio_questao-4.tex`](Questão-4/relatorio_questao-4.tex)

Foram simulados **100 pares** $(X_i, T_i)$ com as marginais das Questões 1 e 3 e uma dependência positiva introduzida por um fator latente comum, com correlação $\rho = 0{,}5$ entre as normais geradoras:

$$
X_i = F_X^{-1}\big(\Phi(Z_i)\big), \qquad T_i = 62 + 3{,}5\left(\rho Z_i + \sqrt{1-\rho^2}\,E_i\right), \qquad Z_i, E_i \overset{\text{ind.}}{\sim} \mathcal{N}(0, 1).
$$

| Item | Conteúdo | Arquivos |
| --- | --- | --- |
| 4.1 | Geração dos 100 pares e exportação em CSV | [`.R`](<Questão-4/4.1.Geração das 100 observações emparelhadas/4.1.Geração das 100 observações emparelhadas.R>) · [`.tex`](<Questão-4/4.1.Geração das 100 observações emparelhadas/4.1.Geração das 100 observações emparelhadas.tex>) · [`.csv`](<Questão-4/4.1.Geração das 100 observações emparelhadas/dados/pares-item-4-1.csv>) |
| 4.2 | Diagrama de dispersão e correlação de Pearson, calculada pela fórmula e com `cor()` | [`.R`](Questão-4/4.2.Dispersao_e_pearson/4.2.Dispersao_e_pearson.R) · [`.tex`](Questão-4/4.2.Dispersao_e_pearson/4.2-Dispersao_e_pearson.tex) |
| 4.3 | Regressão linear simples por mínimos quadrados, pela fórmula e com `lm()` | [`.R`](Questão-4/4.3.Regressao_linear/4.3.Regressao_linear.R) · [`.tex`](Questão-4/4.3.Regressao_linear/4.3.Regressao_linear.tex) |
| 4.4 | $R^2$, análise de resíduos e limitações do modelo | [`.R`](Questão-4/4.4.R2_residuos_e_limitacoes/4.4.R2_residuos_e_limitacoes.R) · [`.tex`](Questão-4/4.4.R2_residuos_e_limitacoes/4.4.R2_residuos_e_limitacoes.tex) |

**Destaques**

- $r \approx 0{,}529$: associação linear **positiva e moderada**, coerente com o $\rho = 0{,}5$ usado na simulação.
- Reta ajustada: $\hat T = 57{,}92 + 1{,}06\,X$. Cada requisição adicional no lote está associada, em média, a cerca de **+1,06 °C** na temperatura.
- $R^2 \approx 0{,}280$: a reta explica cerca de 28% da variação de $T$. Os resíduos se distribuem em torno de zero, e os alinhamentos verticais vêm do fato de $X$ ser discreta.
- **Limitações discutidas no relatório:** correlação não implica causalidade (a dependência foi imposta pela simulação), a extrapolação para além da faixa observada ($1 \le X \le 9$) não é confiável e outros fatores térmicos ficam fora do modelo.

<p align="center">
  <img src="Questão-4/imagens/dispersao_item_4_2.png" width="49%" alt="Diagrama de dispersão da temperatura da CPU em função de X, com pontos em colunas verticais de X = 1 a 9 e tendência crescente">
  <img src="Questão-4/imagens/regressao_item_4_3.png" width="49%" alt="O mesmo diagrama de dispersão com a reta de regressão em vermelho, crescente, passando pelo centro da nuvem de pontos">
</p>

<p align="center">
  <img src="Questão-4/imagens/residuos_vs_ajustados.png" width="49%" alt="Resíduos versus valores ajustados, espalhados acima e abaixo da linha tracejada em zero, em colunas verticais">
  <img src="Questão-4/imagens/qqplot_residuos.png" width="49%" alt="Q-Q plot normal dos resíduos, com os pontos próximos da reta vermelha no centro e leve afastamento nas caudas">
</p>

---

## Relatório final

📘 [`Relatorio_final.tex`](Relatorio_final.tex)

O relatório final reúne as quatro questões em um único documento, com capa, sumário e uma linguagem pensada também como **guia de estudo para a prova**. Ele é autocontido: tem preâmbulo próprio e não depende dos relatórios das questões.

| Seção | Conteúdo |
| --- | --- |
| Resumo | Visão geral do cenário e dos principais resultados |
| Questões 1 a 4 | Todos os itens (1.1 a 4.4) com dedução passo a passo, trechos de código em R e interpretação dos números |
| Síntese geral | Como os resultados de uma questão alimentam a seguinte |
| Guia de estudo | O que saber justificar sem consultar o R, tabela de funções essenciais em R e questões de treino com respostas curtas |
| Conclusão e material de referência | Fechamento do trabalho e fontes consultadas |

Ao longo do texto, caixas **"Ponto para a prova"** destacam os conceitos mais importantes. A PMF da Questão 1 e a dispersão da Questão 4 são desenhadas diretamente em LaTeX (TikZ/`pgfplots`). Os demais gráficos gerados em R são inseridos apenas se os arquivos `.png` estiverem disponíveis na compilação (veja [Relatórios em LaTeX](#relatórios-em-latex)).

---

## Reprodutibilidade

- **Somente R base.** Nenhum pacote externo é necessário: `dbinom`, `pbinom`, `qbinom`, `rbinom`, `dpois`, `runif`, `rnorm`, `pnorm`, `qnorm`, `lm`, `cor`, `hist` e `plot`.
- **Sementes fixas.** As simulações usam `set.seed(581706)`, a maior matrícula da equipe. A única exceção é o item 2.3, que usa `set.seed(123)`.
- **Gerador explícito.** Os itens 3.3 e 4.1 fixam `Mersenne-Twister` com `normal.kind = "Inversion"`, para que os resultados não dependam da configuração padrão da versão do R.
- **Verificações automáticas.** Vários scripts usam `stopifnot()` para conferir os próprios resultados:
  - **1.2:** a PMF pela fórmula é igual à de `dbinom()` e soma 1;
  - **2.2:** as médias coincidem e a diferença das variâncias é igual a $c^2/N$;
  - **3.2:** os vetores têm exatamente 400 valores finitos;
  - **4.2 e 4.3:** $r$, $\hat\beta_0$ e $\hat\beta_1$ calculados pelas fórmulas são iguais aos de `cor()` e `lm()`.
- **Teoria × computação.** Todo resultado analítico do relatório é recalculado no script correspondente.

## Estrutura de pastas

```text
.
├── Questão-1/                         # Binomial, probabilidades e máxima verossimilhança
│   ├── 1.1.Calculo_de_p/
│   ├── 1.2.Dist_PMF/
│   ├── 1.3.Graf_PMF_CDF/
│   ├── 1.4.Esperanca_Variancia/
│   ├── 1.5.Calculos_Probabilidades/
│   ├── 1.6.Verossi_MLE/
│   ├── 1.7.Bernolli_MLE/
│   ├── imagens/                       # PMF, CDF e convergência do MLE
│   └── relatorio_questao-1.tex        # Relatório consolidado
├── Questão-2/                         # Alertas críticos e aproximação de Poisson
│   ├── 2.1.Aproximacao_Poisson/
│   ├── 2.2.Exata_Poisson/
│   ├── 2.3.Simulacao_Dias/
│   ├── imagens/
│   └── relatorio_questao-2.tex        # Relatório consolidado
├── Questão-3/                         # Temperatura da CPU e Box–Muller
│   ├── 3.1.Funcao_Box_Muller/
│   ├── 3.2.Geracao_dados_temperatura/
│   ├── 3.3.Temperatura crítica e estatísticas/
│   ├── 3.4.Histogramas_Temperaturas/
│   ├── imagens/                       # Histogramas individuais e comparativo
│   └── relatorio_questao-3.tex        # Relatório consolidado
├── Questão-4/                         # Correlação, regressão e resíduos
│   ├── 4.1.Geração das 100 observações emparelhadas/
│   │   └── dados/                     # pares-item-4-1.csv e modelo ajustado (.rds)
│   ├── 4.2.Dispersao_e_pearson/
│   ├── 4.3.Regressao_linear/
│   ├── 4.4.R2_residuos_e_limitacoes/
│   ├── imagens/                       # Dispersão, reta ajustada, resíduos e Q-Q plot
│   └── relatorio_questao-4.tex        # Relatório consolidado
├── Relatorio_final.tex                # Relatório final com as quatro questões
└── README.md
```

Cada pasta de item segue o mesmo padrão: **um script `.R`/`.r`** com os cálculos e **um `.tex`** com o relatório do item.

## Como executar

### Pré-requisitos

| Ferramenta | Uso | Observação |
| --- | --- | --- |
| [R](https://cran.r-project.org/) ≥ 4.0 | Scripts de cálculo e simulação | Nenhum pacote adicional |
| Distribuição LaTeX ([TeX Live](https://tug.org/texlive/), [MiKTeX](https://miktex.org/) ou [Overleaf](https://www.overleaf.com/)) | Compilação dos relatórios | Usa `babel`, `amsmath`, `booktabs`, `graphicx`, `siunitx` e `pgfplots` |

### Scripts em R

```bash
git clone https://github.com/MontenegroEngComp/Homework2.git
cd Homework2

# Exemplo: distribuição binomial (item 1.2)
Rscript "Questão-1/1.2.Dist_PMF/1.2.dist_PMF.r"
```

Os scripts que só calculam valores (1.2, 1.4, 1.5, 1.6, 2.1, 2.2, 3.1 e 3.3) funcionam a partir de qualquer diretório. Os que leem ou gravam arquivos funcionam **tanto na raiz do repositório quanto na pasta do próprio item** e encontram sozinhos as pastas `imagens/` e `dados/`:

| Item | Entrada | Saída |
| --- | --- | --- |
| 1.3 | — | `Questão-1/imagens/pmf_binomial.png` e `cdf_binomial.png` |
| 1.7 | — | `Questão-1/imagens/mle_convergencia.png` |
| 2.3 | — | `Questão-2/imagens/2.3.grafico_binomial_poisson.png` |
| 3.2 | — | `temperaturas_q3_2.rds` (no diretório atual) |
| 3.4 | — | Três histogramas em `Questão-3/imagens/` |
| 4.1 | — | `4.1.…/dados/pares-item-4-1.csv` |
| 4.2 | `pares-item-4-1.csv` | `Questão-4/imagens/dispersao_item_4_2.png` |
| 4.3 | `pares-item-4-1.csv` | `Questão-4/imagens/regressao_item_4_3.png` e `4.1.…/dados/modelo_ols_4_3.rds` |
| 4.4 | — (regenera os pares com a mesma semente) | `Questão-4/imagens/residuos_vs_ajustados.png` e `qqplot_residuos.png` |

Para reproduzir a Questão 4 do zero, execute os itens na ordem 4.1 → 4.2 → 4.3 → 4.4. No **RStudio**, defina o diretório de trabalho em *Session → Set Working Directory* antes de usar *Source*.

### Relatórios em LaTeX

```bash
cd Questão-1
pdflatex relatorio_questao-1.tex
pdflatex relatorio_questao-1.tex   # segunda passagem para o sumário e as referências
```

Os relatórios dos itens são independentes (cada um tem preâmbulo próprio) e podem ser compilados individualmente a partir da pasta do item. Para usar o **Overleaf**, envie a pasta da questão inteira, incluindo `imagens/`, para que os gráficos sejam encontrados.

O **relatório final** é compilado a partir da raiz do repositório:

```bash
pdflatex Relatorio_final.tex
pdflatex Relatorio_final.tex   # segunda passagem para o sumário
```

Ele procura os gráficos gerados em R (`2.3.grafico_binomial_poisson.png`, `3.4.histogramas_comparacao.png`, `dispersao_item_4_2.png`, `regressao_item_4_3.png` e `residuos_vs_ajustados.png`) **no mesmo diretório do `.tex`**. Se algum não for encontrado, o documento compila normalmente e a figura é omitida. Para incluí-los, copie os arquivos das pastas `imagens/` para a raiz antes de compilar (ou, no Overleaf, envie-os junto com o `.tex`).

## Decisões metodológicas

- **Precisão em probabilidades minúsculas.** Eventos como $P(30 < X < 43)$, da ordem de $10^{-22}$, são calculados somando a PMF (`sum(dbinom(31:42, ...))`) e não por `1 - pbinom(...)`, o que evita o cancelamento catastrófico em ponto flutuante. Pelo mesmo motivo, as caudas superiores usam `lower.tail = FALSE`.
- **Evento discreto bem definido.** Como $X$ é inteiro, $P(X \ge E[X])$ é calculado como $P(X \ge \lceil m \rceil) = 1 - P(X \le 3)$.
- **Box–Muller numericamente seguro.** $U_1$ é limitado inferiormente por `.Machine$double.xmin`, para nunca avaliar $\ln(0)$. A função gera $\lceil n/2 \rceil$ pares e descarta o excedente quando $n$ é ímpar.
- **Amostras independentes com uma única semente.** Na Questão 3, a semente é definida uma vez e os dois conjuntos são gerados em sequência. Assim, cada método consome um trecho diferente do fluxo pseudoaleatório.
- **Dependência controlada na Questão 4.** Os pares são construídos com um fator normal comum: a contagem binomial vem da transformação por quantis (`qbinom(pnorm(Z))`) e a temperatura, de uma combinação de normais com variância 1. Assim, **as marginais exatas das Questões 1 e 3 são preservadas** e uma associação positiva é introduzida de forma explícita e documentada.
- **Variância amostral vs. populacional.** Nas comparações com a teoria, os relatórios indicam quando a medida é amostral (`var()` e `sd()`, com denominador $n - 1$) e quando é populacional.
- **Convenção numérica.** Os relatórios usam vírgula decimal (padrão brasileiro, via `babel`/`icomma`/`siunitx`). Os scripts e as saídas do R usam ponto.

## Equipe

| Integrante |
| --- |
| Allan Martins Gadelha |
| Clarisse Maria Cabral Montenegro |
| Maria Luisa Fernandes de Mendonça |
| Sara de Sousa Magalhães |

<p align="center">
  <sub>TI0111 — Estatística para Engenheiros · Homework 2</sub>
</p>
