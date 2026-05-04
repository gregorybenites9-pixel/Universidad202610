-- Crear base de datos
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'Universidad')
BEGIN
    CREATE DATABASE Universidad;
END
GO

USE Universidad;
GO

-- =========================
-- TABLA: Profesion
-- =========================
CREATE TABLE Profesion (
    CodigoProfesion INT IDENTITY(1,1),
    NombreProfesion VARCHAR(85) NOT NULL,
    EstadoProfesion BIT NOT NULL DEFAULT 1,

    CONSTRAINT PK_Profesion PRIMARY KEY (CodigoProfesion),
    CONSTRAINT UQ_Profesion_Nombre UNIQUE (NombreProfesion)
);
GO

-- =========================
-- TABLA: Docente
-- =========================
CREATE TABLE Docente (
    CodigoDocente INT IDENTITY(1,1),
    Dni CHAR(8) NOT NULL,
    Apellidos VARCHAR(80) NOT NULL,
    Nombres VARCHAR(80) NOT NULL,
    FechaNacimiento DATE NOT NULL,
    LugarProcedencia VARCHAR(80) NOT NULL,
    Telefono1 VARCHAR(15) NOT NULL,
    Telefono2 VARCHAR(15) NULL,
    Correo VARCHAR(80) NOT NULL,
    EstadoDocente BIT NOT NULL DEFAULT 1,
    CodigoProfesion INT NOT NULL,

    CONSTRAINT PK_Docente PRIMARY KEY (CodigoDocente),
    CONSTRAINT UQ_Docente_Dni UNIQUE (Dni),
    CONSTRAINT UQ_Docente_Correo UNIQUE (Correo),
    CONSTRAINT UQ_Docente_Telefono UNIQUE (Telefono1),

    CONSTRAINT CK_Docente_Dni CHECK (LEN(Dni) = 8),
    CONSTRAINT CK_Docente_Correo CHECK (Correo LIKE '%@%.%'),

    CONSTRAINT FK_Docente_Profesion 
        FOREIGN KEY (CodigoProfesion) REFERENCES Profesion(CodigoProfesion)
);
GO

CREATE INDEX IX_Docente_Profesion ON Docente(CodigoProfesion);
GO

-- =========================
-- TABLA: Ciclo
-- =========================
CREATE TABLE Ciclo (
    CodigoCiclo INT IDENTITY(1,1),
    NombreCiclo VARCHAR(20) NOT NULL,

    CONSTRAINT PK_Ciclo PRIMARY KEY (CodigoCiclo)
);
GO

-- =========================
-- TABLA: Facultad
-- =========================
CREATE TABLE Facultad (
    CodigoFacultad INT IDENTITY(1,1),
    NombreFacultad VARCHAR(85) NOT NULL,
    EstadoFacultad BIT NOT NULL DEFAULT 1,

    CONSTRAINT PK_Facultad PRIMARY KEY (CodigoFacultad)
);
GO

-- =========================
-- TABLA: EscuelaProfesional
-- =========================
CREATE TABLE EscuelaProfesional (
    CodigoEscuela INT IDENTITY(1,1),
    NombreEscuela VARCHAR(85) NOT NULL,
    CodigoFacultad INT NOT NULL,
    EstadoEscuelaProfesional BIT NOT NULL DEFAULT 1,

    CONSTRAINT PK_Escuela PRIMARY KEY (CodigoEscuela),

    CONSTRAINT FK_Escuela_Facultad 
        FOREIGN KEY (CodigoFacultad) REFERENCES Facultad(CodigoFacultad)
);
GO

CREATE INDEX IX_Escuela_Facultad ON EscuelaProfesional(CodigoFacultad);
GO

-- =========================
-- TABLA: Curso
-- =========================
CREATE TABLE Curso (
    CodigoCurso INT IDENTITY(1,1),
    NombreCurso VARCHAR(85) NOT NULL,
    CodigoEscuela INT NOT NULL,

    CONSTRAINT PK_Curso PRIMARY KEY (CodigoCurso),

    CONSTRAINT FK_Curso_Escuela 
        FOREIGN KEY (CodigoEscuela) REFERENCES EscuelaProfesional(CodigoEscuela)
);
GO

CREATE INDEX IX_Curso_Escuela ON Curso(CodigoEscuela);
GO

-- =========================
-- TABLA: Semestre
-- =========================
CREATE TABLE Semestre (
    CodigoSemestre INT IDENTITY(1,1),
    NombreSemestre VARCHAR(30) NOT NULL,

    CONSTRAINT PK_Semestre PRIMARY KEY (CodigoSemestre)
);
GO

