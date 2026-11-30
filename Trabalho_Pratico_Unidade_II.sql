-- =============================================
-- TRABALHO PRÁTICO - UNIDADE II
-- Disciplina: Administração de Banco de Dados
-- Aluno: Jefferson Roberto de Farias Silva
-- Banco de dados: sistema_vendas
-- =============================================

CREATE DATABASE sistema_vendas;

USE sistema_vendas;

-- PARTE 1 - DDL (LINGUAGEM DE DEFINIÇÃO DE DADOS)

-- Questão 1: Criar a tabela fabricante, definindo
CREATE TABLE tb_fabricante(
codigo INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100) NOT NULL
);

select * from tb_fabricante;
-- Questão 2: Criar a tabela produto, definindo seus campos

CREATE TABLE produto(
codigo INT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
preco DECIMAL(10,2),
codigoFabricante INT,

FOREIGN KEY (codigoFabricante) REFERENCES tb_fabricante (codigo)
);

RENAME TABLE produto TO tb_produto;
-- Questão 3: Adicionar a coluna estoque à tabela produto.

ALTER TABLE tb_produto ADD COLUMN estoque INT;
SHOW TABLES;
-- Questão 4: Adicionar uma restrição UNIQUE ao nome do fabricante,
-- impedindo o cadastro de nomes duplicados.

ALTER TABLE tb_fabricante ADD CONSTRAINT uk_fabricante_nome UNIQUE (nome);

-- Questão 5: Exibir a estrutura da tabela produto utilizando DESC.
DESC tb_produto;

-- PARTE 2 - DML (MANIPULAÇÃO DE DADOS)

-- Questão 6: Inserir três fabricantes e seis produtos
-- nas respectivas tabelas.
INSERT INTO tb_fabricante (nome)
VALUES 
('Xaiomi'),
('Aplle'),
('Samsung');

SELECT * FROM tb_fabricante;

SELECT * FROM tb_produto;

INSERT INTO tb_produto (codigo, nome, preco, codigoFabricante, estoque)
VALUES 
(1, 'Macbook', 3500.00, 2, 50),
(2, 'Monitor', 2500.00, 3, 30),
(3, 'Smartphone', 2800.00, 1, 55),
(4, 'Tablet', 1800.00, 3, 20),
(5, 'Fone', 300, 2, 35),
(6, 'Xiaomi Watch', 500, 1, 27)
;
-- Questão 7: Inserir quatro clientes e dois vendedores
-- nas respectivas tabelas.

CREATE TABLE tb_cliente(
codigo INT PRIMARY KEY,
cpf CHAR(11) NOT NULL,
nome VARCHAR(100) NOT NULL,
uf CHAR(2),
email VARCHAR(100)
);

CREATE TABLE tb_vendedor(
codigo INT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
salario DECIMAL(10,2)
);

INSERT INTO tb_cliente (codigo, cpf, nome, uf, email)
VALUES 
(2, '14235874596', 'Julius', 'PB', 'julius.222@gmail.com'),
(4, '14421334822', 'Rose', 'RN', 'rose.144@gmail.com'),
(8, '13552233300', 'Moure', 'SP', 'moure.mor@gmail.com'),
(12, '14585698710', 'Jeff', 'PB', 'jeff.ks55@gmail.com')
;

INSERT INTO tb_vendedor (codigo, nome, salario)
VALUES 
(3, 'José Silva', 3500.00),
(6, 'Arthur Santos', 3500.00)
;
SELECT codigo, nome, preco
FROM tb_produto;

-- Questão 8: Atualizar o preço do produto Fone para R$ 350,00.

UPDATE tb_produto
SET preco = 350.00
WHERE codigo = 5;

SELECT * FROM tb_produto;

-- Questão 9: Reduzir em 10% o salário do vendedor
-- selecionado.

UPDATE tb_vendedor
SET salario = salario * 0.90
WHERE codigo = 3;

SELECT * FROM tb_vendedor;

-- Questão 10: Identificar e excluir um produto que não
-- esteja associado a nenhum pedido.

CREATE TABLE tb_pedido(
codigo INT PRIMARY KEY,
codigoCliente INT,
codigoVendedor INT,
tipoPagamento VARCHAR(30),
valorTotal DECIMAL(10,2),

FOREIGN KEY (codigoCliente) REFERENCES tb_cliente (codigo),
FOREIGN KEY (codigoVendedor) REFERENCES tb_vendedor (codigo)
);

DESCRIBE TABLE tb_pedido;

CREATE TABLE tb_itemPedido(
codigo INT PRIMARY KEY,
codigoPedido INT,
codigoProduto INT,
quantidade INT,

FOREIGN KEY (codigoPedido) REFERENCES tb_pedido (codigo),
FOREIGN KEY (codigoProduto) REFERENCES tb_produto (codigo)
);
DESC tb_itemPedido;

