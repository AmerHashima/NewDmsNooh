using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.IO;

namespace NEWDMS.Appointment
{
    public partial class SMS : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            this.Title = "SMS";
        }

        protected void Button1_Click(object sender, EventArgs e)
        {

            if (TextBox2.Text.ToString() == "")
            {
                lbl_Msg.Text = "You Must Write Something .........";
            }
            else
            {

                System.Net.WebClient client = new System.Net.WebClient();

                string baseurl = "http://62.215.226.174/fccsms_P.aspx?UID=tijuser&P=tjdnt&S=TIJANDENTAL&G=965" + TextBox1.Text.ToString() + "&M=" + TextBox2.Text.ToString().Trim() + "&L=A";



                Stream data = client.OpenRead(baseurl);
                StreamReader reader = new StreamReader(data); string s = reader.ReadToEnd();
                data.Close();
                reader.Close();

                ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
                OracleConnection conn = new OracleConnection();
                conn.ConnectionString = connectionStringSettings.ConnectionString;

                try
                {

                    conn.Open();
                    DateTime myDateTime = DateTime.Now;
                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO SEND_CUSTOM_SMS2 (TO_PHONE_NUM,MSG_BODY,PF_SEQ,CREATION_DATE) VALUES ('"
                       + TextBox1.Text + "','"
                       + TextBox2.Text + "','"
                       + FileNo.Text + "',to_date('" + myDateTime + "', 'MM/DD/YYYY hh:mi:ss am')) ");

                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();
                    Response.Write("<script>alert('Message has been send sucessfully');window.close();</script>");
                }
                catch (System.Data.ConstraintException ex)
                {
                    Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
                }
                finally
                {
                    conn.Close();
                }
                //smsMsgTable SaveSMS = new smsMsgTable();
                //SaveSMS.fileNo = int.Parse(FileNo.Text);
                //SaveSMS.date = DateTime.Now.Date;
                //SaveSMS.smsMsg = TextBox2.Text.ToString().Trim();
                //da.Insert(SaveSMS);

                //lbl_Msg.Text = "Message has been send sucessfully";
                //TextBox1.Text = "";
                //TextBox2.Text = "";
            }
        }


    }
}