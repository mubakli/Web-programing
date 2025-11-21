using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace LibraryManagement
{
    public partial class Uyeler : Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["LibraryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UyeleriYukle();
            }
        }

        private void UyeleriYukle()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT UyeID, AdSoyad, Email, Telefon, Adres, DogumTarihi, Durum, UyelikTarihi FROM Uyeler ORDER BY AdSoyad";
                    SqlDataAdapter da = new SqlDataAdapter(query, con);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvUyeler.DataSource = dt;
                    gvUyeler.DataBind();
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
                    
                    if (string.IsNullOrEmpty(hfUyeID.Value))
                    {
                        // Yeni üye ekleme
                        query = @"INSERT INTO Uyeler (AdSoyad, Email, Telefon, Adres, DogumTarihi, Durum, UyelikTarihi) 
                                 VALUES (@AdSoyad, @Email, @Telefon, @Adres, @DogumTarihi, @Durum, @UyelikTarihi)";
                    }
                    else
                    {
                        // Üye güncelleme
                        query = @"UPDATE Uyeler SET AdSoyad = @AdSoyad, Email = @Email, Telefon = @Telefon, 
                                 Adres = @Adres, DogumTarihi = @DogumTarihi, Durum = @Durum 
                                 WHERE UyeID = @UyeID";
                    }

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@AdSoyad", txtAdSoyad.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@Telefon", string.IsNullOrEmpty(txtTelefon.Text) ? (object)DBNull.Value : txtTelefon.Text.Trim());
                        cmd.Parameters.AddWithValue("@Adres", string.IsNullOrEmpty(txtAdres.Text) ? (object)DBNull.Value : txtAdres.Text.Trim());
                        cmd.Parameters.AddWithValue("@DogumTarihi", string.IsNullOrEmpty(txtDogumTarihi.Text) ? (object)DBNull.Value : Convert.ToDateTime(txtDogumTarihi.Text));
                        cmd.Parameters.AddWithValue("@Durum", ddlDurum.SelectedValue);
                        
                        if (string.IsNullOrEmpty(hfUyeID.Value))
                        {
                            cmd.Parameters.AddWithValue("@UyelikTarihi", DateTime.Now);
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@UyeID", Convert.ToInt32(hfUyeID.Value));
                        }

                        cmd.ExecuteNonQuery();
                        
                        string mesaj = string.IsNullOrEmpty(hfUyeID.Value) ? "Üye başarıyla eklendi!" : "Üye başarıyla güncellendi!";
                        MesajGoster(mesaj, "alert-success");
                        
                        FormuTemizle();
                        UyeleriYukle();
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
            hfUyeID.Value = "";
            txtAdSoyad.Text = "";
            txtEmail.Text = "";
            txtTelefon.Text = "";
            txtAdres.Text = "";
            txtDogumTarihi.Text = "";
            ddlDurum.SelectedIndex = 0;
            btnKaydet.Text = "Kaydet";
        }

        protected void gvUyeler_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int uyeID = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "Duzenle")
            {
                UyeBilgileriniYukle(uyeID);
            }
            else if (e.CommandName == "Sil")
            {
                UyeSil(uyeID);
            }
        }

        private void UyeBilgileriniYukle(int uyeID)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Uyeler WHERE UyeID = @UyeID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UyeID", uyeID);
                        con.Open();
                        
                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            if (dr.Read())
                            {
                                hfUyeID.Value = dr["UyeID"].ToString();
                                txtAdSoyad.Text = dr["AdSoyad"].ToString();
                                txtEmail.Text = dr["Email"].ToString();
                                txtTelefon.Text = dr["Telefon"].ToString();
                                txtAdres.Text = dr["Adres"].ToString();
                                if (dr["DogumTarihi"] != DBNull.Value)
                                    txtDogumTarihi.Text = Convert.ToDateTime(dr["DogumTarihi"]).ToString("yyyy-MM-dd");
                                ddlDurum.SelectedValue = dr["Durum"].ToString();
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

        private void UyeSil(int uyeID)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "DELETE FROM Uyeler WHERE UyeID = @UyeID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UyeID", uyeID);
                        con.Open();
                        cmd.ExecuteNonQuery();
                        
                        MesajGoster("Üye başarıyla silindi!", "alert-success");
                        UyeleriYukle();
                    }
                }
            }
            catch (Exception ex)
            {
                MesajGoster("Hata: " + ex.Message, "alert-danger");
            }
        }

        protected void ddlDurumDegistir_SelectedIndexChanged(object sender, EventArgs e)
        {
            DropDownList ddl = (DropDownList)sender;
            GridViewRow row = (GridViewRow)ddl.NamingContainer;
            int uyeID = Convert.ToInt32(gvUyeler.DataKeys[row.RowIndex].Value);
            string yeniDurum = ddl.SelectedValue;

            if (!string.IsNullOrEmpty(yeniDurum))
            {
                UyeDurumDegistir(uyeID, yeniDurum);
                ddl.SelectedIndex = 0; // Dropdown'ı sıfırla
            }
        }

        private void UyeDurumDegistir(int uyeID, string yeniDurum)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "UPDATE Uyeler SET Durum = @Durum WHERE UyeID = @UyeID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Durum", yeniDurum);
                        cmd.Parameters.AddWithValue("@UyeID", uyeID);
                        con.Open();
                        cmd.ExecuteNonQuery();
                        
                        MesajGoster($"Üye durumu '{yeniDurum}' olarak güncellendi!", "alert-success");
                        UyeleriYukle();
                    }
                }
            }
            catch (Exception ex)
            {
                MesajGoster("Hata: " + ex.Message, "alert-danger");
            }
        }

        protected void gvUyeler_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Durum dropdown'ını ayarla
                DropDownList ddlDurumDegistir = (DropDownList)e.Row.FindControl("ddlDurumDegistir");
                if (ddlDurumDegistir != null)
                {
                    ddlDurumDegistir.Attributes.Add("data-uyeid", DataBinder.Eval(e.Row.DataItem, "UyeID").ToString());
                }
            }
        }

        protected string GetDurumCssClass(string durum)
        {
            switch (durum)
            {
                case "Aktif":
                    return "badge bg-success";
                case "Pasif":
                    return "badge bg-warning text-dark";
                case "Engelli":
                    return "badge bg-danger";
                default:
                    return "badge bg-secondary";
            }
        }

        private void MesajGoster(string mesaj, string cssClass)
        {
            lblMesaj.Text = mesaj;
            lblMesaj.CssClass = "alert " + cssClass + " mt-3";
            lblMesaj.Visible = true;
        }
    }
}