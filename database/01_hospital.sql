DROP TABLE IF EXISTS hospital CASCADE;

CREATE TABLE hospital
(
    id BIGINT GENERATED ALWAYS AS IDENTITY,

    hospital_code VARCHAR(10) NOT NULL,
    hospital_name VARCHAR(100) NOT NULL,
    registration_number VARCHAR(50) NOT NULL,
    website VARCHAR(255),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    version INTEGER NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    deleted_at TIMESTAMPTZ,
    deleted_by BIGINT,

    CONSTRAINT pk_hospital PRIMARY KEY(id),

    CONSTRAINT uk_hospital_code UNIQUE(hospital_code),

    CONSTRAINT uk_hospital_registration UNIQUE(registration_number)
);

CREATE INDEX idx_hospital_name
ON hospital(hospital_name);