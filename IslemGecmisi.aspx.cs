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
    public partial class IslemGecmisi : System.Web.UI.Page
    {
        string baglanti = @"Data Source=.\SQLEXPRESS;Initial Catalog=GelirGiderTakipDB;Integrated Security=True";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                using (SqlConnection con = new SqlConnection(baglanti))
                {
                    string sorgu = @"
                SELECT 
                    GelirID AS IslemID,
                    'Gelir' AS IslemTuru,
                    GelirAdi AS IslemAdi,
                    Tutar,
                    CONVERT(varchar(10), Tarih, 104) AS Tarih,
                    Aciklama
                FROM gelirler

                UNION ALL

                SELECT
                    GiderID AS IslemID,
                    'Gider' AS IslemTuru,
                    GiderAdi AS IslemAdi,
                    -Tutar AS Tutar,
                    CONVERT(varchar(10), Tarih, 104) AS Tarih,
                    Aciklama
                FROM giderler

                ORDER BY Tarih DESC";

                    SqlDataAdapter da = new SqlDataAdapter(sorgu, con);

                    DataTable dt = new DataTable();

                    da.Fill(dt);

                    gvIslemler.DataSource = dt;
                    gvIslemler.DataBind();
                }
            }
        }
    }
}
   