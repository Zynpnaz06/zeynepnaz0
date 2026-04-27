<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Yıllaragorepersonelmaasgrafigi.aspx.cs" Inherits="zeynepnaz0.Yıllaragorepersonelmaasgrafigi" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <p style="font-size: xx-large; color: #003399">
        <strong>Yıllara Göre Personel Maaş Grafiği</strong></p>
    <table style="width: 100%">
        <tr>
            <td style="height: 23px; width: 122px">Yıl Seçiniz:</td>
            <td style="height: 23px">
                <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="Yil" DataValueField="Yil" Height="47px" Width="205px">
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td style="width: 122px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td colspan="2">
                <asp:Chart ID="Chart1" runat="server" DataSourceID="SqlDataSource2" Height="332px" Width="515px">
                    <Series>
                        <asp:Series ChartType="Bar" Name="Series1" XValueMember="Personel" YValueMembers="Toplam">
                        </asp:Series>
                    </Series>
                    <ChartAreas>
                        <asp:ChartArea Name="ChartArea1">
                        </asp:ChartArea>
                    </ChartAreas>
                </asp:Chart>
            </td>
        </tr>
        <tr>
            <td style="width: 122px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 122px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 122px">
                <asp:Button ID="Button1" runat="server" Height="45px" PostBackUrl="~/Raporlar.aspx" Text="Raporu Kapat" Width="236px" />
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 122px">
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:aspnet-zeynepnaz2-20260402063247ConnectionString %>" SelectCommand="SELECT [Yil] FROM [vw_PersonelYillikMaaslari]"></asp:SqlDataSource>
            </td>
            <td>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:aspnet-zeynepnaz2-20260402063247ConnectionString %>" SelectCommand="SELECT [Personel], [Toplam] FROM [vw_PersonelYillikMaaslari] WHERE ([Yil] = @Yil)">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="DropDownList1" Name="Yil" PropertyName="SelectedValue" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>
