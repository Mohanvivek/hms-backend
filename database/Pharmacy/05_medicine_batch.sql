CREATE TABLE medicine_batch (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    medicine_id BIGINT NOT NULL,

    batch_no VARCHAR(50) NOT NULL,
    expiry_date DATE NOT NULL,

    -- Number of inventory units represented by the pack MRP.
    count INTEGER NOT NULL,

    -- MRP per labelled retail pack.
    mrp NUMERIC(12,2) NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    CONSTRAINT fk_batch_medicine
        FOREIGN KEY (medicine_id)
        REFERENCES medicine(id),

    CONSTRAINT uq_medicine_batch_number
        UNIQUE (medicine_id, batch_no),

    CONSTRAINT uq_batch_id_medicine
        UNIQUE (id, medicine_id),

    CONSTRAINT chk_batch_count
        CHECK (count > 0),

    CONSTRAINT chk_batch_mrp
        CHECK (mrp > 0)
);

-- FEFO lookup and ordering
CREATE INDEX idx_batch_medicine_expiry_id
ON medicine_batch(medicine_id, expiry_date, id);