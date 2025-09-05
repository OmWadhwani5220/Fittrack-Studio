<%@ Page Title="" Language="C#" MasterPageFile="~/Member.Master" AutoEventWireup="true" CodeBehind="ARenew.aspx.cs" Inherits="applefitnessclub.WebForm18" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-container">
            <table style="width:100%;">
    <tr>
            <td class="style1">
                &nbsp;</td>
            <td class="style4">
                <asp:Label ID="lblid" runat="server" Width="218px" Visible="False"></asp:Label>
            </td>
            <td>
             
            </td>
                <tr><td colspan=3>&nbsp;</td></tr>
        </tr>
        <tr>
            <td class="style1">
                <strong>Select Package:</strong></td>
            <td class="style4">
                <asp:DropDownList ID="ddlpackage" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlpackage_SelectedIndexChanged"></asp:DropDownList>
            </td>
            <td>
           
            </td>
                <tr><td colspan=3>&nbsp;</td></tr>
        </tr>
         <tr>
            <td class="style1">
                <strong>Duration:</strong></td>
            <td class="style4">
                <asp:TextBox ID="txtduration" Enabled="false" runat="server"></asp:TextBox>
            </td>
            <td>
           
            </td>
                <tr><td colspan=3>&nbsp;</td></tr>
        </tr>
        <tr>
            <td class="style1">
                <strong>Select Trainer:</strong></td>
            <td class="style4">
<asp:DropDownList ID="ddltrainer" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddltrainer_SelectedIndexChanged">
                    
                </asp:DropDownList>
                            </td>
            <td>
                &nbsp;</td>
                <tr><td colspan=3>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td></tr>
        </tr>
      
        <tr>
            <td class="style1">
                <strong>Total Cost:</strong></td>
            <td class="style4">
                <asp:TextBox ID="txttotal" onkeypress="return isNumberKey(event)" runat="server" Width="218px" MaxLength="50"></asp:TextBox>
            </td>
            <td>
                
            </td>
                <tr><td colspan=3>&nbsp;</td></tr>
        </tr>
         <tr>
            <td class="style1">
                <strong>Email-id:</strong></td>
            <td class="style4">
                <asp:TextBox ID="txtemail" runat="server" Width="218px" Enabled="false"
                   MaxLength="50"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                    ErrorMessage="Enter email-id" ControlToValidate="txtemail" Display="None"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                    ErrorMessage="Enter correct email-id" ControlToValidate="txtemail" 
                    Display="None" 
                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
            </td>
                
        </tr>
        <tr><td colspan=3>&nbsp;</td></tr>
        
        
        
         <tr>
            <td colspan="3" >
                
                        <asp:ImageButton ID="btnSave" runat="server" Height="80px" 
                    ImageUrl="~/images/submit.gif" Width="80px" onclick="btnSave_Click" />
                          
            </td>
        </tr>
        
        <tr>
            <td colspan="3">
                &nbsp;</td>
        </tr>

       <tr><td colspan=3 class="style6">&nbsp;<asp:ValidationSummary 
               ID="ValidationSummary1" runat="server" ShowMessageBox="True" 
               ShowSummary="False" />
           </td></tr>

    </table>
</div>

</asp:Content>
