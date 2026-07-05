DROP TABLE IF EXISTS blood_group CASCADE;

CREATE TABLE blood_group
(
    id BIGINT GENERATED ALWAYS AS IDENTITY,

    code VARCHAR(5) NOT NULL,

    display_name VARCHAR(20) NOT NULL,

    description VARCHAR(100),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    version INTEGER NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    deleted_at TIMESTAMPTZ,
    deleted_by BIGINT,

    CONSTRAINT pk_blood_group PRIMARY KEY(id),

    CONSTRAINT uk_blood_group_code UNIQUE(code)
);