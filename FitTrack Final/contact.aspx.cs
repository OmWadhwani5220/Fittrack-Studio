using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Drawing;

namespace applefitnessclub
{
    public partial class WebForm13 : System.Web.UI.Page
    {

        SqlConnection con;
        SqlCommand cmd;
        DataTable dt;
        SqlDataAdapter da;
        public void connection()
        {
            try
            {
                con = new SqlConnection("Data Source=DESKTOP-MN5DBTM;Initial Catalog=fittrack;Integrated Security=True");
                con.Close();
                con.Open();
            }
            catch
            { }
        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                connection();
                String id, name, contact, email, message;
                int Id;
                name = txtName.Text;
                email = txtEmail.Text;
                contact = txtPhone.Text;
                message = txtMessage.Text;
                cmd = new SqlCommand("select id from contactUs order by id desc", con);
                object result = cmd.ExecuteScalar();
                if (result != null)
                {

                    Id = Convert.ToInt32(result);
                    Id = Id + 1;

                }
                else
                {
                    Id = 1;
                }
                id = Id.ToString();
               
                cmd = new SqlCommand("insert into contactUs values ('" + id + "','" + name + "','" + email + "','" + contact + "','" + message + "')", con);
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Your Message Is Sent ')</script>");


            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "')</script>");
            }
            finally
            {
                txtName.Text="";
                txtEmail.Text = "";
                txtPhone.Text = "";
                txtMessage.Text = "";
               
            }
        }
    }
}