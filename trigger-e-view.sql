

select * from dim_cliente dc



CREATE OR REPLACE FUNCTION fn_log_cliente()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO dim_cliente(id_cliente, nome, idade, sexo, cidade, estado)
    VALUES (NEW.id, NEW.nome, NEW.idade, NEW.sexo, NEW.cidade, NEW.estado);

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;



/* trigger:*/
CREATE TRIGGER trg_log_cliente
AFTER INSERT OR UPDATE
ON sistema_cliente
FOR EACH ROW
EXECUTE FUNCTION fn_log_cliente();



insert into sistema_cliente(nome, idade, sexo, cidade, estado)
values('Jorge', 21, 'M', 'Rio Branco', 'AC')

select * from dim_cliente

/*view*/
CREATE OR REPLACE VIEW vw_vendas_com_clientes AS
SELECT 
    f.id_venda,
    c.nome,
    c.idade,
    c.sexo,
    c.cidade,
    c.estado,
    f.valor_total,
    f.quantidade,
    t.mes
FROM fato_vendas f
JOIN dim_cliente c
    ON f.id_cliente = c.id_cliente
JOIN dim_tempo t
    ON f.id_tempo = t.id_tempo;
select * from vw_vendas_com_clientes
