CREATE TABLE account
(
    id         BIGSERIAL PRIMARY KEY,
    owner_name VARCHAR(100) NOT NULL,
    currency   CHAR(3)      NOT NULL,
    created_at TIMESTAMPTZ   NOT NULL DEFAULT now()
);

CREATE TABLE ledger_transaction
(
    id         BIGSERIAL PRIMARY KEY,
    reference  VARCHAR(140) NOT NULL,
    created_at TIMESTAMPTZ   NOT NULL DEFAULT now()
);

CREATE TABLE entry
(
    id             BIGSERIAL PRIMARY KEY,
    transaction_id BIGINT     NOT NULL REFERENCES ledger_transaction (id),
    account_id     BIGINT     NOT NULL REFERENCES account (id),
    amount         BIGINT     NOT NULL CHECK ( amount <> 0 ),
    created_at     TIMESTAMPTZ NOT NULL DEFAULT now()
);