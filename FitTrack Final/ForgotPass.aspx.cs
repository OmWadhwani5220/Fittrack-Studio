using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.Sql;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Data;
using RestSharp;
namespace applefitnessclub
{
    public partial class WebForm2 : System.Web.UI.Page
    {

        String sq, sa, email;
        SqlDataAdapter da = new SqlDataAdapter();
        DataTable dt = new DataTable();
        SqlCommand cmd = new SqlCommand();

        SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
        public void connection()
        {
            try
            {
                cn.Close();
                cn.Open();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert(" + ex.ToString() + ")</script>");

            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!(Page.IsPostBack == true))
            {
                connection();
            }

        }






        public void verification_code(String sender, String pass, String tos, String subject, String message)
        {
            try
            {
                NetworkCredential loginInfo = new NetworkCredential();
                loginInfo = new NetworkCredential(sender, pass);
                MailMessage msg = new MailMessage();
                msg = new MailMessage();
                msg.From = new MailAddress(sender);
                msg.To.Add(new MailAddress(tos));
                msg.Subject = subject;
                msg.Body = message;
                msg.IsBodyHtml = true;
                SmtpClient client = new SmtpClient();
                client = new SmtpClient("smtp.gmail.com");
                client.Port = 587;
                client.EnableSsl = true;
                client.UseDefaultCredentials = false;
                client.Credentials = loginInfo;
                client.Send(msg);
                Response.Write("<script type=text/javascript>alert('Email Sent !!!')</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script type=text/javascript>alert('Email Not Sent !!!')</script>");
            }
        }
        public void sendsms(String mob,String pass)
        {
            var client = new RestClient("https://www.fast2sms.com/dev/bulkV2");
            var request = new RestRequest();

            request.AddParameter("authorization", "KkxmzRsI8JrHLZQMCSghtEbiOUlWfcTGpjP5NF42eqwnua3yVvbRtUA8iKWkSwmcEZaNg9DHz7PyjCe2");
            request.AddParameter("message", "Your password is "+pass);
            request.AddParameter("language", "english");
            request.AddParameter("route", "q");
            request.AddParameter("numbers", mob);
            var response = client.Execute(request); // Updated syntax
        }

        protected void btnSendMail_Click(object sender, EventArgs e)
        {
            if (Page.IsValid == true)
            {
                try
                {

                    email = txtEmailID.Text;




                    da = new SqlDataAdapter("select * from registration where emailid='" + txtEmailID.Text + "'", cn);
                    dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        String mob = "";
                       Session["Email"] = dt.Rows[0]["emailid"].ToString();
                        String p1 = dt.Rows[0]["Password"].ToString();
                        String t= dt.Rows[0]["type"].ToString();
                        if(t.Equals("Member"))
                        {
                            da = new SqlDataAdapter("select * from Member where Email='" + txtEmailID.Text + "'", cn);
                            dt = new DataTable();
                            da.Fill(dt);
                            if(dt.Rows.Count > 0)
                            {
                                mob= dt.Rows[0]["Mobile"].ToString();
                            }

                        }
                        if (t.Equals("Trainer"))
                        {
                            da = new SqlDataAdapter("select * from trainer where Email='" + txtEmailID.Text + "'", cn);
                            dt = new DataTable();
                            da.Fill(dt);
                            if (dt.Rows.Count > 0)
                            {
                                mob = dt.Rows[0]["Mobile"].ToString();
                            }

                        }







                        String enc =p1;
                       


                        Session["epwd"] = enc;
                        if (txtEmailID.Text.Equals(Session["Email"].ToString()))
                        {
                            lblEsend.Text = "";
                            sendsms(mob, p1);
                            //Send password
                            Response.Write("<script>alert('Check Your Email Account For Password')</script>");
                            Response.Redirect("Login.aspx");
                        }
                    }
                    else
                        lblEsend.Text = "Invalid EmailID";

                }

                catch (Exception xe)
                { }

            }

        }
    }
}
