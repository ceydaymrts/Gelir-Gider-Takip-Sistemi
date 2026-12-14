using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace GelirGiderTakipSstemii
{
    public partial class GelirEkle : System.Web.UI.Page
    {
        string baglanti = @"Data Source=.\SQLEXPRESS;Initial Catalog=GelirGiderTakipDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }

        protected void btnGelirKaydet_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(baglanti))
            {
                con.Open();

                string sorgu = "INSERT INTO gelirler (GelirAdi, Tutar, Tarih, Aciklama) VALUES (@GelirAdi, @Tutar, @Tarih, @Aciklama)";

                SqlCommand cmd = new SqlCommand(sorgu, con);

                cmd.Parameters.AddWithValue("@GelirAdi", txtGelirAdi.Text);
                cmd.Parameters.AddWithValue("@Tutar", decimal.Parse(txtGelirTutari.Text));
                cmd.Parameters.AddWithValue("@Tarih", DateTime.Parse(txtGelirTarihi.Text));
                cmd.Parameters.AddWithValue("@Aciklama", txtAciklama.Text);

                cmd.ExecuteNonQuery();
            }

            Response.Write("<script>alert('Gelir başarıyla kaydedildi!');</script>");
        }
        protected void btnGelirleriListele_Click(object sender, EventArgs e)
        {
            Response.Redirect("GelirListesi.aspx");
        }
    }
}