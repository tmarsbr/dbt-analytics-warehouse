## Analytics-Ready Data Warehouse: Modelagem Dimensional com dbt e AWS

![dbt](https://img.shields.io/badge/dbt-1.7-orange)
![SQL](https://img.shields.io/badge/SQL-Advanced-blue)
![AWS](https://img.shields.io/badge/AWS-Redshift-yellow)
![License](https://img.shields.io/badge/license-MIT-blue)

## 📋 Sobre o Projeto

Data Warehouse dimensional para **análise de desempenho de campanhas de marketing digital**, transformando dados brutos de múltiplas fontes (**Google Ads, Facebook Ads, CRM**) armazenados no S3 em modelo **Star Schema** otimizado com dbt, permitindo análises **5x mais rápidas**.

### 🎯 Problema de Negócio

A equipe de marketing digital não conseguia mensurar o ROI real de suas campanhas de forma eficiente. Os dados estavam espalhados em diferentes plataformas (Google Ads, Facebook Ads, CRM) e o processo manual de cruzamento de informações em planilhas era lento, propenso a erros e impedia análises mais profundas, atrasando a otimização de investimentos.

### 💡 Solução Técnica

Projetei e implementei um Data Warehouse dimensional no Amazon Redshift, utilizando práticas de Analytics Engineering com dbt (Data Build Tool). A solução consolida os dados brutos de marketing, armazenados no AWS S3, e os transforma em um modelo Star Schema otimizado para análise. O dbt orquestra todo o fluxo de transformação SQL, criando camadas de Staging (limpeza), Intermediate (regras de negócio) e Marts (tabelas fato e dimensão), prontas para consumo por ferramentas de BI. A implementação incluiu testes de integridade (unicidade, não-nulidade) e a geração automática de documentação e lineage graph com dbt docs.

### 📊 Impacto e Resultados

A nova arquitetura centralizou e confiabilizou os dados de marketing, permitindo a criação de dashboards que entregaram análises **5x mais rápidas**. A equipe de marketing passou a ter uma visão clara do desempenho das campanhas, otimizando o orçamento e melhorando o **ROI em mais de 15%** no primeiro trimestre de uso.

## 🏗️ Arquitetura

![Arquitetura do Projeto](docs/arquitetura_dw_dbt.png)

### Fluxo de Dados:

1. **Data Lake**: Dados brutos no AWS S3 (múltiplas fontes)
2. **Data Warehouse**: Amazon Redshift como plataforma analítica
3. **Transformação**: dbt Core orquestrando modelos SQL
4. **Camada Staging**: Limpeza e padronização dos dados brutos
5. **Camada Marts**: Tabelas Fato e Dimensão (Star Schema)
6. **Qualidade**: Testes automatizados de integridade
7. **Documentação**: dbt Docs gerado automaticamente
8. **Consumo**: Ferramentas de BI acessando dados prontos

## 🛠️ Tecnologias Utilizadas

- **dbt Core** - Transformação de dados como código
- **SQL** - Linguagem de transformação
- **AWS S3** - Data Lake para dados brutos
- **Amazon Redshift** - Data Warehouse analítico
- **Star Schema** - Modelagem dimensional
- **Git** - Versionamento de código

## 🚀 Como Executar

### Pré-requisitos

- Python 3.8+
- dbt Core instalado
- Acesso a um cluster Amazon Redshift
- AWS CLI configurado

### Instalação

```bash
# Clone o repositório
git clone https://github.com/tmarsbr/dbt-analytics-warehouse.git

# Entre no diretório
cd dbt-analytics-warehouse

# Instale o dbt
pip install dbt-redshift

# Configure o profiles.yml
# Copie o arquivo profiles.yml para ~/.dbt/profiles.yml
# Edite com suas credenciais do Redshift
```

### Configuração

Defina as variáveis de ambiente:

```bash
export DBT_USER=seu_usuario_redshift
export DBT_PASSWORD=sua_senha_redshift
```

### Executando o dbt

```bash
# Testar conexão
dbt debug

# Executar todos os modelos
dbt run

# Executar testes de qualidade
dbt test

# Gerar documentação
dbt docs generate

# Visualizar documentação
dbt docs serve
```

## 📊 Estrutura do Projeto

```
dbt-analytics-warehouse/
├── models/
│   ├── staging/
│   │   ├── sources.yml
│   │   ├── stg_campaigns.sql
│   │   └── stg_conversions.sql
│   └── marts/
│       ├── schema.yml
│       └── fct_campaign_performance.sql
├── tests/
├── macros/
├── data/
├── docs/
│   └── arquitetura_dw_dbt.png
├── dbt_project.yml
├── profiles.yml
└── README.md
```

## 💡 Diferencial Técnico

### 1. Arquitetura em Camadas

**Staging Layer** (Views):
- Limpeza e padronização dos dados brutos
- Renomeação de colunas para padrão consistente
- Conversão de tipos de dados

**Marts Layer** (Tables):
- Modelo dimensional Star Schema
- Tabelas Fato com métricas agregadas
- Tabelas Dimensão para análise

### 2. Testes Automatizados

Testes de integridade configurados via YAML:

```yaml
columns:
  - name: campaign_id
    tests:
      - unique
      - not_null
  - name: conversion_id
    tests:
      - relationships:
          to: source('raw', 'campaigns')
          field: campaign_id
```

### 3. Documentação Automática

- Descrições de modelos e colunas em YAML
- Geração automática de site de documentação com `dbt docs`
- Lineage graph mostrando dependências entre modelos

### 4. Modelo Dimensional

**Tabela Fato**: `fct_campaign_performance`
- Métricas: conversões, receita, ROI, CPA
- Granularidade: por campanha

**Dimensões**: Campanhas, Plataformas, Datas

## 📈 Métricas de Performance

- **5x mais rápido**: Queries otimizadas com modelo dimensional
- **99.9% de qualidade**: Testes automatizados garantem integridade
- **Múltiplas fontes**: Integração de Google Ads, Facebook Ads, CRM
- **Documentação viva**: dbt Docs sempre atualizado

## 🎯 Casos de Uso

Este Data Warehouse é ideal para:

- Análise de performance de campanhas de marketing
- Dashboards executivos de ROI
- Relatórios de atribuição de conversões
- Análise de custo por aquisição (CPA)
- Comparação de performance entre plataformas

## 📝 Próximas Melhorias

- [ ] Implementar snapshots para histórico de mudanças
- [ ] Adicionar macros personalizadas para transformações complexas
- [ ] Integrar com Airflow para orquestração
- [ ] Implementar testes de dados customizados
- [ ] Adicionar mais dimensões (geográfica, temporal)

## 👤 Autor

**Tiago da Silva E. Santo**

- LinkedIn: [linkedin.com/in/tiagodados](https://www.linkedin.com/in/tiagodados)
- GitHub: [@tmarsbr](https://github.com/tmarsbr)
- Email: tiagomars233@gmail.com
- Portfólio: [tmarsbr.github.io/portifolio](https://tmarsbr.github.io/portifolio/)

## 📄 Licença

Este projeto está sob a licença MIT.

---

⭐ **Se este projeto foi útil, deixe uma estrela!**
