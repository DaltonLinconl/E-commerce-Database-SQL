# E-commerce-Database-SQL
Este projeto apresenta a modelagem de um banco de dados para e-commerce, refinado para atender a requisitos complexos de negócio, como a distinção entre tipos de clientes, múltiplos métodos de pagamento e rastreio logístico.


# Ajustes e Refinamentos Realizados

Abaixo estão os pontos chave da evolução do modelo de dados:
1. Especialização de Clientes (PF vs. PJ)

    Diferenciação de Conta: Implementada lógica para garantir que um cliente seja registrado ou como Pessoa Física (PF) ou como Pessoa Jurídica (PJ).

    Integridade de Dados: Adicionada uma CONSTRAINT CHECK que impede que uma única conta possua simultaneamente CPF e CNPJ preenchidos, mantendo a exclusividade da entidade.

    Identificadores Únicos: Os campos de CPF e CNPJ foram configurados como UNIQUE para evitar duplicidade de cadastros no sistema.

2. Gestão Flexível de Pagamentos

    Múltiplas Formas de Pagamento: O modelo foi expandido de um simples booleano para uma tabela dedicada (payment_methods), permitindo que um usuário cadastre vários cartões ou métodos (Pix, Boleto, etc.).

    Histórico por Pedido: Cada pedido agora armazena a referência exata da forma de pagamento utilizada no momento da compra.

3. Sistema de Entregas e Logística

    Tabela de Entregas (deliveries): Criada uma entidade separada para gerenciar o ciclo de vida do envio, desacoplando o status administrativo do pedido do status logístico.

    Rastreamento: Inclusão de um campo de código de rastreio único (trackingCode) e status evolutivos (Em separação, Enviado, Em trânsito, Entregue).

4. Correção de Integridade Referencial (Foreign Keys)

    Nomenclatura Única: Ajuste nos nomes das constraints (FKs) para evitar conflitos no esquema do banco de dados (ex: fk_storage_location_seller e fk_storage_location_storage).

    Mapeamento de Chaves: Correção das chaves estrangeiras nas tabelas associativas (productSeller, productOrder) para garantir que as referências apontem corretamente para os IDs das tabelas pai.


 
