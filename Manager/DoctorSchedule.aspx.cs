using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Manager
{
    public partial class DoctorSchedule : System.Web.UI.Page
    {
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        protected void Page_Load(object sender, EventArgs e)
        {


            if (!IsPostBack)
            {

                DAllDoctors();

            }
        }



        private void DAllDoctors()
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_getDoctors"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_Branch", OracleDbType.Int32).Value = int.Parse(HttpContext.Current.Session["UserBranch"].ToString());
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            select_Doctor.DataSource = ds;
            select_Doctor.DataTextField = "EMP_NAME_AR";
            select_Doctor.DataValueField = "EMP_ID";
            select_Doctor.DataBind();
            select_Doctor.Items.Insert(0, new ListItem("Select Doctors", "-1"));


        }

        protected void SaveSchedule_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try
            {

                conn.Open();
                if (txt_Date1.Text != string.Empty)
                {

                OracleCommand INSERTVisit1 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date1.Text + "','DD/MM/YYYY HH:MI AM'),'"
                    + Time_From1.Text + "','"
                    + Time_To1.Text + "','"
                    + Shift2Time_From1.Text + "','"
                    + Shift2Time_To1.Text + "','"
                    + select_Doctor.SelectedValue + "','"
                    + HttpContext.Current.Session["UserId"].ToString() + "' )");

                INSERTVisit1.Connection = conn;
                INSERTVisit1.CommandType = CommandType.Text;
                INSERTVisit1.ExecuteNonQuery();
                }

                if (txt_Date2.Text != string.Empty)
                {
                    OracleCommand INSERTVisit2 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date2.Text + "','DD/MM/YYYY HH:MI AM'),'"
                        + Time_From2.Text + "','"
                        + Time_To2.Text + "','"
                        + Shift2Time_From2.Text + "','"
                        + Shift2Time_To2.Text + "','"
                        + select_Doctor.SelectedValue + "','"
                        + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit2.Connection = conn;
                    INSERTVisit2.CommandType = CommandType.Text;
                    INSERTVisit2.ExecuteNonQuery();
                }

                if (txt_Date3.Text != string.Empty)
                {
                    OracleCommand INSERTVisit3 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date3.Text + "','DD/MM/YYYY HH:MI AM'),'"
                      + Time_From3.Text + "','"
                      + Time_To3.Text + "','"
                      + Shift2Time_From3.Text + "','"
                      + Shift2Time_To3.Text + "','"
                      + select_Doctor.SelectedValue + "','"
                      + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit3.Connection = conn;
                    INSERTVisit3.CommandType = CommandType.Text;
                    INSERTVisit3.ExecuteNonQuery();
                }

                if (txt_Date4.Text != string.Empty)
                {
                    OracleCommand INSERTVisit4 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date4.Text + "','DD/MM/YYYY HH:MI AM'),'"
                      + Time_From4.Text + "','"
                      + Time_To4.Text + "','"
                      + Shift2Time_From4.Text + "','"
                      + Shift2Time_To4.Text + "','"
                      + select_Doctor.SelectedValue + "','"
                      + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit4.Connection = conn;
                    INSERTVisit4.CommandType = CommandType.Text;
                    INSERTVisit4.ExecuteNonQuery();
                }

                if (txt_Date5.Text != string.Empty)
                {
                    OracleCommand INSERTVisit5 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date5.Text + "','DD/MM/YYYY HH:MI AM'),'"
                     + Time_From5.Text + "','"
                     + Time_To5.Text + "','"
                     + Shift2Time_From5.Text + "','"
                     + Shift2Time_To5.Text + "','"
                     + select_Doctor.SelectedValue + "','"
                     + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit5.Connection = conn;
                    INSERTVisit5.CommandType = CommandType.Text;
                    INSERTVisit5.ExecuteNonQuery();
                }

                if (txt_Date6.Text != string.Empty)
                {
                    OracleCommand INSERTVisit6 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date6.Text + "','DD/MM/YYYY HH:MI AM'),'"
                    + Time_From6.Text + "','"
                    + Time_To6.Text + "','"
                    + Shift2Time_From6.Text + "','"
                    + Shift2Time_To6.Text + "','"
                    + select_Doctor.SelectedValue + "','"
                    + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit6.Connection = conn;
                    INSERTVisit6.CommandType = CommandType.Text;
                    INSERTVisit6.ExecuteNonQuery();
                }

                if (txt_Date7.Text != string.Empty)
                {
                    OracleCommand INSERTVisit7 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date7.Text + "','DD/MM/YYYY HH:MI AM'),'"
                    + Time_From7.Text + "','"
                    + Time_To7.Text + "','"
                    + Shift2Time_From7.Text + "','"
                    + Shift2Time_To7.Text + "','"
                    + select_Doctor.SelectedValue + "','"
                    + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit7.Connection = conn;
                    INSERTVisit7.CommandType = CommandType.Text;
                    INSERTVisit7.ExecuteNonQuery();
                }
                if (txt_Date8.Text != string.Empty)
                {
                    OracleCommand INSERTVisit8 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date8.Text + "','DD/MM/YYYY HH:MI AM'),'"
                   + Time_From8.Text + "','"
                   + Time_To8.Text + "','"
                   + Shift2Time_From8.Text + "','"
                   + Shift2Time_To8.Text + "','"
                   + select_Doctor.SelectedValue + "','"
                   + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit8.Connection = conn;
                    INSERTVisit8.CommandType = CommandType.Text;
                    INSERTVisit8.ExecuteNonQuery();
                }

                if (txt_Date9.Text != string.Empty)
                {
                    OracleCommand INSERTVisit9 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date9.Text + "','DD/MM/YYYY HH:MI AM'),'"
                   + Time_From9.Text + "','"
                   + Time_To9.Text + "','"
                   + Shift2Time_From9.Text + "','"
                   + Shift2Time_To9.Text + "','"
                   + select_Doctor.SelectedValue + "','"
                   + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit9.Connection = conn;
                    INSERTVisit9.CommandType = CommandType.Text;
                    INSERTVisit9.ExecuteNonQuery();
                }

                if (txt_Date10.Text != string.Empty)
                {
                    OracleCommand INSERTVisit10 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date10.Text + "','DD/MM/YYYY HH:MI AM'),'"
                  + Time_From10.Text + "','"
                  + Time_To10.Text + "','"
                  + Shift2Time_From10.Text + "','"
                  + Shift2Time_To10.Text + "','"
                  + select_Doctor.SelectedValue + "','"
                  + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit10.Connection = conn;
                    INSERTVisit10.CommandType = CommandType.Text;
                    INSERTVisit10.ExecuteNonQuery();
                }
                /////////////////////////////////////////////////////////////////////////////////////////
                if (txt_Date11.Text != string.Empty)
                {
                    OracleCommand INSERTVisit11 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date11.Text + "','DD/MM/YYYY HH:MI AM'),'"
                  + Time_From11.Text + "','"
                  + Time_To11.Text + "','"
                  + Shift2Time_From11.Text + "','"
                  + Shift2Time_To11.Text + "','"
                  + select_Doctor.SelectedValue + "','"
                  + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit11.Connection = conn;
                    INSERTVisit11.CommandType = CommandType.Text;
                    INSERTVisit11.ExecuteNonQuery();
                }
                if (txt_Date12.Text != string.Empty)
                {
                    OracleCommand INSERTVisit12 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date12.Text + "','DD/MM/YYYY HH:MI AM'),'"
                  + Time_From12.Text + "','"
                  + Time_To12.Text + "','"
                  + Shift2Time_From12.Text + "','"
                  + Shift2Time_To12.Text + "','"
                  + select_Doctor.SelectedValue + "','"
                  + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit12.Connection = conn;
                    INSERTVisit12.CommandType = CommandType.Text;
                    INSERTVisit12.ExecuteNonQuery();
                }
                if (txt_Date13.Text != string.Empty)
                {
                    OracleCommand INSERTVisit13 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date13.Text + "','DD/MM/YYYY HH:MI AM'),'"
                  + Time_From13.Text + "','"
                  + Time_To13.Text + "','"
                  + Shift2Time_From13.Text + "','"
                  + Shift2Time_To13.Text + "','"
                  + select_Doctor.SelectedValue + "','"
                  + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit13.Connection = conn;
                    INSERTVisit13.CommandType = CommandType.Text;
                    INSERTVisit13.ExecuteNonQuery();
                }
                if (txt_Date14.Text != string.Empty)
                {
                    OracleCommand INSERTVisit14 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date14.Text + "','DD/MM/YYYY HH:MI AM'),'"
                 + Time_From14.Text + "','"
                 + Time_To14.Text + "','"
                 + Shift2Time_From14.Text + "','"
                 + Shift2Time_To14.Text + "','"
                 + select_Doctor.SelectedValue + "','"
                 + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit14.Connection = conn;
                    INSERTVisit14.CommandType = CommandType.Text;
                    INSERTVisit14.ExecuteNonQuery();
                }

                if (txt_Date15.Text != string.Empty)
                {
                    OracleCommand INSERTVisit15 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date15.Text + "','DD/MM/YYYY HH:MI AM'),'"
                + Time_From15.Text + "','"
                + Time_To15.Text + "','"
                + Shift2Time_From15.Text + "','"
                + Shift2Time_To15.Text + "','"
                + select_Doctor.SelectedValue + "','"
                + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit15.Connection = conn;
                    INSERTVisit15.CommandType = CommandType.Text;
                    INSERTVisit15.ExecuteNonQuery();
                }

                if (txt_Date16.Text != string.Empty)
                {
                    OracleCommand INSERTVisit16 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date16.Text + "','DD/MM/YYYY HH:MI AM'),'"
               + Time_From16.Text + "','"
               + Time_To16.Text + "','"
               + Shift2Time_From16.Text + "','"
               + Shift2Time_To16.Text + "','"
               + select_Doctor.SelectedValue + "','"
               + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit16.Connection = conn;
                    INSERTVisit16.CommandType = CommandType.Text;
                    INSERTVisit16.ExecuteNonQuery();
                }
                if (txt_Date17.Text != string.Empty)
                {
                    OracleCommand INSERTVisit17 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date17.Text + "','DD/MM/YYYY HH:MI AM'),'"
               + Time_From17.Text + "','"
               + Time_To17.Text + "','"
               + Shift2Time_From17.Text + "','"
               + Shift2Time_To17.Text + "','"
               + select_Doctor.SelectedValue + "','"
               + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit17.Connection = conn;
                    INSERTVisit17.CommandType = CommandType.Text;
                    INSERTVisit17.ExecuteNonQuery();
                }

                if (txt_Date18.Text != string.Empty)
                {
                    OracleCommand INSERTVisit18 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date18.Text + "','DD/MM/YYYY HH:MI AM'),'"
              + Time_From18.Text + "','"
              + Time_To18.Text + "','"
              + Shift2Time_From18.Text + "','"
              + Shift2Time_To18.Text + "','"
              + select_Doctor.SelectedValue + "','"
              + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit18.Connection = conn;
                    INSERTVisit18.CommandType = CommandType.Text;
                    INSERTVisit18.ExecuteNonQuery();
                }
                if (txt_Date19.Text != string.Empty)
                {
                    OracleCommand INSERTVisit19 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date19.Text + "','DD/MM/YYYY HH:MI AM'),'"
             + Time_From19.Text + "','"
             + Time_To19.Text + "','"
             + Shift2Time_From19.Text + "','"
             + Shift2Time_To19.Text + "','"
             + select_Doctor.SelectedValue + "','"
             + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit19.Connection = conn;
                    INSERTVisit19.CommandType = CommandType.Text;
                    INSERTVisit19.ExecuteNonQuery();
                }

                if (txt_Date20.Text != string.Empty)
                {
                    OracleCommand INSERTVisit20 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date20.Text + "','DD/MM/YYYY HH:MI AM'),'"
               + Time_From20.Text + "','"
               + Time_To20.Text + "','"
               + Shift2Time_From20.Text + "','"
               + Shift2Time_To20.Text + "','"
               + select_Doctor.SelectedValue + "','"
               + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit20.Connection = conn;
                    INSERTVisit20.CommandType = CommandType.Text;
                    INSERTVisit20.ExecuteNonQuery();

                }

                if (txt_Date21.Text != string.Empty)
                {
                    OracleCommand INSERTVisit21 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date21.Text + "','DD/MM/YYYY HH:MI AM'),'"
                + Time_From21.Text + "','"
                + Time_To21.Text + "','"
                + Shift2Time_From21.Text + "','"
                + Shift2Time_To21.Text + "','"
                + select_Doctor.SelectedValue + "','"
                + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit21.Connection = conn;
                    INSERTVisit21.CommandType = CommandType.Text;
                    INSERTVisit21.ExecuteNonQuery();
                }

                if (txt_Date22.Text != string.Empty)
                {
                    OracleCommand INSERTVisit22 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date22.Text + "','DD/MM/YYYY HH:MI AM'),'"
                + Time_From22.Text + "','"
                + Time_To22.Text + "','"
                + Shift2Time_From22.Text + "','"
                + Shift2Time_To22.Text + "','"
                + select_Doctor.SelectedValue + "','"
                + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit22.Connection = conn;
                    INSERTVisit22.CommandType = CommandType.Text;
                    INSERTVisit22.ExecuteNonQuery();
                }
                if (txt_Date23.Text != string.Empty)
                {
                    OracleCommand INSERTVisit23 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date23.Text + "','DD/MM/YYYY HH:MI AM'),'"
                   + Time_From23.Text + "','"
                   + Time_To23.Text + "','"
                   + Shift2Time_From23.Text + "','"
                   + Shift2Time_To23.Text + "','"
                   + select_Doctor.SelectedValue + "','"
                   + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit23.Connection = conn;
                    INSERTVisit23.CommandType = CommandType.Text;
                    INSERTVisit23.ExecuteNonQuery();
                }

                if (txt_Date24.Text != string.Empty)
                {
                    OracleCommand INSERTVisit24 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date24.Text + "','DD/MM/YYYY HH:MI AM'),'"
                   + Time_From24.Text + "','"
                   + Time_To24.Text + "','"
                   + Shift2Time_From24.Text + "','"
                   + Shift2Time_To24.Text + "','"
                   + select_Doctor.SelectedValue + "','"
                   + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit24.Connection = conn;
                    INSERTVisit24.CommandType = CommandType.Text;
                    INSERTVisit24.ExecuteNonQuery();
                }
                if (txt_Date25.Text != string.Empty)
                {
                    OracleCommand INSERTVisit25 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date25.Text + "','DD/MM/YYYY HH:MI AM'),'"
                      + Time_From25.Text + "','"
                      + Time_To25.Text + "','"
                      + Shift2Time_From25.Text + "','"
                      + Shift2Time_To25.Text + "','"
                      + select_Doctor.SelectedValue + "','"
                      + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit25.Connection = conn;
                    INSERTVisit25.CommandType = CommandType.Text;
                    INSERTVisit25.ExecuteNonQuery();
                }

                if (txt_Date26.Text != string.Empty)
                {
                    OracleCommand INSERTVisit26 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date26.Text + "','DD/MM/YYYY HH:MI AM'),'"
                      + Time_From26.Text + "','"
                      + Time_To26.Text + "','"
                      + Shift2Time_From26.Text + "','"
                      + Shift2Time_To26.Text + "','"
                      + select_Doctor.SelectedValue + "','"
                      + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit26.Connection = conn;
                    INSERTVisit26.CommandType = CommandType.Text;
                    INSERTVisit26.ExecuteNonQuery();
                }

                if (txt_Date27.Text != string.Empty)
                {
                    OracleCommand INSERTVisit27 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date27.Text + "','DD/MM/YYYY HH:MI AM'),'"
                    + Time_From27.Text + "','"
                    + Time_To27.Text + "','"
                    + Shift2Time_From27.Text + "','"
                    + Shift2Time_To27.Text + "','"
                    + select_Doctor.SelectedValue + "','"
                    + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit27.Connection = conn;
                    INSERTVisit27.CommandType = CommandType.Text;
                    INSERTVisit27.ExecuteNonQuery();
                }
                if (txt_Date28.Text != string.Empty)
                {
                    OracleCommand INSERTVisit28 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date28.Text + "','DD/MM/YYYY HH:MI AM'),'"
                  + Time_From28.Text + "','"
                  + Time_To28.Text + "','"
                  + Shift2Time_From28.Text + "','"
                  + Shift2Time_To28.Text + "','"
                  + select_Doctor.SelectedValue + "','"
                  + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit28.Connection = conn;
                    INSERTVisit28.CommandType = CommandType.Text;
                    INSERTVisit28.ExecuteNonQuery();
                }

                if (txt_Date29.Text != string.Empty)
                {
                    OracleCommand INSERTVisit29 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date29.Text + "','DD/MM/YYYY HH:MI AM'),'"
                 + Time_From29.Text + "','"
                 + Time_To29.Text + "','"
                 + Shift2Time_From29.Text + "','"
                 + Shift2Time_To29.Text + "','"
                 + select_Doctor.SelectedValue + "','"
                 + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit29.Connection = conn;
                    INSERTVisit29.CommandType = CommandType.Text;
                    INSERTVisit29.ExecuteNonQuery();
                }

                if (txt_Date30.Text != string.Empty)
                {
                    OracleCommand INSERTVisit30 = new OracleCommand("INSERT INTO DOCTORSCHEDULEWORK (DATEOFSCHDULE,FROMSIFTONE,TOSIFTONE,FROMSIFTTWO,TOSIFTTWO,DOCID,CREATEBY) VALUES (to_date('" + txt_Date30.Text + "','DD/MM/YYYY HH:MI AM'),'"
               + Time_From30.Text + "','"
               + Time_To30.Text + "','"
               + Shift2Time_From30.Text + "','"
               + Shift2Time_To30.Text + "','"
               + select_Doctor.SelectedValue + "','"
               + HttpContext.Current.Session["UserId"].ToString() + "' )");

                    INSERTVisit30.Connection = conn;
                    INSERTVisit30.CommandType = CommandType.Text;
                    INSERTVisit30.ExecuteNonQuery();
                }


                Response.Write("<script>alert('Data Successfuly');</script>");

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
    }
}