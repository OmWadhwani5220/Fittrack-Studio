<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true"
    CodeBehind="MembershipPackage.aspx.cs" Inherits="applefitnessclub.WebForm16" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <link rel="stylesheet" href="assets/css/adminPagesLook.css">
        <style>
            .main11 {
                display: flex;
                justify-content: center;
                align-items: center;
            }
        </style>
        <script>
            function isCharKey(evt) {
                var charCode = evt.which ? evt.which : evt.keyCode;
                if ((charCode >= 65 && charCode <= 90) || (charCode >= 97 && charCode <= 122) || charCode == 32) {
                    return true; 
                }
                alert("Only alphabets and spaces are allowed !");
                return false; 
            }
    
            function isNumberKey(evt) {
                var charCode = evt.which ? evt.which : evt.keyCode;
                if (charCode >= 48 && charCode <= 57) {
                    return true; 
                }
                alert("Only numbers are allowed !");
                return false; 
            }
    
        </script>
        <div class="title">Membership Package</div>
        <div class="spacer"></div>
        <div class="main11">
            <div class="part1">
                <table style="width:100%;">
                    <tr>
                        <td class="style1">
                            <strong>Package Id:</strong>
                        </td>
                        <td class="style4">
                            <asp:Label ID="lblid" runat="server" Width="218px" Text=""></asp:Label>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                ControlToValidate="txtname" Display="None" ErrorMessage="Enter Package Name">
                            </asp:RequiredFieldValidator>
                        </td>

                    </tr>
                    <tr>
                        <td class="style1">
                            <strong>Package Name:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtname" placeholder="Name" onkeypress="return isCharKey(event)" runat="server" Width="218px"
                                MaxLength="50"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                                ControlToValidate="txtname" Display="None" ErrorMessage="Enter your name">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"
                                ControlToValidate="txtname" ErrorMessage="Name can consist of only alphabets."
                                ValidationExpression="^[A-Za-z ]+$" Display="None"></asp:RegularExpressionValidator>
                        </td>

                    </tr>




                    <tr>
                        <td class="style1">
                            <strong>Duration(In Months):</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtMobile" placeholder="Duration" onkeypress="return isNumberKey(event)" runat="server"
                                Width="218px" MaxLength="50"></asp:TextBox>
                        </td>
                        <td>

                            <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"
                                ControlToValidate="txtMobile" ErrorMessage="Duration can only consist of numberss"
                                ValidationExpression="^\d+$" Display="None"></asp:RegularExpressionValidator>

                        </td>

                    </tr>

                    <tr>
                        <td class="style1">
                            <strong>Cost:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtcost" placeholder="Cost" onkeypress="return isNumberKey(event)" runat="server"
                                Width="218px" MaxLength="50"></asp:TextBox>
                        </td>
                        <td>

                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                                ControlToValidate="txtcost" ErrorMessage="Cost can only consist of numberss"
                                ValidationExpression="^\d+$" Display="None"></asp:RegularExpressionValidator>

                        </td>



                    </tr>

                </table>
           


                        <tr>
                            <td colspan="3">
                                <asp:ImageButton ID="btnNew" runat="server" Height="80px"
                                    ImageUrl="~/images/new.gif" onclick="btnNew_Click" Width="80px"
                                    CausesValidation="False" />
                                <asp:ImageButton ID="btnModify" runat="server" Height="80px"
                                    ImageUrl="~/images/edit.gif" Width="80px" onclick="btnModify_Click"
                                    CausesValidation="False" />
                                <asp:ImageButton ID="btnSave" runat="server" Height="80px"
                                    ImageUrl="~/images/save-file.gif" Width="80px" onclick="btnSave_Click" />
                                <asp:ImageButton ID="btnRemove" runat="server" Height="80px"
                                    ImageUrl="~/images/remove1.gif" Width="80px" onclick="btnRemove_Click"
                                    CausesValidation="False" />
                                <asp:ImageButton ID="btnCancel" runat="server" Height="80px"
                                    ImageUrl="~/images/cancel.gif" onclick="btnCancel_Click" Width="80px"
                                    CausesValidation="False" />
                            </td>
                        </tr>
                    </div>
                    <div class="part2">
                        <div class="grid-wrapper">
                            <table style="width: 100%;">

                        <tr>
                            <td colspan="3">
                                <asp:GridView ID="GridView1" runat="server" CellPadding="4" CssClass="trainer-grid" Width="686px"
                                    onselectedindexchanged="GridView1_SelectedIndexChanged" >
                                    <FooterStyle BackColor="#FFFFCC" ForeColor="#330099" />
                                    <RowStyle BackColor="White" ForeColor="#330099" />
                                    <Columns>
                                        <asp:CommandField ButtonType="Button" ShowSelectButton="True">
                                            <ControlStyle BackColor="#0099FF" Font-Bold="True" ForeColor="White" />
                                        </asp:CommandField>
                                    </Columns>
                                   
                                </asp:GridView>
                            </td>
                        </tr>

                        <tr>
                            <td colspan=4 class="style6">&nbsp;
                                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                                    ShowSummary="False" />
                            </td>
                        </tr>

                    </table>
                </div>
            </div>
        </div>

    </asp:Content>