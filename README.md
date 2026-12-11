# Transparência no Cartão Corporativo do Governo Federal (2025)

**Autor(a):** Clécio Luciano de Andrade · **Turma:** 09 · **Módulo 1:** Análise de Dados com Python

## 1. O problema

O projeto pretende facilitar a compreensão dos gastos públicos realizados com o **"cartão corporativo"**.

## 2. Tecnologias e técnicas

| Tecnologia | Para que usei |
|---|---|
| python | Linguagem de Programação - Implementar processos de análise de dados. |
| mysql  | Banco de Dados - Armazenar, consultar e manipular dados. |
| zipfile | Biblioteca Python - Compactar, extrair e gerenciar arquivos no formato ZIP. |
| pathlib | Biblioteca Python - Manipular e gerenciar os caminhos e arquivos no sistema de arquivos.
| pandas | Biblioteca Python - Manipular, tratar e analisar os dados estruturados. |
| SQL | Linguagem - Consultar, manipular e gerenciar dados no banco de dados relacional MySQL. |
| gdown | Biblioteca Python - Baixar arquivos compartilhados no Google Drive de forma automatizada. |
| matplotlib | Biblioteca Python - Criar e visualizar os gráficos e representações de dados. |
| seaborn | Biblioteca Python -  Criar e visualizar as estatísticas e gráficos com alta qualidade visual. |
| Git | Sistema de Controle de Versão - Gerenciar remotamente o versionamento das alterações no projeto. |

## 3. Arquitetura do pipeline

*O pipeline Drive → RAW → SILVER → GOLD realiza a extração, tratamento e análise dos dados do Cartão Corporativo do Governo Federal. Os arquivos CSV são obtidos do Google Drive e carregados na camada RAW sem alterações. Na camada SILVER os dados são limpos, padronizados e organizados em tabelas relacionais normalizadas. Por fim, a camada GOLD consolida e agrega as informações para geração de indicadores, consultas analíticas e visualizações que apoiam a identificação de padrões de gastos e a tomada de decisão.*

### Scripts de automação `.\scripts`

#### Arquivos:

 - ##### 0_testar_ambiente.py:
     - Testar o ambiente de desenvolvimento: Verifica se o Python está instalado, se todas as bibliotecas necessárias estão instaladas e se o arquivo .env existe.
     
     - Verificar se os dados estão disponíveis: Verifica se os dados estão na pasta data/ ou se eles precisam ser baixados do Google Drive.
     
     - Conectar-se ao banco de dados MySQL: Verifica se o MySQL está ligado e se o banco cartao_corporativo já existe.
     
     - Testar a conexão com o MySQL: Verifica se a conexão com o MySQL está estabelecida e se o banco cartao_corporativo existe.
     
     - Informar se tudo está pronto para a próxima etapa: Se tudo estiver certo, ele informará para o usuário que pode rodar o script 1_extrair.py. Caso contrário, ele informará os problemas encontrados e pedirá que o usuário corrija-os antes de continuar.

 - ##### 1_extrair.py:

     - ##### **Passos de Execução**:
     
          - Baixa a pasta do Google Drive;      
          - Descompacta os CSVs de dentro do .zip;
          - Carrega os CSVs nas tabelas RAW e;
          - Registra o log da operação no banco de dados.

     - ##### **Programa Principal**:

          - Define uma função main() que executa os passos de extração e transformação.
          - Cria uma conexão com o banco de dados antes de iniciar a manipulação de dados.
          - Trata exceções para erros com arquivos ZIP corrompidos e outros problemas.
          - Finaliza a conexão com o banco de dados no final do script.

     - ##### **Execução do Script**:

          - O script é executado diretamente, chamando a função main().
          - A execução do script deve ser feita a partir da pasta raiz do projeto.


 - ##### 2_transformar.py:

     - Limpa as tabelas SILVER para evitar duplicatas de dados.
     
     - Carrega as tabelas MAE (orgão, unidade gestora, favorecido) e por último a tabela FILHA (transação).
     
     - As conversões de tipo (texto -> DECIMAL, texto -> DATE ...) são feitas usando funções do arquivo transformacoes.py.
     
     - As chaves {} no SQL são trocadas pelo SQL que cada função do transformacoes.py devolve.
     
     - Linhas por linha, os dados da RAW são transformados e inseridos nas tabelas SILVER.

     - O programa principal roda os comandos SQL em ordem e registra os logs das transações.


## 4. Diagrama Entidade-Relacionamento (DER)

![DER da camada Silver](docs/der.png)

<!-- Explique, com as suas palavras: as 4 tabelas, as chaves (PK e FK), cada relacionamento 1:N e por que órgão x favorecido é uma relação N:N. -->
O DER possui 4 tabelas:

- **silver_orgao**: representa os órgãos públicos.
     - cod_orgao - Chave Primária (PK);

- **silver_unidade_gestora**: representa as unidades gestoras (UGs).
     - **cod_ug** - Chave Primária (PK);
     - **cod_orgao** - Chave Estrangeira (FK) que referência a chave primária **cod_orgao** da tabela **silver_orgao**;
     
