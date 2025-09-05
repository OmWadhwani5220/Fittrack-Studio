using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using iTextSharp.text;
using iTextSharp.text.html.simpleparser;
using iTextSharp.text.pdf;
using System.IO;
using System.Data.SqlClient;
using System.Data;


namespace applefitnessclub
{
    public partial class WebForm25 : System.Web.UI.Page
    {

        public string selectedValue;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!(Page.IsPostBack == true))
            {
                if (Session["loginid"] == null)
                {
                    Response.Redirect("AccessDenied.aspx");

                }
                GridView1.Visible = true;
                GridView2.Visible = false;
                LoadGridView();
            }
           
        }
        private void LoadGridView(string searchQuery = "")
        {
            using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString))
            {
                string query = "SELECT Id, Name, Email, Gender, Address, Mobile, ptcost FROM trainer";

                if (!string.IsNullOrEmpty(searchQuery))
                {
                    query += " WHERE Name LIKE @search OR Email LIKE @search";
                }

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@search", "%" + searchQuery + "%");
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        GridView1.DataSource = dt;
                        GridView1.DataBind();
                        
                    }
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadGridView(txtSearch.Text);
        }

         protected void Button1_Click(object sender, EventArgs e)
        {
            selectedValue = DropDownList1.SelectedValue;
            if (selectedValue == "All")
            {
                Response.ContentType = "application/pdf";
                Response.AddHeader("content-disposition", "attachement;filename=Trainers.pdf");
                Response.Cache.SetCacheability(HttpCacheability.NoCache);
                StringWriter sw = new StringWriter();
                HtmlTextWriter hw = new HtmlTextWriter(sw);
                GridView1.RenderControl(hw);
                StringReader sr = new StringReader(sw.ToString());
                Document pdfDoc = new Document(PageSize.A2, 10f, 10f, 10f, 0f);
                HTMLWorker htmlparser = new HTMLWorker(pdfDoc);
                PdfWriter.GetInstance(pdfDoc, Response.OutputStream);
                pdfDoc.Open();
                htmlparser.Parse(sr);
                pdfDoc.Close();
                Response.End();
                GridView1.AllowPaging = true;
                GridView1.DataBind();

            }
            else if(selectedValue == "MemberWises")
            {
                GridView2.Visible=true;
                Response.ContentType = "application/pdf";
                Response.AddHeader("content-disposition", "attachement;filename=Trainers.pdf");
                Response.Cache.SetCacheability(HttpCacheability.NoCache);
                StringWriter sw = new StringWriter();
                HtmlTextWriter hw = new HtmlTextWriter(sw);
                GridView2.RenderControl(hw);
                StringReader sr = new StringReader(sw.ToString());
                Document pdfDoc = new Document(PageSize.A2, 10f, 10f, 10f, 0f);
                HTMLWorker htmlparser = new HTMLWorker(pdfDoc);
                PdfWriter.GetInstance(pdfDoc, Response.OutputStream);
                pdfDoc.Open();
                htmlparser.Parse(sr);
                pdfDoc.Close();
                Response.End();
                GridView2.AllowPaging = true;
                GridView2.DataBind();
                Response.Write("<script>alert('Downloaded')</script>");
            }
            else
            {
                Response.Write("<script>alert('Not Possible')</script>");
            }


        }


        public override void VerifyRenderingInServerForm(Control control)
        {

        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            selectedValue = DropDownList1.SelectedValue;
            string query = "";

            if (selectedValue == "All")
            {
                // Show all trainers
                query = "SELECT Id, Name, Email, Gender, Address, Mobile, ptcost FROM trainer";
                SqlDataSource1.SelectCommand = query;
                GridView1.DataBind();
                GridView1.Visible = true;
                GridView2.Visible = false;
            }
            else if (selectedValue == "MemberWises")
            {
                // Show trainers along with members who have them as personal trainers
                query = "SELECT t.Id, t.Name AS TrainerName, t.Email AS TrainerEmail, t.Gender, t.Address, t.Mobile, t.ptcost, m.Name AS MemberName, m.Email AS MemberEmail FROM [fittrack].[dbo].[renew] r INNER JOIN [fittrack].[dbo].[Member] m ON r.emailid = m.Email INNER JOIN [fittrack].[dbo].[trainer] t ON r.tname = t.Name WHERE r.tname <> 'Select'";

                SqlDataSource2.SelectCommand = query;
                GridView2.DataBind();
                GridView1.Visible = false;
                GridView2.Visible = true;
            }
        }
    }
}