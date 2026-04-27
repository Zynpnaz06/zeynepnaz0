<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PersonelverigirisFormu.aspx.cs" Inherits="zeynepnaz0.PersonelverigirisFormu" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <p class="text-center" style="font-size: xx-large">
        <strong>Personel Veri Giriş Formu </strong>
    </p>
    Bölüm:<table class="w-100">
        <tr>
            <td colspan="4" style="color: #333399; font-size: x-large"><strong>Kişisel Bilgiler</strong></td>
        </tr>
        <tr>
            <td style="width: 120px; height: 24px"></td>
            <td style="width: 305px; height: 24px"></td>
            <td style="width: 89px; height: 24px"></td>
            <td style="height: 24px; width: 68px"></td>
        </tr>
        <tr>
            <td style="width: 120px; height: 81px">Ad:</td>
            <td style="width: 305px; height: 81px">
                <asp:TextBox ID="TextBox1" runat="server" Height="40px" Width="166px"></asp:TextBox>
            </td>
            <td style="width: 89px; height: 81px">Soyad:</td>
            <td style="height: 81px; width: 68px">
                <asp:TextBox ID="TextBox2" runat="server" Height="39px" Width="166px"></asp:TextBox>
            </td>
            <td style="height: 81px">Fotoğraf:<asp:ImageButton ID="ImageButton1" runat="server" Height="90px" Width="71px" />
            </td>
        </tr>
        <tr>
            <td style="height: 9px; width: 120px">Doğum Tarihi:</td>
            <td style="width: 305px; height: 9px">
                <asp:TextBox ID="TextBox3" runat="server" Height="39px" TextMode="DateTime" Width="164px"></asp:TextBox>
            </td>
            <td style="height: 9px; width: 89px">Cinsiyet:</td>
            <td style="height: 9px; width: 68px">
                <asp:RadioButton ID="RadioButton1" runat="server" />
            </td>
        </tr>
        <tr>
            <td style="height: 9px; width: 120px">&nbsp;</td>
            <td style="width: 305px; height: 9px">&nbsp;</td>
            <td style="height: 9px; width: 89px">&nbsp;</td>
            <td style="height: 9px; width: 68px">&nbsp;</td>
        </tr>
        <tr>
            <td colspan="4" style="height: 9px; font-size: x-large; color: #333399"><strong>İletişim Bilgileri</strong></td>
        </tr>
        <tr>
            <td colspan="4" style="height: 9px; font-size: x-large; color: #333399">&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 120px">Cep Telefonu:</td>
            <td style="width: 305px">
                <asp:TextBox ID="TextBox6" runat="server" Height="39px" Width="165px"></asp:TextBox>
            </td>
            <td style="width: 89px">İş Telefonu:</td>
            <td style="width: 68px">
                <asp:TextBox ID="TextBox5" runat="server" Height="40px" Width="163px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td style="height: 16px; width: 120px">E-Mail:</td>
            <td style="width: 305px; height: 16px">
                <asp:TextBox ID="TextBox7" runat="server" Height="39px" Width="166px"></asp:TextBox>
            </td>
            <td style="height: 16px; width: 89px">&nbsp;</td>
            <td style="height: 16px; width: 68px">&nbsp;</td>
        </tr>
        <tr>
            <td style="height: 16px; width: 120px">&nbsp;</td>
            <td style="width: 305px; height: 16px">&nbsp;</td>
            <td style="height: 16px; width: 89px">&nbsp;</td>
            <td style="height: 16px; width: 68px">&nbsp;</td>
        </tr>
        <tr>
            <td colspan="4" style="height: 16px; color: #333399; font-size: x-large"><strong>Adres Bilgileri:</strong></td>
        </tr>
        <tr>
            <td colspan="4" style="height: 16px; color: #333399; font-size: x-large">&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 120px">Adres:</td>
            <td colspan="3">
                <asp:TextBox ID="TextBox8" runat="server" Height="37px" Width="550px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td style="width: 120px">İl:</td>
            <td style="width: 305px">
                <asp:DropDownList ID="DropDownList4" runat="server" Height="40px" Width="160px">
                </asp:DropDownList>
            </td>
            <td style="width: 89px">İlçe:</td>
            <td style="width: 68px">
                <asp:DropDownList ID="DropDownList3" runat="server" Height="42px" Width="162px">
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td style="width: 120px">&nbsp;</td>
            <td style="width: 305px">&nbsp;</td>
            <td style="width: 89px">&nbsp;</td>
            <td style="width: 68px">&nbsp;</td>
        </tr>
        <tr>
            <td colspan="4" style="font-size: x-large; color: #333399"><strong>Kurumsal Bilgiler:</strong></td>
        </tr>
        <tr>
            <td colspan="4" style="font-size: x-large; color: #333399">&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 120px">Bölüm:</td>
            <td style="width: 305px">
                <asp:DropDownList ID="DropDownList1" runat="server" Height="49px" Width="160px">
                </asp:DropDownList>
            </td>
            <td style="width: 89px">Personel Giriş Tarihi</td>
            <td style="width: 68px">
                <asp:TextBox ID="TextBox4" runat="server" Height="41px" Width="164px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td style="width: 120px">
                <asp:CheckBox ID="CheckBox1" runat="server" Text="Müdür Mü?" />
            </td>
            <td style="width: 305px">
                <asp:CheckBox ID="CheckBox2" runat="server" Text="Aktif Mi?" />
            </td>
            <td style="width: 89px">Ünvan</td>
            <td style="width: 68px">
                <asp:DropDownList ID="DropDownList2" runat="server" Height="43px" Width="152px">
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td style="width: 120px; height: 22px"></td>
            <td style="width: 305px; height: 22px"></td>
            <td style="width: 89px; height: 22px"></td>
            <td style="height: 22px; width: 68px"></td>
        </tr>
        <tr>
            <td colspan="4" style="color: #333399; font-size: x-large"><strong>Finansal&amp;Ek Dosyalar</strong></td>
        </tr>
        <tr>
            <td colspan="4" style="color: #333399; font-size: x-large">&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 120px; height: 22px">Maaş:</td>
            <td style="width: 305px; height: 22px">
                <asp:TextBox ID="TextBox9" runat="server" Height="40px" Width="163px"></asp:TextBox>
            </td>
            <td style="width: 89px; height: 22px">Komisyon Yüzdesi:</td>
            <td style="height: 22px; width: 68px">
                <asp:TextBox ID="TextBox10" runat="server" Height="40px" Width="162px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td style="width: 120px; height: 22px">CV File:</td>
            <td style="width: 305px; height: 22px">
                <asp:FileUpload ID="FileUpload1" runat="server" Height="36px" Width="243px" />
            </td>
            <td style="width: 89px; height: 22px"></td>
            <td style="height: 22px; width: 68px"></td>
        </tr>
        <tr>
            <td colspan="4" style="color: #333399; font-size: x-large">&nbsp;&nbsp;</td>
            <td></td>
            <td></td>
        </tr>
        <tr>
            <td colspan="4" style="color: #333399; font-size: x-large">&nbsp;</td>
        </tr>
    </table>
</asp:Content>
