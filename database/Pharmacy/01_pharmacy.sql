
-- ============================================================
-- 1. PHARMACY
-- ============================================================

CREATE TABLE pharmacy (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    pharmacy_code VARCHAR(10) NOT NULL UNIQUE,
    pharmacy_name VARCHAR(100) NOT NULL,

    phone VARCHAR(20),
    email VARCHAR(254),

    address_line_1 VARCHAR(100),
    address_line_2 VARCHAR(100),
    address_line_3 VARCHAR(100),

    district VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    pincode VARCHAR(10),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_deleted BOOLEAN NOT NULL DEFAULT FALSE,

    version INTEGER NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    deleted_at TIMESTAMPTZ,
    deleted_by BIGINT
);

