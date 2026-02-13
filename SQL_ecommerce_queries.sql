use ecommerce_V2;


-- Quem são os clientes cadastrados e onde eles moram?
SELECT Fname, Lname, Address FROM clients;


-- Quais produtos temos da categoria 'Eletrônico'?
SELECT Pname, avaliação FROM product 
WHERE category = 'Eletrônico';

-- Quais pedidos possuem frete (sendValue) acima de 10 reais?
SELECT idOrder, orderDescription, sendValue FROM orders 
WHERE sendValue > 10;

-- Qual o valor total gasto em pedidos por cada cliente, listando apenas aqueles que gastaram mais de 12 reais?
SELECT 
    c.Fname, 
    c.Lname, 
    SUM(o.sendValue) as TotalGasto
FROM clients c
JOIN orders o ON c.idClient = o.idOrderClient
GROUP BY c.idClient
HAVING TotalGasto > 12
ORDER BY TotalGasto DESC;




-- Quais clientes (Nome Completo) realizaram pedidos, 
-- qual foi a forma de pagamento utilizada e qual o status atual da entrega?
SELECT 
    c.Fname, 
    c.Lname, 
    pm.typePayment as MetodoPagamento, 
    d.deliveryStatus as StatusEntrega,
    d.trackingCode as Rastreio
FROM clients c
JOIN payment_methods pm ON c.idClient = pm.idClient
JOIN orders o ON pm.idPayment = o.idOrderPayment
JOIN deliveries d ON o.idOrder = d.idDeliveryOrder;


-- Quais são os nomes dos fornecedores que provêem produtos da categoria 'Eletrônico'?
SELECT DISTINCT 
    sup.SocialName as Fornecedor, 
    p.Pname as Produto
FROM supplier sup
JOIN productSupplier psup ON sup.idSupplier = psup.idPsSupplier
JOIN product p ON psup.idPsProduct = p.idProduct
WHERE p.category = 'Eletrônico';