<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Treport.aspx.cs"
    Inherits="applefitnessclub.WebForm25" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <link rel="stylesheet" href="assets/css/adminPagesLook.css">
        <style>
            .main11 {
                display: flex;
                justify-content: center;
                align-items: center;
            }
            
        </style>
     
     <style>
    /* Main Container */
    .search-container {
        display: flex;
        align-items: center;
        justify-content: space-between;
        background: #fff;
        padding: 10px 15px;
        border-radius: 10px;
        box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1); /* Soft shadow */
        max-width: 800px;
        margin: 20px auto;
    }

    /* Dropdown Section */
    .dropdown-container {
        flex: 1;
        display: flex;
        align-items: center;
    }

    .styled-dropdown {
        padding: 10px;
        border-radius: 5px;
        border: none;
        font-size: 14px;
        background-color: #f4f4f4;
        cursor: pointer;
        outline: none;
        width: 100%;
        max-width: 150px;
        transition: background 0.3s ease;
    }

    .styled-dropdown:hover {
        background-color: #e0e0e0;
    }

    /* Search Box & Button Section */
    .search-box-container {
        display: flex;
        align-items: center;
        gap: 10px;
        flex: 2;
        justify-content: flex-end;
    }

    .styled-search {
        padding: 10px;
        border: none;
        border-radius: 5px;
        font-size: 14px;
        background-color: #f4f4f4;
        width: 250px;
        outline: none;
        transition: background 0.3s ease;
    }

    .styled-search:focus {
        background-color: #e0e0e0;
        box-shadow: 0px 0px 6px rgba(0, 0, 0, 0.15);
    }

    .styled-button {
        background-color: #ff1313;
        width: fit-content;
        color: white;
        border: none;
        padding: 10px 15px;
        border-radius: 5px;
        cursor: pointer;
        font-size: 14px;
        transition: all 0.3s ease-in-out;
        font-weight: bold;
        box-shadow: 0px 4px 6px rgba(255, 19, 19, 0.3);
    }

    .styled-button:hover {
        background-color: #cc1010;
        box-shadow: 0px 4px 8px rgba(255, 19, 19, 0.5);
    }

    /* Responsive Design */
    @media screen and (max-width: 768px) {
        .search-container {
            flex-direction: column;
            align-items: stretch;
            gap: 10px;
        }

        .search-box-container {
            justify-content: space-between;
        }

        .styled-search {
            width: 100%;
        }

        .styled-button {
            width: 100px;
        }
    }
</style>

    
    
    
        
        <div class="title">Trainer Reports</div>
        <div class="search-container">
            <!-- Left Section: Dropdown -->
            <div class="dropdown-container">
                <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" CssClass="styled-dropdown"
                    OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged">
                    <asp:ListItem Selected="True">All</asp:ListItem>
                    <asp:ListItem Value="MemberWises">Member Wises</asp:ListItem>
                </asp:DropDownList>
            </div>
        
            <!-- Right Section: Search Box & Button -->
            <div class="search-box-container">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="styled-search" placeholder="Search by Name or Email"></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="styled-button" OnClick="btnSearch_Click" />
            </div>
        </div>
        

        <div class="part1" style="width: 100%;">

            <asp:GridView ID="GridView1" runat="server" CssClass="trainer-grid" Width="100%" AutoGenerateColumns="False">
                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="Id" SortExpression="Id" />
                    <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                    <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                    <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
                    <asp:BoundField DataField="Address" HeaderText="Address" SortExpression="Address" />
                    <asp:BoundField DataField="Mobile" HeaderText="Mobile" SortExpression="Mobile" />
                    <asp:BoundField DataField="ptcost" HeaderText="ptcost" SortExpression="ptcost" />
                </Columns>
            </asp:GridView>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:appleConnectionString9 %>"
                SelectCommand="SELECT [Id], [Name], [Email], [Gender], [Address], [Mobile], [ptcost] FROM [trainer]">
            </asp:SqlDataSource>

            <br />
            <asp:GridView ID="GridView2" runat="server" CssClass="trainer-grid" Width="100%" AutoGenerateColumns="False"
    DataSourceID="SqlDataSource2">
    <Columns>
        <asp:BoundField DataField="Id" HeaderText="Trainer Id" SortExpression="Id" />
        <asp:BoundField DataField="TrainerName" HeaderText="Trainer Name" SortExpression="TrainerName" />
        <asp:BoundField DataField="TrainerEmail" HeaderText="Trainer Email" SortExpression="TrainerEmail" />
        <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
        <asp:BoundField DataField="Address" HeaderText="Address" SortExpression="Address" />
        <asp:BoundField DataField="Mobile" HeaderText="Mobile" SortExpression="Mobile" />
        <asp:BoundField DataField="ptcost" HeaderText="PT Cost" SortExpression="ptcost" />
        <asp:BoundField DataField="MemberName" HeaderText="Member Name" SortExpression="MemberName" />
        <asp:BoundField DataField="MemberEmail" HeaderText="Member Email" SortExpression="MemberEmail" />
    </Columns>
</asp:GridView>


<asp:SqlDataSource ID="SqlDataSource2" runat="server"
    ConnectionString="<%$ ConnectionStrings:appleConnectionString9 %>" 
    SelectCommand="SELECT t.Id, t.Name AS TrainerName, t.Email AS TrainerEmail, 
               t.Gender, t.Address, t.Mobile, t.ptcost, 
               m.Name AS MemberName, m.Email AS MemberEmail 
        FROM [fittrack].[dbo].[renew] r 
        INNER JOIN [fittrack].[dbo].[Member] m ON r.emailid = m.Email 
        INNER JOIN [fittrack].[dbo].[trainer] t ON r.tname = t.Name 
        WHERE r.tname != 'Select';">
</asp:SqlDataSource>


            <div style="text-align: center;">
                <asp:Button ID="Button1" runat="server" style="width: fit-content; background-color: #FF1313;  "
                    Class="primary-btn btn f-center submit--btn" OnClick="Button1_Click" Text="Export to PDF" />
            </div>
        </div>

    </asp:Content>