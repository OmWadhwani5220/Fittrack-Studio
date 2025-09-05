<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Mreport.aspx.cs"
    Inherits="applefitnessclub.WebForm15" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <link rel="stylesheet" href="assets/css/adminPagesLook.css">
        <style>
            .main11 {
                display: flex;
                justify-content: center;
                align-items: center;
            }
        </style>
        <div class="title">Member Reports</div>
        <div class="spacer"></div>
        
            <div class="part1" style="width: 100%;">
                <asp:GridView ID="GridView1" runat="server" Width="100%" AutoGenerateColumns="False"
                    CssClass="trainer-grid" DataSourceID="SqlDataSource1">
                    <Columns>
                        <asp:BoundField DataField="Id" HeaderText="Id" SortExpression="Id" />
                        <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                        <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                        <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
                        <asp:BoundField DataField="Address" HeaderText="Address" SortExpression="Address" />
                        <asp:BoundField DataField="Mobile" HeaderText="Mobile" SortExpression="Mobile" />
                    </Columns>
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                    ConnectionString="<%$ ConnectionStrings:appleConnectionString10 %>"
                    SelectCommand="SELECT [Id], [Name], [Email], [Gender], [Address], [Mobile] FROM [Member]">
                </asp:SqlDataSource>

                <br />
                <div style="text-align: center;">
                    <asp:Button ID="Button1" runat="server" style="width: fit-content; background-color: #FF1313;  " Class="primary-btn btn f-center submit--btn"
                      OnClick="Button1_Click" Text="Export to PDF" />
                </div>
            </div>
       
    </asp:Content>