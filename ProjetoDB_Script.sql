REM   Script: nosso_sistema
REM   gtkojorthjoijurth

/*Nome: Vinicius Ribeiro Nery Costa - RM: 559165*/

create table cliente 
(cod_clie number(4) constraint clie_cd_pk primary key, 
nome_clie varchar2(20) constraint clie_no_nn not null, 
endereco varchar2(30),cidade varchar2(15), 
cep char(8),uf char(2),cnpj char(16),ie char(12));

create table vendedor 
(cod_ven number(4) constraint ven_cod_pk primary key, 
nome_ven varchar2(20) constraint ven_no_nn not null, 
salario_fixo number(12,2),comissao char(1));

create table produto 
(cod_prod number(4) constraint prod_cod_pk primary key, 
unidade varchar2(3),descricao varchar2(20),val_unit number(10,2));

create table pedido 
(num_pedido number(4) constraint pedido_num_pk primary key, 
pr_entrega number(3) constraint entrega_pr_nn not null, 
cod_clie references cliente,cod_ven references vendedor);

create table item_pedido 
(num_pedido references pedido, 
cod_prod references produto, 
quant number(10,2));

insert into cliente values(720,'Ana','Rua 17 n.19','Niteroi','24358310','RJ','12113231/0001-34','2134');

insert into cliente values(870,'Flavio','Av. Pres. Vargas, 10','Sao Paulo','22763931','SP','22534126/9387-9','4631');

insert into cliente values(110,'Jorge','Rua Caiapo, 13','Curitiba','30078500','PR','14512764/9834-9',null);

insert into cliente values(222,'Lucia','Rua Itabira, 123','Belo Horizonte','22124391','MG','283152123/9348-8','2985');

insert into cliente values(830,'Mauricio','Av. Paulista, 1236','Sao Paulo','3012683','SP','32816985/7465-6','9343');

insert into cliente values(130,'Edmar','Rua da Praia, s/n','Salvador','30079300','BA','23463284/234-9','7121');

insert into cliente values(410,'Rodolfo','Largo da Lapa, 27','Rio de Janeiro','30078900','RJ','12835128/2346-9','743');

insert into cliente values(20,'Beth','Av. Climerio, 45','Sao Paulo','25679300','SP','32485126/7326-8','9280');

insert into cliente values(157,'Paulo','Trav. Moraes, casa 3','Londrina',null,'PR','32848223/324-2','1923');

insert into cliente values(180,'Livio','Av. Beira Mar, 1256','Florianopolis','30077500','SC','12736571/2347-4','1111');

insert into cliente values(260,'Susana','Rua Lopes Mandes, 12','Niteroi','30046500','RJ','21763571/232-9','2530');

insert into cliente values(290,'Renato','Rua Meireles, 123','Sao Paulo','30225900','SP','13276571/1231-4','1820');

insert into cliente values(390,'Sebastiao','Rua da Igreja, 10','Uberaba','30438700','MG','32176547/213-3','9071');

insert into cliente values(234,'Jose','Quadra 3, Bl. 3, sl. 1003','Brasilia','22841650','DF','21763576/1232-3','2931');

commit;

insert into vendedor values(209,'Jose','1800','C');

insert into vendedor values(111,'Carlos','2490','A');

insert into vendedor values(11,'Joao','2780','C');

insert into vendedor values(240,'Antonio','9500','C');

insert into vendedor values(720,'Felipe','4600','A');

insert into vendedor values(213,'Jonas','2300','A');

insert into vendedor values(101,'Joao','2650','C');

insert into vendedor values(310,'Josias','870','B');

insert into vendedor values(250,'Mauricio','2930','B');

commit;

commit;

insert into produto values ('25','KG','Queijo','0.97');

insert into produto values ('31','BAR','Chocolate','0.87');

insert into produto values ('78','L','Vinho','2.00');

insert into produto values ('22','M','Linho','0.11');

insert into produto values ('30','SAC','Acucar','0.30');

insert into produto values ('53','M','Linha','1.80');

insert into produto values ('13','G','Ouro','6.18');

insert into produto values ('45','M','Madeira','0.25');

insert into produto values ('87','M','Cano','1.97');

insert into produto values ('77','M','Papel','1.05');

commit;

insert into pedido values ('121','20','410','209');

insert into pedido values ('97','20','720','101');

insert into pedido values ('101','15','720','101');

insert into pedido values ('137','20','720','720');

insert into pedido values ('148','20','720','101');

insert into pedido values ('189','15','870','213');

