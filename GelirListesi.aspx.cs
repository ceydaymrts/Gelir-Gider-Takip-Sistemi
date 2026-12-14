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
    public partial class GelirListesi : System.Web.UI.Page
    {
        string baglanti = @"Data Source=.\SQLEXPRESS;Initial Catalog=GelirGiderTakipDB;Integrated Security=True";


        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                using (SqlConnection con = new SqlConnection(baglanti))
                {
                    string sorgu = "SELECT GelirID, GelirAdi, Tutar, CONVERT(varchar(10), Tarih, 104) AS Tarih, Aciklama FROM gelirler";

                    SqlDataAdapter da = new SqlDataAdapter(sorgu, con);

                    DataTable dt = new DataTable();

                    da.Fill(dt);
                    dt.Columns["Tarih"].ColumnName = "Tarih";

                    gvGelirler.DataSource = dt;
                    gvGelirler.DataBind();
                }
            }
        }
        protected void gvGelirler_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int gelirID = Convert.ToInt32(gvGelirler.DataKeys[e.RowIndex].Value);

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = "DELETE FROM gelirler WHERE GelirID=@GelirID";

                SqlCommand cmd = new SqlCommand(sorgu, con);

                cmd.Parameters.Add("@GelirID", SqlDbType.Int).Value = gelirID;

                con.Open();
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("GelirListesi.aspx");
        }
    }
}