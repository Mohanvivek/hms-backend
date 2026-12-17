CREATE TABLE sales_invoice (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    pharmacy_id BIGINT NOT NULL,

    -- Future FK to patients(id).
    -- No patient table exists yet.
    patient_id BIGINT,

    invoice_no VARCHAR(50) NOT NULL,
    sale_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    -- Customer snapshot for registered and walk-in customers.
    customer_name VARCHAR(150),
    sex VARCHAR(10),
    age INTEGER,
    phone VARCHAR(20),
    address VARCHAR(250),

    subtotal NUMERIC(14,2) NOT NULL DEFAULT 0,

    -- Sum of item-level discounts.
    line_discount_total NUMERIC(14,2) NOT NULL DEFAULT 0,

    -- Invoice-level discount.
    discount_type VARCHAR(10) NOT NULL DEFAULT 'FLAT',
    discount_value NUMERIC(12,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,

    taxable_value NUMERIC(14,2) NOT NULL DEFAULT 0,

    cgst_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    sgst_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    igst_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,

    rounding_adjustment NUMERIC(12,2) NOT NULL DEFAULT 0,

    grand_total NUMERIC(14,2) NOT NULL DEFAULT 0,

    status VARCHAR(15) NOT NULL DEFAULT 'DRAFT',

    version INTEGER NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    CONSTRAINT fk_sales_pharmacy
        FOREIGN KEY (pharmacy_id)
        REFERENCES pharmacy(id),

    CONSTRAINT uq_pharmacy_sales_invoice
        UNIQUE (pharmacy_id, invoice_no),

    CONSTRAINT chk_sales_age
        CHECK (age IS NULL OR age >= 0),

    CONSTRAINT chk_sales_discount_type
        CHECK (discount_type IN ('FLAT', 'PERCENT')),

    CONSTRAINT chk_sales_discount_value
        CHECK (
            discount_value >= 0
            AND (discount_type <> 'PERCENT' OR discount_value <= 100)
        ),

    CONSTRAINT chk_sales_tax_split
        CHECK (
            tax_amount = cgst_amount + sgst_amount + igst_amount
        )
);

-- Indexes for sales_invoice
CREATE INDEX idx_sales_invoice_date ON sales_invoice(pharmacy_id, sale_date);
CREATE INDEX idx_sales_invoice_patient ON sales_invoice(patient_id);
