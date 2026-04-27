<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="BölümegörepersonelRaporu.aspx.cs" Inherits="zeynepnaz0.BölümegörepersonelRaporu" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <p style="font-size: xx-large; color: #0033CC">
        <strong>Bölüme Göre Personel Raporu</strong></p>
    <table style="width: 100%">
        <tr>
            <td style="width: 99px; height: 27px;">Bölüm Seçiniz:</td>
            <td style="height: 27px">
                <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="Bolum_Adi" DataValueField="Bolum_ID" Height="47px" Width="232px">
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td style="width: 99px; height: 23px"></td>
            <td style="height: 23px"></td>
        </tr>
        <tr>
            <td colspan="2">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Pers_ID" DataSourceID="SqlDataSource2" Height="220px" Width="509px">
                    <Columns>
                        <asp:BoundField DataField="Pers_ID" HeaderText="Pers_ID" InsertVisible="False" ReadOnly="True" SortExpression="Pers_ID" />
                        <asp:BoundField DataField="Pers_Isim" HeaderText="Pers_Isim" ReadOnly="True" SortExpression="Pers_Isim" />
                        <asp:BoundField DataField="Pers_Tel" HeaderText="Pers_Tel" SortExpression="Pers_Tel" />
                        <asp:BoundField DataField="Bolum_ID" HeaderText="Bolum_ID" SortExpression="Bolum_ID" />
                        <asp:CheckBoxField DataField="Pers_Aktif_Mi" HeaderText="Pers_Aktif_Mi" SortExpression="Pers_Aktif_Mi" />
                    </Columns>
                </asp:GridView>
            </td>
        </tr>
        <tr>
            <td style="width: 99px; height: 22px;"></td>
            <td style="height: 22px"></td>
        </tr>
        <tr>
            <td style="width: 99px">
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:aspnet-zeynepnaz2-20260402063247ConnectionString %>" SelectCommand="SELECT [Bolum_ID], [Bolum_Adi] FROM [tbl_Bolumler]"></asp:SqlDataSource>
                <asp:Button ID="Button1" runat="server" Height="44px" PostBackUrl="~/Raporlar.aspx" Text="Raporu Kapat" Width="199px" />
            </td>
            <td>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:aspnet-zeynepnaz2-20260402063247ConnectionString %>" SelectCommand="SELECT [Pers_ID], [Pers_Isim], [Pers_Tel], [Bolum_ID], [Pers_Aktif_Mi] FROM [tbl_Personeller] WHERE ([Bolum_ID] = @Bolum_ID)">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="DropDownList1" Name="Bolum_ID" PropertyName="SelectedValue" Type="Int32" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>
