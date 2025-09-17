Form1Designer.cs

namespace SqlConnectionApp
{
    partial class Form1
    {
        private System.ComponentModel.IContainer components = null;
        private Button button1;
        private DataGridView dataGridView1;

        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        private void InitializeComponent()
        {
            button1 = new Button();
            dataGridView1 = new DataGridView();
            ((System.ComponentModel.ISupportInitialize)dataGridView1).BeginInit();
            SuspendLayout();
            // 
            // button1
            // 
            button1.Location = new Point(106, 99);
            button1.Name = "button1";
            button1.Size = new Size(172, 37);
            button1.TabIndex = 0;
            button1.Text = "Verileri Göster";
            button1.UseVisualStyleBackColor = true;
            button1.Click += button1_Click;  // Burada tıklama olayını bağladık
            // 
            // dataGridView1
            // 
            dataGridView1.ColumnHeadersHeightSizeMode = DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            dataGridView1.Location = new Point(12, 160);
            dataGridView1.Name = "dataGridView1";
            dataGridView1.Size = new Size(760, 250);
            dataGridView1.TabIndex = 1;
            // 
            // Form1
            // 
            AutoScaleDimensions = new SizeF(7F, 15F);
            AutoScaleMode = AutoScaleMode.Font;
            ClientSize = new Size(784, 450);
            Controls.Add(dataGridView1);
            Controls.Add(button1);
            Name = "Form1";
            Text = "SQL Verileri";
            ((System.ComponentModel.ISupportInitialize)dataGridView1).EndInit();
            ResumeLayout(false);
        }
    }
}






Form1.cs


using System;
using Microsoft.Data.SqlClient;  // Microsoft.Data.SqlClient kullanıyoruz
using System.Data;
using System.Windows.Forms;

namespace SqlConnectionApp
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        // Button click event
        private void button1_Click(object sender, EventArgs e)
        {
            // Bağlantı dizesi
            string connectionString = @"Server=localhost\SQLEXPRESS; Database=bilal; Integrated Security=True;";

            // SQL komutunun sorgusunu oluşturuyoruz
            string query = "SELECT * FROM adresler";  // Burada tablonuzun ismini yazın

            // SqlConnection nesnesi oluşturuluyor
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                try
                {
                    // Bağlantıyı açıyoruz
                    connection.Open();
                    MessageBox.Show("Bağlantı başarılı!");

                    // SQL komutu
                    SqlCommand command = new SqlCommand(query, connection);

                    // SQL sorgusunun sonucu DataTable'a aktarılıyor
                    SqlDataAdapter dataAdapter = new SqlDataAdapter(command);
                    DataTable dataTable = new DataTable();
                    dataAdapter.Fill(dataTable);

                    // DataGridView'da veriyi gösteriyoruz
                    dataGridView1.DataSource = dataTable;
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Hata: " + ex.Message);
                }
            }
        }
    }
}
