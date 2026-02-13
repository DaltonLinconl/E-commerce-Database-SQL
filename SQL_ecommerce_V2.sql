-- drop database ecommerce_V2;
create database ecommerce_V2;
use ecommerce_V2;

-- 1. TABELA CLIENTE (Refinada para PF/PJ)
create table clients(
    idClient int auto_increment primary key,
    Fname varchar(50),
    Lname varchar(50),
    Address varchar(255),
    ClientType enum('PF', 'PJ') not null,
    -- Uma conta pode ser PF ou PJ, garantimos isso na aplicação ou via triggers
    CPF char(11) unique,
    CNPJ char(14) unique,
    constraint chk_client_identity check (
        (ClientType = 'PF' and CPF is not null and CNPJ is null) or 
        (ClientType = 'PJ' and CNPJ is not null and CPF is null)
    )
);

-- 2. TABELA PAGAMENTO (Novo Requisito: Múltiplas formas)
create table payment_methods(
    idPayment int auto_increment primary key,
    idClient int,
    typePayment enum('Boleto', 'Cartão', 'Dois Cartões', 'Pix') not null,
    details varchar(255),
    constraint fk_payment_client foreign key (idClient) references clients(idClient)
);

-- 3. TABELA PEDIDO (Atualizada)
create table orders(
    idOrder int auto_increment primary key,
    idOrderClient int,
    idOrderPayment int, -- Pagamento escolhido para este pedido
    orderStatus enum('Cancelado','Confirmado', 'Em processamento') default 'Em processamento',
    orderDescription varchar(255),
    sendValue float default 10,
    constraint fk_orders_client foreign key (idOrderClient) references clients(idClient),
    constraint fk_orders_payment foreign key (idOrderPayment) references payment_methods(idPayment)
);

-- 4. TABELA ENTREGA (Novo Requisito: Status e Rastreio)
create table deliveries(
    idDelivery int auto_increment primary key,
    idDeliveryOrder int,
    trackingCode varchar(50) unique,
    deliveryStatus enum('Em separação', 'Enviado', 'Em trânsito', 'Entregue') default 'Em separação',
    deliveryDate date,
    constraint fk_delivery_order foreign key (idDeliveryOrder) references orders(idOrder)
);

-- TABELAS DE APOIO (Mantidas/Ajustadas do seu original)

create table product(
    idProduct int auto_increment primary key,
    Pname varchar(255) not null,
    Classification_kids bool default false,
    category enum('Eletrônico','Vestimenta','Brinquedos','Alimentos', 'Móveis') not null,
    avaliação float default 0,
    size varchar(10)
);

create table productOrder(
    idPOproduct int,
    idPOorder int,
    poQuantity int default 1,
    poStatus enum('Disponível', 'Sem estoque') default 'Disponível',
    primary key (idPOproduct, idPOorder),
    constraint fk_po_product foreign key (idPOproduct) references product(idProduct),
    constraint fk_po_order foreign key (idPOorder) references orders(idOrder)
);

create table productStorage(
		idProdStorage int auto_increment primary key,
        storageLocation varchar(255),
        quantity int default 0
);

create table supplier(
		idSupplier int auto_increment primary key,
        SocialName varchar(255) not null,
        CNPJ char(15) not null,
        contact char(11) not null,
        constraint unique_supplier unique (CNPJ)
);


create table seller(
		idSeller int auto_increment primary key,
        SocialName varchar(255) not null,
        AbstName varchar(255),
        CNPJ char(15) not null,
        CPF char(11),
        location varchar(255),
        contact char(11) not null,
        constraint unique_cnpj_seller unique (CNPJ),
        constraint unique_cpf_seller unique (CPF)
);


create table productSeller(
		idPseller int,
        idProduct int,
        prodQuantity int default 1,
        primary key (idPseller, idProduct),
        constraint fk_product_seller foreign key (idPseller) references seller(idSeller),
        constraint fk_product_product foreign key (idProduct) references product(idProduct)
);


create table storageLocation(
    idLproduct int,
    idLstorage int,
    location varchar(255) not null,
    primary key (idLproduct, idLstorage),
    constraint fk_storage_location_seller foreign key (idLproduct) references product(idProduct),
    constraint fk_storage_location_storage foreign key (idLstorage) references productStorage(idProdStorage)
);

create table productSupplier(
    idPsSupplier int,
    idPsProduct int,
    quantity int not null,
    primary key (idPsSupplier, idPsProduct),
    constraint fk_product_supplier_supplier foreign key (idPsSupplier) references supplier(idSupplier),
    constraint fk_product_supplier_prodcut foreign key (idPsProduct) references product(idProduct)
);

show tables;


