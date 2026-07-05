DROP TABLE IF EXISTS marital_status CASCADE;

CREATE TABLE marital_status
(
    id BIGINT GENERATED ALWAYS AS IDENTITY,

    code VARCHAR(10) NOT NULL,

    display_name VARCHAR(25) NOT NULL,

    description VARCHAR(100),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    version INTEGER NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    deleted_at TIMESTAMPTZ,
    deleted_by BIGINT,

    CONSTRAINT pk_marital_status PRIMARY KEY(id),

    CONSTRAINT uk_marital_status_code UNIQUE(code)
);