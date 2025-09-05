using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace applefitnessclub
{
    public partial class WebForm14 : System.Web.UI.Page
    {
        public string bmiStyle = "alert alert-primary";
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            /*double index = 0;
            if (height.Text != "" && weight.Text != "")
            {
                double h = Convert.ToInt32(height.Text);
                double w = Convert.ToInt32(weight.Text);
                index = Math.Round(w / (h * h) * 703, 2);
            }

            if (index < 18.5)
            {
               
                
                result.Text = "You are Underweight - BMI : " + index+"<br>Try our diet to get healthy!!!";
                bmi.Style.Add("background-color", "red");
              
            }
            else if (index < 25)
            {
                result.Text = "You are Normal - BMI : " + index + "<br>Try our diet to keep you fit!!!";
                bmi.Style.Add("background-color", "light red");
            }
            else if (index < 30)
            {
                result.Text = "You are Overweight - BMI : " + index + "<br>Try our diet to make you fit!!!";
                bmi.Style.Add("background-color", "light red");
            }
            else
            {
                result.Text = "You are Obese - BMI : " + index + "<br>Try our diet to give you new look!!!";
                bmi.Style.Add("background-color", "light red");
            }*/
        }
    }
}