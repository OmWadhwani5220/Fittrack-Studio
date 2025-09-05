    <%@ Page Title="" Language="C#" MasterPageFile="~/FirstMaster.Master" AutoEventWireup="true" CodeBehind="WebForm3.aspx.cs" Inherits="FitTrack_Final.WebForm3" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/aos/2.3.4/aos.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
        <script src="https://cdnjs.cloudflare.com/ajax/libs/aos/2.3.4/aos.js"></script>
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: #f4f4f4;
            }

            .about-hero {
                height: 70vh;
                background: url('Images/Mainphoto.jpg') no-repeat center center/cover;
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
                color: white;
                position: relative;
                overflow: hidden;
            }

            .about-hero::before {
                content: "";
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.5);
            }

            .hero-text {
                position: relative;
                z-index: 2;
                font-size: 44px;
                font-weight: bold;
                opacity: 0;
                transform: translateY(20px);
                transition: all 1s ease-in-out;
            }

            .services-area {
    padding: 100px 0;
    background: #fff;
    text-align: center;
}

.services-area h1 {
    font-size: 36px;
    color: #222;
    margin-bottom: 40px;
}

.single-cat {
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s, box-shadow 0.3s, background 0.3s;
    position: relative;
    overflow: hidden;
    margin-bottom: 30px;
}

.single-cat:hover {
    transform: scale(1.05);
    box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.3);
    background: rgba(254, 19, 19,0.5)
}

.single-cat::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 5px;
    background: linear-gradient(to right, #ff1e1e, #ff7e7e);
    animation: moveBar 2s infinite linear;
}

@keyframes moveBar {
    0% { left: -100%; }
    100% { left: 100%; }
}

.single-cat h1 {
    color: #ff1e1e;
    font-size: 22px;
    margin-bottom: 10px;
}

.single-cat p {
    color: #555;
    font-size: 16px;
}

@media (max-width: 768px) {
    .hero-text {
        font-size: 32px;
        padding: 0 15px;
    }
}

        </style>

        <div class="about-hero">
            <h1 class="hero-text animate__animated animate__fadeInDown">About Our <span class="red-text">Services</span></h1>
        </div>

        <section class="services-area" data-aos="fade-up">
            <h1>PUSH YOUR LIMITS FORWARD We Offer to you</h1>
            <div class="container">
                <div class="row">
                    <div class="col-lg-4 col-md-4 col-sm-6">
                        <div class="single-cat" data-aos="flip-left">
                            <h1>Quality Equipment</h1>
                            <p>The sea freight service has grown considerably in recent years. We spend time getting to know.</p>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-4 col-sm-6">
                        <div class="single-cat" data-aos="flip-right">
                            <h1>Personal Training</h1>
                            <p>One-on-one sessions with certified trainers to help clients reach their fitness goals faster and more effectively.</p>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-4 col-sm-6">
                        <div class="single-cat" data-aos="flip-left">
                            <h1>Gym Membership</h1>
                            <p>Various membership options, including monthly, quarterly, and annual plans, to suit different customer needs.</p>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-4 col-sm-6">
                        <div class="single-cat" data-aos="flip-right">
                            <h1>Cardio Equipment</h1>
                            <p>Access a wide range of cardio equipment like treadmills, ellipticals, stationary bikes, and rowing machines.</p>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-4 col-sm-6">
                        <div class="single-cat" data-aos="flip-left">
                            <h1>Strength Training</h1>
                            <p>Free weights, resistance machines, and powerlifting equipment to help clients build strength and muscle mass.</p>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-4 col-sm-6">
                        <div class="single-cat" data-aos="flip-right">
                            <h1>Massage Therapy</h1>
                            <p>Post-workout recovery services, including massages, to help clients relax and reduce muscle tension.</p>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-4 col-sm-6">
                        <div class="single-cat" data-aos="flip-left">
                            <h1>Locker Room & Shower Facilities</h1>
                            <p>Clean and secure lockers, showers, and changing rooms for convenience and comfort.</p>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-4 col-sm-6">
                        <div class="single-cat" data-aos="flip-right">
                            <h1>Sauna</h1>
                            <p>A dry heat therapy that helps with muscle relaxation, detoxification, and improved circulation. Perfect for post-workout recovery.</p>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-4 col-sm-6">
                        <div class="single-cat" data-aos="flip-left">
                            <h1>Steam Bath</h1>
                            <p>Similar to the sauna, but using moist heat to help open pores, relax muscles, and aid in detoxifying the body.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        

        <script>
            $(document).ready(function() {
                $(".hero-text").css({ "opacity": 1, "transform": "translateY(0)" });
            });
            AOS.init({ duration: 1200 });
        </script>
        
    </asp:Content>
