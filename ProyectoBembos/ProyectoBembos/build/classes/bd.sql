

CREATE DATABASE BD_Bembos;

USE BD_Bembos;

CREATE TABLE Sucursal (
    idSucursal INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    region VARCHAR(100) NOT NULL,
    provincia VARCHAR(100) NOT NULL,
    distrito VARCHAR(100) NOT NULL,
    direccion VARCHAR(250) NOT NULL,
    fechaRegistro DATETIME NOT NULL
        CONSTRAINT DF_Sucursal_Fecha DEFAULT GETDATE(),
    gerente VARCHAR(150) NOT NULL,
    dniGerente CHAR(8) NOT NULL,
    estado BIT NOT NULL
        CONSTRAINT DF_Sucursal_Estado DEFAULT 1,

    CONSTRAINT UQ_Sucursal_DNI UNIQUE (dniGerente)
);



USE BD_Bembos;


INSERT INTO Sucursal
(
    nombre,
    region,
    provincia,
    distrito,
    direccion,
    gerente,
    dniGerente,
    estado
)
VALUES
(
    'Bembos Abancay',
    'Apurímac',
    'Abancay',
    'Abancay',
    'Av. Arenas 250',
    'Carlos Mendoza Quispe',
    '70123451',
    1
),
(
    'Bembos Lima Centro',
    'Lima',
    'Lima',
    'Cercado de Lima',
    'Jr. de la Unión 450',
    'María Fernández Torres',
    '70234562',
    1
),
(
    'Bembos Cusco',
    'Cusco',
    'Cusco',
    'Wanchaq',
    'Av. La Cultura 1200',
    'José Ramírez Huamán',
    '70345673',
    1
),
(
    'Bembos Arequipa',
    'Arequipa',
    'Arequipa',
    'Cayma',
    'Av. Ejército 710',
    'Lucía Vargas Flores',
    '70456784',
    0
),
(
    'Bembos Andahuaylas',
    'Apurímac',
    'Andahuaylas',
    'Andahuaylas',
    'Av. Perú 350',
    'Pedro Quispe Rojas',
    '70567895',
    1
),
(
    'Bembos Trujillo',
    'La Libertad',
    'Trujillo',
    'Trujillo',
    'Av. España 550',
    'Ana López García',
    '70678906',
    1
),
(
    'Bembos Huancayo',
    'Junín',
    'Huancayo',
    'Huancayo',
    'Av. Giráldez 620',
    'Roberto Salas Pérez',
    '70789017',
    0
);


SELECT * FROM Sucursal;

