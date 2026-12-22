CREATE TABLE medicine (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    name VARCHAR(200) NOT NULL,
    generic_name VARCHAR(200),

    manufacturer_id BIGINT NOT NULL,

    strength VARCHAR(50),
    dosage_form VARCHAR(50),

    -- Examples: TABLET, BOTTLE, VIAL, CAPSULE
    inventory_unit VARCHAR(20) NOT NULL,

    barcode VARCHAR(100),

    hsn_code VARCHAR(20),
    default_gst_rate NUMERIC(5,2),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_deleted BOOLEAN NOT NULL DEFAULT FALSE,

    version INTEGER NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    deleted_at TIMESTAMPTZ,
    deleted_by BIGINT,

    CONSTRAINT fk_medicine_manufacturer
        FOREIGN KEY (manufacturer_id)
        REFERENCES manufacturer(id),

    CONSTRAINT chk_medicine_gst_rate
        CHECK (
            default_gst_rate IS NULL
            OR default_gst_rate BETWEEN 0 AND 100
        )
);

-- Indexes for medicine
CREATE INDEX idx_medicine_manufacturer ON medicine(manufacturer_id);

CREATE INDEX idx_medicine_name_active
ON medicine (LOWER(name) text_pattern_ops)
WHERE is_active = TRUE
  AND is_deleted = FALSE;
