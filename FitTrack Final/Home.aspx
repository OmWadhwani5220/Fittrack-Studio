<%@ Page Title="" Language="C#" MasterPageFile="~/FirstMaster.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs"
  Inherits="applefitnessclub.WebForm14" %>
  <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
      .single-cat h1 {
        transition: all 0.3s ease;
      }
      -
      .single-cat:hover h1 {
        color: #ff6600;
      }

      .container-services {
        display: flex;
      }
    </style>
    <main>
      <!--? slider Area Start-->
      <div class="slider-area position-relative">
        <div class="slider-active">
          <!-- Single Slider -->
          <div class="single-slider slider-height d-flex align-items-center">
            <div class="container">
              <div class="row">
                <div class="col-xl-7 col-lg-9 col-md-8 col-sm-9">
                  <div class="hero__caption">
                    <span data-animation="fadeInLeft" data-delay="0.1s">with Abhishek Punjabi</span>
                    <h1 data-animation="fadeInLeft" data-delay="0.4s">Build Perfect body Shape for good and Healthy
                      life.</h1>
                    <a href="login.aspx" class="btn hero-btn" data-animation="fadeInLeft" data-delay="0.8s">Login</a>
                  </div>
                </div>
              </div>
            </div>
          </div>
          <!-- Single Slider -->
          <div class="single-slider slider-height d-flex align-items-center">
            <div class="container">
              <div class="row">
                <div class="col-xl-7 col-lg-9 col-md-8 col-sm-9">
                  <div class="hero__caption">
                    <span data-animation="fadeInLeft" data-delay="0.1s">with Abhishek Punjabi</span>
                    <h1 data-animation="fadeInLeft" data-delay="0.4s">Build Perfect body Shape for good and Healthy
                      life.</h1>
                    <a href="login.aspx" class="btn" data-animation="fadeInLeft" data-delay="0.8s">Login</a>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
        <!-- Video icon -->
        <div class="video-icon">
          <a class="popup-video btn-icon" href="https://www.youtube.com/watch?v=eaRQF-7hhmo"><i
              class="fas fa-play"></i></a>
        </div>
      </div>
      <!-- slider Area End-->
      <!--? About Area Start -->
      <section class="about-area section-padding30">
        <!-- Container Section Class-->
        <div class="container">
          <div class="row align-items-center">
            <div class="col-lg-6 col-md-12">
              <!-- about-img -->
              <div class="about-img ">
                <img src="assets/img/gallery/image copy.png" alt="">
              </div>
            </div>
            <div class="col-lg-6 col-md-12">
              <div class="about-caption">
                <!-- Section Tittle -->
                <div class="section-tittle section-tittle3 mb-35">
                  <span>ABOUT oUR GYM</span>
                  <h2>Build your dream body without wasting a single moment!</h2>
                </div>
                <p class="pera-top">Abhishek Design Studio delivers sophisticated, highly adaptable layouts, empowering
                  you to showcase your services with unparalleled elegance. Customize and refine to craft a seamlessly
                  distinctive and impactful presentation.</p>
                <p class="mb-65 pera-bottom">Abhishek offers meticulously engineered, multifaceted layouts, combining
                  unparalleled adaptability, ergonomic convenience, and optimized efficiency. Curate and deploy your
                  preferred configurations to achieve an impeccable presentation.</p>
                <a href="login.aspx" class="btn">Login</a>
              </div>
            </div>
          </div>
        </div>
      </section>
      <!-- About-2 Area End -->
      <!--? Services Area Start -->
      <section class="services-area pt-100 pb-150 section-bg" data-background="assets/img/gallery/section_bg01.png">
        <!--? Want To work -->
        <section class="wantToWork-area w-padding">

          <div class="container">
            <div class="row align-items-end justify-content-between">
              <div class="col-lg-6 col-md-10 col-sm-10">
                <div class="section-tittle section-tittle2">
                  <span>oUR sERVICES FOR YOU</span>
                  <h2>PUSH YOUR LIMITS FORWARD We Offer to you</h2>
                </div>
              </div>
              <div class="col-xl-2 col-lg-2 col-md-3">
                <a href="WebForm3.aspx" class="btn wantToWork-btn f-right">More Services</a>
              </div>
            </div>
          </div>
        </section>
        <!-- Want To work End -->
      <div class="container-services">
        <div class="col-lg-4 col-md-4 col-sm-6">
          <div class="single-cat single-cat2 text-center mb-50">
            <div class="cat-icon">
              <i class="flaticon-fitness"></i>
            </div>
            <div class="cat-cap">
              <h1> Quality Equipment</h1>
              <p>.Built for performance, designed for durability—our quality equipment ensures reliability and excellence every time.</p>
            </div>
          </div>
        </div>
        <div class="col-lg-4 col-md-4 col-sm-6">
          <div class="single-cat single-cat2 text-center mb-50">
            <div class="cat-icon">
              <i class="flaticon-healthcare-and-medical"></i>
            </div>
            <div class="cat-cap">
              <h1>Personal Training</h1>
              <p>One-on-one sessions with certified trainers to help clients reach their fitness goals faster and more
                effectively.</p>
            </div>
          </div>
        </div>
        <div class="col-lg-4 col-md-4 col-sm-6">
          <div class="single-cat single-cat2 text-center mb-50">
            <div class="cat-icon">
              <i class="flaticon-clock"></i>
            </div>
            <div class="cat-cap">
              <h1>Gym Membership</h1>
              <p>Various membership options, including monthly, quarterly, and annual plans, to suit different customer
                needs.</p>
            </div>
          </div>
        </div>
      </div>
        </div>
        </div>
      </section>
      <!-- Services Area End -->
      <!--? About-2 Area Start -->
      <section class="about-area2 testimonial-area section-padding30 fix">
        <div class="container">
          <div class="row align-items-center">
            <div class="col-lg-5 col-md-11 col-sm-11">
              <!-- about-img -->
              <div class="about-img2">
                <img src="Images/Trainer/image.png" alt="">
                <!-- Shape -->
                <div class="shape-qutaion d-none d-sm-block">
                  <img src="assets/img//gallery/qutaion.png" alt="">
                </div>
              </div>
            </div>
            <div class="col-lg-6 col-md-9 col-sm-9">
              <div class="about-caption">
                <!-- Section Tittle -->
                <div class="section-tittle mb-55">
                  <span>Client Feedback</span>
                  <h2>What Our Client thik about our gym</h2>
                </div>
                <!-- Testimonial Start -->
                <div class="h1-testimonial-active">
                  <!-- Single Testimonial -->
                  <div class="single-testimonial">
                    <div class="testimonial-caption">
                      <h3>Tejas Gupta</h3>
                      <p> I have been training at this gym for a few months now, and my experience has been fantastic.
                        The trainers are highly knowledgeable and supportive, always guiding me toward my fitness goals.
                        The equipment is well-maintained, and the overall environment is motivating. I especially
                        appreciate the cleanliness and hygiene standards maintained here. Would definitely recommend it
                        to anyone looking for a great workout space.</p>
                      <div class="rattiong-caption">
                        <span>Raj Thakur<span>Gym Trainer</span> </span>
                      </div>
                    </div>
                  </div>
                  <!-- Single Testimonial -->
                  <div class="single-testimonial">
                    <div class="testimonial-caption">
                      <p>Brook presents your services with flexible, convenient and cdpose layouts. You can select your
                        favorite layouts & elements for cular ts with unlimited ustomization possibilities.
                        Pixel-perfect replica;ition of thei designers ijtls intended csents your se.</p>
                      <div class="rattiong-caption">
                        <span>Jhon Smith<span>Gym Trainer</span> </span>
                      </div>
                    </div>
                  </div>
                </div>
                <!-- Testimonial End -->
              </div>
            </div>
          </div>
        </div>
      </section>
      <!-- About-2 Area End -->
      <!--? Gallery Area Start -->
      <div class="gallery-area">
        <div class="container-fluid p-0 fix">
          <div class="row">
            <div class="col-lg-6">
              <div class="box snake mb-30">
                <div class="gallery-img big-img" style="background-image: url(assets/img/gallery/dumble.jpg);"></div>
                <div class="overlay">
                  <div class="overlay-content">
                    <a href="ViewGym.aspx"><i class="ti-arrow-top-right"></i></a>
                    <h3>Best fitness gallery</h3>
                    <p>Fitness, Body</p>
                  </div>
                </div>
              </div>
            </div>
            <div class="col-lg-6">
              <div class="row">
                <div class="col-lg-6 col-md-6 col-sm-6">
                  <div class="box snake mb-30">
                    <div class="gallery-img small-img" style="background-image: url(assets/img/gallery/cardioarea.jpg);">
                    </div>
                    <div class="overlay">
                      <div class="overlay-content">
                        <a href="ViewGym.aspx"><i class="ti-arrow-top-right"></i></a>
                        <h3>Best fitness gallery</h3>
                        <p>Fitness, Body</p>
                      </div>
                    </div>
                  </div>
                </div>
                <div class="col-lg-6 col-md-6 col-sm-6">
                  <div class="box snake mb-30">
                    <div class="gallery-img small-img" style="background-image: url(assets/img/gallery/benchpress.jpg);">
                    </div>
                    <div class="overlay">
                      <div class="overlay-content">
                        <a href="ViewGym.aspx"><i class="ti-arrow-top-right"></i></a>
                        <h3>Best fitness gallery</h3>
                        <p>Fitness, Body</p>
                      </div>
                    </div>
                  </div>
                </div>
                <div class="col-lg-6 col-md-6 col-sm-6">
                  <div class="box snake mb-30">
                    <div class="gallery-img small-img" style="background-image: url(assets/img/gallery/Weightlifting.jpg);">
                    </div>
                    <div class="overlay">
                      <div class="overlay-content">
                        <a href="ViewGym.aspx"><i class="ti-arrow-top-right"></i></a>
                        <h3>Best fitness gallery</h3>
                        <p>Fitness, Body</p>
                      </div>
                    </div>
                  </div>
                </div>
                <div class="col-lg-6 col-md-6 col-sm-6">
                  <div class="box snake mb-30">
                    <div class="gallery-img small-img" style="background-image: url(assets/img/gallery/roapArea.jpg);">
                    </div>
                    <div class="overlay">
                      <div class="overlay-content">
                        <a href="ViewGym.aspx"><i class="ti-arrow-top-right"></i></a>
                        <h3>Best fitness gallery</h3>
                        <p>Fitness, Body</p>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- Gallery Area End -->
      <!--? Want To work -->
      <section class="wantToWork-area w-padding">
        <div class="container">
          <div class="row align-items-end justify-content-between">
            <div class="col-lg-6 col-md-9 col-sm-9">
              <div class="section-tittle">
                <span>oUR TEAM MAMBERS</span>
                <h2>Our Most Exprienced Trainers</h2>
              </div>
            </div>
            
          </div>
        </div>
      </section>
      <!-- Want To work End -->
      <!--? Team Ara Start -->
      <div class="team-area pb-150">
        <div class="container">
          <div class="row">
            <div class="col-lg-4 col-md-6 col-sm-6">
              <div class="single-team mb-30">
                <div class="team-img">
                  <img src="Images/Trainer/image.png" alt="" >
                  <div class="team-caption">
                    <span>Creative derector</span>
                    <h3><a href="#">Raj Thakur</a></h3>
                    <!-- Blog Social 
                    <div class="team-social">
                      <ul>
                        <li><a href="#"><i class="fab fa-facebook-f"></i></a></li>
                        <li><a href="#"><i class="fab fa-twitter"></i></a></li>
                        <li><a href="#"><i class="fas fa-globe"></i></a></li>
                        <li><a href="#"><i class="fab fa-instagram"></i></a></li>
                      </ul>
                    </div>-->
                  </div>
                </div>
              </div>
            </div>
            <div class="col-lg-4 col-md-6 col-sm-6">
              <div class="single-team mb-30">
                <div class="team-img">
                  <img src="Images/Trainer/hitesh.jpg" alt="" style="height:495px;">
                  <div class="team-caption">
                    <span>Creative derector</span>
                    <h3><a href="#">Hitesh Punjabi</a></h3>
                    <!-- Blog Social 
                    <div class="team-social">
                      <ul>
                        <li><a href="#"><i class="fab fa-facebook-f"></i></a></li>
                        <li><a href="#"><i class="fab fa-twitter"></i></a></li>
                        <li><a href="#"><i class="fas fa-globe"></i></a></li>
                        <li><a href="#"><i class="fab fa-instagram"></i></a></li>
                      </ul>
                    </div>-->
                  </div>
                </div>
              </div>
            </div>
            <div class="col-lg-4 col-md-6 col-sm-6">
              <div class="single-team mb-30">
                <div class="team-img">
                  <img src="Images/Trainer/IMG_4647.jpg" alt="">
                  <div class="team-caption">
                    <span>Creative derector</span>
                    <h3><a href="#">Piyush Dawra</a></h3>
                    <!-- Blog Social 
                    <div class="team-social">
                      <ul>
                        <li><a href="#"><i class="fab fa-facebook-f"></i></a></li>
                        <li><a href="#"><i class="fab fa-twitter"></i></a></li>
                        <li><a href="#"><i class="fas fa-globe"></i></a></li>
                        <li><a href="#"><i class="fab fa-instagram"></i></a></li>
                      </ul>
                    </div>-->
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- Team Ara End -->
      <!--? Want To work -->
      </main>


  </asp:Content>