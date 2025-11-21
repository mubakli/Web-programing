<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Uyeler.aspx.cs" Inherits="LibraryManagement.Uyeler" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Üye Yönetimi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            <div class="row">
                <div class="col-12">
                    <a href="Default.aspx" class="btn btn-secondary mb-3">← Ana Sayfa</a>
                    <h2>Üye Yönetimi</h2>
                </div>
            </div>

            <!-- Üye Ekleme/Güncelleme Formu -->
            <div class="row mb-4">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h4>Üye Ekle/Güncelle</h4>
                        </div>
                        <div class="card-body">
                            <asp:HiddenField ID="hfUyeID" runat="server" />
                            
                            <div class="mb-3">
                                <label class="form-label">Ad Soyad:</label>
                                <asp:TextBox ID="txtAdSoyad" runat="server" CssClass="form-control" />
                                <asp:RequiredFieldValidator ID="rfvAdSoyad" runat="server" 
                                    ControlToValidate="txtAdSoyad" ErrorMessage="Ad soyad zorunludur!" 
                                    CssClass="text-danger" ValidationGroup="UyeGroup" />
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Email:</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" />
                                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                                    ControlToValidate="txtEmail" ErrorMessage="Email zorunludur!" 
                                    CssClass="text-danger" ValidationGroup="UyeGroup" />
                                <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                                    ControlToValidate="txtEmail" ErrorMessage="Geçerli bir email adresi giriniz!" 
                                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" 
                                    CssClass="text-danger" ValidationGroup="UyeGroup" />
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Telefon:</label>
                                <asp:TextBox ID="txtTelefon" runat="server" CssClass="form-control" />
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Adres:</label>
                                <asp:TextBox ID="txtAdres" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Doğum Tarihi:</label>
                                <asp:TextBox ID="txtDogumTarihi" runat="server" CssClass="form-control" TextMode="Date" />
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Üye Durumu:</label>
                                <asp:DropDownList ID="ddlDurum" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="Aktif" Selected="True">Aktif</asp:ListItem>
                                    <asp:ListItem Value="Pasif">Pasif</asp:ListItem>
                                    <asp:ListItem Value="Engelli">Engelli</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            
                            <asp:Button ID="btnKaydet" runat="server" Text="Kaydet" 
                                CssClass="btn btn-primary me-2" OnClick="btnKaydet_Click" ValidationGroup="UyeGroup" />
                            <asp:Button ID="btnTemizle" runat="server" Text="Temizle" 
                                CssClass="btn btn-secondary" OnClick="btnTemizle_Click" CausesValidation="false" />
                        </div>
                    </div>
                </div>
            </div>

            <!-- Üye Listesi -->
            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h4>Üye Listesi</h4>
                        </div>
                        <div class="card-body">
                            <asp:GridView ID="gvUyeler" runat="server" CssClass="table table-striped table-bordered" 
                                AutoGenerateColumns="false" OnRowCommand="gvUyeler_RowCommand" 
                                OnRowDataBound="gvUyeler_RowDataBound" DataKeyNames="UyeID">
                                <Columns>
                                    <asp:BoundField DataField="UyeID" HeaderText="ID" Visible="false" />
                                    <asp:BoundField DataField="AdSoyad" HeaderText="Ad Soyad" />
                                    <asp:BoundField DataField="Email" HeaderText="Email" />
                                    <asp:BoundField DataField="Telefon" HeaderText="Telefon" />
                                    <asp:BoundField DataField="DogumTarihi" HeaderText="Doğum Tarihi" DataFormatString="{0:dd.MM.yyyy}" />
                                    <asp:TemplateField HeaderText="Durum">
                                        <ItemTemplate>
                                            <span class='<%# GetDurumCssClass(Eval("Durum").ToString()) %>'>
                                                <%# Eval("Durum") %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="UyelikTarihi" HeaderText="Üyelik Tarihi" DataFormatString="{0:dd.MM.yyyy}" />
                                    <asp:TemplateField HeaderText="İşlemler">
                                        <ItemTemplate>
                                            <asp:Button ID="btnDuzenle" runat="server" Text="Düzenle" 
                                                CssClass="btn btn-warning btn-sm me-1" CommandName="Duzenle" 
                                                CommandArgument='<%# Eval("UyeID") %>' CausesValidation="false" />
                                            <asp:Button ID="btnSil" runat="server" Text="Sil" 
                                                CssClass="btn btn-danger btn-sm me-1" CommandName="Sil" 
                                                CommandArgument='<%# Eval("UyeID") %>' CausesValidation="false"
                                                OnClientClick="return confirm('Bu üyeyi silmek istediğinizden emin misiniz?');" />
                                            <asp:DropDownList ID="ddlDurumDegistir" runat="server" CssClass="form-select form-select-sm d-inline-block w-auto"
                                                OnSelectedIndexChanged="ddlDurumDegistir_SelectedIndexChanged" AutoPostBack="true">
                                                <asp:ListItem Value="">Durum Değiştir</asp:ListItem>
                                                <asp:ListItem Value="Aktif">Aktif Yap</asp:ListItem>
                                                <asp:ListItem Value="Pasif">Pasif Yap</asp:ListItem>
                                                <asp:ListItem Value="Engelli">Engelle</asp:ListItem>
                                            </asp:DropDownList>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataTemplate>
                                    <div class="text-center p-3">Henüz üye eklenmemiş.</div>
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