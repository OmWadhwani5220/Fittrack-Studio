<%@ Page Title="Login" Language="C#" MasterPageFile="~/FirstMaster.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="applefitnessclub.login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link rel="stylesheet" type="text/css" href="assets/css/alert.css">

    <style>
        .about-hero {
          height: 60vh;
          background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), url('https://media-hosting.imagekit.io//7114e606c6a84bc8/Mainphoto.jpg?Expires=1833106753&Key-Pair-Id=K2ZIVPTIP2VGHC&Signature=WcEs9WyIbhsKcfjxpJhT1eQ2hqN1abAillkV8UMbKJoEsoxB-H6n53ROVW0UXr2eaM4Cp5vILTP2q0Mbg~wvN6P9vMXIC~sAerCnJ9jaCDoeDebFlAq9Ax~QsyJeCH9zUonm8DcCBaknJi5H4YjE0nHWlVDD94MJTtlA3eidyVVDrIGBTMcq6TbAL9wk-8Ll7F-CohrByWIp7eRHN13Ajxqy6AD-dO5fXJ0c9lHb55BlCrCXh12uz6nMXpcbsjJqhrt7SAtIW1oH9duZAW84DkC53iTkDFe7JjAA34SFEVfhlDGJYUxue43FIgfiIlfa10TeY7cN7IlVcE8gENvE4g__');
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
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
    text-align: center;
    width: 380px;
    margin: 20px auto;
    display: flex;
    flex-direction: column;
    align-items: center;
}

h1 {
    margin-bottom: 20px;
    color: #333;
    font-size: 24px;
    font-weight: bold;
}

table {
    width: 100%;
    border-collapse: collapse;
}

td {
    padding: 10px;
    text-align: left;
    color: #333;
}

tr td:first-child {
    text-align: right;
    width: 40%;
    font-weight: bold;
}

tr td:nth-child(2) {
    width: 60%;
}

asp\:TextBox {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 14px;
    box-sizing: border-box;
}

.btn-login {
    width: 100%;
    padding: 12px;
    background:red;
    color: #fff;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    cursor: pointer;
    transition: background 0.3s;
    margin-top: 10px;
}

.btn-login:hover {
    background: rgb(211, 107, 107);
}

asp\:HyperLink {
    display: block;
    margin-top: 10px;
    text-decoration: none;
    color: red;
    font-size: 14px;
}

asp\:HyperLink:hover {
    background: rgb(211, 107, 107);
}
.section-title {
        font-size: 42px;
        margin-bottom: 0px;
        text-transform: uppercase;
        color: white;
      }
      .red-text {
        color: #ff1e1e;
      }
    </style>    
    <div class="about-hero">
        <h1 class="section-title">Login <span class="red-text">Here</span></h1>
      </div>
    <div class="form-login">
        <h1>LOGIN</h1>
            <table cellpadding="5">
                <tr>
                    <td >Email-Id</td>
                    <td>
                        <asp:TextBox ID="txtEmail" style="font-size: medium ;"  runat="server" Width="233px" MaxLength="50" OnTextChanged="txtEmail_TextChanged"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtEmail" ErrorMessage="PLEASE ENTER A EMAIL-ID!!!" Display="None"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtEmail" Display="None" ErrorMessage="PLEASE ENTER A VALID EMAIL-ID!!!" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                
                <tr>
                    <td>Password</td>
                    <td>
                        <asp:TextBox ID="txtPass" style="font-size: medium ;"    runat="server" TextMode="Password" Width="232px" MaxLength="50"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtPass" ErrorMessage="PLEASE ENTER PASSWORD!!!" Display="None"></asp:RequiredFieldValidator>
                        <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True" ShowSummary="False" />
                    </td>
                </tr>


                    <tr>
                    <td colspan="3">
                        <asp:Button ID="btnCreate" runat="server" Text="Login" CssClass="btn-login" OnClick="btnCreate_Click" />
                        
                    </td>
                </tr>


                </table>
       <asp:HyperLink ForeColor="Red" ID="HyperLink1" runat="server" NavigateUrl="~/forgetPassword.aspx">Forgot Password?</asp:HyperLink>                                             
    </div>              
    </asp:Content>



