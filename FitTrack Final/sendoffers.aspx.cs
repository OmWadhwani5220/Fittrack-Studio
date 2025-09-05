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

namespace applefitnessclub
{
    public partial class sendoffers : System.Web.UI.Page
    {
        SqlDataAdapter da = new SqlDataAdapter();
        DataTable dt = new DataTable();
        SqlDataAdapter da1 = new SqlDataAdapter();
        DataTable dt1 = new DataTable();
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
                Response.Write("<script>alert('Error in connection')<'/'script>");
            }



        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnsend_Click(object sender, EventArgs e)
        {
            connection();
            

            sendEmail("applefitness00@gmail.com", txtoffer.Text, txtdesc.Text);
            sendEmail(txtto.Text, "Offers: " + txtoffer.Text, "Offer Description: " + txtdesc.Text + "<br><h2>Regards,Apple Fitness Club!</h2>");
        }


        public void sendEmail(String to, String subj, String msg)
        {
            try
            {
                MailMessage message = new MailMessage();
                SmtpClient smtp = new SmtpClient();
                message.From = new MailAddress("applefitness00@gmail.com");
                message.To.Add(new MailAddress(to));
                message.Subject = subj;
                message.IsBodyHtml = true; //to make message body as html  
                message.Body = msg;
                smtp.Port = 587;
                smtp.Host = "smtp.gmail.com"; //for gmail host  
                smtp.EnableSsl = true;
                smtp.UseDefaultCredentials = false;
                smtp.Credentials = new NetworkCredential("applefitness00@gmail.com", "bhavesh29");
                smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
                smtp.Send(message);
                Response.Write("<script>alert('Mail Sent')</script>");
            }


            catch (Exception)
            {

                Response.Write("<script>alert('Email not sent!')</script>");

            }
        }
    }
}