- **silver_favorecido**: representa os favorecidos das transações.
     - **cod_favorecido** - Chave Primária (PK);

- **silver_transacao**: registra cada transação financeira:
     - **id_transacao** - Chave Primária (PK);
     - **cod_ug** - Chave Estrangeira (FK) que referência a chave primária **cod_ug** da tabela **silver_unidade_gestora**;]
     - **cod_favorecido** - Chave Estrangeira (FK) que referência a chave primária **cod_favorecido** da tabela **silver_favorecido**;     

 - Existe uma relação N:N entre silver_órgão e silver_favorecido, porque um órgão pode realizar transações com vários favorecidos e um mesmo favorecido pode receber pagamentos de diversos órgãos. Essa relação N:N é resolvida pela criação da tabela silver_transacao que funciona como entidade associativa registrando cada movimentação financeira.

## 5. Como executar (Ambiente Linux)

<!-- Passos numerados, com os comandos em blocos de código. Teste seguindo o seu próprio texto. -->
1. Executar no terminal o comando `python -m venv .venv`.
2. Executar no terminal o comando `source .venv/bin/activate`.
3. Executar no terminal o comando `pip install -r requirements.txt`.
4. Executar no terminal o comando `cp .env.example .env`.
5. Clicar no arquivo .env. e trocar a senha do banco de dados alterando o parâmetro `MYSQL_PASSWORD=<Senha-BD-Aqui>`.
6. Acessar o arquivo `sql/0_criar_banco.sql`, copiar todo o conteúdo e executar tudo no banco MySQL.
7. Executar no terminal o comando `python scripts/0_testar_ambiente.py`.
8. Executar no terminal o comando `python scripts/1_extrair.py`.
9. Executar no terminal o comando `python scripts/2_transformar.py`.
10. Acessar a pasta notebooks e o arquivo `3_analise.ipynb`e seguir as instruções do arquivo.

## 6. Principais insights

### Insight apoiado por gráfico

- **Evolução dos gastos por trimestre**
![Evolução dos gastos por trimestre](graficos/p01_gasto_trimestre.png)
     - Os gastos cresceram de R$ 17,4 milhões no 1º trimestre para R$ 43,8 milhões no 4º trimestre, representando um aumento de aproximadamente 151,6% ao longo do ano.

- **Gastos sigilosos**
![Gastos sigilosos](graficos/p13_gasto_sigiloso.png)
     - 41,4% dos gastos são sigilosos, totalizando R$ 50,6 milhões em 38.663 transações.
     - A Polícia Federal (R$ 26,3 milhões) e a Presidência da República (R$ 22,4 milhões) concentram juntas aproximadamente 96% de todo o valor classificado como sigiloso.

- **Top 10 órgãos por gasto**
![Top 10 órgãos por gasto](graficos/p04_top10_orgaos.png)

### Insight apoiado apenas por dados

- **Recursos não plenamente rastreáveis**

     - *54,6% dos recursos movimentados (R$ 66,8 milhões) não permitem identificar claramente o destinatário final, devido à presença de gastos sigilosos, saques e transações sem favorecido identificado.*

         - ###### Fonte: Bloco 1, Consulta 1 (`sql_i1`).

- **Concentração de valores exatos nas transações sigilosas**

     - *O valor de R$ 1.000,00 aparece 27.961 vezes entre as transações sigilosas, totalizando R$ 27,96 milhões, o que representa mais da metade de todo o gasto sigiloso identificado.*

         - ###### Fonte:Fonte: Investigação I5, Consulta 2 (`sql_i5b`).
 
## 7. Transparência: o que dá e o que não dá para fiscalizar

- Os gastos cresceram ao longo do ano, passando de R$ 17,4 milhões no 1º trimestre para R$
43,8 milhões no 4º trimestre, um aumento de aproximadamente 151,6% (P1)
     - ###### Fonte: Investigação I3, Consulta 2 (`sql_i3b`)

- Mais da metade dos recursos movimentados (54,6%, ou R$ 66,8 milhões) não permite identificar claramente o destinatário final, devido à presença de gastos sigilosos, saques e transações sem favorecido identificado.
     - ###### Fonte: Investigação I5, Consulta 3 (`sql_i5c`)

- Gastos finalizados por intermediadora de pagamentos reduzem a visibilidade sobre quem foi o fornecedor final de parte das despesas.

     - ###### Fonte: Investigação I3, Consulta 2 (`sql_i3b`)

## 8. Limitações e melhorias futuras

### **Limitações da base de dados**

 - Grande parte das transações não possui identificação do favorecido ou está protegida por sigilo, o que impede a identificação do destinatário final dos recursos.
- As bases analisadas não informam a finalidade detalhada das despesas, impossibilitando avaliar a necessidade ou adequação de cada gasto.
- A presença de intermediadoras de pagamento dificulta identificar o fornecedor final de parte das compras realizadas.

### **Melhorias futuras**

- Disponibilizar informações mais detalhadas sobre favorecidos e justificativas das despesas.
- Ampliar a transparência dos gastos realizados por meio de intermediadoras de pagamento.
- Incluir informações complementares que permitam acompanhar a execução e a finalidade dos gastos públicos com maior precisão.