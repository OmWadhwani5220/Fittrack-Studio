<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true"
    CodeBehind="ContactUsView.aspx.cs" Inherits="FitTrack_Final.WebForm4" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <link rel="stylesheet" href="assets/css/adminPagesLook.css">
        <style>
            .main11 {
                display: flex;
                justify-content: center;
                align-items: center;
            }
        </style>
        <div class="title">contactUs</div>
        <div class="spacer"></div>

        <div class="part1" style="width: 100%;">

            <asp:GridView ID="GridView1" runat="server" CssClass="trainer-grid" AutoGenerateColumns="False" DataKeyNames="id"
                DataSourceID="SqlDataSource1">

                <Columns>
                    <asp:BoundField DataField="id" HeaderText="id" ReadOnly="True" SortExpression="id" />
                    <asp:BoundField DataField="name" HeaderText="name" SortExpression="name" />
                    <asp:BoundField DataField="email" HeaderText="email" SortExpression="email" />
                    <asp:BoundField DataField="phoneno" HeaderText="phoneno" SortExpression="phoneno" />
                    <asp:BoundField DataField="message" HeaderText="message" SortExpression="message" />
                </Columns>
            </asp:GridView>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [contactUs]">
            </asp:SqlDataSource>
            <br />
            <div style="text-align: center;">
                <asp:Button ID="Button1" runat="server" style="width: fit-content; background-color: #FF1313;  "
                    Class="primary-btn btn f-center submit--btn" OnClick="Button1_Click" Text="Export to PDF" />
            </div>
        </div>

    </asp:Content>