using System;
using System.Web.UI;

namespace LibraryManagement
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void btnKitaplar_Click(object sender, EventArgs e)
        {
            Response.Redirect("Kitaplar.aspx");
        }

        protected void btnUyeler_Click(object sender, EventArgs e)
        {
            Response.Redirect("Uyeler.aspx");
        }
    }
}