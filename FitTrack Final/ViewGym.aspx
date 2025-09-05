<%@ Page Title="" Language="C#" MasterPageFile="~/FirstMaster.Master" AutoEventWireup="true"
    CodeBehind="ViewGym.aspx.cs" Inherits="FitTrack_Final.WebForm2" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


        <script src="https://unpkg.com/@tailwindcss/browser@4"></script>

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

            .section-title {
                font-size: 42px;
                margin-bottom: 0px;
                text-transform: uppercase;
                color: white;
            }

            .red-text {
                color: #ff1e1e;
                font-size: 32px;
                font-weight: 700;
                margin-bottom: 24px;
            }
        </style>
        <style>
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }
    
            body {
                font-family: 'Arial', sans-serif;
                line-height: 1.6;
                color: #333;
                background-color: #f4f4f4;
            }
    
            main {
                max-width: 1200px;
                margin: 2rem auto;
                padding: 1rem;
            }
    
            .gallery {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 1.5rem;
            }
    
            .gallery-item {
                position: relative;
                overflow: hidden;
                border-radius: 10px;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
                transition: transform 0.3s ease;
            }
    
            .gallery-item:hover {
                transform: scale(1.05);
            }
    
            .gallery-item img {
                width: 100%;
                height: 300px;
                object-fit: cover;
                display: block;
                transition: transform 0.3s ease;
            }
    
            .gallery-item:hover img {
                transform: scale(1.1);
            }
    
            .overlay {
                position: absolute;
                bottom: 0;
                left: 0;
                right: 0;
                background-color: rgba(0, 0, 0, 0.7);
                overflow: hidden;
                width: 100%;
                height: 0;
                transition: height 0.3s ease;
            }
    
            .gallery-item:hover .overlay {
                height: 100%;
            }
    
            .overlay h3 {
                color: #fff;
                font-size: 1.2rem;
                position: absolute;
                top: 50%;
                left: 50%;
                transform: translate(-50%, -50%);
                text-align: center;
                width: 100%;
            }
        </style>
    

        <div class="about-hero">
            <h1 class="section-title">About Our <span class="red-text">Visual Story</span></h1>
        </div>

        <main>
            <section id="gallery">
                <h2 style="text-align: center; margin-bottom: 2rem; color: #333; font-size: 2.5rem;">Our Facilities</h2>
                <div class="gallery">
                    <div class="gallery-item">
                        <img src="assets/img/gallery/dumble.jpg " alt="Weight Room">
                        <div class="overlay"><h3>Weight Room</h3></div>
                    </div>
                    <div class="gallery-item">
                        <img src="assets/img/gallery/cardioarea.jpg" alt="Cardio Area">
                        <div class="overlay"><h3>Cardio Area</h3></div>
                    </div>
                    <div class="gallery-item">
                        <img src="assets/img/gallery/yogaAre.jpg" alt="Yoga Studio">
                        <div class="overlay"><h3>Yoga Studio</h3></div>
                    </div>
                    <div class="gallery-item">
                        <img src="assets/img/gallery/swimming1.jpg" alt="Swimming Pool">
                        <div class="overlay"><h3>Swimming Pool</h3></div>
                    </div>
                    <div class="gallery-item">
                        <img src="assets/img/gallery/locker.jpg" alt="Locker Room">
                        <div class="overlay"><h3>Locker Room</h3></div>
                    </div>
                    <div class="gallery-item">
                        <img src="assets/img/gallery/sauna.jpg" alt="Sauna">
                        <div class="overlay"><h3>Sauna</h3></div>
                    </div>
                </div>
            </section>
        </main>
    



    </asp:Content>