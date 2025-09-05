<%@ Page Title="" Language="C#" MasterPageFile="~/FirstMaster.Master" AutoEventWireup="true"
  CodeBehind="Aboutus.aspx.cs" Inherits="applefitnessclub.WebForm11" %>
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
      animation: fadeIn 2s ease-in-out;
    }

    @keyframes fadeIn {
      from { opacity: 0; }
      to { opacity: 1; }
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

    .about-content {
      max-width: 1200px;
      margin: 60px auto;
      padding: 0 20px;
      text-align: center;
    }

    .section-title {
      font-size: 36px;
      color: #222;
      margin-bottom: 20px;
    }

    .red-text {
      color: #ff1e1e;
    }

    .about-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 30px;
      margin-top: 40px;
    }

    .about-card {
      background: white;
      padding: 25px;
      border-radius: 12px;
      box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.1);
      transition: transform 0.3s, box-shadow 0.3s;
      position: relative;
      overflow: hidden;
      cursor: pointer;
    }

    .about-card:hover {
      transform: scale(1.05);
      box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.3);
      background: rgba(255, 30, 30, 0.1);
    }

    .about-card::before {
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

    .about-card h3 {
      color: #ff1e1e;
      margin-bottom: 10px;
      font-size: 22px;
    }

    .about-card p {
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
    <h1 class="hero-text animate__animated animate__fadeInDown">About Our <span class="red-text">Fitness Journey</span></h1>
  </div>

  <div class="about-content" data-aos="fade-up">
    <h2 class="section-title">Transform Your Life With <span class="red-text">Expert Guidance</span></h2>
    <p>Welcome to our fitness community! We are dedicated to helping you achieve your fitness goals through expert guidance, modern training techniques, and a supportive community.</p>

    <div class="about-grid">
      <div class="about-card" data-aos="flip-left">
        <h3>Our Mission</h3>
        <p>Providing expert fitness guidance and support to help individuals achieve their dream physique with sustainable and personalized training programs.</p>
      </div>
      <div class="about-card" data-aos="flip-right">
        <h3>Our Approach</h3>
        <p>We combine innovative training techniques with proven methods to create customized fitness programs that deliver lasting results.</p>
      </div>
      <div class="about-card" data-aos="flip-left">
        <h3>Expert Training</h3>
        <p>Our certified trainers use years of experience to guide you with proper form, technique, and effective training routines.</p>
      </div>
      <div class="about-card" data-aos="flip-right">
        <h3>Community Support</h3>
        <p>Be part of a motivating fitness community where members inspire and support each other in their fitness journey.</p>
      </div>
    </div>
  </div>

  <script>
    $(document).ready(function() {
      $(".hero-text").css({ "opacity": 1, "transform": "translateY(0)" });
    });
    AOS.init({ duration: 1200 });
  </script>
  </asp:Content>