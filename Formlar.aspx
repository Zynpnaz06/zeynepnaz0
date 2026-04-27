<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Formlar.aspx.cs" Inherits="zeynepnaz0.Formlar" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <p class="text-center" style="font-size: xx-large">
        <strong>PMTP FORMLAR</strong></p>
    <table class="w-100">
        <tr>
            <td style="width: 533px">
                <asp:Button ID="Button1" runat="server" Height="45px" PostBackUrl="~/PersonelverigirisFormu.aspx" Text="Personel Veri Giriş Formu" Width="238px" />
            </td>
            <td>
                <asp:Button ID="Button2" runat="server" Height="44px" Text="Maaş Veri Giriş Formu" Width="254px" />
            </td>
        </tr>
        <tr>
            <td style="width: 533px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 533px">
                <asp:Button ID="Button3" runat="server" Height="46px" Text="Personel Veri Güncelleme Formu" Width="239px" />
            </td>
            <td>
                <asp:Button ID="Button4" runat="server" Height="43px" Text="Maaş Veri Güncelleme Formu" Width="255px" />
            </td>
        </tr>
        <tr>
            <td style="width: 533px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 533px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 533px">
                <asp:Button ID="Button5" runat="server" Height="45px" Text="Personel Veri Giriş Wizard Formu" Width="240px" />
            </td>
            <td>
                <asp:Button ID="Button6" runat="server" Height="44px" Text="Bölüm Veri Giriş ve Güncelleme Formu" Width="251px" />
            </td>
        </tr>
        <tr>
            <td style="width: 533px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