insert into pedido values ('104','30','110','101');

insert into pedido values ('203','30','830','250');

insert into pedido values ('98','20','410','209');

insert into pedido values ('143','30','20','11');

insert into pedido values ('105','30','180','240');

insert into pedido values ('111','15','260','240');

insert into pedido values ('103','20','260','11');

insert into pedido values ('91','20','260','11');

insert into pedido values ('138','20','260','11');

insert into pedido values ('108','15','290','310');

insert into pedido values ('119','30','390','250');

commit;

insert into item_pedido values ('121','25','10');

insert into item_pedido values ('121','31','35');

insert into item_pedido values ('97','77','20');

insert into item_pedido values ('101','31','9');

insert into item_pedido values ('101','78','18');

insert into item_pedido values ('101','13','5');

insert into item_pedido values ('98','77','5');

insert into item_pedido values ('148','45','8');

insert into item_pedido values ('148','31','7');

insert into item_pedido values ('148','77','3');

insert into item_pedido values ('148','25','10');

insert into item_pedido values ('148','78','30');

insert into item_pedido values ('104','53','32');

insert into item_pedido values ('203','31','6');

insert into item_pedido values ('189','78','45');

insert into item_pedido values ('143','31','20');

insert into item_pedido values ('143','78','10');

commit;

/*---------------------------------------------*/
/*Nome: Vinicius Ribeiro Nery Costa - RM: 559165*/

SET SERVEROUTPUT ON
SET VERIFY OFF

/*adicionando estoque para produto*/
ALTER TABLE PRODUTO ADD ESTOQUE NUMBER (10, 2) DEFAULT 0;

/*criando função para verificar o estoque*/

CREATE OR REPLACE FUNCTION func_verifica_estoque(
    p_cod_prod NUMBER,
    p_quant    NUMBER
) RETURN BOOLEAN IS
    v_estoque NUMBER;
BEGIN
    SELECT estoque INTO v_estoque
    FROM produto
    WHERE cod_prod = p_cod_prod;

    IF v_estoque >= p_quant THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;

/*Procedimento que vai inserir item de pedido(validado)*/

CREATE OR REPLACE PROCEDURE prc_adiciona_item_pedido(
    p_num_pedido NUMBER,
    p_cod_prod   NUMBER,
    p_quant      NUMBER
) IS
BEGIN
    -- Verifica estoque
    IF func_verifica_estoque(p_cod_prod, p_quant) THEN
        -- Insere item
        INSERT INTO item_pedido (num_pedido, cod_prod, quant)
        VALUES (p_num_pedido, p_cod_prod, p_quant);

        -- Atualiza estoque
        UPDATE produto
        SET estoque = estoque - p_quant
        WHERE cod_prod = p_cod_prod;

        DBMS_OUTPUT.PUT_LINE('Item adicionado com sucesso!');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Estoque insuficiente para o produto ' || p_cod_prod);
    END IF;
END;

/*Procedimento que vai criar pedido automaticamente*/

CREATE OR REPLACE PROCEDURE prc_cria_pedido(
    p_cod_clie NUMBER,
    p_cod_ven  NUMBER,
    p_pr_entrega NUMBER,
    p_produtos SYS_REFCURSOR
) IS
    v_num_pedido NUMBER;
    v_cod_prod   NUMBER;
    v_quant      NUMBER;
BEGIN
    SELECT NVL(MAX(num_pedido), 0) + 1 INTO v_num_pedido FROM pedido;

    INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven)
    VALUES (v_num_pedido, p_pr_entrega, p_cod_clie, p_cod_ven);

    LOOP
        FETCH p_produtos INTO v_cod_prod, v_quant;
        EXIT WHEN p_produtos%NOTFOUND;

        prc_adiciona_item_pedido(v_num_pedido, v_cod_prod, v_quant);
    END LOOP;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Pedido ' || v_num_pedido || ' criado com sucesso!');
END;

/*testando as mudanças*/

/*mudando o estoque inicial*/
UPDATE produto SET estoque = 100;

/*criando cursor para produtos e quantidades*/
DECLARE
    v_produtos SYS_REFCURSOR;
BEGIN
    OPEN v_produtos FOR
        SELECT 25 AS cod_prod, 10 AS quant FROM dual
        UNION ALL
        SELECT 31, 5 FROM dual;

    prc_cria_pedido(720, 101, 20, v_produtos);
END;

/*Nome: Vinicius Ribeiro Nery Costa - RM: 559165*/