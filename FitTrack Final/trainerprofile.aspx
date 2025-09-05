<%@ Page Title="" Language="C#" MasterPageFile="~/Trainer.Master" AutoEventWireup="true"
    CodeBehind="trainerprofile.aspx.cs" Inherits="applefitnessclub.WebForm7" %>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
        <link rel="stylesheet" href="assets/css/adminPagesLook.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
    
            body {
                font-family: 'Inter', sans-serif;
                background-color: #f5f5f5;
                color: #333;
                line-height: 1.6;
                padding: 2rem;
            }
    
            .container-trainer {
                max-width: 800px;
                margin: 0 auto;
                background: white;
                border-radius: 20px;
                overflow: hidden;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            }
    
            .header {
                background: linear-gradient(135deg, #ff3333 0%, #cc0000 100%);
                color: white;
                padding: 2rem;
                position: relative;
            }
    
            .profile-title {
                font-size: 0.9rem;
                text-transform: uppercase;
                letter-spacing: 1px;
                margin-bottom: 1rem;
                opacity: 0.9;
            }
    
            .welcome-text {
                font-size: 2rem;
                font-weight: 700;
                margin-bottom: 1rem;
            }
    
            .profile-content {
                padding: 2rem;
            }
    
            .info-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 2rem;
            }
    
            .info-item {
                background: #f8f9fa;
                padding: 1.5rem;
                border-radius: 12px;
                transition: all 0.3s ease;
            }
    
            .info-item:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            }
    
            .info-label {
                font-size: 0.85rem;
                text-transform: uppercase;
                color: #666;
                margin-bottom: 0.5rem;
                display: flex;
                align-items: center;
                gap: 0.5rem;
            }
    
            .info-label i {
                color: #e60000;
            }
    
            .info-value {
                font-size: 1.1rem;
                font-weight: 500;
                color: #333;
            }
    
            .address-info {
                grid-column: 1 / -1;
            }
    
            @media (max-width: 768px) {
                body {
                    padding: 1rem;
                }
    
                .header {
                    padding: 1.5rem;
                }
    
                .welcome-text {
                    font-size: 1.5rem;
                }
    
                .profile-content {
                    padding: 1.5rem;
                }
    
                .info-grid {
                    gap: 1rem;
                }
            }
        </style>
<div class="container-trainer">
    <div class="header">
        <div class="profile-title">Trainer Profile</div>
        <div class="welcome-text">Welcome <asp:Label ID="lblsid" runat="server"></asp:Label></div>
    </div>

    <div class="profile-content">
        <div class="info-grid">
            <div class="info-item">
                <div class="info-label"><i class="fas fa-user"></i> Name:</div>
                <div class="info-value"><asp:Label ID="txtname" runat="server"></asp:Label></div>
            </div>

            <div class="info-item">
                <div class="info-label"><i class="fas fa-envelope"></i> Email-id:</div>
                <div class="info-value"><asp:Label ID="txtemail" runat="server"></asp:Label></div>
            </div>

            <div class="info-item">
                <div class="info-label"><i class="fas fa-map-marker-alt"></i> Full Address:</div>
                <div class="info-value"><asp:Label ID="lbladdress" runat="server"></asp:Label></div>
            </div>

            <div class="info-item">
                <div class="info-label"><i class="fas fa-city"></i> City:</div>
                <div class="info-value"><asp:Label ID="lblcity" runat="server"></asp:Label></div>
            </div>

            <div class="info-item">
                <div class="info-label"><i class="fas fa-flag"></i> State:</div>
                <div class="info-value"><asp:Label ID="lblstate" runat="server"></asp:Label></div>
            </div>

            <div class="info-item">
                <div class="info-label"><i class="fas fa-map-signs"></i> Landmark:</div>
                <div class="info-value"><asp:Label ID="lblland" runat="server"></asp:Label></div>
            </div>

            <div class="info-item">
                <div class="info-label"><i class="fas fa-phone"></i> Mobile:</div>
                <div class="info-value"><asp:Label ID="lblMobile" runat="server"></asp:Label></div>
            </div>
        </div>
    </div>
</div>



    </asp:Content>