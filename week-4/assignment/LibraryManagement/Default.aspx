<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="LibraryManagement.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Kütüphane Yönetim Sistemi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            <h1 class="text-center mb-4">Kütüphane Yönetim Sistemi</h1>
            
            <div class="row">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h3>Kitap İşlemleri</h3>
                        </div>
                        <div class="card-body">
                            <asp:Button ID="btnKitaplar" runat="server" Text="Kitapları Yönet" 
                                CssClass="btn btn-primary w-100 mb-2" OnClick="btnKitaplar_Click" />
                        </div>
                    </div>
                </div>
                
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h3>Üye İşlemleri</h3>
                        </div>
                        <div class="card-body">
                            <asp:Button ID="btnUyeler" runat="server" Text="Üyeleri Yönet" 
                                CssClass="btn btn-success w-100 mb-2" OnClick="btnUyeler_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>