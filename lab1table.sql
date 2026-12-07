CREATE TABLE product (
    product_code INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    units_per_package INT,
    color VARCHAR(50),
    specifications TEXT,
    country_of_origin VARCHAR(100),
    manufacturer VARCHAR(150),
    expiry_date DATE,
    CONSTRAINT chk_product_units CHECK (units_per_package IS NULL OR units_per_package > 0)
);
CREATE TABLE placement (
    warehouse_no INT NOT NULL,
    product_code INT NOT NULL,
    shipment_date DATE NOT NULL,
    package_count INT,
    weight DECIMAL(10, 2),
    receipt_confirmed BOOLEAN,
    CONSTRAINT pk_placement PRIMARY KEY (warehouse_no, product_code, shipment_date),
    CONSTRAINT fk_placement_product FOREIGN KEY (product_code) REFERENCES product (product_code),
    CONSTRAINT chk_placement_packages CHECK (package_count IS NULL OR package_count >= 0),
    CONSTRAINT chk_placement_weight CHECK (weight IS NULL OR weight >= 0)
);
