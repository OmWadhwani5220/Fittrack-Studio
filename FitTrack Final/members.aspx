<%@ Page Title="" Language="C#" MasterPageFile="~/Trainer.Master" AutoEventWireup="true" CodeBehind="members.aspx.cs"
    Inherits="applefitnessclub.WebForm20" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <link rel="stylesheet" href="assets/css/adminPagesLook.css">
        <style>
            .main11 {
                display: flex;
                justify-content: center;
                align-items: center;
            }
        </style>
        <div class="title">Members</div>
        <div class="spacer"></div>

        <div class="part1" style="width: 100%;">
            <asp:GridView ID="GridView1" runat="server" CssClass="trainer-grid"
                OnSelectedIndexChanged="GridView1_SelectedIndexChanged" >
                
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"></asp:SqlDataSource>
        </div>
        <br />
            <div style="text-align: center;">
                <asp:Button ID="Button1" runat="server" style="width: fit-content; background-color: #FF1313;  "
                    Class="primary-btn btn f-center submit--btn" OnClick="Button1_Click" Text="Export to PDF" />
            </div>
    </asp:Content>