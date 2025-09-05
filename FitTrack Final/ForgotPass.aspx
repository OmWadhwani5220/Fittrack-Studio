<%@ Page Title="" Language="C#" MasterPageFile="~/FirstMaster.Master" AutoEventWireup="true" CodeBehind="ForgotPass.aspx.cs" Inherits="applefitnessclub.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
               <center>
                    <table style="width: 691px ">
                        <tr>
                            <td align="left" class="style2" colspan="2">
                                <asp:Label ID="Label1" runat="server" ForeColor="Red" 
                                    Text="Recover Password Through Email" Font-Bold="True"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="left" class="style5" 
                                style="height: 36px; width: 142px; font-weight: bold;" valign="top">
                                <asp:Label ID="Label2" runat="server" Text="Email-ID" ForeColor="Black"></asp:Label>
                            </td>
                            <td class="style4" style="height: 36px; width: 293px" valign="top">
                                <asp:TextBox ID="txtEmailID" runat="server" Width="235px" MaxLength="50"></asp:TextBox>
                                <br />
                                <asp:Label ID="lblEsend" runat="server" ForeColor="Red" Height="16px"></asp:Label>
                            </td>
                            <td align="left" class="style10" style="height: 36px">
                                 <asp:RegularExpressionValidator ID="REVEmail" runat="server" 
                                    ControlToValidate="txtEmailID"                                     ErrorMessage="Invalid Email ID" 
                                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" 
                                    Display="Dynamic"></asp:RegularExpressionValidator >
                                <br />
                                <asp:RequiredFieldValidator ID="RFVEEmail" runat="server" 
                                    ControlToValidate="txtEmailID" 
                                    ErrorMessage="Enter Email ID." Display="Dynamic"></asp:RequiredFieldValidator> 
                            </td>
                        </tr>
                        <tr>
                            <td align="center" class="style1" colspan="2" style="height: 59px">
                                <asp:Button Text="SUBMIT" ID="btnSendMail" runat="server" Height="49px"  CssClass="btn" Width="114px" onclick="btnSendMail_Click" />
                            </td>
                        </tr>
                       
                    </table>
                </center>
    <asp:ValidationSummary ID="ValidationSummary2" runat="server" 
         ShowMessageBox="false" ShowSummary="False" />
         <br />

     

</asp:Content>


