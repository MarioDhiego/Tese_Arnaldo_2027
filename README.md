# Orfandade e Proteção Infantojuvenil

![Quarto](https://img.shields.io/badge/Quarto-Website-447099?logo=quarto&logoColor=white)
![R](https://img.shields.io/badge/R-4.5-276DC3?logo=r&logoColor=white)
![Status](https://img.shields.io/badge/Status-Coleta%20em%20Andamento-brightgreen)
![GitHub Pages](https://img.shields.io/badge/Live-GitHub%20Pages-0d3b66?logo=github)

Painel analítico e psicométrico da Tese de Doutorado intitulada **"A orfandade entre outras experiências adversas na infância e as medidas de proteção à criança e ao adolescente na Mesorregião de Belém"**.

🔗 **Acesse o site publicado:** [mariodhiego.github.io/Tese_Arnaldo_2027](https://mariodhiego.github.io/Tese_Arnaldo_2027/)

---

## Sobre a Pesquisa

- **Doutorando:** Arnaldo José Pedrosa Gomes (`PPGTPC/UFPA`)
- **Orientadora:** Prof.ª Dr.ª Lília Iêda Chaves Cavalcante (`PPGTPC/UFPA`)
- **Programa:** Programa de Pós-Graduação em Teoria e Pesquisa do Comportamento (PPGTPC) — Universidade Federal do Pará (UFPA)
- **Área de Concentração:** Ecoetologia | Laboratório de Ecologia do Desenvolvimento (LED) / Grupo de Estudos de Autores de Violência (GEAV)
- **Aporte Teórico:** Teoria Bioecológica do Desenvolvimento Humano (Modelo PPCT de Bronfenbrenner) e marco legal da Política Nacional do Cuidado (Lei nº 14.843/2024) e do ECA (Lei nº 8.069/1990)

### População e Amostra
Crianças e adolescentes de **8 a 17 anos** em situação de orfandade biológica (unilateral ou bilateral) ou social, inseridos em medidas protetivas na **Mesorregião Metropolitana de Belém (PA)**. Os resultados atuais referem-se à etapa exploratória preliminar com **$n = 39$** participantes.

---

## Estrutura do Website

O painel está organizado em três abas principais:

1. **1.0 Proposta de Tese (`index.qmd`):** Apresentação institucional, preâmbulo, tese central, objetivos, material e métodos e plano de análise estatística (descritiva e multivariada/psicométrica).
2. **2.0 Introdução (`introducao.qmd`):** Referencial teórico sobre Experiências Adversas na Infância (EAI), orfandade biológica e social e medidas de proteção à infância no Brasil.
3. **3.0 Análise Descritiva (`about.qmd`):** Tabelas epidemiológicas hierárquicas em abas (*Sociodemográfica*, *Orfandade e EAI*, *Trajetória Escolar*, *Medidas Protetivas* e *Rede de Apoio*) acompanhadas de síntese executiva e interpretação analítica dos dados preliminares.

---

## Estrutura do Repositório

```text
├── _quarto.yml                   # Configurações globais do site (tema, barra lateral e rodapé)
├── styles.css                    # Estilização customizada (justificação e divisórias em azul escuro)
├── index.qmd                     # Aba 1.0: Proposta de Tese
├── introducao.qmd                # Aba 2.0: Introdução
├── about.qmd                     # Aba 3.0: Análise Descritiva (n = 39)
├── Preparacao_Dados.R            # Script em R 4.5 para saneamento e tabelas hierárquicas
├── Banco_Dados_Arnaldo_2026.xlsx # Base de dados anonimizada (variáveis socioeconômicas)
├── images/                       # Recursos visuais e logotipo da barra lateral
└── docs/                         # Arquivos HTML gerados para publicação no GitHub Pages
