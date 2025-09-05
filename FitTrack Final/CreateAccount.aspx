<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true"
    CodeBehind="CreateAccount.aspx.cs" Inherits="applefitnessclub.WebForm4" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <link rel="stylesheet" href="assets/css/adminPagesLook.css">
        <style>
    
.main11 {
    display: flex;
    justify-content: center;
    align-items: center;
}
        </style>
        
    <div class="title" >Create Account</div>
        <div class="spacer"></div>
        <div class="main11" >
            <div class="part1">
                <table style="width:100%;">
                    <tr>
                        <td colspan=2>
                            <asp:Label ID="Label1" runat="server" Text="Create Account For Member/Trainer"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td colspan=2>&nbsp;</td>
                    </tr>
                    <tr>
                        <td colspan=2>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="style1">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            Type :
                        <td class="style4">

                            <asp:DropDownList ID="ddlType" runat="server" Height="40px" Width="183px"
                                AutoPostBack="True" onselectedindexchanged="ddlType_SelectedIndexChanged">
                                <asp:ListItem >-- Select Type --</asp:ListItem>
                                <asp:ListItem>Member</asp:ListItem>
                                <asp:ListItem>Trainer</asp:ListItem>
                            </asp:DropDownList>

                        </td>
                    </tr>
                    <tr>
                        <td colspan=2>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="style1">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            Emailid :
                        <td class="style4">

                            <asp:DropDownList ID="ddlName" runat="server" Height="40px" Width="183px"
                                onselectedindexchanged="ddlName_SelectedIndexChanged">
                            </asp:DropDownList>

                        </td>
                    </tr>
                    <tr>
                        <td colspan=2>&nbsp;</td>
                    </tr>
                    <tr>
                        <td colspan=2>
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            <asp:ImageButton ID="btnAdd" runat="server" Height="66px" ImageUrl="~/images/add-user.png"
                                Width="66px" onclick="ImageButton1_Click" />
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            <asp:ImageButton ID="btnDelete" runat="server" Height="66px"
                                ImageUrl="~/images/remove1.gif	" Width="66px" onclick="btnDelete_Click" />
                        </td>
                    </tr>
                </table>
            </div>
        </div>
    </asp:Content>