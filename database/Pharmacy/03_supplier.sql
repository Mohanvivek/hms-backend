CREATE TABLE supplier (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    phone VARCHAR(20),
    address VARCHAR(250),

    district VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    pincode VARCHAR(10),

    email VARCHAR(254),
    gstin VARCHAR(15),

    is_deleted BOOLEAN NOT NULL DEFAULT FALSE,

    version INTEGER NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    deleted_at TIMESTAMPTZ,
    deleted_by BIGINT

);

-- Indexes for supplier
CREATE INDEX idx_supplier_name ON supplier(name);