<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PersonelegoreyillikmaasgrafikRaporu.aspx.cs" Inherits="zeynepnaz0.PersonelegoreyillikmaasgrafikRaporu" %>
<%@ Register assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI.DataVisualization.Charting" tagprefix="asp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <p style="font-size: xx-large; color: #0000CC; text-align: center">
        <strong>Personel Yıllık Maaş Grafiği </strong>
    </p>
    <table style="width: 100%">
        <tr>
            <td style="width: 156px">Personel Seçiniz:</td>
            <td>
                <asp:DropDownList ID="DropDownList1" runat="server" Height="45px" Width="214px" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="Pers_Isim" DataValueField="Pers_Isim">
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td style="width: 156px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td colspan="2">
                <asp:Chart ID="Chart1" runat="server" Height="354px" Width="636px" DataSourceID="SqlDataSource2">
                    <series>
                        <asp:Series Name="Series1" XValueMember="Yil" YValueMembers="Toplam">
                        </asp:Series>
                    </series>
                    <chartareas>
                        <asp:ChartArea Name="ChartArea1">
                        </asp:ChartArea>
                    </chartareas>
                </asp:Chart>
            </td>
        </tr>
        <tr>
            <td style="width: 156px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 156px">
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:aspnet-zeynepnaz2-20260402063247ConnectionString %>" SelectCommand="SELECT [Pers_ID], [Pers_Isim] FROM [tbl_Personeller]"></asp:SqlDataSource>
                <asp:Button ID="Button1" runat="server" Height="45px" PostBackUrl="~/Raporlar.aspx" Text="Raporu Kapat" Width="201px" />
            </td>
            <td>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:aspnet-zeynepnaz2-20260402063247ConnectionString %>" SelectCommand="SELECT [Personel], [Yil], [Toplam] FROM [vw_PersonelYillikMaaslari] WHERE ([Personel] = @Personel)">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="DropDownList1" DefaultValue="1" Name="Personel" PropertyName="SelectedValue" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>
