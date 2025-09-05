<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="sendoffers.aspx.cs" Inherits="applefitnessclub.sendoffers" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <marquee> <h1 style="margin-left:18vh">SEND OFFERS!</h1></marquee>

    To: <asp:TextBox runat="server" ID="txtto"></asp:TextBox>

    Offer: <asp:TextBox runat="server" ID="txtoffer"></asp:TextBox>

    <br />
    <br />
    

    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Description: <asp:TextBox runat="server" TextMode="MultiLine" ID="txtdesc"></asp:TextBox>

    <br />
    <br />

    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:Button runat="server" Text="SEND" ID="btnsend" OnClick="btnsend_Click" CssClass="btn" />

</asp:Content>
