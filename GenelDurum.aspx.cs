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
    public partial class GenelDurum : System.Web.UI.Page
    {
        string baglanti = @"Data Source=.\SQLEXPRESS;Initial Catalog=GelirGiderTakipDB;Integrated Security=True";
        protected void Page_Load(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(baglanti))
            {
                con.Open();

                SqlCommand gelirCmd = new SqlCommand(
                    "SELECT ISNULL(SUM(Tutar),0) FROM gelirler", con);

                SqlCommand giderCmd = new SqlCommand(
                    "SELECT ISNULL(SUM(Tutar),0) FROM giderler", con);

                decimal toplamGelir = Convert.ToDecimal(gelirCmd.ExecuteScalar());
                decimal toplamGider = Convert.ToDecimal(giderCmd.ExecuteScalar());

                decimal bakiye = toplamGelir - toplamGider;

                gelirTutar.Text = toplamGelir.ToString("N2") + " TL";
                giderTutar.Text = toplamGider.ToString("N2") + " TL";
                bakiyeTutar.Text = bakiye.ToString("N2") + " TL";
            }
        }
    }
}