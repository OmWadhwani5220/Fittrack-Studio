<%@ Page Title="" Language="C#" MasterPageFile="~/Member.Master" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="applefitnessclub.WebForm19" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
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
    <div style="width: 450px; margin: 20px auto; padding: 20px; border: 1px solid #000; background-color: #f9f9f9; border-radius: 8px;">
        <table style="width: 100%; color: #000; border-collapse: collapse;">
            <tr>
                <td style="font-weight: bold; width: 40%; padding: 8px;">Customer ID</td>
                <td style="padding: 8px;">
                    <asp:Label ID="lblcid" runat="server" Font-Bold="True" ForeColor="Black"></asp:Label>
                </td>
            </tr>
            <tr>
                <td style="font-weight: bold; padding: 8px;">Renew ID</td>
                <td style="padding: 8px;">
                    <asp:Label ID="lblorderid" runat="server" Font-Bold="True" ForeColor="Black"></asp:Label>
                </td>
            </tr>
            <tr>
                <td style="font-weight: bold; padding: 8px;">Total Amount</td>
                <td style="padding: 8px;">
                    <asp:Label ID="lbltotalamt" runat="server" Font-Bold="True" ForeColor="Black"></asp:Label>
                </td>
            </tr>
            <tr>
                <td style="font-weight: bold; padding: 8px;">Mode Of Payment</td>
                <td style="padding: 8px;">
                    <asp:DropDownList ID="DdlMode" runat="server" AutoPostBack="True" Height="30px" Width="100%">
                        <asp:ListItem>Master Card</asp:ListItem>
                        <asp:ListItem>VISA</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td style="font-weight: bold; padding: 8px;">Card No:</td>
                <td style="padding: 8px; display: flex; gap: 5px;">
                    <asp:TextBox ID="txtn1" runat="server" MaxLength="4" Width="50px" onkeypress="return isNumberKey(event)"></asp:TextBox>
                    <asp:TextBox ID="txtn2" runat="server" MaxLength="4" Width="50px" onkeypress="return isNumberKey(event)"></asp:TextBox>
                    <asp:TextBox ID="txtn3" runat="server" MaxLength="4" Width="50px" onkeypress="return isNumberKey(event)"></asp:TextBox>
                    <asp:TextBox ID="txtn4" runat="server" MaxLength="4" Width="50px" onkeypress="return isNumberKey(event)"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td style="padding: 8px;">Expiry Date:</td>
                <td style="padding: 8px; display: flex; align-items: center; gap: 10px;">
                    <asp:DropDownList ID="Ddlmonth" runat="server" Height="30px" Width="60px">
                        <asp:ListItem>1</asp:ListItem>
                        <asp:ListItem>2</asp:ListItem>
                        <asp:ListItem>3</asp:ListItem>
                        <asp:ListItem>4</asp:ListItem>
                        <asp:ListItem>5</asp:ListItem>
                        <asp:ListItem>6</asp:ListItem>
                        <asp:ListItem>7</asp:ListItem>
                        <asp:ListItem>8</asp:ListItem>
                        <asp:ListItem>9</asp:ListItem>
                        <asp:ListItem>10</asp:ListItem>
                        <asp:ListItem>11</asp:ListItem>
                        <asp:ListItem>12</asp:ListItem>
                    </asp:DropDownList> 
                    <span>Month</span>
                    <asp:DropDownList ID="Ddlyear" runat="server" Height="30px" Width="80px"></asp:DropDownList> 
                    <span>Year</span>
                </td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center; padding: 10px;">
                    <asp:Label ID="lblerror" runat="server" Font-Bold="True" ForeColor="Red"></asp:Label>
                </td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center; padding-top: 10px;">
                    <asp:ImageButton ID="btnbook" runat="server" ImageUrl="~/images/pay-now.png"
                        style="width: 150px; height: 60px;" onclick="btnbook_Click" />
                </td>
            </tr>
        </table>
    </div>
    
    
    
    

</asp:Content>

