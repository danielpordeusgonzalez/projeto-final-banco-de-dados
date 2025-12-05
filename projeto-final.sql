-- ============================================
-- SISTEMA DE GERENCIAMENTO DE COMIDAS E PEDIDOS
-- ============================================

-- 1. TABELA CATEGORIA
CREATE TABLE Categoria (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

INSERT INTO Categoria (nome) VALUES
('Fruta'),
('Prato Principal'),
('Lanche'),
('Sobremesa'),
('Acompanhamento'),
('Prato Típico'),
('Fast Food'),
('Vegetariano'),
('Carne'),
('Massas');

-- 2. TABELA COMIDA
CREATE TABLE Comida (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    categoria_id INT NOT NULL,
    pais_origem VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (categoria_id) REFERENCES Categoria(id)
);

INSERT INTO Comida (nome, categoria_id, pais_origem, descricao, preco) VALUES
('Melancia', 1, 'África', 'Fruta suculenta e refrescante, rica em água e vitaminas.', 15.50),
('Sushi', 2, 'Japão', 'Prato tradicional japonês com arroz temperado e peixe cru.', 35.00),
('Pizza', 6, 'Itália', 'Massa redonda coberta com molho de tomate, queijo e ingredientes variados.', 65.00),
('Churrasco', 9, 'Brasil', 'Carne assada na brasa, típica da culinária gaúcha.', 40.00),
('Paella', 2, 'Espanha', 'Arroz cozido com açafrão, frutos do mar e vegetais, originária de Valência.', 80.00),
('Croissant', 10, 'França', 'Pastel folhado de origem austríaca, mas popularizado na França.', 12.50),
('Hambúrguer', 7, 'Estados Unidos', 'Sanduíche com carne moída, popularizado globalmente.', 18.00),
('Feijoada', 2, 'Brasil', 'Guisado de feijão preto com carnes, considerado prato nacional.', 15.30),
('Taco', 7, 'México', 'Tortilla de milho ou trigo recheada com diversos ingredientes.', 15.00),
('Moussaka', 2, 'Grécia', 'Prato com berinjela, carne moída e molho bechamel.', 45.25),
('Maçã', 1, 'Ásia Central', 'Fruta crocante e doce, muito consumida mundialmente.', 8.00),
('Salada Caesar', 5, 'México/EUA', 'Salada com alface, croutons, parmesão e molho cremoso.', 22.00),
('Tiramisù', 4, 'Itália', 'Sobremesa italiana com camadas de biscoito, café e creme.', 28.50),
('Batata Frita', 5, 'Bélgica/França', 'Batatas cortadas em tiras e fritas, acompanhamento popular.', 12.00);

-- 3. TABELA ESTOQUE
CREATE TABLE Estoque (
    id SERIAL PRIMARY KEY,
    comida_id INT NOT NULL,
    quantidade INT NOT NULL,
    localizacao VARCHAR(100),
    data_validade DATE,
    FOREIGN KEY (comida_id) REFERENCES Comida(id)
);

INSERT INTO Estoque (comida_id, quantidade, localizacao, data_validade) VALUES
(1, 40, 'Geladeira A1', '2024-12-15'),
(2, 25, 'Freezer B2', '2024-10-30'),
(3, 60, 'Estante C3', '2024-12-31'),
(4, 80, 'Freezer D4', '2024-11-20'),
(5, 20, 'Estante E5', '2024-10-25'),
(6, 15, 'Estante F6', '2024-12-10'),
(7, 50, 'Freezer G7', '2024-11-15'),
(8, 30, 'Estante H8', '2024-10-20'),
(9, 45, 'Estante I9', '2024-12-05'),
(10, 25, 'Estante J10', '2024-11-10'),
(11, 100, 'Geladeira K11', '2024-12-20'),
(12, 35, 'Geladeira L12', '2024-11-05'),
(13, 20, 'Estante M13', '2024-11-30'),
(14, 75, 'Freezer N14', '2024-12-25');

-- 4. TABELA CLIENTE
CREATE TABLE Cliente (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(200) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    endereco VARCHAR(255)
);

INSERT INTO Cliente (nome, email, telefone, endereco) VALUES
('Carlos Oliveira', 'carlos.cozinheiro@email.com', '11-99999-0001', 'Rua das Flores, 123 - São Paulo/SP'),
('Maria Santos', 'maria.gourmet@email.com', '21-98888-0002', 'Avenida Brasil, 456 - Rio de Janeiro/RJ'),
('João Pereira', 'joao.saborgourmet@email.com', '31-97777-0003', 'Rua Minas Gerais, 789 - Belo Horizonte/MG'),
('Ana Costa', 'ana.degustadora@email.com', '41-96666-0004', 'Rua Paraná, 101 - Curitiba/PR'),
('Pedro Almeida', 'pedro.foodlover@email.com', '51-95555-0005', 'Avenida Farrapos, 202 - Porto Alegre/RS'),
('Fernanda Lima', 'fernanda.restaurantecritica@email.com', '81-94444-0006', 'Rua da Aurora, 303 - Recife/PE');

-- 5. TABELA PEDIDO
CREATE TABLE Pedido (
    id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL,
    data_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Em preparação',
    total DECIMAL(12,2) NOT NULL DEFAULT 0,
    endereco_entrega VARCHAR(255),
    FOREIGN KEY (cliente_id) REFERENCES Cliente(id)
);

INSERT INTO Pedido (cliente_id, total, status, endereco_entrega) VALUES
(1, 85.50, 'Entregue', 'Rua das Flores, 123 - São Paulo/SP'),
(2, 120.00, 'Em preparação', 'Avenida Brasil, 456 - Rio de Janeiro/RJ'),
(3, 45.75, 'A caminho', 'Rua Minas Gerais, 789 - Belo Horizonte/MG'),
(4, 95.30, 'Entregue', 'Rua Paraná, 101 - Curitiba/PR'),
(5, 65.90, 'Cancelado', 'Avenida Farrapos, 202 - Porto Alegre/RS'),
(6, 150.25, 'Em preparação', 'Rua da Aurora, 303 - Recife/PE');

-- 6. TABELA ITEMPEDIDO
CREATE TABLE ItemPedido (
    id SERIAL PRIMARY KEY,
    pedido_id INT NOT NULL,
    comida_id INT NOT NULL,
    quantidade INT NOT NULL DEFAULT 1,
    preco_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) GENERATED ALWAYS AS (quantidade * preco_unitario) STORED,
    FOREIGN KEY (pedido_id) REFERENCES Pedido(id),
    FOREIGN KEY (comida_id) REFERENCES Comida(id)
);

