CREATE OR ALTER PROCEDURE sp_BuscarDocente
(
	@TextoBusqueda VARCHAR(100) = NULL
)
AS
BEGIN
	SELECT *
	FROM vw_Docentes
	WHERE 
		(@TextoBusqueda IS NULL OR @TextoBusqueda = '')
		OR (Apellidos + ' ' + Nombres) LIKE '%' + @TextoBusqueda + '%'
		OR Nombres LIKE '%' + @TextoBusqueda + '%'
		OR Apellidos LIKE '%' + @TextoBusqueda + '%';
END
GO

/*Buscar*/
EXEC sp_BuscarDocente 'Diego';


CREATE OR ALTER PROCEDURE sp_InsertarDocente
(
    @Dni CHAR(8),
    @Apellidos VARCHAR(80),
    @Nombres VARCHAR(80),
    @FechaNacimiento DATE,
    @LugarProcedencia VARCHAR(80),
    @Telefono1 VARCHAR(15),
    @Telefono2 VARCHAR(15) = NULL,
    @Correo VARCHAR(80),
    @CodigoProfesion INT
)
AS
BEGIN
  BEGIN TRY

    IF LEN(@Dni) <> 8
    BEGIN
      SELECT 'DNI inválido';
      RETURN;
    END

    IF EXISTS (SELECT 1 FROM Docente WHERE Dni = @Dni)
    BEGIN
      SELECT 'DNI ya registrado';
      RETURN;
    END

    IF EXISTS (SELECT 1 FROM Docente WHERE Correo = @Correo)
    BEGIN
      SELECT 'Correo ya registrado';
      RETURN;
    END

    IF EXISTS (SELECT 1 FROM Docente WHERE Telefono1 = @Telefono1)
    BEGIN
      SELECT 'Teléfono ya registrado';
      RETURN;
    END

    INSERT INTO Docente
    (
      Dni, Apellidos, Nombres, FechaNacimiento,
      LugarProcedencia, Telefono1, Telefono2,
      Correo, EstadoDocente, CodigoProfesion
    )
    VALUES
    (
      @Dni, @Apellidos, @Nombres, @FechaNacimiento,
      @LugarProcedencia, @Telefono1, @Telefono2,
      @Correo, 1, @CodigoProfesion
    );

    SELECT 'Docente registrado correctamente';

  END TRY
  BEGIN CATCH
    SELECT ERROR_MESSAGE();
  END CATCH
END
GO

/*Insertar*/
EXEC sp_InsertarDocente
    @Dni = '75648321',
    @Apellidos = 'Navarro Castillo',
    @Nombres = 'Diego Andrés',
    @FechaNacimiento = '1988-10-15',
    @LugarProcedencia = 'Lima',
    @Telefono1 = '955667788',
    @Telefono2 = NULL,
    @Correo = 'dnavarro@universidad.edu.pe',
    @CodigoProfesion = 1;


CREATE OR ALTER PROCEDURE sp_ModificarDocente
(
  @CodigoDocente INT,
  @Dni CHAR(8),
  @Apellidos VARCHAR(80),
  @Nombres VARCHAR(80),
  @FechaNacimiento DATE,
  @LugarProcedencia VARCHAR(80),
  @Telefono1 VARCHAR(15),
  @Telefono2 VARCHAR(15),
  @Correo VARCHAR(80),
  @CodigoProfesion INT
)
AS
BEGIN
  BEGIN TRY

    IF NOT EXISTS (SELECT 1 FROM Docente WHERE CodigoDocente = @CodigoDocente)
    BEGIN
      SELECT 'No existe el docente';
      RETURN;
    END

    IF EXISTS (SELECT 1 FROM Docente WHERE Dni = @Dni AND CodigoDocente <> @CodigoDocente)
    BEGIN
      SELECT 'DNI ya registrado en otro docente';
      RETURN;
    END

    IF EXISTS (SELECT 1 FROM Docente WHERE Correo = @Correo AND CodigoDocente <> @CodigoDocente)
    BEGIN
      SELECT 'Correo ya registrado en otro docente';
      RETURN;
    END

    IF EXISTS (SELECT 1 FROM Docente WHERE Telefono1 = @Telefono1 AND CodigoDocente <> @CodigoDocente)
    BEGIN
      SELECT 'Teléfono ya registrado en otro docente';
      RETURN;
    END

    UPDATE Docente SET
      Dni = @Dni,
      Apellidos = @Apellidos,
      Nombres = @Nombres,
      FechaNacimiento = @FechaNacimiento,
      LugarProcedencia = @LugarProcedencia,
      Telefono1 = @Telefono1,
      Telefono2 = @Telefono2,
      Correo = @Correo,
      CodigoProfesion = @CodigoProfesion
    WHERE CodigoDocente = @CodigoDocente;

    SELECT 'Docente actualizado correctamente';

  END TRY
  BEGIN CATCH
    SELECT ERROR_MESSAGE();
  END CATCH
END
GO

/*Modificar*/
EXEC sp_ModificarDocente
    @CodigoDocente = 1,
    @Dni = '74839215', -- mismo DNI (válido)
    @Apellidos = 'García Mendoza', -- cambio de apellido
    @Nombres = 'Carlos Andrés', -- cambio de nombre
    @FechaNacimiento = '1980-05-14',
    @LugarProcedencia = 'Arequipa', -- cambio
    @Telefono1 = '987654321', -- mismo (para no duplicar)
    @Telefono2 = '944556677', -- nuevo teléfono secundario
    @Correo = 'cgarcia2@universidad.edu.pe', -- nuevo correo
    @CodigoProfesion = 1;


CREATE OR ALTER PROCEDURE sp_EliminarDocente
(
  @CodigoDocente INT
)
AS
BEGIN
  BEGIN TRY

    -- Validar existencia
    IF NOT EXISTS (SELECT 1 FROM Docente WHERE CodigoDocente = @CodigoDocente)
    BEGIN
      SELECT 'El docente no existe';
      RETURN;
    END

    -- Eliminación lógica
    UPDATE Docente
    SET EstadoDocente = 0
    WHERE CodigoDocente = @CodigoDocente;

    SELECT 'Docente desactivado correctamente';

  END TRY
  BEGIN CATCH
    SELECT ERROR_MESSAGE();
  END CATCH
END
GO

/*Eliminar*/
EXEC sp_EliminarDocente
    @CodigoDocente = 11;