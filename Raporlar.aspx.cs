using System;
using System.Data;
using System.Data.SqlClient;
using Microsoft.Reporting.WebForms;

namespace GelirGiderTakipSstemii
{
    public partial class Raporlar : System.Web.UI.Page
    {
        string baglanti = @"Data Source=.\SQLEXPRESS;Initial Catalog=GelirGiderTakipDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GelirRaporunuGetir();
                GiderRaporunuGetir();
            }
        }

        private void GelirRaporunuGetir()
        {
            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = "SELECT GelirID, GelirAdi, Tutar, Tarih, Aciklama FROM gelirler";

                SqlDataAdapter da = new SqlDataAdapter(sorgu, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ReportViewer1.ProcessingMode = ProcessingMode.Local;
                ReportViewer1.LocalReport.ReportPath = Server.MapPath("~/GelirGiderRaporu.rdlc");
                ReportViewer1.LocalReport.DataSources.Clear();

                ReportDataSource kaynak = new ReportDataSource("DataSet1", dt);
                ReportViewer1.LocalReport.DataSources.Add(kaynak);
                ReportViewer1.LocalReport.Refresh();
            }
        }

        private void GiderRaporunuGetir()
        {
            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = "SELECT GiderID, GiderAdi, Tutar, Tarih, Aciklama FROM giderler";

                SqlDataAdapter da = new SqlDataAdapter(sorgu, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ReportViewer2.ProcessingMode = ProcessingMode.Local;
                ReportViewer2.LocalReport.ReportPath = Server.MapPath("~/GiderRaporu.rdlc");
                ReportViewer2.LocalReport.DataSources.Clear();

                ReportDataSource kaynak = new ReportDataSource("DataSet1", dt);
                ReportViewer2.LocalReport.DataSources.Add(kaynak);
                ReportViewer2.LocalReport.Refresh();
            }
        }
    }
}