INSERT INTO tb_pedido (codigo, codigoCliente, codigoVendedor, tipoPagamento, valorTotal)
VALUES 
(1, 2, 3, 'Pix', 1500.00),
(2, 4, 6, 'Cartão', 2500.00),
(3, 8, 3, 'Dinheiro', 800.00),
(4, 12, 6, 'Pix', 3500.00)
;

SELECT * FROM tb_pedido;

INSERT INTO tb_itemPedido (codigo, codigoPedido, codigoProduto, quantidade)
VALUES 
(1, 1, 5, 2),
(2,	1, 6, 1),
(3, 2, 2, 1),
(4,	3, 5, 1),
(5,	4, 3, 1),
(6,	4, 4, 1)
;
SELECT * FROM tb_itemPedido;

-- PARTE 3 - CONSULTAS SQL

-- Questão 10: Identificar e excluir um produto que não
-- esteja associado a nenhum pedido.
SELECT *FROM tb_produto
WHERE codigo NOT IN (
    SELECT codigoProduto
    FROM tb_itemPedido
);

DELETE FROM tb_produto
WHERE codigo = 1;
-- Questão 11: Listar todos os produtos em ordem
-- decrescente de preço.

SELECT * FROM tb_produto
ORDER BY preco DESC;

-- Questão 12: Consultar os clientes que pertencem
-- ao estado da Paraíba (PB).
SELECT * FROM tb_cliente
WHERE uf = 'PB';

-- Questão 13: Contar a quantidade de pedidos
-- agrupando os resultados pelo tipo de pagamento.

SELECT tipoPagamento, COUNT(*) AS quantidade_pedidos
FROM tb_pedido
GROUP BY tipoPagamento;

-- Questão 14: Calcular o preço médio dos produtos
-- de cada fabricante.
SELECT tb_fabricante.nome, AVG(tb_produto.preco)
FROM tb_fabricante
JOIN tb_produto
ON tb_fabricante.codigo = tb_produto.codigoFabricante
GROUP BY tb_fabricante.nome;

-- Questão 15: Exibir os fabricantes cujo preço médio
-- dos produtos seja superior a R$ 1.000,00.

SELECT tb_fabricante.nome, AVG(tb_produto.preco)
FROM tb_fabricante
JOIN tb_produto
ON tb_fabricante.codigo = tb_produto.codigoFabricante
GROUP BY tb_fabricante.nome
HAVING AVG(tb_produto.preco) > 1000;

-- Questão 16: Identificar o produto com o maior preço
-- utilizando uma subconsulta.
SELECT * FROM tb_produto
WHERE preco = (
    SELECT MAX(preco)
    FROM tb_produto
);

-- PARTE 4 - JUNÇÕES DE TABELAS (JOIN)

-- Questão 17: Consultar o nome dos clientes e o valor
-- total de seus pedidos utilizando INNER JOIN.
SELECT tb_cliente.nome, tb_pedido.valorTotal
FROM tb_cliente
JOIN tb_pedido
ON tb_cliente.codigo = tb_pedido.codigoCliente;

-- Questão 18: Consultar os produtos e seus respectivos
-- fabricantes utilizando INNER JOIN.

SELECT tb_produto.nome, tb_fabricante.nome
FROM tb_produto
JOIN tb_fabricante
ON tb_fabricante.codigo = tb_produto.codigoFabricante;

-- Questão 19: Listar todos os clientes e seus pedidos,
-- inclusive aqueles que não realizaram compras,
-- utilizando LEFT JOIN.

SELECT tb_cliente.nome, tb_pedido.codigo
FROM tb_cliente
LEFT JOIN tb_pedido
ON tb_cliente.codigo = tb_pedido.codigoCliente;

-- Questão 20: Consultar o nome do cliente, o código
-- do produto e a quantidade comprada, relacionando
-- três tabelas por meio de JOIN.

SELECT tb_cliente.nome,
       tb_itemPedido.codigoProduto,
       tb_itemPedido.quantidade
FROM tb_cliente
JOIN tb_pedido
ON tb_cliente.codigo = tb_pedido.codigoCliente
JOIN tb_itemPedido
ON tb_pedido.codigo = tb_itemPedido.codigoPedido;

-- Questão 21: Consultar o nome do cliente, o nome
-- do vendedor e o valor total do pedido,
-- relacionando as três tabelas por meio de JOIN.

SELECT tb_cliente.nome,
       tb_vendedor.nome,
       tb_pedido.valorTotal
FROM tb_pedido
JOIN tb_cliente
ON tb_cliente.codigo = tb_pedido.codigoCliente
JOIN tb_vendedor
ON tb_vendedor.codigo = tb_pedido.codigoVendedor;
