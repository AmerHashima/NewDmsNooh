using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Globalization;
using System.Web.Services;
using System.Web.UI.WebControls;

namespace NEWDMS.Manager
{

    class FunModifySchedule
    {
        public string ID { set; get; }
        public string DATEOFSCHDULE { set; get; }
        public string FROMSIFTONE { set; get; }
        public string TOSIFTONE { set; get; }
        public string FROMSIFTTWO { set; get; }
        public string TOSIFTTWO { set; get; }
        public string DocID { set; get; }


    }
    public partial class ModifyS_chedule : System.Web.UI.Page
    {
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

            }
        }




        //protected void dropregion_SelectedIndexChanged(object sender, EventArgs e)
        //{

        //    Label1.Text = txtDate.Text;

        //    string Years = Label1.Text.Split('-')[0];
        //    string Month = Label1.Text.Split('-')[1];
        //    GetModifySchedule(Month, Years);
        //}


        [WebMethod(true)]
        public static dynamic GetModifySchedule(string Month, string Years, int DocID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_ModifySchedule"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_DOC_ID", OracleDbType.Int32).Value = DocID;
            cmd.Parameters.Add("P_Month", OracleDbType.Varchar2).Value = Month;
            cmd.Parameters.Add("P_Years", OracleDbType.Varchar2).Value = Years;
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            List<FunModifySchedule> vp = new List<FunModifySchedule>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunModifySchedule v = new FunModifySchedule();
                v.ID = dr["ID"].ToString();
                v.DATEOFSCHDULE = Convert.ToDateTime(dr["DATEOFSCHDULE"]).ToString("dd/M/yyyy", CultureInfo.InvariantCulture);
                v.FROMSIFTONE = dr["FROMSIFTONE"].ToString();
                v.TOSIFTONE = dr["TOSIFTONE"].ToString();
                v.FROMSIFTTWO = dr["FROMSIFTTWO"].ToString();
                v.TOSIFTTWO = dr["TOSIFTTWO"].ToString();
                v.DocID = dr["DOCID"].ToString();
                vp.Add(v);

            }

            return vp;

            //allGridView.DataSource = ds;
            //allGridView.DataBind();
            //if (allGridView.Rows.Count > 0)
            //    allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;


        }



        [WebMethod(true)]
        public static void UpdateSchedule(int ID , string DATEOFSCHDULE ,string FROMSIFTONE,string TOSIFTONE,string FROMSIFTTWO , string TOSIFTTWO)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();
                OracleCommand UpdateBranch = new OracleCommand("UPDATE  DOCTORSCHEDULEWORK SET DATEOFSCHDULE = to_date('" + DATEOFSCHDULE + "', 'DD/MM/YYYY HH:MI AM'),FROMSIFTONE = '" + FROMSIFTONE + "',TOSIFTONE = '" + TOSIFTONE + "',FROMSIFTTWO = '" + FROMSIFTTWO + "',TOSIFTTWO = '" + TOSIFTTWO + "' WHERE  ID = '" + ID + "'  ", conn);
                UpdateBranch.Connection = conn;
                UpdateBranch.CommandType = CommandType.Text;
                UpdateBranch.ExecuteNonQuery();

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            finally
            {
                conn.Close();
            }
        }


        //protected void UpdateSchedule_Click(object sender, EventArgs e)
        //{
        //    OracleConnection conn = new OracleConnection();
        //    conn.ConnectionString = connectionStringSettings.ConnectionString;
        //    try
        //    {



        //        conn.Open();

        //        foreach (GridViewRow gvRow in allGridView.Rows)
        //        {
        //            TextBox ID = gvRow.Cells[0].FindControl("ID") as TextBox;
        //            TextBox Date_of_Schdule = gvRow.Cells[1].FindControl("DATEOFSCHDULE") as TextBox;
        //            TextBox From_Shift_One = gvRow.Cells[2].FindControl("FROMSIFTONE") as TextBox;
        //            TextBox To_Shift_One = gvRow.Cells[3].FindControl("TOSIFTONE") as TextBox;
        //            TextBox From_Shift_two = gvRow.Cells[4].FindControl("FROMSIFTTWO") as TextBox;
        //            TextBox To_Shift_two = gvRow.Cells[5].FindControl("TOSIFTTWO") as TextBox;

        //            OracleCommand UPDATESCH = new OracleCommand("UPDATE  DOCTORSCHEDULEWORK SET DATEOFSCHDULE = to_date('" + Date_of_Schdule.Text + "', 'DD/MM/YYYY HH:MI AM'),FROMSIFTONE = '" + From_Shift_One.Text + "',TOSIFTONE = '" + To_Shift_One.Text + "',FROMSIFTTWO = '" + From_Shift_two.Text + "',TOSIFTTWO = '" + To_Shift_two.Text + "' WHERE DOCID = '" + int.Parse(Request.QueryString["DocID"]) + "' AND ID = '" + ID.Text + "'  ");
        //            UPDATESCH.Connection = conn;
        //            UPDATESCH.CommandType = CommandType.Text;
        //            UPDATESCH.ExecuteNonQuery();
        //            WebHelper.ShowMSG(this, "تم الحفظ بنجاح", "Data Successfully", 1);
        //        }


        //    }
        //    catch (System.Data.ConstraintException ex)
        //    {
        //        Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
        //    }
        //    finally
        //    {
        //        conn.Close();
        //    }
        //}


        [WebMethod(true)]
        public static void RemoveRow(int ID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                
                OracleCommand DeleteBill = new OracleCommand("DELETE FROM DOCTORSCHEDULEWORK  WHERE ID = '" + ID + "'  ", conn);
                DeleteBill.Connection = conn;
                DeleteBill.CommandType = CommandType.Text;
                DeleteBill.ExecuteNonQuery();


            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            finally
            {
                conn.Close();
            }
        }




        //protected void LinkButtonDelete_Click(object sender, EventArgs e)
        //{

        //    OracleConnection conn = new OracleConnection();
        //    conn.ConnectionString = connectionStringSettings.ConnectionString;

        //    try
        //    {
        //        conn.Open();

        //        string id = ((LinkButton)sender).CommandArgument;
        //        OracleCommand Delete = new OracleCommand("DELETE FROM DOCTORSCHEDULEWORK WHERE  ID = '" + int.Parse(id) + "' ");
        //        Delete.Connection = conn;
        //        Delete.CommandType = CommandType.Text;
        //        Delete.ExecuteNonQuery();

        //        int rowsAffected = Delete.ExecuteNonQuery();
        //        if (rowsAffected == 0)
        //        {

        //            Response.Write("<script>alert('Item Deleted Successfuly');</script>");

        //            Label1.Text = txtDate.Text;

        //            string Years = Label1.Text.Split('-')[0];
        //            string Month = Label1.Text.Split('-')[1];
        //            GetModifySchedule(Month, Years);
        //        }

        //    }
        //    catch (System.Data.ConstraintException ex)
        //    {
        //        Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
        //    }
        //    Session.ToString();
        //    conn.Close();

        //}


    }
}