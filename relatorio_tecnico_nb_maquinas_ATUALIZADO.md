# Relatório do Projeto Integrado: Modelagem de Dados e BI para a NB Máquinas

**Instituição:** UNIFEOB (Centro Universitário Octávio Bastos)  
**Curso:** Análise e Desenvolvimento de Sistemas (EAD), 4º Trimestre de 2026  
**Unidades de Estudo:** Modelagem de Dados e Business Intelligence  
**Orientadora:** Profª. Mariangela Martimbianco Santos  
**Aluno:** Mateus Gonçalves Domingos (RA: [preencher])  
**Empresa:** NB Máquinas e Implementos Agrícolas  

---

## 1. Introdução

A ideia deste Projeto Integrado era pegar o que vimos em Modelagem de Dados e em Business Intelligence e usar em uma empresa de verdade. A empresa foi a NB Máquinas.

Eles controlavam os pedidos em uma planilha. Dava para usar, mas o nome do cliente e a descrição da máquina se repetiam em várias linhas, e toda vez que alguém queria saber, por exemplo, quanto foi vendido com frete CIF, tinha que fazer a conta na mão.

Então resolvemos passar esses dados para um banco no MySQL e, em cima dele, fazer um painel no Power BI que mostrasse essas informações de um jeito mais fácil.

## 2. A empresa e a extensão

A NB Máquinas vende máquinas e implementos agrícolas. O que mais aparece nos pedidos são as colhedoras de forragem das linhas JFC e FTN, mas também tem misturador de ração, distribuidor de adubo, enfardadeira, segadeira e até um trator. Os clientes são revendas, associações e produtores rurais de 13 estados diferentes, do Rio Grande do Sul até o Ceará.

O projeto também conta como atividade de extensão (Resolução CNE/CES nº 7/2018), já que é um trabalho da faculdade feito para ajudar uma empresa de fora. Ele tem relação com dois ODS da ONU: o **ODS 8**, porque ajuda a parte comercial da empresa a se organizar melhor, e o **ODS 9**, porque leva um pouco de tecnologia para dentro de uma indústria que ainda trabalhava só com planilha.

## 3. Objetivos

O objetivo principal era organizar as vendas em um banco de dados e montar um painel com os números mais importantes. Para isso a gente precisava:

1. entender a planilha e ver o que estava repetido;
2. fazer os modelos conceitual, lógico e físico;
3. criar o banco no MySQL, colocar os dados e conferir se bateu com a planilha;
4. ligar o Power BI no banco e montar o modelo estrela;
5. criar as medidas e o painel.

## 4. Como fizemos a modelagem

Olhando a planilha, a gente percebeu que cada linha misturava quatro coisas: o **cliente**, o **produto**, a **filial** e o **transporte**. Cada uma virou uma tabela separada, e as vendas ficaram numa tabela no meio que só guarda o código de cada uma. Isso é o que a Terceira Forma Normal pede. Se um cliente mudar de nome, por exemplo, só precisa mudar em um lugar.

Todas as ligações são de um para muitos. Um cliente pode comprar vários itens, mas cada item é de um cliente só. Com produto, filial e transporte é a mesma coisa.

Uma coisa que demorou para a gente perceber foi que o número do pedido sozinho não serve para identificar a linha, porque um pedido pode ter vários itens. O pedido 563045, por exemplo, tem cinco. Por isso cada linha ganhou um código próprio, e o banco não deixa cadastrar o mesmo item duas vezes no mesmo pedido.

| Tabela | O que tem nela | Registros |
| :--- | :--- | :--- |
| `dim_cliente` | Nome, cidade e estado do cliente | 17 |
| `dim_produto` | Código, descrição e preço do produto | 16 |
| `dim_filial` | Código da filial | 10 |
| `dim_transporte` | Tipo de frete (CIF ou FOB) e transportadora | 4 |
| `fato_vendas` | Pedido, item, data prevista de produção, quantidade e valores | 23 |

O preço aparece duas vezes, no produto e na venda, e isso foi de propósito. No produto fica o preço de tabela, e na venda fica o preço daquele pedido. Se a empresa mudar o preço amanhã, as vendas antigas não mudam junto. Já o valor total é só a quantidade vezes o preço, então nem precisaria estar no banco. Deixamos porque já vinha na planilha e ajudou na hora de conferir.

## 5. Conferindo os dados

