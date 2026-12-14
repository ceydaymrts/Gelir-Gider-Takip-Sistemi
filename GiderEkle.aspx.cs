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
    public partial class GiderEkle : System.Web.UI.Page
    {
        string baglanti = @"Data Source=.\SQLEXPRESS;Initial Catalog=GelirGiderTakipDB;Integrated Security=True";
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnGiderKaydet_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(baglanti))
            {
                con.Open();

                string sorgu = "INSERT INTO giderler (GiderAdi, Tutar, Tarih, Aciklama) VALUES (@GiderAdi, @Tutar, @Tarih, @Aciklama)";

                SqlCommand cmd = new SqlCommand(sorgu, con);

                cmd.Parameters.AddWithValue("@GiderAdi", txtGiderAdi.Text);
                cmd.Parameters.AddWithValue("@Tutar", decimal.Parse(txtGiderTutari.Text));
                cmd.Parameters.AddWithValue("@Tarih", DateTime.Parse(txtGiderTarihi.Text));
                cmd.Parameters.AddWithValue("@Aciklama", txtGiderAciklama.Text);

                cmd.ExecuteNonQuery();
            }

            Response.Write("<script>alert('Gider başarıyla kaydedildi!');</script>");
        }
        protected void btnGiderleriListele_Click(object sender, EventArgs e)
        {
            Response.Redirect("GiderListesi.aspx");
        }
    }
}