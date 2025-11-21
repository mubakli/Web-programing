<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Kitaplar.aspx.cs" Inherits="LibraryManagement.Kitaplar" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Kitap Yönetimi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            <div class="row">
                <div class="col-12">
                    <a href="Default.aspx" class="btn btn-secondary mb-3">← Ana Sayfa</a>
                    <h2>Kitap Yönetimi</h2>
                </div>
            </div>

            <!-- Kitap Ekleme/Güncelleme Formu -->
            <div class="row mb-4">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h4>Kitap Ekle/Güncelle</h4>
                        </div>
                        <div class="card-body">
                            <asp:HiddenField ID="hfKitapID" runat="server" />
                            
                            <div class="mb-3">
                                <label class="form-label">Kitap Adı:</label>
                                <asp:TextBox ID="txtKitapAdi" runat="server" CssClass="form-control" />
                                <asp:RequiredFieldValidator ID="rfvKitapAdi" runat="server" 
                                    ControlToValidate="txtKitapAdi" ErrorMessage="Kitap adı zorunludur!" 
                                    CssClass="text-danger" ValidationGroup="KitapGroup" />
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Yazar:</label>
                                <asp:TextBox ID="txtYazar" runat="server" CssClass="form-control" />
                                <asp:RequiredFieldValidator ID="rfvYazar" runat="server" 
                                    ControlToValidate="txtYazar" ErrorMessage="Yazar adı zorunludur!" 
                                    CssClass="text-danger" ValidationGroup="KitapGroup" />
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">ISBN:</label>
                                <asp:TextBox ID="txtISBN" runat="server" CssClass="form-control" />
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Yayın Yılı:</label>
                                <asp:TextBox ID="txtYayinYili" runat="server" CssClass="form-control" TextMode="Number" />
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Kategori:</label>
                                <asp:DropDownList ID="ddlKategori" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="">Seçiniz...</asp:ListItem>
                                    <asp:ListItem Value="Roman">Roman</asp:ListItem>
                                    <asp:ListItem Value="Bilim">Bilim</asp:ListItem>
                                    <asp:ListItem Value="Tarih">Tarih</asp:ListItem>
                                    <asp:ListItem Value="Felsefe">Felsefe</asp:ListItem>
                                    <asp:ListItem Value="Çocuk">Çocuk</asp:ListItem>
                                    <asp:ListItem Value="Diğer">Diğer</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            
                            <div class="mb-3">
                                <asp:CheckBox ID="chkMusait" runat="server" Text="Müsait" Checked="true" />
                            </div>
                            
                            <asp:Button ID="btnKaydet" runat="server" Text="Kaydet" 
                                CssClass="btn btn-primary me-2" OnClick="btnKaydet_Click" ValidationGroup="KitapGroup" />
                            <asp:Button ID="btnTemizle" runat="server" Text="Temizle" 
                                CssClass="btn btn-secondary" OnClick="btnTemizle_Click" CausesValidation="false" />
                        </div>
                    </div>
                </div>
            </div>

            <!-- Kitap Listesi -->
            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h4>Kitap Listesi</h4>
                        </div>
                        <div class="card-body">
                            <asp:GridView ID="gvKitaplar" runat="server" CssClass="table table-striped table-bordered" 
                                AutoGenerateColumns="false" OnRowCommand="gvKitaplar_RowCommand" 
                                OnRowDataBound="gvKitaplar_RowDataBound" DataKeyNames="KitapID">
                                <Columns>
                                    <asp:BoundField DataField="KitapID" HeaderText="ID" Visible="false" />
                                    <asp:BoundField DataField="KitapAdi" HeaderText="Kitap Adı" />
                                    <asp:BoundField DataField="Yazar" HeaderText="Yazar" />
                                    <asp:BoundField DataField="ISBN" HeaderText="ISBN" />
                                    <asp:BoundField DataField="YayinYili" HeaderText="Yayın Yılı" />
                                    <asp:BoundField DataField="Kategori" HeaderText="Kategori" />
                                    <asp:BoundField DataField="Musait" HeaderText="Durum" />
                                    <asp:TemplateField HeaderText="İşlemler">
                                        <ItemTemplate>
                                            <asp:Button ID="btnDuzenle" runat="server" Text="Düzenle" 
                                                CssClass="btn btn-warning btn-sm me-1" CommandName="Duzenle" 
                                                CommandArgument='<%# Eval("KitapID") %>' CausesValidation="false" />
                                            <asp:Button ID="btnSil" runat="server" Text="Sil" 
                                                CssClass="btn btn-danger btn-sm" CommandName="Sil" 
                                                CommandArgument='<%# Eval("KitapID") %>' CausesValidation="false"
                                                OnClientClick="return confirm('Bu kitabı silmek istediğinizden emin misiniz?');" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataTemplate>
                                    <div class="text-center p-3">Henüz kitap eklenmemiş.</div>
                                </EmptyDataTemplate>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMesaj" runat="server" CssClass="alert" Visible="false" />
        </div>
    </form>
</body>
</html>