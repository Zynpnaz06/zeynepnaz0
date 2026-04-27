<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AyrılanpersonelRaporu.aspx.cs" Inherits="zeynepnaz0.AyrılanpersonelRaporu" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <p style="font-size: xx-large; text-align: center; color: #0000FF">
        <strong>Ayrılan Personel Raporu</strong></p>
    <table style="width: 100%">
        <tr>
            <td rowspan="5">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Pers_ID" DataSourceID="SqlDataSource1" Height="384px" Width="834px">
                    <Columns>
                        <asp:BoundField DataField="Pers_ID" HeaderText="Pers_ID" InsertVisible="False" ReadOnly="True" SortExpression="Pers_ID" />
                        <asp:BoundField DataField="Pers_Isim" HeaderText="Pers_Isim" ReadOnly="True" SortExpression="Pers_Isim" />
                        <asp:BoundField DataField="Pers_Ayrilis_Tarihi" HeaderText="Pers_Ayrilis_Tarihi" SortExpression="Pers_Ayrilis_Tarihi" />
                        <asp:BoundField DataField="Pers_Ayrilis_Sebebi" HeaderText="Pers_Ayrilis_Sebebi" SortExpression="Pers_Ayrilis_Sebebi" />
                    </Columns>
                </asp:GridView>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:aspnet-zeynepnaz2-20260402063247ConnectionString %>" SelectCommand="SELECT [Pers_ID], [Pers_Isim], [Pers_Ayrilis_Tarihi], [Pers_Ayrilis_Sebebi] FROM [tbl_Personeller]"></asp:SqlDataSource>
                <asp:Button ID="Button1" runat="server" Height="42px" PostBackUrl="~/Raporlar.aspx" Text="Raporu Kapat" Width="253px" />
            </td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
