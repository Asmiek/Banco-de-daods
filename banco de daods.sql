
CREATE TABLE tb_curso (
                curso_id INTEGER NOT NULL,
                curso_nome VARCHAR NOT NULL,
                curso_ch DOUBLE PRECISION NOT NULL,
                CONSTRAINT curso_id PRIMARY KEY (curso_id)
);


CREATE SEQUENCE tb_aluno_aluno_id_seq;

CREATE TABLE tb_aluno (
                aluno_id NUMERIC NOT NULL DEFAULT nextval('tb_aluno_aluno_id_seq'),
                aluno_nome VARCHAR NOT NULL,
                aluno_email VARCHAR NOT NULL,
                curso_id INTEGER NOT NULL,
                CONSTRAINT aluno_id PRIMARY KEY (aluno_id)
);


ALTER SEQUENCE tb_aluno_aluno_id_seq OWNED BY tb_aluno.aluno_id;

ALTER TABLE tb_aluno ADD CONSTRAINT tb_curso_tb_aluno_fk
FOREIGN KEY (curso_id)
REFERENCES tb_curso (curso_id)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;