-- =========================
-- TABLA: PlanEstudios
-- =========================
CREATE TABLE PlanEstudios (
    CodigoPlanEstudios INT IDENTITY(1,1),
    CodigoEscuela INT NOT NULL,
    CodigoCurso INT NOT NULL,
    CodigoCiclo INT NOT NULL,
    CodigoSemestre INT NOT NULL,

    HorasTeoricas DECIMAL(5,2) NOT NULL,
    HorasPracticas DECIMAL(5,2) NOT NULL,
    HorasLaboratorio DECIMAL(5,2) NOT NULL,
    Creditos DECIMAL(5,2) NOT NULL,
    HorasSemanal DECIMAL(5,2) NOT NULL,
    TotalHoras DECIMAL(5,2) NOT NULL,

    Anotaciones VARCHAR(150) NULL,
    EstadoPlanEstudios BIT NOT NULL DEFAULT 1,

    CONSTRAINT PK_Plan PRIMARY KEY (CodigoPlanEstudios),

    CONSTRAINT CK_Horas CHECK (
        HorasTeoricas >= 0 AND
        HorasPracticas >= 0 AND
        HorasLaboratorio >= 0 AND
        Creditos >= 0
    ),

    CONSTRAINT FK_Plan_Curso FOREIGN KEY (CodigoCurso) REFERENCES Curso(CodigoCurso),
    CONSTRAINT FK_Plan_Ciclo FOREIGN KEY (CodigoCiclo) REFERENCES Ciclo(CodigoCiclo),
    CONSTRAINT FK_Plan_Escuela FOREIGN KEY (CodigoEscuela) REFERENCES EscuelaProfesional(CodigoEscuela),
    CONSTRAINT FK_Plan_Semestre FOREIGN KEY (CodigoSemestre) REFERENCES Semestre(CodigoSemestre)
);
GO

-- =========================
-- TABLA: Sede
-- =========================
CREATE TABLE Sede (
    CodigoSede INT IDENTITY(1,1),
    NombreSede VARCHAR(80) NOT NULL,
    EstadoSede BIT NOT NULL DEFAULT 1,

    CONSTRAINT PK_Sede PRIMARY KEY (CodigoSede)
);
GO

-- =========================
-- TABLA: CargaAcademica
-- =========================
CREATE TABLE CargaAcademica (
    IdCarga INT IDENTITY(1,1),
    CodigoDocente INT NOT NULL,
    CodigoPlanEstudios INT NOT NULL,
    CodigoSede INT NOT NULL,

    HTeoricas DECIMAL(5,2) NOT NULL,
    HPracticas DECIMAL(5,2) NOT NULL,
    HLaboratorio DECIMAL(5,2) NOT NULL,
    CantidadCreditos DECIMAL(5,2) NOT NULL,
    HSemanal DECIMAL(5,2) NOT NULL,
    THoras DECIMAL(5,2) NOT NULL,

    Observaciones VARCHAR(150) NULL,
    EstadoCargaAcademica BIT NOT NULL DEFAULT 1,

    CONSTRAINT PK_Carga PRIMARY KEY (IdCarga),

    CONSTRAINT FK_Carga_Docente FOREIGN KEY (CodigoDocente) REFERENCES Docente(CodigoDocente),
    CONSTRAINT FK_Carga_Plan FOREIGN KEY (CodigoPlanEstudios) REFERENCES PlanEstudios(CodigoPlanEstudios),
    CONSTRAINT FK_Carga_Sede FOREIGN KEY (CodigoSede) REFERENCES Sede(CodigoSede)
);
GO

-- =========================
-- TABLA: Cargo
-- =========================
CREATE TABLE Cargo (
    CodigoCargo INT IDENTITY(1,1),
    NombreCargo VARCHAR(85) NOT NULL,
    EstadoCargo BIT NOT NULL DEFAULT 1,

    CONSTRAINT PK_Cargo PRIMARY KEY (CodigoCargo),
    CONSTRAINT UQ_Cargo_Nombre UNIQUE (NombreCargo)
);
GO

-- =========================
-- TABLA: Usuario
-- =========================
CREATE TABLE Usuario (
    IdUsuario INT IDENTITY(1,1),
    Codigo VARCHAR(15) NOT NULL,
    [Password] VARCHAR(255) NOT NULL,
    CodigoCargo INT NOT NULL,
    EstadoUsuario BIT NOT NULL DEFAULT 1,

    CONSTRAINT PK_Usuario PRIMARY KEY (IdUsuario),
    CONSTRAINT UQ_Usuario_Codigo UNIQUE (Codigo),

    CONSTRAINT FK_Usuario_Cargo 
        FOREIGN KEY (CodigoCargo) REFERENCES Cargo(CodigoCargo)
);
GO