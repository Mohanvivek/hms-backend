DROP TABLE IF EXISTS gender CASCADE;

CREATE TABLE gender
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

    CONSTRAINT pk_gender PRIMARY KEY(id),

    CONSTRAINT uk_gender_code UNIQUE(code)
);