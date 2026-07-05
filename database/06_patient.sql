DROP TABLE IF EXISTS patient CASCADE;

CREATE TABLE patient
(
    id BIGINT GENERATED ALWAYS AS IDENTITY,

    uhid VARCHAR(20) NOT NULL,

    name VARCHAR(150) NOT NULL,

    dob DATE NOT NULL,

    gender_id BIGINT NOT NULL,

    blood_group_id BIGINT,

    primary_mobile VARCHAR(15) NOT NULL,

    emergency_mobile VARCHAR(15),

    occupation VARCHAR(50),

    address VARCHAR(60),

    pincode VARCHAR(10),

    registered_branch_id BIGINT NOT NULL,

    marital_status_id BIGINT,

    email VARCHAR(254),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    version INTEGER NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    deleted_at TIMESTAMPTZ,
    deleted_by BIGINT,

    CONSTRAINT pk_patient PRIMARY KEY(id),

    CONSTRAINT uk_patient_uhid UNIQUE(uhid),

    CONSTRAINT fk_patient_gender
        FOREIGN KEY(gender_id)
        REFERENCES gender(id),

    CONSTRAINT fk_patient_blood_group
        FOREIGN KEY(blood_group_id)
        REFERENCES blood_group(id),

    CONSTRAINT fk_patient_marital_status
        FOREIGN KEY(marital_status_id)
        REFERENCES marital_status(id),

    CONSTRAINT fk_patient_branch
        FOREIGN KEY(registered_branch_id)
        REFERENCES branch(id)
);

CREATE INDEX idx_patient_name
ON patient(name);

CREATE INDEX idx_patient_mobile
ON patient(primary_mobile);

CREATE INDEX idx_patient_branch
ON patient(registered_branch_id);

CREATE INDEX idx_patient_created_at
ON patient(created_at);