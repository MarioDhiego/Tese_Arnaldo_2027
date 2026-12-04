# R/00_preparacao_dados.R
library(readxl)
library(tidyverse)
library(janitor)
library(stringr)
library(knitr)
library(kableExtra)

# 1. LEITURA E PADRONIZAÇÃO DE TODAS AS VARIÁVEIS -----------------------------
dados <- read_excel("Banco_Dados_Arnaldo_2026.xlsx", sheet = "Página1") %>%
  mutate(across(where(is.character), ~str_trim(.))) %>%
  clean_names() %>%
  mutate(
    # Idade e Faixa Etária (ECA)
    idade_num = as.numeric(idade),
    faixa_etaria = factor(
      case_when(
        idade_num <= 11 ~ "8 a 11 anos",
        idade_num <= 14 ~ "12 a 14 anos",
        idade_num <= 17 ~ "15 a 17 anos"
      ),
      levels = c("8 a 11 anos", "12 a 14 anos", "15 a 17 anos")
    ),
    
    # Padronização de Município
    x4_municipio = str_to_title(x4_municipio),
    x4_municipio = str_replace(x4_municipio, "Igarapé-Miri", "Igarapé-Miri"),
    
    # Padronização da Situação de Orfandade
    orfandade_pad = case_when(
      str_detect(tolower(x28_situacao_de_orfandade), "ambos") ~ "Órfão/órfã de ambos os pais",
      str_detect(tolower(x28_situacao_de_orfandade), "de pai") ~ "Órfão/órfã de pai",
      str_detect(tolower(x28_situacao_de_orfandade), "de mãe") ~ "Órfão/órfã de mãe",
      str_detect(tolower(x28_situacao_de_orfandade), "não se aplica") ~ "Não se aplica",
      TRUE ~ "Orfandade social / avós / sem info"
    ),
    
    # Padronização do PIA (coluna que estava faltando)
    existe_pia_pad = case_when(
      tolower(x44_existe_pia_ou_plano_equivalente_atualizado_no_prontuario) == "sim" ~ "Sim",
      tolower(x44_existe_pia_ou_plano_equivalente_atualizado_no_prontuario) == "não" ~ "Não",
      TRUE ~ "Sem informação"
    ),
    
    # Indicadores Binários de Experiências Adversas na Infância (EAI)
    eai_negligencia = if_else(str_detect(tolower(x67_registro_de_violencia_negligencia_ou_outras_experiencias_adversas_anteriores_a_medida), "n[ie]glig"), "Sim", "Não", missing = "Não"),
    eai_abandono    = if_else(str_detect(tolower(x67_registro_de_violencia_negligencia_ou_outras_experiencias_adversas_anteriores_a_medida), "abandono"), "Sim", "Não", missing = "Não"),
    eai_viol_fisica = if_else(str_detect(tolower(x67_registro_de_violencia_negligencia_ou_outras_experiencias_adversas_anteriores_a_medida), "física"), "Sim", "Não", missing = "Não"),
    eai_viol_sexual = if_else(str_detect(tolower(x67_registro_de_violencia_negligencia_ou_outras_experiencias_adversas_anteriores_a_medida), "sexual"), "Sim", "Não", missing = "Não"),
    eai_viol_psico  = if_else(str_detect(tolower(x67_registro_de_violencia_negligencia_ou_outras_experiencias_adversas_anteriores_a_medida), "psicol"), "Sim", "Não", missing = "Não"),
    eai_viol_domest = if_else(str_detect(tolower(x67_registro_de_violencia_negligencia_ou_outras_experiencias_adversas_anteriores_a_medida), "doméstica|comunitária"), "Sim", "Não", missing = "Não")
  )

# 2. FUNÇÃO PARA GERAR TABELAS HIERÁRQUICAS POR DIMENSÃO -----------------------
criar_tabela_academica <- function(df, vars_labels, nome_dimensao) {
  n_total <- nrow(df)
  col_n_nome <- paste0("(N=", n_total, ")")
  
  linhas <- lapply(names(vars_labels), function(var_nome) {
    titulo_var <- vars_labels[[var_nome]]
    
    cabecalho <- tibble(
      Col1 = titulo_var,
      Col2 = "",
      Col3 = "",
      eh_titulo = TRUE
    )
    
    categorias <- df %>%
      mutate(Cat = replace_na(as.character(.data[[var_nome]]), "Não Informado")) %>%
      count(Cat, name = "n") %>%
      mutate(
        pct = formatC(round((n / n_total) * 100, 1), format = "f", digits = 1, decimal.mark = ","),
        Col1 = Cat,
        Col2 = as.character(n),
        Col3 = pct,
        eh_titulo = FALSE
      ) %>%
      select(Col1, Col2, Col3, eh_titulo)
    
    bind_rows(cabecalho, categorias)
  })
  
  tabela_df <- bind_rows(linhas)
  idx_titulos <- which(tabela_df$eh_titulo)
  idx_cats    <- which(!tabela_df$eh_titulo)
  
  tabela_exibir <- tabela_df %>% select(Col1, Col2, Col3)
  names(tabela_exibir) <- c(nome_dimensao, col_n_nome, "%")
  
  tabela_exibir %>%
    kbl(align = c("l", "c", "c"), escape = FALSE) %>%
    kable_styling(
      bootstrap_options = c("hover", "condensed"),
      full_width = FALSE,
      position = "left"
    ) %>%
    row_spec(0, bold = TRUE, background = "#f2f4f8") %>%
    row_spec(idx_titulos, bold = TRUE, background = "#fafafa") %>%
    add_indent(idx_cats)
}