DROP TABLE IF EXISTS branch CASCADE;

CREATE TABLE branch
(
    id BIGINT GENERATED ALWAYS AS IDENTITY,

    branch_code VARCHAR(10) NOT NULL,

    branch_name VARCHAR(50) NOT NULL,

    hospital_id BIGINT NOT NULL,

    address_line_1 VARCHAR(100),

    address_line_2 VARCHAR(100),

    address_line_3 VARCHAR(100),

    district VARCHAR(50),

    state VARCHAR(50),

    country VARCHAR(50),

    pincode VARCHAR(10),

    email VARCHAR(254),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    version INTEGER NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    deleted_at TIMESTAMPTZ,
    deleted_by BIGINT,

    CONSTRAINT pk_branch PRIMARY KEY(id),

    CONSTRAINT uk_branch_code UNIQUE(branch_code),

    CONSTRAINT fk_branch_hospital
        FOREIGN KEY(hospital_id)
        REFERENCES hospital(id)
);

CREATE INDEX idx_branch_hospital
ON branch(hospital_id);