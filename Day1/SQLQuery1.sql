create database production_bosch;
use production_bosch

drop table machines
drop table sensor_readings
drop table production_orders
drop table quality_issues


CREATE TABLE machines (
    machine_id     INT PRIMARY KEY,
    machine_type   VARCHAR(100),
    location       VARCHAR(100),
    install_date   DATE
);
go

CREATE TABLE sensor_readings (
    reading_id     INT PRIMARY KEY,
    machine_id     INT NOT NULL,
    sensor_type    VARCHAR(50),
    sensor_value   DECIMAL(10,4),
    reading_time   DATETIME2,

    CONSTRAINT fk_sensor_machine
        FOREIGN KEY (machine_id)
        REFERENCES machines(machine_id)
);

go
CREATE TABLE production_orders (
    order_id      INT PRIMARY KEY,
    machine_id    INT NOT NULL,
    product_code  VARCHAR(50),
    quantity      INT,
    start_time    DATETIME2,
    end_time      DATETIME2,
    status        VARCHAR(20),

    CONSTRAINT fk_order_machine
        FOREIGN KEY (machine_id)
        REFERENCES machines(machine_id)
);

go
CREATE TABLE quality_issues (
    issue_id       INT PRIMARY KEY,
    order_id       INT NOT NULL,
    issue_type     VARCHAR(50),
    reported_time  DATETIME2,

    CONSTRAINT fk_issue_order
        FOREIGN KEY (order_id)
        REFERENCES production_orders(order_id)
);
