using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using System.Data;
using System.Data.SqlClient;
using Universidad202610.Entidades;

namespace Universidad202610.Datos
{
    public class DocenteDAL
    {
        Conexion cn = new Conexion();
        public DataTable ListarProfesiones()
        {
            using (SqlConnection con = cn.GetConexion())
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT CodigoProfesion," +
                    " NombreProfesion FROM Profesion", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        public DataTable ListarDocentes()
        {
            using (SqlConnection con = cn.GetConexion())
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM vw_Docentes", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        public DataTable BuscarDocente(string texto)
        {
            using (SqlConnection con = cn.GetConexion())
            {
                SqlCommand cmd = new SqlCommand("sp_BuscarDocente", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@TextoBusqueda", texto);
                
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        public string InsertarDocente(Docente d)
        {
            using (SqlConnection con = cn.GetConexion())
            {
                SqlCommand cmd = new SqlCommand("sp_InsertarDocente", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@Dni", d.Dni);
                cmd.Parameters.AddWithValue("@Apellidos", d.Apellidos);
                cmd.Parameters.AddWithValue("@Nombres", d.Nombres);
                cmd.Parameters.AddWithValue("@FechaNacimiento", d.FechaNacimiento);
                cmd.Parameters.AddWithValue("@LugarProcedencia", d.LugarProcedencia);
                cmd.Parameters.AddWithValue("@Telefono1", d.Telefono1);
                cmd.Parameters.AddWithValue("@Telefono2", (object)d.Telefono2 ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Correo", d.Correo);
                cmd.Parameters.AddWithValue("@CodigoProfesion", d.CodigoProfesion);

                con.Open();
                object result = cmd.ExecuteScalar();
                return result != null ? result.ToString() : "No se recibió respuesta del servidor.";
            }
        }

        public string ActualizarDocente(Docente d)
        {
            using (SqlConnection con = cn.GetConexion())
            {
                SqlCommand cmd = new SqlCommand("sp_ModificarDocente", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@CodigoDocente", d.CodigoDocente);
                cmd.Parameters.AddWithValue("@Dni", d.Dni);
                cmd.Parameters.AddWithValue("@Apellidos", d.Apellidos);
                cmd.Parameters.AddWithValue("@Nombres", d.Nombres);
                cmd.Parameters.AddWithValue("@FechaNacimiento", d.FechaNacimiento);
                cmd.Parameters.AddWithValue("@LugarProcedencia", d.LugarProcedencia);
                cmd.Parameters.AddWithValue("@Telefono1", d.Telefono1);
                cmd.Parameters.AddWithValue("@Telefono2", (object)d.Telefono2 ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Correo", d.Correo);
                cmd.Parameters.AddWithValue("@CodigoProfesion", d.CodigoProfesion);

                con.Open();
                object result = cmd.ExecuteScalar();
                return result != null ? result.ToString() : "No se recibió respuesta del servidor.";
            }
        }

        public string EliminarDocente(int id)
        {
            using (SqlConnection con = cn.GetConexion())
            {
                SqlCommand cmd = new SqlCommand("sp_EliminarDocente", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@CodigoDocente", id);

                con.Open();
                return cmd.ExecuteScalar().ToString();
                // return result != null ? result.ToString() : "No se recibió respuesta del servidor.";
            }
        }

    }
}
