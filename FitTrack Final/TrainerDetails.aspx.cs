using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.Net.Mail;
using System.Data.Sql;
using System.Data.SqlClient;
using System.Data;
namespace applefitnessclub
{
    public partial class WebForm3 : System.Web.UI.Page
    {
         int maxID=1;
        SqlDataAdapter da = new SqlDataAdapter();
        DataTable dt = new DataTable();
        SqlCommand cmd = new SqlCommand();
        int count = 0;
        String i;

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
                Response.Write("<script>alert('" + ex.ToString() + "')</script>");

            }
        }

        protected void Page_Load(object sender, EventArgs e)
      {

            try
            {
                /*if (!Session["loginid"].ToString().Equals(""))*/

                if (!(Page.IsPostBack == true))
                {
                    if (Session["loginid"] == null)
                    {
                        Response.Redirect("AccessDenied.aspx");
                    }
                    else
                    {
                        connection();

                        clearAll();

                        disable();

                        btnNew.Enabled = true;
                        btnSave.Enabled = false;
                        btnCancel.Enabled = false;
                        btnModify.Enabled = false;
                        btnRemove.Enabled = false;

                        getdata();
                        if (dt.Rows.Count > 0)
                        {
                            gridfill();
                        }

                        else
                        {
                            /*Response.Redirect("404.aspx");*/
                        }
                    }
                }
            }
            catch (Exception ex)
            {

            }

        }

        protected void getdata()
        {
            connection();
            da = new SqlDataAdapter("select * from trainer", cn);
            dt = new DataTable();
            da.Fill(dt);
        }

        private void autogenerate()
        {
            int a = 0;
            connection();
            try
            {
                da = new SqlDataAdapter("select max(Id) from trainer", cn);
                dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    a = Convert.ToInt32(dt.Rows[0][0].ToString());
                    a = a + 1;
                }
                else
                {
                    a = 1;
                }
            }
            catch (Exception ex)
            {
                a = 1;
            }
            lblid.Text = a+"";
            da = null;
            dt = null;
        }


        public void clearAll()
        {

            txtname.Text = "";
            txtemail.Text = "";
            DropDownListdept.SelectedIndex = 0;
            txtadd.Text = "";
            txtcity.Text = "";
            txtState.Text = "";
            txtLandmark.Text = "";
            txtMobile.Text = "";
            txtpt.Text = "";
            lblid.Text="";

        }
        public void disable()
        {
            txtname.Enabled = false;
            lblid.Enabled=false;
            txtemail.Enabled = false;
            DropDownListdept.Enabled = false;
            txtadd.Enabled = false;
            txtcity.Enabled = false;
            txtState.Enabled = false;
            txtLandmark.Enabled = false;
            txtMobile.Enabled = false;
            txtpt.Enabled = false;
        }
        public void enable()
        {

            txtname.Enabled = true;

            txtemail.Enabled = true;

            DropDownListdept.Enabled = true;
            txtadd.Enabled = true;
            txtcity.Enabled = true;
            txtState.Enabled = true;
            txtLandmark.Enabled = true;
            txtMobile.Enabled = true;
            txtpt.Enabled = true;
        }
        protected void display()
        {

            lblid.Text = dt.Rows[0]["Id"].ToString();

            txtname.Text = dt.Rows[0]["Name"].ToString();

            txtemail.Text = dt.Rows[0]["Email"].ToString();

            DropDownListdept.Text = dt.Rows[0]["Gender"].ToString();
            txtadd.Text = dt.Rows[0]["Address"].ToString();
            txtcity.Text = dt.Rows[0]["City"].ToString();
            txtState.Text = dt.Rows[0]["State"].ToString();
            txtLandmark.Text = dt.Rows[0]["Landmark"].ToString();
            txtMobile.Text = dt.Rows[0]["Mobile"].ToString();
            txtpt.Text = dt.Rows[0]["ptcost"].ToString();

        }


        protected void btnNew_Click(object sender, ImageClickEventArgs e)
        {
            enable();
            Session["save_code"] = "true";
            autogenerate();

      
            btnNew.Enabled = false;
            btnSave.Enabled = true;
            btnCancel.Enabled = true;
            btnModify.Enabled = false;
            btnRemove.Enabled = false;


        }
        protected void btnModify_Click(object sender, ImageClickEventArgs e)
        {
            enable();
            Session["save_code"] = "false";
            txtemail.Enabled = false;
            btnNew.Enabled = false;
            btnSave.Enabled = true;
            btnCancel.Enabled = true;
            btnModify.Enabled = false;
            btnRemove.Enabled = false;


        }
        protected void btnSave_Click(object sender, ImageClickEventArgs e)
        {
            if (Page.IsValid == true)
            {
                String t = "true";
                //image
                //code for new record

                if (t.Equals(Session["save_code"].ToString()))
                {

                    checkit();
                    //send mail code
                    clearAll();
                    disable();
                    gridfill();
                    btnNew.Enabled = true;
                    btnModify.Enabled = false;
                    btnSave.Enabled = false;
                    btnRemove.Enabled = false;
                    btnCancel.Enabled = false;
                }
                else
                {
                    //code for modify i.e. update.
                    cmd = new SqlCommand();
                    cmd.CommandType = CommandType.Text;
                    cn.Open();
                    cmd.Connection = cn;
                    cmd.CommandText = "update trainer set ptcost='"+ txtpt.Text +"', Name='" + txtname.Text + "',Email='" + txtemail.Text + "',Gender='" + DropDownListdept.Text + "',Mobile='" + txtMobile.Text + "',Address='" + txtadd.Text + "',City='" + txtcity.Text + "',State='" + txtState.Text + "',Landmark='" + txtLandmark.Text + "' where Id='" + lblid.Text + "' ";
                    cmd.ExecuteNonQuery();
                    Response.Write("<script>alert('Updated Successfully') </script>");
                    cmd = null;

                    clearAll();
                    disable();
                    gridfill();
                    btnNew.Enabled = true;
                    btnModify.Enabled = false;
                    btnSave.Enabled = false;
                    btnRemove.Enabled = false;
                    btnCancel.Enabled = false;
                }
            }
        }
        protected void btnRemove_Click(object sender, ImageClickEventArgs e)
        {
            if (lblid.Text != "")
            {
                cmd = new SqlCommand();
                cmd.CommandType = CommandType.Text;
                cn.Open();
                cmd.Connection = cn;
                cmd.CommandText = "Delete from trainer where Id='" + lblid.Text + "' ";
                cmd.ExecuteNonQuery();
                String s;
                s = "s" + lblid.Text;
                try
                {
                    cmd.CommandText = "Delete from registration where emailid='" + txtemail.Text + "'";
                    cmd.ExecuteNonQuery();
                }
                catch (Exception ex)
                {
                }

                Response.Write("<script>alert('Removed Successfully') </script>");
                cmd = null;

                clearAll();

                disable();
                gridfill();

                da = new SqlDataAdapter("select * from trainer where Email='" + txtemail.Text + "'", cn);
                dt = new DataTable();
                da.Fill(dt);
                if (dt.Rows.Count == 0)
                {
                    btnNew.Enabled = true;
                    btnModify.Enabled = false;
                    btnSave.Enabled = false;
                    btnRemove.Enabled = false;
                    btnCancel.Enabled = false;
                }
                else
                {
                    btnNew.Enabled = true;
                    btnModify.Enabled = true;
                    btnSave.Enabled = false;
                    btnRemove.Enabled = true;
                    btnCancel.Enabled = false;
                }
            }

        }
        protected void btnCancel_Click(object sender, ImageClickEventArgs e)
        {
            disable();
            clearAll();
            Session["save_code"] = "";
            btnNew.Enabled = true;
            btnSave.Enabled = false;
            btnCancel.Enabled = false;
            btnModify.Enabled = false;
            btnRemove.Enabled = false;

        }
        public void checkit()
        {
            da = new SqlDataAdapter("select * from registration where emailid='" + txtemail.Text + "'", cn);
            dt = new DataTable();
            da.Fill(dt);
            if (dt.Rows.Count == 0)
            {
                cmd = new SqlCommand();
                cmd.CommandType = CommandType.Text;
                cn.Open();
                cmd.Connection = cn;


                cmd.CommandText = "insert into trainer values('" + lblid.Text + "','" + txtname.Text + "','" + txtemail.Text + "','" + DropDownListdept.Text + "','" + txtadd.Text + "','" + txtcity.Text + "','" + txtState.Text + "','" + txtLandmark.Text + "','" + txtMobile.Text + "','" + txtpt.Text + "')";
                cmd.ExecuteNonQuery();
                String s;
                s = "s" + lblid.Text;
                Response.Write("<script>alert('Saved Successfully') </script>");
                cmd = null;
                
            }
            else
            {
                Response.Write("<script>alert('Email-Id Already Present') </script>");
                cmd = null;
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
                client.EnableSsl = true;
                client.Port = 587;
                client.UseDefaultCredentials = false;
                client.Credentials = loginInfo;
                client.Send(msg);

            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Email Not Sent !!!')</script>");
            }
        }

        public void gridfill()
        {
            String sqlq = "select Name,Email,Gender from trainer";
            da = new SqlDataAdapter(sqlq, cn);
            dt = new DataTable();
            da.Fill(dt);
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow row = GridView1.SelectedRow;
            i = GridView1.SelectedRow.Cells[2].Text;

            try
            {
                da = new SqlDataAdapter("select * from trainer where Email='" + i + "' ", cn);
                dt = new DataTable();
                da.Fill(dt);
                display();
                btnNew.Enabled = false;
                btnModify.Enabled = true;
                btnSave.Enabled = false;
                btnRemove.Enabled = true;
                btnCancel.Enabled = true;
            }
            catch (Exception ex)
            {

            }


        }
        protected void txtemail_TextChanged(object sender, EventArgs e)
        {

        }
    }

}