-- 7. TRIGGER: Atualiza automaticamente o total do pedido quando itens são modificados
CREATE OR REPLACE FUNCTION recalcular_total_pedido()
RETURNS TRIGGER AS $$
DECLARE
    v_pedido_id INTEGER;
BEGIN
    IF TG_OP = 'DELETE' THEN
        v_pedido_id := OLD.pedido_id;
    ELSE
        v_pedido_id := NEW.pedido_id;
    END IF;

    UPDATE Pedido 
    SET total = (
        SELECT COALESCE(SUM(subtotal), 0)
        FROM ItemPedido 
        WHERE pedido_id = v_pedido_id
    )
    WHERE id = v_pedido_id;

    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    ELSE
        RETURN NEW;
    END IF;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_recalcular_total ON ItemPedido;
CREATE TRIGGER trg_recalcular_total
    AFTER INSERT OR UPDATE OR DELETE ON ItemPedido
    FOR EACH ROW
    EXECUTE FUNCTION recalcular_total_pedido();

-- 8. Inserir itens de pedido (dispara o trigger automaticamente)
INSERT INTO ItemPedido (pedido_id, comida_id, quantidade, preco_unitario) VALUES
(1, 2, 2, (SELECT preco FROM Comida WHERE id = 2)),
(1, 1, 1, (SELECT preco FROM Comida WHERE id = 1)),
(2, 3, 1, (SELECT preco FROM Comida WHERE id = 3)),
(2, 7, 3, (SELECT preco FROM Comida WHERE id = 7)),
(3, 6, 2, (SELECT preco FROM Comida WHERE id = 6)),
(3, 1, 1, (SELECT preco FROM Comida WHERE id = 1)),
(4, 4, 2, (SELECT preco FROM Comida WHERE id = 4)),
(4, 8, 1, (SELECT preco FROM Comida WHERE id = 8)),
(5, 9, 3, (SELECT preco FROM Comida WHERE id = 9)),
(6, 5, 1, (SELECT preco FROM Comida WHERE id = 5)),
(6, 10, 1, (SELECT preco FROM Comida WHERE id = 10)),
(6, 6, 2, (SELECT preco FROM Comida WHERE id = 6));

