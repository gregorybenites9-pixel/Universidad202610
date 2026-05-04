using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using Universidad202610.Datos;
using Universidad202610.Entidades;

namespace Universidad202610.Formularios
{
    public partial class FrmDocente : Form
    {
        DocenteDAL dal = new DocenteDAL();
        int idDocente;

        public FrmDocente()
        {
            InitializeComponent();
        }

        private void FrmDocente_Load(object sender, EventArgs e)
        {
            cboProfesion.SelectedIndex = -1;
            cboProfesion.DataSource = dal.ListarProfesiones();
            cboProfesion.DisplayMember = "NombreProfesion";
            cboProfesion.ValueMember = "CodigoProfesion";

            // dgvDocentes.DataSource = dal.ListarDocentes();
        }

        private void BTNMOSTRAR_Click(object sender, EventArgs e)
        {
            dgvDocentes.DataSource = dal.ListarDocentes();
        }

        private void dgvDocentes_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {
            idDocente = Convert.ToInt32(dgvDocentes.CurrentRow.Cells["CodigoDocente"].Value);

            txtDni.Text = dgvDocentes.CurrentRow.Cells["Dni"].Value.ToString();
            txtApellidos.Text = dgvDocentes.CurrentRow.Cells["Apellidos"].Value.ToString();
            txtNombres.Text = dgvDocentes.CurrentRow.Cells["Nombres"].Value.ToString();
            txtCorreo.Text = dgvDocentes.CurrentRow.Cells["Correo"].Value.ToString();
        }

        //metodo para validar
        private bool Validar()
        {
            if (txtDni.Text.Length != 8) return false;
            if (txtApellidos.Text == "" || txtNombres.Text == "") return false;
            if (!txtCorreo.Text.Contains("@")) return false;
            return true;
        }

        private void BTNGUARDAR_Click(object sender, EventArgs e)
        {
            if (!Validar()) return;

            Docente d = new Docente()
            {
                Dni = txtDni.Text,
                Apellidos = txtApellidos.Text,
                Nombres = txtNombres.Text,
                FechaNacimiento = dtpFecha.Value,
                LugarProcedencia = txtLugar.Text,
                Telefono1 = txtTel1.Text,
                Telefono2 = txtTel2.Text,
                Correo = txtCorreo.Text,
                CodigoProfesion = Convert.ToInt32(cboProfesion.SelectedValue)
            };

            MessageBox.Show(dal.InsertarDocente(d));
            dgvDocentes.DataSource = dal.ListarDocentes();
            LimpiarFormulario();
        }

        private void BTNMODIFICAR_Click(object sender, EventArgs e)
        {
            if (!Validar()) return;

            Docente d = new Docente()
            {
                CodigoDocente = idDocente,
                Dni = txtDni.Text,
                Apellidos = txtApellidos.Text,
                Nombres = txtNombres.Text,
                FechaNacimiento = dtpFecha.Value,
                LugarProcedencia = txtLugar.Text,
                Telefono1 = txtTel1.Text,
                Telefono2 = txtTel2.Text,
                Correo = txtCorreo.Text,
                CodigoProfesion = Convert.ToInt32(cboProfesion.SelectedValue)
            };

            MessageBox.Show(dal.ActualizarDocente(d));
            dgvDocentes.DataSource = dal.ListarDocentes();
            LimpiarFormulario();
        }

        private void BTNELIMINAR_Click(object sender, EventArgs e)
        {
            MessageBox.Show(dal.EliminarDocente(idDocente));
            dgvDocentes.DataSource = dal.ListarDocentes();
        }

        private void txtBuscar_TextChanged(object sender, EventArgs e)
        {
            dgvDocentes.DataSource = dal.BuscarDocente(txtBuscar.Text);
        }

        private void BTNSALIR_Click(object sender, EventArgs e)
        {
            Close();
        }

        private void LimpiarFormulario()
        {
            txtDni.Clear();
            txtApellidos.Clear();
            txtNombres.Clear();
            txtLugar.Clear();
            txtTel1.Clear();
            txtTel2.Clear();
            txtCorreo.Clear();
            // Reset ComboBox
            cboProfesion.SelectedIndex = -1;
            // Reset Fecha
            dtpFecha.Value = DateTime.Now;
            // Reset ID (importante)
            idDocente = 0;
            // Quitar selección del DataGridView
            dgvDocentes.ClearSelection();
            // Opcional: enfocar primer campo
            txtDni.Focus();
        }

        private void BTNNUEVO_Click(object sender, EventArgs e)
        {
            LimpiarFormulario();
        }
    }
}
