<%@ Page Title="" Language="C#" MasterPageFile="~/FirstMaster.Master" AutoEventWireup="true"
    CodeBehind="forgetPassword.aspx.cs" Inherits="FitTrack_Final.WebForm6" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <link rel="stylesheet" type="text/css" href="assets/css/alert.css">

    <style>
       .about-hero {
    height: 60vh;
    background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), 
                url('https://media-hosting.imagekit.io//7114e606c6a84bc8/Mainphoto.jpg?Expires=1833106753&Key-Pair-Id=K2ZIVPTIP2VGHC&Signature=WcEs9WyIbhsKcfjxpJhT1eQ2hqN1abAillkV8UMbKJoEsoxB-H6n53ROVW0UXr2eaM4Cp5vILTP2q0Mbg~wvN6P9vMXIC~sAerCnJ9jaCDoeDebFlAq9Ax~QsyJeCH9zUonm8DcCBaknJi5H4YjE0nHWlVDD94MJTtlA3eidyVVDrIGBTMcq6TbAL9wk-8Ll7F-CohrByWIp7eRHN13Ajxqy6AD-dO5fXJ0c9lHb55BlCrCXh12uz6nMXpcbsjJqhrt7SAtIW1oH9duZAW84DkC53iTkDFe7JjAA34SFEVfhlDGJYUxue43FIgfiIlfa10TeY7cN7IlVcE8gENvE4g__');
    background-size: cover;
    background-position: center;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 0 20px;
}

.form-login {
    background: #fff;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 5px 10px rgba(0, 0, 0, 0.15);
    text-align: center;
    width: 400px;
    margin: 50px auto;
    display: flex;
    flex-direction: column;
    align-items: center;
}

h1 {
    margin-bottom: 15px;
    color: #333;
    font-size: 26px;
    font-weight: bold;
}

.recover-text {
    color: red;
    font-weight: bold;
    font-size: 14px;
    margin-bottom: 15px;
}

table {
    width: 100%;
}

td {
    padding: 10px;
    color: #333;
    font-size: 14px;
}

tr td:first-child {
    text-align: right;
    font-weight: bold;
    width: 40%;
}

tr td:nth-child(2) {
    width: 60%;
}

asp\:TextBox, input[type="text"] {
    width: 100%;
    padding: 8px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 14px;
    box-sizing: border-box;
}

.btn-login {
    width: 100%;
    padding: 14px;
    background: red;
    color: #fff;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: background 0.3s;
    margin-top: 20px;
}

.btn-login:hover {
    background: rgb(211, 107, 107);
}

.section-title {
    font-size: 36px;
    text-transform: uppercase;
    color: rgb(255, 243, 243);
    font-weight: bold;
    margin-bottom: 10px;
}

.red-text {
    color: #ff1e1e;
}

    </style>  
        <div class="about-hero">
            <h1 class="section-title">Forget <span class="red-text">Password</span></h1>
        </div>
        <div class="form-login">
            <h1>Forget Password</h1>
            <table ellpadding="5">
                <tr>
                    <td align="left" class="style2" colspan="2">
                        <asp:Label ID="Label1" runat="server" ForeColor="Red" Text="Recover Password Through Email"
                            Font-Bold="True"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="style5" style="height: 36px; width: 142px; font-weight: bold;" valign="top">
                        <asp:Label ID="Label2" runat="server" Text="Email-ID" ForeColor="Black"></asp:Label>
                    </td>
                    <td class="style4" style="height: 36px; width: 293px" valign="top">
                        <asp:TextBox ID="txtEmailID" runat="server" Width="235px" MaxLength="50"></asp:TextBox>
                        <br />
                        <asp:Label ID="lblEsend" runat="server" ForeColor="Red" Height="16px"></asp:Label>
                    </td>
                    <td align="left" class="style10" style="height: 36px">
                        <asp:RegularExpressionValidator ID="REVEmail" runat="server" ControlToValidate="txtEmailID"
                            ErrorMessage="Invalid Email ID"
                            ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                        </asp:RegularExpressionValidator>
                        <br />
                        <asp:RequiredFieldValidator ID="RFVEEmail" runat="server" ControlToValidate="txtEmailID"
                            ErrorMessage="Enter Email ID." Display="Dynamic"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td align="center" class="style1" colspan="2" style="height: 59px">
                        <asp:Button Text="SUBMIT" ID="btnSendMail" runat="server" Height="49px" CssClass="btn"
                            Width="114px" onclick="btnSendMail_Click" />
                    </td>
                </tr>

            </table>
        </div>
        


    </asp:Content>