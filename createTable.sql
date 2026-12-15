BEGIN;

--CREATE TABLE

CREATE TABLE fundoNome(
    cnpj Varchar NOT NULL,
    ticket Varchar(12) NOT NULL,
    segmento Varchar(20) NOT NULL,

    CONSTRAINT cnpj_pKey PRIMARY KEY (cnpj),
    CONSTRAINT ticket_unique UNIQUE (ticket)
);

CREATE TABLE periodo(
    dataReferencia Varchar(6) PRIMARY KEY,
    ano INT NOT NULL,
    mes INT NOT NULL,
    mesNome Varchar(15) NOT NULL,
    trimestre INT NOT NULL
);

CREATE TABLE fundoComplemento(
    cnpj Varchar,
    dataReferencia Varchar,
    numeroCotistas INT,
    valorAtivo NUMERIC (18,2),
    valorPassivo NUMERIC (18,2),
    patrimonioLiquido NUMERIC,
    cotasEmitidas BIGINT,

    PRIMARY KEY (cnpj, dataReferencia),
    FOREIGN KEY (cnpj) REFERENCES fundoNome(cnpj),
    FOREIGN KEY (dataReferencia) REFERENCES periodo (dataReferencia)
);

CREATE TABLE preco(
    id Varchar PRIMARY KEY,
    dataReferencia Varchar,
    preco NUMERIC (12,2),
    ticket Varchar,
    dividendoPago NUMERIC (12,6),

    UNIQUE (ticket, dataReferencia),
    FOREIGN KEY (ticket) REFERENCES fundoNome (ticket),
    FOREIGN KEY (dataReferencia) REFERENCES periodo (dataReferencia)
);

COMMIT;