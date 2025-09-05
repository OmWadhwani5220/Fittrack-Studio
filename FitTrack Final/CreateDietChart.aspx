<%@ Page Title="" Language="C#" MasterPageFile="~/Trainer.Master" AutoEventWireup="true"
    CodeBehind="CreateDietChart.aspx.cs" Inherits="applefitnessclub.WebForm21" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <link rel="stylesheet" href="assets/css/adminPagesLook.css">
        <style>
    
            .main11 {
                display: flex;
                justify-content: center;
                align-items: center;
            }
                    </style>
        <div class="title">Diet Chart</div>
        <div class="spacer"></div>
        <div class="main11">
            <div class="part1">
                <table style="width:100%;">

                    <tr>
                        <td class="style1">
                            <strong>Select Member:</strong>
                        </td>
                        <td class="style4">
                            <asp:DropDownList ID="ddlmember" runat="server"></asp:DropDownList>
                        </td>
                        <td>


                        </td>
                    <tr>
                        <td colspan=3>&nbsp;</td>
                    </tr>
                    </tr>

                    <tr>
                        <td class="style1">
                            <strong>Select Month:</strong>
                        </td>
                        <td class="style4">
                            <asp:DropDownList ID="ddlmonth" runat="server"
                                OnSelectedIndexChanged="ddlmonth_SelectedIndexChanged">
                                <asp:ListItem>January</asp:ListItem>
                                <asp:ListItem>February</asp:ListItem>
                                <asp:ListItem>March</asp:ListItem>
                                <asp:ListItem>April</asp:ListItem>
                                <asp:ListItem>May</asp:ListItem>
                                <asp:ListItem>June</asp:ListItem>
                                <asp:ListItem>July</asp:ListItem>
                                <asp:ListItem>August</asp:ListItem>
                                <asp:ListItem>September</asp:ListItem>
                                <asp:ListItem>October</asp:ListItem>
                                <asp:ListItem>November</asp:ListItem>
                                <asp:ListItem>December</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>


                        </td>
                    <tr>
                        <td colspan=3>&nbsp;</td>
                    </tr>
                    </tr>

                    <tr>
                        <td class="style1">
                            <strong>Select Year:</strong>
                        </td>
                        <td class="style4">
                            <asp:DropDownList ID="ddlyear" runat="server">
                               
                                <asp:ListItem>2025</asp:ListItem>
                                <asp:ListItem>2026</asp:ListItem>
                                <asp:ListItem>2027</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>


                        </td>
                    <tr>
                        <td colspan=3>&nbsp;</td>
                    </tr>
                    </tr>
                    <tr>
                        <td class="style1">
                            <strong>Monday:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtmonday" placeholder="Monday" runat="server" TextMode="MultiLine" Rows="3" Width="220px" MaxLength="55"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                                ControlToValidate="txtmonday" Display="None" ErrorMessage="Enter Monday Desc">
                            </asp:RequiredFieldValidator>

                        </td>
                    <tr>
                        <td colspan=3>&nbsp;</td>
                    </tr>
                    </tr>

                    <tr>
                        <td class="style1">
                            <strong>Tuesday:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txttue" placeholder="Tuesday" TextMode="MultiLine" Rows="3"  runat="server" Width="218px" MaxLength="55"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                ControlToValidate="txttue" Display="None" ErrorMessage="Enter Tuesday Desc">
                            </asp:RequiredFieldValidator>

                        </td>
                    <tr>
                        <td colspan=3>&nbsp;</td>
                    </tr>
                    </tr>

                    <tr>
                        <td class="style1">
                            <strong>Wednesday:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtwed" placeholder="Wednesday"  TextMode="MultiLine" Rows="3" runat="server" Width="218px" MaxLength="55"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                ControlToValidate="txtwed" Display="None" ErrorMessage="Enter Wed Desc">
                            </asp:RequiredFieldValidator>

                        </td>
                    <tr>
                        <td colspan=3>&nbsp;</td>
                    </tr>
                    </tr>

                    <tr>
                        <td class="style1">
                            <strong>Thursday:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtthu" placeholder="Thursday" TextMode="MultiLine" Rows="3"  runat="server" Width="218px" MaxLength="55"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                                ControlToValidate="txtthu" Display="None" ErrorMessage="Enter Thursday Desc">
                            </asp:RequiredFieldValidator>

                        </td>
                    <tr>
                        <td colspan=3>&nbsp;</td>
                    </tr>
                    </tr>

                    <tr>
                        <td class="style1">
                            <strong>Friday:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtfri" placeholder="Friday" TextMode="MultiLine" Rows="3"  runat="server" Width="218px" MaxLength="55"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                                ControlToValidate="txtfri" Display="None" ErrorMessage="Enter Friday Desc">
                            </asp:RequiredFieldValidator>

                        </td>
                    <tr>
                        <td colspan=3>&nbsp;</td>
                    </tr>
                    </tr>




                    <tr>
                        <td class="style1">
                            <strong>Saturday:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtsat" placeholder="Saturday" TextMode="MultiLine" Rows="3"  runat="server" Width="218px" MaxLength="55"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                                ControlToValidate="txtsat" Display="None" ErrorMessage="Enter Sat Desc">
                            </asp:RequiredFieldValidator>

                        </td>
                    <tr>
                        <td colspan=3>&nbsp;</td>
                    </tr>
                    </tr>


                    <tr>
                        <td class="style1">
                            <strong>Sunday:</strong>
                        </td>
                        <td class="style4">
                            <asp:TextBox ID="txtsun" placeholder="Sunday" TextMode="MultiLine" Rows="3"  runat="server" Width="218px" MaxLength="55"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server"
                                ControlToValidate="txtsun" Display="None" ErrorMessage="Enter Sunday Desc">
                            </asp:RequiredFieldValidator>

                        </td>
                    <tr>
                        <td colspan=3>&nbsp;</td>
                    </tr>
                    </tr>





                    <tr>
                        <td colspan="3">
                            <asp:ImageButton ID="btnSave" runat="server" Height="80px" ImageUrl="~/images/submit.gif"
                                Width="80px" onclick="btnSave_Click" />
                        </td>
                    </tr>

                </table>
            </div>
        </div>
    
    </asp:Content>