Depois de colocar tudo no banco, comparamos com a planilha e bateu: **23 itens, 17 pedidos, 47 máquinas e R$ 4.596.200,00**. Também conferimos se em alguma linha o valor total estava diferente de quantidade vezes preço, e não estava.

## 6. O painel no Power BI

No Power BI a tabela de vendas fica no meio e as outras quatro ficam ligadas nela, que é o modelo estrela. Criamos medidas para o total vendido, a quantidade de máquinas, o número de pedidos, o ticket médio e quanto foi vendido com cada tipo de frete. No painel tem os cartões com os números principais e gráficos por produto, filial, estado e frete. Se clicar em uma barra, o resto do painel filtra junto.

Algumas coisas chamaram nossa atenção:

| O que a gente viu | Número |
| :--- | :--- |
| Ticket médio por pedido | R$ 270.364,71 |
| Parte das colhedoras no total vendido | 70,8% (33 das 47 máquinas) |
| Parte do trator, que foi vendido uma vez só | 18,5% |
| Vendas com frete CIF | 79,9% (R$ 3.671.200,00) |
| Minas Gerais, o estado que mais comprou | 36,9% (R$ 1.697.000,00) |
| Filial 1, a que mais vendeu | 59,9% (6 dos 17 pedidos) |
| Maior cliente (ERA Comércio, de Paula Cândido/MG) | 22,5% |

Dá para ver que as vendas estão bem concentradas em poucos clientes, em uma filial e nas colhedoras. Outra coisa é que na maioria das vendas é a NB que paga o frete, e isso é um custo que a empresa pode querer acompanhar de perto.

## 7. Problemas que achamos nos dados

Enquanto montávamos o banco, apareceram três coisas estranhas. Preferimos não mexer nelas e levar para a empresa confirmar:

* **10 itens** estão com a transportadora "INFORMAR TRANSPORTADORA", ou seja, ainda não foi definida;
* **7 itens** estão como frete CIF, mas com "RETIRA". No CIF é a fábrica que entrega, e no RETIRA é o cliente que vai buscar, então um dos dois deve estar errado;
* a filial veio só com códigos (1, 2 e 5), sem o nome da cidade.

## 8. Limitações

Tem algumas coisas que o painel não resolve. O valor que aparece é o dos pedidos, não o das notas fiscais, então pode ser diferente do que foi faturado de fato. A única data que tinha na planilha era a previsão de produção, e ela vai só de 23/11 a 01/12/2026, então não deu para analisar as vendas mês a mês. E os dados não se atualizam sozinhos: quando entrarem pedidos novos, alguém precisa colocar no banco e atualizar o Power BI.

## 9. Repositório e como rodar

No GitHub ficaram o `README.md` com este relatório, a pasta `database` com o script do banco, a pasta `powerbi` com o arquivo do painel e a pasta `docs` com os diagramas, o termo de consentimento assinado pela empresa e o comprovante do CNPJ.

Para rodar é só abrir o script no MySQL Workbench e executar tudo. Ele cria as tabelas, coloca os dados e no final tem as consultas para conferir os totais. Depois, no Power BI Desktop, é só ir em **Obter Dados > Banco de dados MySQL**, escolher o banco `nb_maquinas_db` e marcar as cinco tabelas. Para essa conexão funcionar, o Power BI precisa do MySQL Connector/NET instalado.

## 10. Conclusão

A gente saiu de uma planilha cheia de dados repetidos e chegou em um banco organizado e em um painel que mostra em poucos segundos o que antes dava trabalho para calcular. Para a empresa, ficou mais fácil ver de onde vem o dinheiro, e o projeto ainda achou uns erros no cadastro do frete que talvez ninguém tivesse percebido.

Para nós, foi a primeira vez fazendo tudo, da planilha até o dashboard, com dados de verdade. Normalização e modelo estrela pareciam só teoria nas aulas, e fazendo o projeto ficou bem mais claro para que servem.

## Referências

BRASIL. Ministério da Educação. Conselho Nacional de Educação. Câmara de Educação Superior. **Resolução CNE/CES nº 7, de 18 de dezembro de 2018**. Estabelece as Diretrizes para a Extensão na Educação Superior Brasileira. Diário Oficial da União, Brasília, DF, 19 dez. 2018.

HEUSER, Carlos Alberto. **Projeto de banco de dados**. 6. ed. Porto Alegre: Bookman, 2009.

KIMBALL, Ralph; ROSS, Margy. **The data warehouse toolkit**: the definitive guide to dimensional modeling. 3. ed. Indianapolis: Wiley, 2013.
