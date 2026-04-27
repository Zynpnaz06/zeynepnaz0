<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PersonelegoremaaslistesiRaporu.aspx.cs" Inherits="zeynepnaz0.PersonelegoremaaslistesiRaporu" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <p class="text-center" style="font-size: xx-large; color: #000099">
        <strong>Personele Göre Maaş Listesi</strong></p>
    <table class="w-100">
        <tr>
            <td style="width: 114px">Personel Seçiniz:</td>
            <td style="width: 397px">
                <asp:DropDownList ID="DropDownList1" runat="server" Height="44px" Width="207px" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="Pers_Isim" DataValueField="Pers_ID">
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td style="width: 114px">&nbsp;</td>
            <td style="width: 397px">&nbsp;</td>
        </tr>
        <tr>
            <td colspan="2">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Maas_ID" DataSourceID="SqlDataSource2" Height="266px" Width="614px">
                    <Columns>
                        <asp:BoundField DataField="Maas_ID" HeaderText="Maas_ID" InsertVisible="False" ReadOnly="True" SortExpression="Maas_ID" />
                        <asp:BoundField DataField="Pers_ID" HeaderText="Pers_ID" SortExpression="Pers_ID" />
                        <asp:BoundField DataField="Maas_Tarihi" HeaderText="Maas_Tarihi" SortExpression="Maas_Tarihi" />
                        <asp:BoundField DataField="Maas_Tutari" HeaderText="Maas_Tutari" SortExpression="Maas_Tutari" />
                        <asp:BoundField DataField="Maas_Komisyonu" HeaderText="Maas_Komisyonu" SortExpression="Maas_Komisyonu" />
                        <asp:BoundField DataField="Maas_Toplam" HeaderText="Maas_Toplam" ReadOnly="True" SortExpression="Maas_Toplam" />
                        <asp:BoundField DataField="Ay_ID" HeaderText="Ay_ID" SortExpression="Ay_ID" />
                        <asp:BoundField DataField="Maas_Yili" HeaderText="Maas_Yili" ReadOnly="True" SortExpression="Maas_Yili" />
                    </Columns>
                </asp:GridView>
            </td>
        </tr>
        <tr>
            <td style="width: 114px">&nbsp;</td>
            <td style="width: 397px">&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 114px">
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:aspnet-zeynepnaz2-20260402063247ConnectionString %>" SelectCommand="SELECT [Pers_ID], [Pers_Isim] FROM [tbl_Personeller]"></asp:SqlDataSource>
                <asp:Button ID="Button1" runat="server" Height="43px" PostBackUrl="~/Raporlar.aspx" Text="Raporu Kapat" Width="206px" />
            </td>
            <td style="width: 397px">
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:aspnet-zeynepnaz2-20260402063247ConnectionString %>" SelectCommand="SELECT [Maas_ID], [Pers_ID], [Maas_Tarihi], [Maas_Tutari], [Maas_Komisyonu], [Maas_Toplam], [Ay_ID], [Maas_Yili] FROM [tbl_Maaslar] WHERE ([Pers_ID] = @Pers_ID)">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="DropDownList1" Name="Pers_ID" PropertyName="SelectedValue" Type="Int32" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>
