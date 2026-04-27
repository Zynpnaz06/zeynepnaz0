<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Raporlar.aspx.cs" Inherits="zeynepnaz0.Raporlar" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <p class="text-center" style="font-size: x-large">
        <strong>PMTP RAPORLARI</strong></p>
    <table class="w-100">
        <tr>
            <td style="width: 459px">
                <asp:Button ID="Button1" runat="server" Height="46px" PostBackUrl="~/PersoneliletisimRaporu.aspx" Text="Personel İletişim Raporu" Width="314px" />
            </td>
            <td>
                <asp:Button ID="Button2" runat="server" Height="46px" Text="Ayrılan Personel Raporu" Width="316px" PostBackUrl="~/AyrılanpersonelRaporu.aspx" />
            </td>
        </tr>
        <tr>
            <td style="width: 459px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 459px">
                <asp:Button ID="Button3" runat="server" Height="46px" Text="Bölüme Göre Personel Listesi" Width="310px" PostBackUrl="~/BölümegörepersonelRaporu.aspx" />
            </td>
            <td>
                <asp:Button ID="Button4" runat="server" Height="45px" Text="Personele Göre Maaş Listesi" Width="314px" PostBackUrl="~/PersonelegoremaaslistesiRaporu.aspx" />
            </td>
        </tr>
        <tr>
            <td style="width: 459px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 459px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 459px">
                <asp:Button ID="Button5" runat="server" Height="45px" Text="Personele Göre Yıllık Maaş Grafiği" Width="314px" PostBackUrl="~/PersonelegoreyillikmaasgrafikRaporu.aspx" />
            </td>
            <td>
                <asp:Button ID="Button6" runat="server" Height="46px" Text="Yıllara Göre Personel Yıllık Maaş Grafiği" Width="318px" PostBackUrl="~/Yıllaragorepersonelmaasgrafigi.aspx" />
            </td>
        </tr>
        <tr>
            <td style="width: 459px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 459px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
