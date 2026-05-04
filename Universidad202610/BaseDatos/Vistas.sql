CREATE OR ALTER VIEW vw_Docentes
AS
SELECT
	D.CodigoDocente,
	D.Dni,
	D.Apellidos,
	D.Nombres,
	D.FechaNacimiento,
	D.LugarProcedencia,
	D.Telefono1,
	D.Telefono2,
	D.Correo,
	P.NombreProfesion,
	D.EstadoDocente
FROM Docente D
INNER JOIN Profesion P 
	ON D.CodigoProfesion = P.CodigoProfesion
WHERE D.EstadoDocente = 1;
GO

/*Llamar a la vista*/
select * from vw_Docentes;