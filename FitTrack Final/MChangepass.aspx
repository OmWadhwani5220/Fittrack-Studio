<%@ Page Title="" Language="C#" MasterPageFile="~/Member.Master" AutoEventWireup="true" CodeBehind="MChangepass.aspx.cs"
        Inherits="applefitnessclub.WebForm10" %>
        <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
                <link rel="stylesheet" href="assets/css/adminPagesLook.css">
                <style>
                        .main11 {
                                display: flex;
                                justify-content: center;
                                align-items: center;
                        }
                </style>
                <div class="title">Member Change Password</div>
                <div class="spacer"></div>

                <div class="part1" style="width: 100%;">

                                <table style="width: 100%;">
                                        <tr>
                                                <td colspan=3><br /></td>
                                        </tr>
                                        <tr align="center">
                                                <td style="width: 204px; font-weight: bold; height: 25px;">
                                                        <asp:Label ID="Label1" runat="server" Text="Old Password"
                                                                ForeColor="Black"></asp:Label>
                                                </td>
                                                <td valign="top" style="height: 25px">
                                                        <asp:TextBox ID="txtOldPass" placeholder="Old Password" runat="server" Width="170px"
                                                                TextMode="Password" MaxLength="50"></asp:TextBox>
                                                </td>
                                                <td style="height: 25px">
                                                        <asp:RequiredFieldValidator ID="RfvOldPass" runat="server"
                                                                ControlToValidate="txtOldPass" Display="Dynamic"
                                                                ErrorMessage="Enter your old password.">
                                                        </asp:RequiredFieldValidator>
                                                </td>
                                        </tr>

                                        <tr align="center">
                                                <td class="style4"
                                                        style="width: 204px; height: 24px; font-weight: bold;">
                                                        <asp:Label ID="Label2" runat="server" Text="New Password"
                                                                ForeColor="Black"></asp:Label>
                                                </td>
                                                <td class="style2" style="height: 24px" valign="top">
                                                        <asp:TextBox ID="txtNewPass" placeholder="New Password" runat="server" Width="170px"
                                                                TextMode="Password" MaxLength="50"></asp:TextBox>
                                                </td>
                                                <td style="height: 24px">
                                                        <asp:RequiredFieldValidator ID="RfvNewPass" runat="server"
                                                                ControlToValidate="txtNewPass" Display="Dynamic"
                                                                ErrorMessage="Enter your new password.">
                                                        </asp:RequiredFieldValidator>
                                                        <asp:CustomValidator ID="CVPass" runat="server"
                                                                ClientValidationFunction="CVPass_ServerValidate"
                                                                ControlToValidate="txtNewPass" Display="None"
                                                                ErrorMessage="Password must be of 6 characters."
                                                                onservervalidate="CVPass_ServerValidate">
                                                        </asp:CustomValidator>
                                                </td>
                                        </tr>

                                        <tr align="center">
                                                <td class="style4" style="width: 204px; font-weight: bold;">
                                                        <asp:Label ID="Label3" runat="server" Text="Re-enter Password"
                                                                ForeColor="Black"></asp:Label>
                                                </td>
                                                <td class="style2" valign="top">
                                                        <asp:TextBox ID="txtRetypePass" placeholder="Re-Password" runat="server" Width="170px"
                                                                TextMode="Password" MaxLength="50"></asp:TextBox>
                                                </td>
                                                <td>
                                                        <asp:CompareValidator ID="CompareValidator1" runat="server"
                                                                ControlToCompare="txtNewPass"
                                                                ControlToValidate="txtRetypePass" Display="Dynamic"
                                                                ErrorMessage="Password does not match.">
                                                        </asp:CompareValidator>
                                                </td>
                                        </tr>
                                </table>
                                <br />
                                <table style="height: 89px; width: 600px">
                                        <tr align="center">
                                                <td style="height: 59px; width: 379px">
                                                        <asp:ImageButton ID="ImgChangePass" runat="server" Height="55px"
                                                                Width="125px" ImageAlign="Middle"
                                                                ImageUrl="~/images/submit.gif"
                                                                onclick="ImgChangePass_Click" />
                                                </td>
                                                <td align="Left" style="height: 59px">
                                                        <asp:Label ID="lblPassword" runat="server" ForeColor="#33CC33"
                                                                Text="Password Changed Successfully" Visible="False"
                                                                Font-Bold="True"></asp:Label>
                                                </td>
                                        </tr>
                                        <tr align="left">
                                                <td colspan="3">
                                                        <asp:Label ID="lblerror" runat="server" ForeColor="Red">
                                                        </asp:Label>
                                                </td>
                                        </tr>

                                </table>
                       
                </div>
        

        </asp:Content>