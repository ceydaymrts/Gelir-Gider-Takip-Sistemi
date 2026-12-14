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
    public partial class GiderListesi : System.Web.UI.Page
    {
        string baglanti = @"Data Source=.\SQLEXPRESS;Initial Catalog=GelirGiderTakipDB;Integrated Security=True";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                using (SqlConnection con = new SqlConnection(baglanti))
                {
                    string sorgu = "SELECT GiderID, GiderAdi, Tutar, CONVERT(varchar(10), Tarih, 104) AS Tarih, Aciklama FROM giderler";

                    SqlDataAdapter da = new SqlDataAdapter(sorgu, con);

                    DataTable dt = new DataTable();

                    da.Fill(dt);

                    gvGiderler.DataSource = dt;
                    gvGiderler.DataBind();
                }
            }
        }
        protected void gvGiderler_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int giderID = Convert.ToInt32(gvGiderler.DataKeys[e.RowIndex].Value);

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = "DELETE FROM giderler WHERE GiderID=@GiderID";

                SqlCommand cmd = new SqlCommand(sorgu, con);
                cmd.Parameters.Add("@GiderID", SqlDbType.Int).Value = giderID;

                con.Open();
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("GiderListesi.aspx");
        }
    }
}