using DevExpress.XtraPrinting;
using DevExpress.XtraReports.UI;
using DevExpress.XtraReports.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Web;
using System.Web.UI.WebControls;

namespace NEWDMS
{
    public partial class ReportViewer : System.Web.UI.Page
    {
        DateTime DateFormat(string datestring)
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

        protected void Page_Load(object sender, EventArgs e)
        {
            #region Connection Handle 

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            #endregion

            if (Request.QueryString["type"] != null)
            {


                #region Patient Hitory Rpt

                if (Request.QueryString["type"] == "PatientHitory")
                {

                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

                    string fno = Request.QueryString["fno"].ToString();
                    // int BranchID = int.Parse(Request.QueryString["Branch"].ToString());
                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PATIENTHISTORYTableAdapter Da = new DataSetForReportsTableAdapters.RE_PATIENTHISTORYTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PATIENTHISTORYDataTable dt = new DataSetForReports.RE_PATIENTHISTORYDataTable();
                    Da.Fill(dt, int.Parse(fno), out Cl);

                    Appointment.reports.PatientHistoryReport _Report = new Appointment.reports.PatientHistoryReport();

                    _Report.Parameters["BranchName"].Value = da.CheckUserBranch(UserId).ToString();
                    _Report.Parameters["BranchName"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PATIENTHISTORY";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Patient Hitory For Civil Rpt

                if (Request.QueryString["type"] == "PatientHitoryCivil")
                {

                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

                    string CivilID = Request.QueryString["CivilID"].ToString();
                    // int BranchID = int.Parse(Request.QueryString["Branch"].ToString());
                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PATIENTHISTORYCIVILTableAdapter Da = new DataSetForReportsTableAdapters.RE_PATIENTHISTORYCIVILTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PATIENTHISTORYCIVILDataTable dt = new DataSetForReports.RE_PATIENTHISTORYCIVILDataTable();
                    Da.Fill(dt, Convert.ToInt64(CivilID), out Cl);

                    Appointment.reports.PatientHistoryReport _Report = new Appointment.reports.PatientHistoryReport();

                    _Report.Parameters["BranchName"].Value = da.CheckUserBranch(UserId).ToString();
                    _Report.Parameters["BranchName"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PATIENTHISTORYCIVIL";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region New Open File Rpt

                if (Request.QueryString["type"] == "NewOpenFile")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    int BranchID = int.Parse(Request.QueryString["BranchID"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_NEWOPENFILETableAdapter Da = new DataSetForReportsTableAdapters.RE_NEWOPENFILETableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_NEWOPENFILEDataTable dt = new DataSetForReports.RE_NEWOPENFILEDataTable();
                    Da.Fill(dt, FDate, TDate, BranchID, out Cl);

                    Appointment.reports.NewOpenFileReport _Report = new Appointment.reports.NewOpenFileReport();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_NEWOPENFILE";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region New Patient Rpt

                if (Request.QueryString["type"] == "NewPatient")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    int BranchID = int.Parse(Request.QueryString["BranchID"].ToString());

                    string A_Req = Request.QueryString["A_Req"].ToString();
                    int A_DocID = int.Parse(Request.QueryString["A_DocID"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_NEWPATIENTREQUESTTableAdapter Da = new DataSetForReportsTableAdapters.RE_NEWPATIENTREQUESTTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_NEWPATIENTREQUESTDataTable dt = new DataSetForReports.RE_NEWPATIENTREQUESTDataTable();
                    Da.Fill(dt, FDate, TDate, BranchID, A_Req, A_DocID, out Cl);

                    Appointment.reports.NewPatientReport _Report = new Appointment.reports.NewPatientReport();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_NEWPATIENTREQUEST";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region  New Open With Appt Rpt

                if (Request.QueryString["type"] == "NewOpenWithAppt")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    int BranchID = int.Parse(Request.QueryString["BranchID"].ToString());

                    int A_DocID = int.Parse(Request.QueryString["A_DocID"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_NEWOPENWITHAPPTTableAdapter Da = new DataSetForReportsTableAdapters.RE_NEWOPENWITHAPPTTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_NEWOPENWITHAPPTDataTable dt = new DataSetForReports.RE_NEWOPENWITHAPPTDataTable();
                    Da.Fill(dt, FDate, TDate, BranchID, A_DocID, out Cl);

                    Appointment.reports.NewOpenFileWithApptReport _Report = new Appointment.reports.NewOpenFileWithApptReport();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_NEWOPENWITHAPPT";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region  Patient Statistics Rpt

                if (Request.QueryString["type"] == "PatientStatistics")
                {


                    string FDate = Request.QueryString["FMonth"].ToString();
                    string TDate = Request.QueryString["TYears"].ToString();
                    int BranchID = int.Parse(Request.QueryString["BranchID"].ToString());

                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PATIENTSTATISTICSTableAdapter Da = new DataSetForReportsTableAdapters.RE_PATIENTSTATISTICSTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PATIENTSTATISTICSDataTable dt = new DataSetForReports.RE_PATIENTSTATISTICSDataTable();
                    Da.Fill(dt, FDate, TDate, BranchID, out Cl);

                    Appointment.reports.PatientStatisticsReport _Report = new Appointment.reports.PatientStatisticsReport();

                    _Report.Parameters["FMonth"].Value = DateTime.ParseExact(FDate, "MM", null);
                    _Report.Parameters["TYears"].Value = DateTime.ParseExact(TDate, "yyyy", null);
                    _Report.Parameters["FMonth"].Visible = false;
                    _Report.Parameters["TYears"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PATIENTSTATISTICS";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Doctor Appt Rpt

                if (Request.QueryString["type"] == "DoctorAppt")
                {

                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    int BranchID = int.Parse(Request.QueryString["BranchID"].ToString());
                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());
                    int A_DocID = int.Parse(Request.QueryString["A_DocID"].ToString());
                    int A_Status = int.Parse(Request.QueryString["A_Status"].ToString());
                    int A_PPt_type = int.Parse(Request.QueryString["A_PPt_type"].ToString());
                    int A_Purpose = int.Parse(Request.QueryString["A_Purpose"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_DOCTORAPPOINTMENTTableAdapter Da = new DataSetForReportsTableAdapters.RE_DOCTORAPPOINTMENTTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_DOCTORAPPOINTMENTDataTable dt = new DataSetForReports.RE_DOCTORAPPOINTMENTDataTable();
                    Da.Fill(dt, FDate, TDate, BranchID, A_DocID, A_Status, A_PPt_type, A_Purpose, out Cl);

                    Appointment.reports.DoctorAppointmentsReport _Report = new Appointment.reports.DoctorAppointmentsReport();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["BranchName"].Value = BranchID.ToString() == "-1" ? "All Branch" : da.CheckUserBranch(UserId).ToString();
                    _Report.Parameters["BranchName"].Visible = false;
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_DOCTORAPPOINTMENT";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Print Open File Bill Rpt

                if (Request.QueryString["type"] == "PrintOpFile")
                {

                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

                    string fno = Request.QueryString["fno"].ToString();
                    // int BranchID = int.Parse(Request.QueryString["Branch"].ToString());
                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PRINTOPFILETableAdapter Da = new DataSetForReportsTableAdapters.RE_PRINTOPFILETableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PRINTOPFILEDataTable dt = new DataSetForReports.RE_PRINTOPFILEDataTable();
                    Da.Fill(dt, int.Parse(fno), out Cl);

                    Appointment.reports.PrintOpFile _Report = new Appointment.reports.PrintOpFile();

                    _Report.Parameters["BranchName"].Value = da.CheckUserBranch(UserId).ToString();
                    _Report.Parameters["BranchName"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PRINTOPFILE";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region  Doctor Schedule Report

                if (Request.QueryString["type"] == "DoctorScheduleReport")
                {


                    string MonthDate = Request.QueryString["FDate"].ToString();
                    string yearsDate = Request.QueryString["FDate"].ToString();

                    string Month = yearsDate.Split('/')[0];
                    string Years = MonthDate.Split('/')[1];

                    //  int BranchID = int.Parse(Request.QueryString["BranchID"].ToString());
                    int A_DocID = int.Parse(Request.QueryString["A_DocID"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_SHOWSCHEDULETableAdapter Da = new DataSetForReportsTableAdapters.RE_SHOWSCHEDULETableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_SHOWSCHEDULEDataTable dt = new DataSetForReports.RE_SHOWSCHEDULEDataTable();
                    Da.Fill(dt, A_DocID, Month, Years, out Cl);

                    Appointment.reports.DoctorScheduleReport _Report = new Appointment.reports.DoctorScheduleReport();

                    _Report.Parameters["Schedule"].Value = Request.QueryString["FDate"].ToString();
                    _Report.Parameters["Schedule"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_SHOWSCHEDULE";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region COLLECTED MONEY FOR DOC

                if (Request.QueryString["type"] == "COLLECTED_MONEY_FOR_DOC")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    int P_DOC_ID = int.Parse(Request.QueryString["A_DocID"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.SP_COLLECTED_MONEY_FOR_DOCTableAdapter Da = new DataSetForReportsTableAdapters.SP_COLLECTED_MONEY_FOR_DOCTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.SP_COLLECTED_MONEY_FOR_DOCDataTable dt = new DataSetForReports.SP_COLLECTED_MONEY_FOR_DOCDataTable();
                    Da.Fill(dt, P_DOC_ID, FDate, TDate, out Cl);

                    Doctors.reports.BillCollectedMoneyForDoctorReport _Report = new Doctors.reports.BillCollectedMoneyForDoctorReport();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "SP_COLLECTED_MONEY_FOR_DOC";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Treatment Paid Bill

                if (Request.QueryString["type"] == "PatientTreatmentBillHitory")
                {



                    int P_Patient_ID = int.Parse(Request.QueryString["fno"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.SP_TREATMENTPAIDBILLTableAdapter Da = new DataSetForReportsTableAdapters.SP_TREATMENTPAIDBILLTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.SP_TREATMENTPAIDBILLDataTable dt = new DataSetForReports.SP_TREATMENTPAIDBILLDataTable();
                    Da.Fill(dt, P_Patient_ID, out Cl);

                    Doctors.reports.PatientTreatment_billHisReport _Report = new Doctors.reports.PatientTreatment_billHisReport();
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "SP_TREATMENTPAIDBILL";
                    _Report.FillDataSource();



                    DataSetForReportsTableAdapters.SP_RELATETREAMTENTPAIDBILLTableAdapter Daa = new DataSetForReportsTableAdapters.SP_RELATETREAMTENTPAIDBILLTableAdapter();

                    Daa.Connection = conn;
                    DataSetForReports.SP_RELATETREAMTENTPAIDBILLDataTable dts = new DataSetForReports.SP_RELATETREAMTENTPAIDBILLDataTable();
                    Daa.Fill(dts, P_Patient_ID, out Cl);

                    Doctors.reports.PatientBillRelateTreamtentReport _unReport = new Doctors.reports.PatientBillRelateTreamtentReport();
                    _unReport.DataSource = dts.DefaultView;
                    _unReport.DataMember = "SP_RELATETREAMTENTPAIDBILL";
                    _unReport.FillDataSource();


                    XRSubreport subsubReport = _Report.FindControl("xrSubreport2", true) as XRSubreport;
                    subsubReport.ReportSource = _unReport;




                    DataSetForReportsTableAdapters.SP_LABPAIDBILLTableAdapter Daas = new DataSetForReportsTableAdapters.SP_LABPAIDBILLTableAdapter();

                    Daas.Connection = conn;
                    DataSetForReports.SP_LABPAIDBILLDataTable dtss = new DataSetForReports.SP_LABPAIDBILLDataTable();
                    Daas.Fill(dtss, P_Patient_ID, out Cl);

                    Doctors.reports.PatientBillRelateLabReport _unReportLab = new Doctors.reports.PatientBillRelateLabReport();
                    _unReportLab.DataSource = dtss.DefaultView;
                    _unReportLab.DataMember = "SP_LABPAIDBILL";
                    _unReportLab.FillDataSource();


                    XRSubreport _subsubReport = _Report.FindControl("xrSubreport1", true) as XRSubreport;
                    _subsubReport.ReportSource = _unReportLab;




                    ASPxWebDocumentViewer1.OpenReport(_Report);





                }
                #endregion

                #region Patient birthday Rpt

                if (Request.QueryString["type"] == "Patientbirthday")
                {

                    string DayFDate = Request.QueryString["FDate"].ToString();
                    string MonthTDate = Request.QueryString["TDate"].ToString();

                    string Day = DayFDate.Split('/')[0];
                    string Month = MonthTDate.Split('/')[1];

                    int BranchID = int.Parse(Request.QueryString["BranchID"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.SP_PATIENTBIRTHDAYTableAdapter Da = new DataSetForReportsTableAdapters.SP_PATIENTBIRTHDAYTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.SP_PATIENTBIRTHDAYDataTable dt = new DataSetForReports.SP_PATIENTBIRTHDAYDataTable();
                    Da.Fill(dt, Day, Month, BranchID, out Cl);

                    Manager.reports.PatientbirthdayReport _Report = new Manager.reports.PatientbirthdayReport();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(Day, "dd", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(Month, "MM", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "SP_PATIENTBIRTHDAY";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Cashier Print Request Rpt

                if (Request.QueryString["type"] == "CashierPrintRequest")
                {

                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

                    string R_No = Request.QueryString["R_No"].ToString();

                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PRINTREQUESTTableAdapter Da = new DataSetForReportsTableAdapters.RE_PRINTREQUESTTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PRINTREQUESTDataTable dt = new DataSetForReports.RE_PRINTREQUESTDataTable();
                    Da.Fill(dt, int.Parse(R_No), out Cl);

                    Billing.Reports.PrintRequest _Report = new Billing.Reports.PrintRequest();

                    // _Report.Parameters["BranchName"].Value = da.CheckUserBranch(UserId).ToString();
                    //  _Report.Parameters["BranchName"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PRINTREQUEST";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Cashier Print Bill Request Rpt

                if (Request.QueryString["type"] == "CashierPrintBillRequest")
                {

                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

                    string R_No = Request.QueryString["R_No"].ToString();

                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PRINTREQUESTTableAdapter Da = new DataSetForReportsTableAdapters.RE_PRINTREQUESTTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PRINTREQUESTDataTable dt = new DataSetForReports.RE_PRINTREQUESTDataTable();
                    Da.Fill(dt, int.Parse(R_No), out Cl);

                    Billing.Reports.PrintBillRequest _Report = new Billing.Reports.PrintBillRequest();

                    // _Report.Parameters["BranchName"].Value = da.CheckUserBranch(UserId).ToString();
                    //  _Report.Parameters["BranchName"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PRINTREQUEST";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Patient bill Hitory Rpt

                if (Request.QueryString["type"] == "PatientBill_Hitory")
                {

                    string fno = Request.QueryString["fno"].ToString();
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PATIENT_BILL_HISTTableAdapter Da = new DataSetForReportsTableAdapters.RE_PATIENT_BILL_HISTTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PATIENT_BILL_HISTDataTable dt = new DataSetForReports.RE_PATIENT_BILL_HISTDataTable();
                    Da.Fill(dt, int.Parse(fno), out Cl);

                    Billing.Reports.PatBillHist _Report = new Billing.Reports.PatBillHist();

                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PATIENT_BILL_HIST";
                    _Report.FillDataSource();



                    DataSetForReportsTableAdapters.RE_PATIENT_BILL_HISTUNPAIDTableAdapter Daas = new DataSetForReportsTableAdapters.RE_PATIENT_BILL_HISTUNPAIDTableAdapter();

                    Daas.Connection = conn;
                    DataSetForReports.RE_PATIENT_BILL_HISTUNPAIDDataTable dtss = new DataSetForReports.RE_PATIENT_BILL_HISTUNPAIDDataTable();
                    Daas.Fill(dtss, int.Parse(fno), out Cl);

                    Billing.Reports.PatBillHistUnpaid _unReportLab = new Billing.Reports.PatBillHistUnpaid();
                    _unReportLab.DataSource = dtss.DefaultView;
                    _unReportLab.DataMember = "RE_PATIENT_BILL_HISTUNPAID";
                    _unReportLab.FillDataSource();


                    XRSubreport _subsubReport = _Report.FindControl("xrSubreport1", true) as XRSubreport;
                    _subsubReport.ReportSource = _unReportLab;



                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Advance Info Rpt

                if (Request.QueryString["type"] == "AdvanceInfo")
                {

                    string fno = Request.QueryString["fno"].ToString();
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_ADVANCE_INFOTableAdapter Da = new DataSetForReportsTableAdapters.RE_ADVANCE_INFOTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_ADVANCE_INFODataTable dt = new DataSetForReports.RE_ADVANCE_INFODataTable();
                    Da.Fill(dt, int.Parse(fno), out Cl);

                    Billing.Reports.ADVANCE_INFO _Report = new Billing.Reports.ADVANCE_INFO();

                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_ADVANCE_INFO";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region New Insurance Deserved Rpt

                if (Request.QueryString["type"] == "NewInsuranceDesreved")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    string CompID = Request.QueryString["CompID"].ToString();
                    int FBranch = int.Parse(Request.QueryString["Branch"].ToString());
                    int FDoc = int.Parse(Request.QueryString["Doc"].ToString());
                    int FInsu = int.Parse(Request.QueryString["Insu"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_NEWINSURANCEDESREVEDTableAdapter Da = new DataSetForReportsTableAdapters.RE_NEWINSURANCEDESREVEDTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_NEWINSURANCEDESREVEDDataTable dt = new DataSetForReports.RE_NEWINSURANCEDESREVEDDataTable();
                    Da.Fill(dt, FDate, TDate, CompID, FBranch, FDoc, FInsu, out Cl);

                    Accounting.reports.N_InsuranceDesrReport1 _Report = new Accounting.reports.N_InsuranceDesrReport1();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_NEWINSURANCEDESREVED";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region InsuranceLitter1 Insurance Deserved Rpt

                if (Request.QueryString["type"] == "InsuranceLitter1")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    string CompID = Request.QueryString["CompID"].ToString();
                    int FBranch = int.Parse(Request.QueryString["Branch"].ToString());
                    int FDoc = int.Parse(Request.QueryString["Doc"].ToString());
                    int FInsu = int.Parse(Request.QueryString["Insu"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_INSURANCELITTER1TableAdapter Da = new DataSetForReportsTableAdapters.RE_INSURANCELITTER1TableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_INSURANCELITTER1DataTable dt = new DataSetForReports.RE_INSURANCELITTER1DataTable();
                    Da.Fill(dt, FDate, TDate, CompID, FBranch, FDoc, FInsu, out Cl);

                    Accounting.reports.insuranceLitter1 _Report = new Accounting.reports.insuranceLitter1();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_INSURANCELITTER1";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region InsuranceLitter2 Insurance Deserved Rpt

                if (Request.QueryString["type"] == "InsuranceLitter2")
                {

                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    string CompID = Request.QueryString["CompID"].ToString();
                    int FBranch = int.Parse(Request.QueryString["Branch"].ToString());
                    int FDoc = int.Parse(Request.QueryString["Doc"].ToString());
                    int FInsu = int.Parse(Request.QueryString["Insu"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_INSURANCELITTER1TableAdapter Da = new DataSetForReportsTableAdapters.RE_INSURANCELITTER1TableAdapter();
                    Da.Connection = conn;
                    DataSetForReports.RE_INSURANCELITTER1DataTable dt = new DataSetForReports.RE_INSURANCELITTER1DataTable();
                    Da.Fill(dt, FDate, TDate, CompID, FBranch, FDoc, FInsu, out Cl);

                    Accounting.reports.insuranceLitter2 _Report = new Accounting.reports.insuranceLitter2();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_INSURANCELITTER1";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);
                }
                #endregion

                #region New Collected Money Rpt

                if (Request.QueryString["type"] == "NewCollectedMoney")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    string BranchID = Request.QueryString["BranchID"].ToString();
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_NEWCOLLECDEMONEYTableAdapter Da = new DataSetForReportsTableAdapters.RE_NEWCOLLECDEMONEYTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_NEWCOLLECDEMONEYDataTable dt = new DataSetForReports.RE_NEWCOLLECDEMONEYDataTable();
                    Da.Fill(dt, FDate, TDate, BranchID, out Cl);

                    Manager.reports.NewCollecdMoneyReport _Report = new Manager.reports.NewCollecdMoneyReport();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_NEWCOLLECDEMONEY";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region New Sales Rpt

                if (Request.QueryString["type"] == "NewSales")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    string BranchID = Request.QueryString["BranchID"].ToString();
                    string BillType = Request.QueryString["BillType"].ToString();
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_NEWSALESTableAdapter Da = new DataSetForReportsTableAdapters.RE_NEWSALESTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_NEWSALESDataTable dt = new DataSetForReports.RE_NEWSALESDataTable();
                    Da.Fill(dt, FDate, TDate, BranchID, BillType, out Cl);

                    Manager.reports.NewSalesReport _Report = new Manager.reports.NewSalesReport();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_NEWSALES";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Print LAB Bill Rpt

                if (Request.QueryString["type"] == "Printlabbill")
                {

                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

                    string fno = Request.QueryString["BILLNO"].ToString();
                    // int BranchID = int.Parse(Request.QueryString["Branch"].ToString());
                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PRINTLABBILLTableAdapter Da = new DataSetForReportsTableAdapters.RE_PRINTLABBILLTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PRINTLABBILLDataTable dt = new DataSetForReports.RE_PRINTLABBILLDataTable();
                    Da.Fill(dt, int.Parse(fno), out Cl);

                    Billing.Reports.PrintLabBill _Report = new Billing.Reports.PrintLabBill();

                    _Report.Parameters["BranchName"].Value = da.CheckUserBranch(UserId).ToString();
                    _Report.Parameters["BranchName"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PRINTLABBILL";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Print Advance Bill Rpt

                if (Request.QueryString["type"] == "PrintAdvanceBill")
                {

                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

                    string fno = Request.QueryString["BILLNO"].ToString();
                    // int BranchID = int.Parse(Request.QueryString["Branch"].ToString());
                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PRINTADVANCEBILLTableAdapter Da = new DataSetForReportsTableAdapters.RE_PRINTADVANCEBILLTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PRINTADVANCEBILLDataTable dt = new DataSetForReports.RE_PRINTADVANCEBILLDataTable();
                    Da.Fill(dt, int.Parse(fno), out Cl);

                    Billing.Reports.PrintAdvanceBill _Report = new Billing.Reports.PrintAdvanceBill();

                    _Report.Parameters["BranchName"].Value = da.CheckUserBranch(UserId).ToString();
                    _Report.Parameters["BranchName"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PRINTADVANCEBILL";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Print Recharge Bill Rpt

                if (Request.QueryString["type"] == "PrintRechargeBill")
                {

                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

                    string fno = Request.QueryString["BILLNO"].ToString();
                    // int BranchID = int.Parse(Request.QueryString["Branch"].ToString());
                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PRINTRECHARGEBILLTableAdapter Da = new DataSetForReportsTableAdapters.RE_PRINTRECHARGEBILLTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PRINTRECHARGEBILLDataTable dt = new DataSetForReports.RE_PRINTRECHARGEBILLDataTable();
                    Da.Fill(dt, int.Parse(fno), out Cl);

                    Billing.Reports.PrintRechargBill _Report = new Billing.Reports.PrintRechargBill();

                    _Report.Parameters["BranchName"].Value = da.CheckUserBranch(UserId).ToString();
                    _Report.Parameters["BranchName"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PRINTRECHARGEBILL";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Print Treatment Bill Rpt

                if (Request.QueryString["type"] == "PrintTreatmentBill")
                {

                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

                    string fno = Request.QueryString["BILLNO"].ToString();
                    // int BranchID = int.Parse(Request.QueryString["Branch"].ToString());
                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PRINTTREATMENTBILLTableAdapter Da = new DataSetForReportsTableAdapters.RE_PRINTTREATMENTBILLTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PRINTTREATMENTBILLDataTable dt = new DataSetForReports.RE_PRINTTREATMENTBILLDataTable();
                    Da.Fill(dt, int.Parse(fno), out Cl);

                    Billing.Reports.PrintTreatBill _Report = new Billing.Reports.PrintTreatBill();

                    _Report.Parameters["BranchName"].Value = da.CheckUserBranch(UserId).ToString();
                    _Report.Parameters["BranchName"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PRINTTREATMENTBILL";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Print Treatment Insurance Bill Rpt

                if (Request.QueryString["type"] == "PrintTreatmentIsuranceBill")
                {

                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

                    string fno = Request.QueryString["BILLNO"].ToString();
                    // int BranchID = int.Parse(Request.QueryString["Branch"].ToString());
                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PRINTTREATMENTINSURBILLTableAdapter Da = new DataSetForReportsTableAdapters.RE_PRINTTREATMENTINSURBILLTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PRINTTREATMENTINSURBILLDataTable dt = new DataSetForReports.RE_PRINTTREATMENTINSURBILLDataTable();
                    Da.Fill(dt, int.Parse(fno), out Cl);

                    Billing.Reports.PrintTreatInsuranceBill _Report = new Billing.Reports.PrintTreatInsuranceBill();

                    _Report.Parameters["BranchName"].Value = da.CheckUserBranch(UserId).ToString();
                    _Report.Parameters["BranchName"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PRINTTREATMENTINSURBILL";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region New Patient Ortho Rpt

                if (Request.QueryString["type"] == "PatientOrtho")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    string BranchID = Request.QueryString["BranchID"].ToString();
                    Object Cl = "";

                    DataSetForReportsTableAdapters.SP_PATIENT_ORTHOTableAdapter Da = new DataSetForReportsTableAdapters.SP_PATIENT_ORTHOTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.SP_PATIENT_ORTHODataTable dt = new DataSetForReports.SP_PATIENT_ORTHODataTable();
                    Da.Fill(dt, FDate, int.Parse(TDate), int.Parse(BranchID), out Cl);

                    Manager.reports.PatientOrthoReport1 _Report = new Manager.reports.PatientOrthoReport1();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "yyyy", null);
                    _Report.Parameters["ToD"].Value = TDate;
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "SP_PATIENT_ORTHO";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Treatment Plan Rpt

                if (Request.QueryString["type"] == "TreatmentPlan")
                {


                    string APPT = Request.QueryString["APPT"].ToString();
                    string PatientID = Request.QueryString["PatientID"].ToString();
                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());

                    Object Cl = "";
                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();
                    DataSetForReportsTableAdapters.SP_TREATMENTPLANTableAdapter Da = new DataSetForReportsTableAdapters.SP_TREATMENTPLANTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.SP_TREATMENTPLANDataTable dt = new DataSetForReports.SP_TREATMENTPLANDataTable();
                    Da.Fill(dt, int.Parse(APPT), int.Parse(PatientID), out Cl);

                    Doctors.reports.TreatPlan _Report = new Doctors.reports.TreatPlan();

                    _Report.Parameters["BranchName"].Value = da.CheckUserBranch(UserId).ToString();
                    _Report.Parameters["BranchName"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "SP_TREATMENTPLAN";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion


                #region OLD Sales Rpt

                if (Request.QueryString["type"] == "SalesReport")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    string BranchID = Request.QueryString["Branch"].ToString();
                    string CahsierID = Request.QueryString["CahsierID"].ToString();
                    string DocID =    Request.QueryString["Doc"].ToString();
                    string BillType = Request.QueryString["BillType"].ToString();
                    string PayMode = Request.QueryString["PayMode"].ToString();
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_OLDSALESTableAdapter Da = new DataSetForReportsTableAdapters.RE_OLDSALESTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_OLDSALESDataTable dt = new DataSetForReports.RE_OLDSALESDataTable();
                    Da.Fill(dt, FDate, TDate, BranchID, CahsierID, int.Parse(DocID), BillType , PayMode, out Cl);

                    Accounting.reports.moneyReport.SALES_Report1 _Report = new Accounting.reports.moneyReport.SALES_Report1();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_OLDSALES";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion


                #region OLD Collecde Money Rpt

                if (Request.QueryString["type"] == "CollecdeMoneyReport")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    string BranchID = Request.QueryString["Branch"].ToString();
                    string CahsierID = Request.QueryString["CahsierID"].ToString();
                    string DocID = Request.QueryString["Doc"].ToString();
                    string BillType = Request.QueryString["BillType"].ToString();
                    string PayMode = Request.QueryString["PayMode"].ToString();
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_OLDCOLLECDEMONEYTableAdapter Da = new DataSetForReportsTableAdapters.RE_OLDCOLLECDEMONEYTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_OLDCOLLECDEMONEYDataTable dt = new DataSetForReports.RE_OLDCOLLECDEMONEYDataTable();
                    Da.Fill(dt, FDate, TDate, BranchID, CahsierID, int.Parse(DocID), BillType, PayMode, out Cl);

                    Accounting.reports.moneyReport.CollecdeMoneyReport1 _Report = new Accounting.reports.moneyReport.CollecdeMoneyReport1();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_OLDCOLLECDEMONEY";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Doctor Cost Rpt

                if (Request.QueryString["type"] == "DoctorCost")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    string BranchID = Request.QueryString["Branch"].ToString();
                    string DocID = Request.QueryString["Doc"].ToString();

                    DataSetForReports.RE_DOCTOR_COSTDataTable dt = new DataSetForReports.RE_DOCTOR_COSTDataTable();
                    using (OracleCommand cmd = new OracleCommand("DMS.RE_DOCTOR_COST", conn))
                    using (OracleDataAdapter adapter = new OracleDataAdapter(cmd))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("A_FROM", OracleDbType.Varchar2).Value = FDate;
                        cmd.Parameters.Add("A_TO", OracleDbType.Varchar2).Value = TDate;
                        cmd.Parameters.Add("A_BRANCH", OracleDbType.Varchar2).Value = BranchID;
                        cmd.Parameters.Add("A_DOCID", OracleDbType.Varchar2).Value = DocID;
                        cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
                        adapter.Fill(dt);
                    }

                    Accounting.reports.CostForDocReport1 _Report = new Accounting.reports.CostForDocReport1();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_DOCTOR_COST";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion


                #region salse crc Rpt

                if (Request.QueryString["type"] == "salse_crcReport")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    string BranchID = Request.QueryString["Branch"].ToString();
                    string DocID = Request.QueryString["Doc"].ToString();
                    string cashierID = Request.QueryString["CahsierID"].ToString();

                    Object Cl = "";
                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();
                    DataSetForReportsTableAdapters.SP_SALES_CRC_REPTableAdapter Da = new DataSetForReportsTableAdapters.SP_SALES_CRC_REPTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.SP_SALES_CRC_REPDataTable dt = new DataSetForReports.SP_SALES_CRC_REPDataTable();
                    Da.Fill(dt, FDate, TDate, BranchID, cashierID , int.Parse(DocID), out Cl);

                    Accounting.reports.moneyReport.salse_crcReport1 _Report = new Accounting.reports.moneyReport.salse_crcReport1();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "SP_SALES_CRC_REP";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

                #region Print Patient File Rpt

                if (Request.QueryString["type"] == "PrintPatientFile")
                {

                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

                    string fno = Request.QueryString["fno"].ToString();
                    // int BranchID = int.Parse(Request.QueryString["Branch"].ToString());
                    int UserId = int.Parse(HttpContext.Current.Session["UserId"].ToString());
                    Object Cl = "";

                    DataSetForReportsTableAdapters.SP_GETPATIENTPRINTFILETableAdapter Da = new DataSetForReportsTableAdapters.SP_GETPATIENTPRINTFILETableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.SP_GETPATIENTPRINTFILEDataTable dt = new DataSetForReports.SP_GETPATIENTPRINTFILEDataTable();
                    Da.Fill(dt, int.Parse(fno), out Cl);

                    Appointment.reports.Print_P_FileReport1 _Report = new Appointment.reports.Print_P_FileReport1();

                    //_Report.Parameters["BranchName"].Value = da.CheckUserBranch(UserId).ToString();
                    //_Report.Parameters["BranchName"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "SP_GETPATIENTPRINTFILE";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion


                #region Doctors Comm Rpt

                if (Request.QueryString["type"] == "DoctorCommission")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string BranchID = Request.QueryString["Branch"].ToString();
                    string DocID = Request.QueryString["Doc"].ToString();
                  
                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_DOCTOR_COMMISSIONTableAdapter Da = new DataSetForReportsTableAdapters.RE_DOCTOR_COMMISSIONTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_DOCTOR_COMMISSIONDataTable dt = new DataSetForReports.RE_DOCTOR_COMMISSIONDataTable();
                    Da.Fill(dt, FDate, int.Parse(BranchID),  int.Parse(DocID), out Cl);

                    Accounting.reports.GeneralReports.DoctorCommissionReport _Report = new Accounting.reports.GeneralReports.DoctorCommissionReport();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_DOCTOR_COMMISSION";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion


                #region Print Ready Try Filter Rpt

                if (Request.QueryString["type"] == "PrintReadyTryFilter")
                {


                    string BranchID = Request.QueryString["Branch"].ToString();
                    string DocID = Request.QueryString["Doc"].ToString();

                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_PRINTREADYTRYTableAdapter Da = new DataSetForReportsTableAdapters.RE_PRINTREADYTRYTableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_PRINTREADYTRYDataTable dt = new DataSetForReports.RE_PRINTREADYTRYDataTable();
                    Da.Fill(dt, int.Parse(BranchID), int.Parse(DocID), out Cl);

                    Lab.PrintReadyTryReport _Report = new Lab.PrintReadyTryReport();

                   // _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "MM/yyyy", null);
                   // _Report.Parameters["FromD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_PRINTREADYTRY";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion


                #region Free Open File Rpt

                if (Request.QueryString["type"] == "FreeOpenFileFilter")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string TDate = Request.QueryString["TDate"].ToString();
                    string BranchID = Request.QueryString["Branch"].ToString();
                   

                    Object Cl = "";
                    DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();
                    DataSetForReportsTableAdapters.RE_FREEOPENFILETableAdapter Da = new DataSetForReportsTableAdapters.RE_FREEOPENFILETableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_FREEOPENFILEDataTable dt = new DataSetForReports.RE_FREEOPENFILEDataTable();
                    Da.Fill(dt, FDate, TDate, int.Parse(BranchID),  out Cl);

                    Accounting.reports.PatientReports.FreeOpenFileReport _Report = new Accounting.reports.PatientReports.FreeOpenFileReport();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
                    _Report.Parameters["ToD"].Value = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.Parameters["ToD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_FREEOPENFILE";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion


                #region Doctors TotalIncome Rpt

                if (Request.QueryString["type"] == "DoctorTotalIncome")
                {


                    string FDate = Request.QueryString["FDate"].ToString();
                    string BranchID = Request.QueryString["Branch"].ToString();
                   

                    Object Cl = "";

                    DataSetForReportsTableAdapters.RE_DOCTOR_TOTALINCOMETableAdapter Da = new DataSetForReportsTableAdapters.RE_DOCTOR_TOTALINCOMETableAdapter();

                    Da.Connection = conn;
                    DataSetForReports.RE_DOCTOR_TOTALINCOMEDataTable dt = new DataSetForReports.RE_DOCTOR_TOTALINCOMEDataTable();
                    Da.Fill(dt, FDate, int.Parse(BranchID), out Cl);

                    Accounting.reports.GeneralReports.DoctorTotalIncomeReport _Report = new Accounting.reports.GeneralReports.DoctorTotalIncomeReport();

                    _Report.Parameters["FromD"].Value = DateTime.ParseExact(FDate, "MM/yyyy", null);
                    _Report.Parameters["FromD"].Visible = false;
                    _Report.DataSource = dt.DefaultView;
                    _Report.DataMember = "RE_DOCTOR_TOTALINCOME";
                    _Report.FillDataSource();
                    ASPxWebDocumentViewer1.OpenReport(_Report);

                }
                #endregion

            }
        }
    }
}