-- 9. TABELA AVALIACAO
CREATE TABLE Avaliacao (
    id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL,
    comida_id INT NOT NULL,
    nota INT NOT NULL CHECK (nota >= 1 AND nota <= 5),
    comentario TEXT,
    data_avaliacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'ativo' CHECK (status IN ('ativo', 'inativo', 'pendente')),
    likes INT DEFAULT 0,
    FOREIGN KEY (cliente_id) REFERENCES Cliente(id) ON DELETE CASCADE,
    FOREIGN KEY (comida_id) REFERENCES Comida(id) ON DELETE CASCADE,
    UNIQUE(cliente_id, comida_id)
);

INSERT INTO Avaliacao (cliente_id, comida_id, nota, comentario) VALUES
(1, 6, 5, 'Croissant perfeito! Massa folhada incrível.'),
(2, 3, 4, 'Pizza muito boa, mas poderia ter mais queijo.'),
(3, 2, 5, 'Sushi fresco e bem preparado.'),
(4, 8, 5, 'Feijoada maravilhosa, sabor inigualável!'),
(5, 7, 3, 'Hambúrguer bom, mas o pão poderia ser melhor.'),
(6, 5, 5, 'Paella autêntica, igual na Espanha!');

-- 10. PROCEDURE: Atualiza avaliação de comida por cliente
CREATE OR REPLACE PROCEDURE atualizar_avaliacao_comida(
    p_cliente_id INT,
    p_comida_id INT,
    p_nova_nota INT DEFAULT NULL,
    p_novo_comentario TEXT DEFAULT NULL
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE Avaliacao 
    SET 
        nota = COALESCE(p_nova_nota, nota),
        comentario = COALESCE(p_novo_comentario, comentario),
        data_avaliacao = CURRENT_TIMESTAMP
    WHERE cliente_id = p_cliente_id AND comida_id = p_comida_id;
    
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Avaliação não encontrada para este cliente e comida';
    END IF;
END;
$$;

-- 11. PROCEDURE: Cancela pedido e devolve itens ao estoque
CREATE OR REPLACE PROCEDURE cancelar_pedido(p_pedido_id INT)
LANGUAGE plpgsql
AS $$
DECLARE
    v_item RECORD;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Pedido WHERE id = p_pedido_id) THEN
        RAISE EXCEPTION 'Pedido % não encontrado', p_pedido_id;
    END IF;

    IF (SELECT status FROM Pedido WHERE id = p_pedido_id) = 'Entregue' THEN
        RAISE EXCEPTION 'Não é possível cancelar um pedido já entregue';
    END IF;

    FOR v_item IN 
        SELECT comida_id, quantidade 
        FROM ItemPedido 
        WHERE pedido_id = p_pedido_id
    LOOP
        UPDATE Estoque 
        SET quantidade = quantidade + v_item.quantidade
        WHERE comida_id = v_item.comida_id;
    END LOOP;

    UPDATE Pedido 
    SET status = 'Cancelado', total = 0
    WHERE id = p_pedido_id;

    DELETE FROM ItemPedido WHERE pedido_id = p_pedido_id;

    RAISE NOTICE 'Pedido % cancelado e itens devolvidos ao estoque', p_pedido_id;
END;
$$;

