# E-commerce-Database-SQL
Este repositório contém o desafio de projeto de modelagem lógica de um banco de dados para um cenário de E-commerce. O objetivo foi replicar e refinar um modelo de dados, focando na integridade referencial, mapeamento de entidades e criação de queries SQL complexas.


# Escopo do Desafio

O projeto consistiu em três etapas principais:

    Scripts DDL: Criação das tabelas com Chaves Primárias (PK), Estrangeiras (FK) e Constraints.

    Scripts DML: Persistência de dados para testes.

    Queries SQL: Respostas a perguntas de negócio utilizando filtros, agregações e junções.


# Ajustes e Refinamentos Realizados

Para tornar o modelo mais próximo da realidade, foram aplicados os seguintes refinamentos:

    Cliente PF e PJ: O campo de identificação é exclusivo. Uma conta pode ser Pessoa Física (CPF) ou Jurídica (CNPJ), mas não ambos.

    Gestão de Pagamentos: Permite que um cliente cadastre múltiplas formas de pagamento (cartões, boleto, pix).

    Entrega e Rastreamento: Separação da logística em uma tabela dedicada, com código de rastreio e status.


 
