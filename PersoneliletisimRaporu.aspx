<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PersoneliletisimRaporu.aspx.cs" Inherits="zeynepnaz0.PersoneliletisimRaporu" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <p style="font-size: xx-large; color: #0000FF;">
        <strong>Personel İletişim Raporu</strong></p>
    <table class="w-100">
        <tr>
            <td colspan="2">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Pers_ID" DataSourceID="SqlDataSource1" Height="384px" Width="859px">
                    <Columns>
                        <asp:BoundField DataField="Pers_ID" HeaderText="Pers_ID" ReadOnly="True" SortExpression="Pers_ID" />
                        <asp:BoundField DataField="Pers_Isim" HeaderText="Pers_Isim" ReadOnly="True" SortExpression="Pers_Isim" />
                        <asp:BoundField DataField="Pers_Tel" HeaderText="Pers_Tel" SortExpression="Pers_Tel" />
                        <asp:BoundField DataField="Pers_Cep" HeaderText="Pers_Cep" SortExpression="Pers_Cep" />
                        <asp:BoundField DataField="Pers_Email" HeaderText="Pers_Email" SortExpression="Pers_Email" />
                        <asp:BoundField DataField="Bolum" HeaderText="Bolum" SortExpression="Bolum" />
                    </Columns>
                </asp:GridView>
            </td>
        </tr>
        <tr>
            <td style="width: 505px">&nbsp;</td>
            <td style="width: 725px">&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 505px">
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:aspnet-zeynepnaz2-20260402063247ConnectionString %>" ProviderName="<%$ ConnectionStrings:aspnet-zeynepnaz2-20260402063247ConnectionString.ProviderName %>" SelectCommand="SELECT [Pers_ID], [Pers_Isim], [Pers_Tel], [Pers_Cep], [Pers_Email], [Bolum] FROM [vw_PersonelIletisim]"></asp:SqlDataSource>
                <asp:Button ID="Button1" runat="server" Height="44px" PostBackUrl="~/Raporlar.aspx" Text="Raporu Kapat" Width="262px" />
            </td>
            <td style="width: 725px">
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