-- 12. PROCEDURE para remover comentário mantendo nota
CREATE OR REPLACE PROCEDURE remover_comentario_avaliacao(
    p_cliente_id INT,
    p_comida_id INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE Avaliacao 
    SET comentario = NULL,
        data_avaliacao = CURRENT_TIMESTAMP
    WHERE cliente_id = p_cliente_id AND comida_id = p_comida_id;
    
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Avaliação não encontrada para este cliente e comida';
    END IF;
END;
$$;

-- 13. PROCEDURE para deletar avaliação completa
CREATE OR REPLACE PROCEDURE deletar_avaliacao_completa(
    p_cliente_id INT,
    p_comida_id INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    DELETE FROM Avaliacao 
    WHERE cliente_id = p_cliente_id AND comida_id = p_comida_id;
    
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Avaliação não encontrada para este cliente e comida';
    END IF;
END;
$$;

-- ============================================
-- CONSULTAS ÚTEIS
-- ============================================

-- Consulta 1: Ver comidas com categorias
SELECT 
    c.nome AS Comida,
    cat.nome AS Categoria,
    c.pais_origem AS "País de Origem",
    c.preco AS "Preço R$",
    c.descricao
FROM Comida c
JOIN Categoria cat ON c.categoria_id = cat.id
ORDER BY cat.nome, c.nome;

-- Consulta 2: Ver pedidos com detalhes
SELECT 
    p.id AS "Pedido",
    cli.nome AS "Cliente",
    p.status AS "Status",
    p.total AS "Total R$",
    p.data_pedido AS "Data",
    STRING_AGG(com.nome || ' (x' || ip.quantidade || ')', ', ') AS "Itens"
FROM Pedido p
JOIN Cliente cli ON p.cliente_id = cli.id
JOIN ItemPedido ip ON p.id = ip.pedido_id
JOIN Comida com ON ip.comida_id = com.id
GROUP BY p.id, cli.nome, p.status, p.total, p.data_pedido
ORDER BY p.data_pedido DESC;

-- Consulta 3: Ver avaliações por comida
SELECT 
    c.nome AS Comida,
    cat.nome AS Categoria,
    ROUND(AVG(a.nota), 2) AS "Nota Média",
    COUNT(a.id) AS "Total Avaliações",
    SUM(a.likes) AS "Total Likes"
FROM Avaliacao a
JOIN Comida c ON a.comida_id = c.id
JOIN Categoria cat ON c.categoria_id = cat.id
GROUP BY c.nome, cat.nome
ORDER BY "Nota Média" DESC;

-- Consulta 4: Ver estoque atual
SELECT 
    c.nome AS "Comida",
    e.quantidade AS "Quantidade",
    e.localizacao AS "Localização",
    e.data_validade AS "Validade",
    CASE 
        WHEN e.data_validade < CURRENT_DATE THEN 'VENCIDO'
        WHEN e.data_validade <= CURRENT_DATE + 7 THEN 'VENDO EM 7 DIAS'
        ELSE 'OK'
    END AS "Status Validade"
FROM Estoque e
JOIN Comida c ON e.comida_id = c.id
ORDER BY e.data_validade ASC;

-- Consulta 5: Top 5 comidas mais vendidas
SELECT 
    c.nome AS "Comida",
    cat.nome AS "Categoria",
    SUM(ip.quantidade) AS "Total Vendido",
    SUM(ip.subtotal) AS "Faturamento Total"
FROM ItemPedido ip
JOIN Comida c ON ip.comida_id = c.id
JOIN Categoria cat ON c.categoria_id = cat.id
JOIN Pedido p ON ip.pedido_id = p.id
WHERE p.status != 'Cancelado'
GROUP BY c.nome, cat.nome
ORDER BY "Total Vendido" DESC
LIMIT 5;

-- ============================================
-- TESTES DAS PROCEDURES E TRIGGER
-- ============================================

-- Testar o TRIGGER (adiciona novo item ao pedido 1)
INSERT INTO ItemPedido (pedido_id, comida_id, quantidade, preco_unitario) 
VALUES (1, 11, 2, (SELECT preco FROM Comida WHERE id = 11));

-- Verificar se o total foi atualizado automaticamente
SELECT id, total, status FROM Pedido WHERE id = 1;

-- Testar PROCEDURE atualizar_avaliacao_comida
CALL atualizar_avaliacao_comida(1, 6, 4, 'Muito bom, mas agora prefiro o de chocolate');

-- Testar PROCEDURE cancelar_pedido (cancela pedido 5)
CALL cancelar_pedido(5);

-- Verificar pedido cancelado
SELECT id, status, total FROM Pedido WHERE id = 5;

-- Verificar estoque após cancelamento (deveria ter voltado os itens)
SELECT c.nome, e.quantidade 
FROM Estoque e 
JOIN Comida c ON e.comida_id = c.id 
WHERE c.id IN (9);

-- Testar PROCEDURE remover_comentario_avaliacao
CALL remover_comentario_avaliacao(1, 6);

-- Verificar avaliação sem comentário
SELECT * FROM Avaliacao WHERE cliente_id = 1 AND comida_id = 6;

-- Dar like em uma avaliação
UPDATE Avaliacao SET likes = likes + 1 WHERE id = 1;

