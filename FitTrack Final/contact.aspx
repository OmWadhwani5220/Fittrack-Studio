 <%@ Page Title="" Language="C#" MasterPageFile="~/FirstMaster.Master" AutoEventWireup="true" CodeBehind="contact.aspx.cs" Inherits="applefitnessclub.WebForm13" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .about-hero {
    height: 60vh;
    background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), url('Images/Mainphoto.jpg');
    background-size: cover;
    background-position: center;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 0 20px;
}
    </style>
<link rel="stylesheet" href="assets/css/table.css">
    <script>
        function isCharKey(evt) {
            var charCode = evt.which ? evt.which : evt.keyCode;
            if ((charCode >= 65 && charCode <= 90) || (charCode >= 97 && charCode <= 122) || charCode == 32) {
                return true; 
            }
            alert("Only alphabets and spaces are allowed in the Name field!");
            return false; 
        }

        function isNumberKey(evt) {
            var charCode = evt.which ? evt.which : evt.keyCode;
            if (charCode >= 48 && charCode <= 57) {
                return true; 
            }
            alert("Only numbers are allowed in the Phone Number field!");
            return false; 
        }

    </script>
</head>
<body>
    <div class="about-hero">
        <h1 class="section-title">Contact Us <span class="red-text">Free Feel To Contact Us</span></h1>
    </div>
    <div class="form-container">
        <h2>Contact Us</h2>
        <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>

        <asp:TextBox ID="txtName" runat="server" placeholder="Your Name" style="font-size: medium ;" onkeypress="return isCharKey(event)" ></asp:TextBox>

        <asp:TextBox ID="txtEmail" runat="server" placeholder="Your Email" style="font-size: medium ;" TextMode="Email" required></asp:TextBox>

        <asp:TextBox ID="txtPhone" runat="server" placeholder="Your Phone Number" style="font-size: medium ;" TextMode="Phone" required onkeypress="return isNumberKey(event)" MaxLength="10"></asp:TextBox>

        <asp:TextBox ID="txtMessage" runat="server" placeholder="Your Message" style="font-size: medium ;"  TextMode="MultiLine" Rows="5" required></asp:TextBox>

        <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="btn-submit" OnClick="btnSubmit_Click" style="background-color: #ff1313; width: fit-content;" />
    </div>
</body>
</asp:Content>
