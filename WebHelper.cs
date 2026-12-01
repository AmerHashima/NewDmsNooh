using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Net.Mail;
using System.Configuration;
using System.Net;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;

namespace NEWDMS
{
    public static class WebHelper
    {
        public static bool IsArabic()
        {
            if (HttpContext.Current.Request.QueryString["lang"] == "ar")
                return true;
            else
                return false;
        }
        public static bool WebMethod_IsArabic()
        {
            if (HttpUtility.ParseQueryString(HttpContext.Current.Request.UrlReferrer.Query)["lang"] == "ar")
                return true;
            else
                return false;
        }
        public static string WebMethod_GetLang()
        {
            if (HttpUtility.ParseQueryString(HttpContext.Current.Request.UrlReferrer.Query)["lang"] == "ar")
                return "ar";
            else
                return "en";
        }
        public static string GetLang()
        {
            if (HttpContext.Current.Request.QueryString["lang"] == "ar")
                return "ar";
            else
                return "en";
        }

        public static DateTime DateFormat(string datestring)
        {
            if (datestring != string.Empty)
            {
                DateTime mydate;
                string[] dateparam = datestring.Split("/".ToCharArray());
                try
                {
                    mydate = new DateTime(int.Parse(dateparam[2]), int.Parse(dateparam[1]), int.Parse(dateparam[0]));
                }
                catch
                {
                    mydate = new DateTime(int.Parse(dateparam[2]), int.Parse(dateparam[0]), int.Parse(dateparam[1]));
                }
                return mydate;
            }
            else
                return DateTime.Now;
        }

        public static DateTime DateTimeFormat(string datestring)
        {
            if (datestring != string.Empty)
            {
                DateTime mydate;
                string[] dateCom = datestring.Split(" ".ToCharArray());
                string[] dateparam = dateCom[0].Split("/".ToCharArray());
                string[] timeparam = dateCom[1].Split(":".ToCharArray());
                try
                {
                    mydate = new DateTime(int.Parse(dateparam[2]), int.Parse(dateparam[1]), int.Parse(dateparam[0]), int.Parse(timeparam[0]), int.Parse(timeparam[1]), 0);
                }
                catch
                {
                    mydate = new DateTime(int.Parse(dateparam[2]), int.Parse(dateparam[0]), int.Parse(dateparam[1]), int.Parse(timeparam[0]), int.Parse(timeparam[1]), 0);
                }
                return mydate;
            }
            else
                return DateTime.Now;
        }

        public static void Clear(Control page)
        {
            foreach (Control ctrl in page.Controls)
            {
                if (ctrl.Controls.Count > 0)
                    Clear(ctrl);
                if (ctrl is TextBox)
                    (ctrl as TextBox).Text = string.Empty;
                else if (ctrl is DropDownList)
                {
                    DropDownList ddl = ctrl as DropDownList;
                    if (ddl.Items.Count > 0)
                        ddl.SelectedIndex = 0;
                }
                else if (ctrl is CheckBox)
                    (ctrl as CheckBox).Checked = false;
                else if (ctrl is RadioButton)
                    (ctrl as RadioButton).Checked = false;
                else if (ctrl is HtmlInputText)
                    (ctrl as HtmlInputText).Value = string.Empty;
                else if (ctrl is HtmlInputCheckBox)
                    (ctrl as HtmlInputCheckBox).Checked = false;
                else if (ctrl is HtmlInputRadioButton)
                    (ctrl as HtmlInputRadioButton).Checked = false;
                else if (ctrl is HtmlSelect)
                {
                    HtmlSelect select = ctrl as HtmlSelect;
                    if (select.Items.Count > 0)
                        select.SelectedIndex = 0;
                }
            }
        }

        public static void ShowMSG(Page page, string msg_ar, string msg_en, int msg_type)
        {
            switch (msg_type)
            {
                case 1: //Sucess
                    ScriptManager.RegisterStartupScript(page, page.GetType(), "SucessMsg",
                        @"<script type='text/javascript'>
                            if (GetParameterByName('lang') == 'ar')
                                toastr.success('" + msg_ar + @"');
                            else
                                toastr.success('" + msg_en + @"');
                              

                          </script>", false);
                    break;
                case 2: //Error
                    ScriptManager.RegisterStartupScript(page, page.GetType(), "ErrorMsg",
                        @"<script type='text/javascript'>
                            if (GetParameterByName('lang') == 'ar')
                                toastr.error('" + msg_ar + @"');
                            else
                                toastr.error('" + msg_en + @"');
                          </script>", false);
                    break;
                case 3: //Info
                    ScriptManager.RegisterStartupScript(page, page.GetType(), "InfoMsg",
                        @"<script type='text/javascript'>
                        if (GetParameterByName('lang') == 'ar')
                          toastr.warning('" + msg_ar + @"');
                        else
                         toastr.warning('" + msg_en + @"');
                          </script>", false);
                    break;
            }
        }
    }
}