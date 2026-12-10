USE auracine;

INSERT INTO clientes (
    nome,
    senha,
    telefone
)
VALUES (
    'Cliente Teste',
    '123456',
    '11999999999'
);

-- Guarda o ID do cliente cadastrado.
SET @id_cliente_teste = LAST_INSERT_ID();

DROP PROCEDURE IF EXISTS RegistrarCompra;

DELIMITER $$

CREATE PROCEDURE RegistrarCompra(
    IN p_id_cliente INT
)
BEGIN

    INSERT INTO compras (
        data_compra,
        valor_total,
        status,
        id_cliente
    )
    VALUES (
        NOW(),
        0.00,
        'Pendente',
        p_id_cliente
    );

    SELECT LAST_INSERT_ID() AS id_compra;

END$$

DELIMITER ;

CALL RegistrarCompra(@id_cliente_teste);

-- Guarda o ID da compra criada.
SET @id_compra_teste = LAST_INSERT_ID();

DROP TRIGGER IF EXISTS AtualizarValorCompra;

DELIMITER $$

CREATE TRIGGER AtualizarValorCompra
AFTER INSERT ON ingressos
FOR EACH ROW
BEGIN

    UPDATE compras
    SET valor_total = (
        SELECT SUM(preco)
        FROM ingressos
        WHERE id_compra = NEW.id_compra
    )
    WHERE id_compra = NEW.id_compra;

END$$

DELIMITER ;

INSERT INTO salas (
    numero,
    capacidade,
    tipo
)
VALUES (
    1,
    50,
    'Tradicional'
);

SET @id_sala_teste = LAST_INSERT_ID();

INSERT INTO filmes (
    titulo,
    genero,
    duracao,
    classificacao,
    sinopse
)
VALUES (
    'Vingadores',
    'Acao',
    120,
    '12',
    'Filme de acao para teste do sistema.'
);

SET @id_filme_teste = LAST_INSERT_ID();

INSERT INTO assentos (
    fileira,
    numero,
    id_sala
)
VALUES (
    'A',
    1,
    @id_sala_teste
);

SET @id_assento_teste = LAST_INSERT_ID();
INSERT INTO sessoes (
    data,
    horario,
    preco,
    id_filme,
    id_sala
)
VALUES (
    '2026-12-15',
    '19:00:00',
    25.00,
    @id_filme_teste,
    @id_sala_teste
);

SET @id_sessao_teste = LAST_INSERT_ID();

INSERT INTO ingressos (
    preco,
    tipo,
    id_compra,
    id_sessao,
    id_assento
)
VALUES (
    25.00,
    'Inteira',
    @id_compra_teste,
    @id_sessao_teste,
    @id_assento_teste
);

-- Consultar clientes cadastrados.
SELECT * FROM clientes;

-- Consultar compras realizadas.
SELECT * FROM compras;

-- Consultar ingressos cadastrados.
SELECT * FROM ingressos;

-- Conferir o valor total da compra.
SELECT
    id_compra,
    valor_total,
    status,
    id_cliente
FROM compras
WHERE id_compra = @id_compra_teste;