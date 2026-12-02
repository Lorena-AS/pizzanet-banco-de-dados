# PizzaNet · Banco de Dados

Modelagem e banco de dados de uma pizzaria delivery, com MER, MR e scripts SQL.
Projeto acadêmico fictício.

## Enunciado

O enunciado trazia as necessidades do cliente para o sistema de pedidos online de uma pizzaria: a organização das telas e dos botões, os requisitos e algumas regras de negócio. A partir dele, o desafio era modelar e implementar o banco de dados.

## Resultado

**Modelagem**
- MER com as entidades Cliente, Pedido, Funcionário (pizzaiolo e entregador), Pizza, Sabor e Bebida.
- Regras representadas: uma pizza tem de 1 a 4 sabores, um pedido tem várias pizzas e bebidas, e cada pedido registra o pizzaiolo e o entregador.
- MR com as tabelas associativas `pizza_sabor` e `pedido_bebida` e exclusão lógica pelo campo `ativo`.

**Banco de dados (SQL)**
- Criação das tabelas, dados iniciais fictícios, funções, view, procedure, trigger e índices.

**Documentação**
- Protótipo das telas do site e do painel administrativo, seguindo o layout e as regras do enunciado.
- Business Model Canvas e proposta de TI Verde (software de previsão, cardápio digital por QR Code, Kitchen Display System, sistemas em nuvem, motos elétricas e placas solares), criados para contextualizar o negócio. Não faziam parte do enunciado.

## Estrutura

```
modelagem/   MER e MR (PNG)
docs/        BMC, TI Verde e protótipo das telas
banco/       scripts SQL
```

## Como executar

Execute os scripts da pasta `banco/` em um servidor MySQL, na ordem numérica:

1. `01_banco_tabelas.sql`
2. `02_dados_iniciais.sql`
3. `03_funcoes.sql`
4. `04_view_procedure_trigger.sql`
5. `05_indices.sql`

## Observações

- O modelo é uma versão simplificada do projeto original. Estoque, pagamento e programa de fidelidade ficaram fora do escopo e são possíveis evoluções.
- Todos os dados são fictícios. O projeto não tem vínculo oficial com a UMC nem com as empresas citadas.
