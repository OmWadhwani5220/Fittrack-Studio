<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true"
    CodeBehind="TrainerDetails.aspx.cs" Inherits="applefitnessclub.WebForm3" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <link rel="stylesheet" href="assets/css/adminPagesLook.css">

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

        <div class="title">Trainer Details</div>
        <div class="spacer"></div>


        <div class="main11">
            <div class="part1">
                <table style="width:100%;">
                    <tr>
                        <td class="style1">
                            <strong>Id:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="lblid" placeholder="Id" runat="server" Width="218px" MaxLength="50"
                                ReadOnly="true"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                ControlToValidate="txtname" Display="None" ErrorMessage="Enter your name">
                            </asp:RequiredFieldValidator>
                        </td>

                    </tr>
                    <tr>
                        <td class="style1">
                            <strong>Name:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtname" placeholder="Name" onkeypress="return isCharKey(event)"
                                runat="server" Width="218px" MaxLength="50"></asp:TextBox>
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
                            <strong>Gender:</strong>
                        </td>
                        <td class="style4">
                            <asp:DropDownList ID="DropDownListdept" runat="server">
                                <asp:ListItem>Male</asp:ListItem>
                                <asp:ListItem>Female</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td class="style1">
                            <strong>Email-id:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtemail" placeholder="Email-id" runat="server" Width="218px"
                                ontextchanged="txtemail_TextChanged" MaxLength="50"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                ErrorMessage="Enter email-id" ControlToValidate="txtemail" Display="None">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                                ErrorMessage="Enter correct email-id" ControlToValidate="txtemail" Display="None"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">
                            </asp:RegularExpressionValidator>
                        </td>

                    </tr>





                    <tr>
                        <td class="style1">
                            <strong>Mobile:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtMobile" placeholder="Mobile Number"
                                onkeypress="return isNumberKey(event)" runat="server" Width="218px" MaxLength="10">
                            </asp:TextBox>
                        </td>
                        <td>

                            <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"
                                ControlToValidate="txtMobile" ErrorMessage="Mobile No. can only consist of numberss"
                                ValidationExpression="^[0-9]{10}$" Display="None"></asp:RegularExpressionValidator>

                        </td>

                    </tr>
                    <tr>
                        <td class="style1">
                            <strong>Full Address:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtadd" placeholder="Full Address" TextMode="MultiLine" runat="server"
                                Width="218px" Height="54px" MaxLength="500"></asp:TextBox>
                        </td>
                        <td>

                        </td>

                    </tr>
                    <tr>
                        <td class="style1">
                            <strong>City:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtcity" placeholder="City" onkeypress="return isCharKey(event)"
                                runat="server" Width="218px" MaxLength="50"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                                ControlToValidate="txtcity" Display="None" ErrorMessage="Enter your City">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator7" runat="server"
                                ControlToValidate="txtcity" ErrorMessage="City can consist of only alphabets."
                                ValidationExpression="^[A-Za-z ]+$" Display="None"></asp:RegularExpressionValidator>
                        </td>

                    </tr>
                    <tr>
                        <td class="style1">
                            <strong>State:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtState" placeholder="State" runat="server"
                                onkeypress="return isCharKey(event)" Width="218px" MaxLength="50"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server"
                                ControlToValidate="txtState" Display="None" ErrorMessage="Enter your State">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator9" runat="server"
                                ControlToValidate="txtState" ErrorMessage="State can consist of only alphabets."
                                ValidationExpression="^[A-Za-z ]+$" Display="None"></asp:RegularExpressionValidator>

                        </td>

                    </tr>

                    <tr>
                        <td class="style1">
                            <strong>Landmark:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtLandmark" placeholder="Landmark" runat="server" Width="218px"
                                MaxLength="50"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server"
                                ControlToValidate="txtLandmark" Display="None" ErrorMessage="Enter your Landmark">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator10" runat="server"
                                ControlToValidate="txtLandmark" ErrorMessage="Landmark can consist of only alphabets."
                                ValidationExpression="^[A-Za-z ]+$" Display="None"></asp:RegularExpressionValidator>

                        </td>

                    </tr>

                    <tr>
                        <td class="style1">
                            <strong>PT Cost:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtpt" placeholder="PT Cost" onkeypress="return isNumberKey(event)"
                                runat="server" Width="218px" MaxLength="50"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server"
                                ErrorMessage="Enter PT Cost" ControlToValidate="txtpt" Display="None">
                            </asp:RequiredFieldValidator>

                        </td>

                    </tr>




                    </tr>




                    <tr>
                        <td colspan="3">
                            <asp:ImageButton ID="btnNew" runat="server" Height="80px" ImageUrl="~/images/new.gif"
                                onclick="btnNew_Click" Width="80px" CausesValidation="False" />
                            <asp:ImageButton ID="btnModify" runat="server" Height="80px" ImageUrl="~/images/edit.gif"
                                Width="80px" onclick="btnModify_Click" CausesValidation="False" />
                            <asp:ImageButton ID="btnSave" runat="server" Height="80px" ImageUrl="~/images/save-file.gif"
                                Width="80px" onclick="btnSave_Click" />
                            <asp:ImageButton ID="btnRemove" runat="server" Height="80px" ImageUrl="~/images/remove1.gif"
                                Width="80px" onclick="btnRemove_Click" CausesValidation="False" />
                            <asp:ImageButton ID="btnCancel" runat="server" Height="80px" ImageUrl="~/images/cancel.gif"
                                onclick="btnCancel_Click" Width="80px" CausesValidation="False" />
                        </td>
                    </tr>
                </table>
            </div>
            <div class="part2">
                <div class="grid-wrapper">
                    <table style="width: 100%;">
                        <tr>
                            <td colspan="3">
                                <asp:GridView ID="GridView1" runat="server" CellPadding="4" Width="100%"
                                    onselectedindexchanged="GridView1_SelectedIndexChanged" CssClass="trainer-grid">
                                    <Columns>
                                        <asp:CommandField ButtonType="Button" ShowSelectButton="True">
                                            <ControlStyle BackColor="#0099FF" Font-Bold="True" ForeColor="White" />
                                        </asp:CommandField>
                                    </Columns>
                                </asp:GridView>
                            </td>
                        </tr>

                        <tr>
                            <td colspan="3" class="style6">
                                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                                    ShowSummary="False" />
                            </td>
                        </tr>
                    </table>
                </div>
            </div>

        </div>



    </asp:Content>