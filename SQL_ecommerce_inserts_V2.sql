
use ecommerce_V2;

-- Inserindo clients
insert into clients (Fname, Lname, Address, ClientType, CPF, CNPJ) values
    ('Maria', 'Silva', 'Rua Silva de Prata 29, Carangola', 'PF', '12345678901', null),
    ('Matheus', 'Pimentel', 'Rua Alameda 289, Centro', 'PF', '98765432100', null),
    ('Tech', 'Solutions', 'Av. Paulista 1000, SP', 'PJ', null, '12345678000199'),
    ('Global', 'Import', 'Rua Chile 50, RJ', 'PJ', null, '98765432000188');


-- Inserindo metodos de pagamento
insert into payment_methods (idClient, typePayment, details) values
    (1, 'Cartão', 'Visa Final 4421'),
    (1, 'Cartão', 'Mastercard Final 1020'),
    (2, 'Pix', 'Chave CPF'),
    (3, 'Boleto', 'Pagamento à vista PJ');


insert into product (Pname, classification_kids, category, avaliação, size) 
values
    ('Fone de ouvido', false, 'Eletrônico', '4', null),
    ('Barbie Elsa', true, 'Brinquedos', '3', null),
    ('Body Carters', true, 'Vestimenta', '5', null),
    ('Microfone Vedo - Youtuber', False, 'Eletrônico', '4', null),
    ('Sofá retrátil', False, 'Móveis', '3', '3x57x80'),
    ('Farinha de arroz', False, 'Alimentos', '2', null),
    ('Fire Stick Amazon', False, 'Eletrônico', '3', null);
    
    

insert into orders (idOrderClient, idOrderPayment, orderStatus, orderDescription, sendValue) values
    (1, 1, 'Confirmado', 'Compra via aplicativo', 15.00),
    (2, 3, 'Em processamento', 'Compra via web site', 10.00),
    (3, 4, 'Confirmado', 'Lote de eletrônicos', 50.00);
    
    
insert into deliveries (idDeliveryOrder, trackingCode, deliveryStatus, deliveryDate) values
    (1, 'BR123456789X', 'Enviado', '2026-02-20'),
    (2, 'BR987654321Y', 'Em separação', null),
    (3, 'BR555444333Z', 'Entregue', '2026-02-12');
    
    
  
insert into productOrder (idPOproduct, idPOorder, poQuantity, poStatus) values
    (1, 1, 2, null),
    (2, 2, 1, null),
    (3, 3, 1, null);
    
    
insert into productStorage (storageLocation, quantity) values
    ('Rio de Janeiro', 1000),
    ('Rio de Janeiro', 500),
    ('São Paulo', 10),
    ('São Paulo', 100),
    ('São Paulo', 10),
    ('Brasília', 60);
    
insert into storageLocation (idLproduct, idLstorage, location) 
values
    (1, 2, 'RJ'),
    (2, 6, 'GO');
    
    
insert into supplier (SocialName, CNPJ, contact) 
values
    ('Almeida e filhos', 123456789123456, '21985474'),
    ('Eletrônicos Silva', 854519649143457, '21985484'),
    ('Eletrônicos Valma', 934567893934695, '21975474');
    
insert into productSupplier (idPsSupplier, idPsProduct, quantity) 
values
    (1, 1, 500),
    (1, 2, 400),
    (2, 4, 633),
    (3, 3, 5),
    (2, 5, 10);
    

insert into seller (SocialName, AbstName, CNPJ, CPF, location, contact) 
values
    ('Tech eletronics', null, 123456789456321, null, 'Rio de Janeiro', 219946287),
    ('Botique Durgas', null, 42987153000188, 123456783, 'Rio de Janeiro', 219567895),
    ('Kids World', null, 456789123654485, null, 'São Paulo', 1198657484);


insert into productSeller (idPseller, idProduct, prodQuantity) values
    (1, 6, 80),
    (2, 7, 10);


select * from clients;