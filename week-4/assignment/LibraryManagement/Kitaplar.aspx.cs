using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace LibraryManagement
{
    public partial class Kitaplar : Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["LibraryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                KitaplariYukle();
            }
        }

        private void KitaplariYukle()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT KitapID, KitapAdi, Yazar, ISBN, YayinYili, Kategori, CASE WHEN Musait = 1 THEN 'Müsait' ELSE 'Ödünç Verildi' END as Musait FROM Kitaplar ORDER BY KitapAdi";
                    SqlDataAdapter da = new SqlDataAdapter(query, con);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvKitaplar.DataSource = dt;
                    gvKitaplar.DataBind();
                }
            }
            catch (Exception ex)
            {
                MesajGoster("Hata: " + ex.Message, "alert-danger");
            }
        }

        protected void btnKaydet_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();
                    string query = "";
                    
                    if (string.IsNullOrEmpty(hfKitapID.Value))
                    {
                        // Yeni kitap ekleme
                        query = @"INSERT INTO Kitaplar (KitapAdi, Yazar, ISBN, YayinYili, Kategori, Musait, EklemeTarihi) 
                                 VALUES (@KitapAdi, @Yazar, @ISBN, @YayinYili, @Kategori, @Musait, @EklemeTarihi)";
                    }
                    else
                    {
                        // Kitap güncelleme
                        query = @"UPDATE Kitaplar SET KitapAdi = @KitapAdi, Yazar = @Yazar, ISBN = @ISBN, 
                                 YayinYili = @YayinYili, Kategori = @Kategori, Musait = @Musait 
                                 WHERE KitapID = @KitapID";
                    }

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@KitapAdi", txtKitapAdi.Text.Trim());
                        cmd.Parameters.AddWithValue("@Yazar", txtYazar.Text.Trim());
                        cmd.Parameters.AddWithValue("@ISBN", string.IsNullOrEmpty(txtISBN.Text) ? (object)DBNull.Value : txtISBN.Text.Trim());
                        cmd.Parameters.AddWithValue("@YayinYili", string.IsNullOrEmpty(txtYayinYili.Text) ? (object)DBNull.Value : Convert.ToInt32(txtYayinYili.Text));
                        cmd.Parameters.AddWithValue("@Kategori", ddlKategori.SelectedValue);
                        cmd.Parameters.AddWithValue("@Musait", chkMusait.Checked);
                        
                        if (string.IsNullOrEmpty(hfKitapID.Value))
                        {
                            cmd.Parameters.AddWithValue("@EklemeTarihi", DateTime.Now);
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@KitapID", Convert.ToInt32(hfKitapID.Value));
                        }

                        cmd.ExecuteNonQuery();
                        
                        string mesaj = string.IsNullOrEmpty(hfKitapID.Value) ? "Kitap başarıyla eklendi!" : "Kitap başarıyla güncellendi!";
                        MesajGoster(mesaj, "alert-success");
                        
                        FormuTemizle();
                        KitaplariYukle();
                    }
                }
            }
            catch (Exception ex)
            {
                MesajGoster("Hata: " + ex.Message, "alert-danger");
            }
        }

        protected void btnTemizle_Click(object sender, EventArgs e)
        {
            FormuTemizle();
        }

        private void FormuTemizle()
        {
            hfKitapID.Value = "";
            txtKitapAdi.Text = "";
            txtYazar.Text = "";
            txtISBN.Text = "";
            txtYayinYili.Text = "";
            ddlKategori.SelectedIndex = 0;
            chkMusait.Checked = true;
            btnKaydet.Text = "Kaydet";
        }

        protected void gvKitaplar_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int kitapID = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "Duzenle")
            {
                KitapBilgileriniYukle(kitapID);
            }
            else if (e.CommandName == "Sil")
            {
                KitapSil(kitapID);
            }
        }

        private void KitapBilgileriniYukle(int kitapID)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Kitaplar WHERE KitapID = @KitapID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@KitapID", kitapID);
                        con.Open();
                        
                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            if (dr.Read())
                            {
                                hfKitapID.Value = dr["KitapID"].ToString();
                                txtKitapAdi.Text = dr["KitapAdi"].ToString();
                                txtYazar.Text = dr["Yazar"].ToString();
                                txtISBN.Text = dr["ISBN"].ToString();
                                txtYayinYili.Text = dr["YayinYili"].ToString();
                                ddlKategori.SelectedValue = dr["Kategori"].ToString();
                                chkMusait.Checked = Convert.ToBoolean(dr["Musait"]);
                                btnKaydet.Text = "Güncelle";
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                MesajGoster("Hata: " + ex.Message, "alert-danger");
            }
        }

        private void KitapSil(int kitapID)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "DELETE FROM Kitaplar WHERE KitapID = @KitapID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@KitapID", kitapID);
                        con.Open();
                        cmd.ExecuteNonQuery();
                        
                        MesajGoster("Kitap başarıyla silindi!", "alert-success");
                        KitaplariYukle();
                    }
                }
            }
            catch (Exception ex)
            {
                MesajGoster("Hata: " + ex.Message, "alert-danger");
            }
        }

        protected void gvKitaplar_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            // GridView stil ayarları için kullanılabilir
        }

        private void MesajGoster(string mesaj, string cssClass)
        {
            lblMesaj.Text = mesaj;
            lblMesaj.CssClass = "alert " + cssClass + " mt-3";
            lblMesaj.Visible = true;
        }
    }
}