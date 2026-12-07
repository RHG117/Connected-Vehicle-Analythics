-- Input tables

CREATE TABLE vehicles (
vehicle_id INT PRIMARY KEY,
vin VARCHAR(17),
model VARCHAR(50),
model_year SMALLINT,
build_plant VARCHAR(50),
region VARCHAR(30),
in_service_date DATE,
current_odometer_km INT
);

-- 2. Import CSV
COPY vehicles
FROM 'C:\Users\Public\vehicles.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);

-- 3.Eliminar tabla por el tipo de dato COPY vehicles, line 2, column vehicle_id: "V00001" 
DROP TABLE vehicles;

-- 4creamos la tabla de nuevo
CREATE TABLE vehicles (
    vehicle_id VARCHAR(10) PRIMARY KEY,
    vin VARCHAR(17),
    model VARCHAR(50),
    model_year SMALLINT,
    build_plant VARCHAR(50),
    region VARCHAR(30),
    in_service_date DATE,
    current_odometer_km INT
);

SELECT * FROM vehicles;

SELECT COUNT(*) 
FROM vehicles;

SELECT
	COUNT (*) FILTER (WHERE vehicle_id IS NULL) AS missing_vehicle_id,
	COUNT(*) FILTER (WHERE vin IS NULL) AS missing_vin,
    COUNT(*) FILTER (WHERE model IS NULL) AS missing_model,
    COUNT(*) FILTER (WHERE model_year IS NULL) AS missing_model_year,
    COUNT(*) FILTER (WHERE build_plant IS NULL) AS missing_build_plant,
    COUNT(*) FILTER (WHERE region IS NULL) AS missing_region,
    COUNT(*) FILTER (WHERE in_service_date IS NULL) AS missing_service_date,
    COUNT(*) FILTER (WHERE current_odometer_km IS NULL) AS missing_odometer
FROM vehicles;
-- No hay datos faltantes

SELECT DISTINCT model
FROM vehicles
ORDER BY model;
-- Tipos de modelos A, B, C, D

SELECT DISTINCT build_plant
FROM vehicles
ORDER BY build_plant;
-- 3 plantas: central, North y South

SELECT
    MIN(model_year) AS oldest_model_year,
    MAX(model_year) AS newest_model_year,
    MIN(current_odometer_km) AS min_odometer,
    MAX(current_odometer_km) AS max_odometer,
    MIN(in_service_date) AS first_service_date,
    MAX(in_service_date) AS last_service_date
FROM vehicles;

-- Modelos de 2022 al 2025, kilometraje 5066 a 94963 y fechas de servico de 2022 a 21 de Dic 2025

-- Creamos la segunda tabla con los DTC
CREATE TABLE dtc_catalog (
    dtc_code VARCHAR(10) PRIMARY KEY,
    system VARCHAR(50),
    description VARCHAR(150),
    severity VARCHAR(20),
    mil_status VARCHAR(10),
    subsystem VARCHAR(50),
    domain VARCHAR(50)
);

-- Borre porque estaba mal definida
DROP TABLE dtc_catalog;

CREATE TABLE dtc_catalog (
    dtc_code VARCHAR(10) PRIMARY KEY,
    system VARCHAR(50),
    description VARCHAR(150),
    severity VARCHAR(20),
    mil_status VARCHAR(20),
    subsystem VARCHAR(50),
    domain VARCHAR(50)
);

SELECT *
FROM dtc_catalog;

SELECT COUNT(*)
FROM dtc_catalog;