<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="PatientTreatment_billHis.aspx.cs" Inherits="NEWDMS.Doctors.reports.PatientTreatment_billHis" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>

       
        function OpenReport() {
            window.open("../../ReportViewer.aspx?type=PatientTreatmentBillHitory&fno=" + $('.txtfileno').val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

       
        function OpenPatients() {
            window.open("../../Appointment/QuickSearch.aspx", "AR", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=530, width=900");
        }

       

        function ChangePatient(fileNo) {
            $('.txtfileno').val(fileNo);
        }
       


        $(document).ready(function () {

        $('#txtfileno').bind("keydown", function (e) {
            if (e.which == 13) {
                e.preventDefault();
                OpenReport();
                return false;
            }
        });



        });
       


    </script>


     <br /><br />
    <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3" role="widget">
                            <header role="heading">
                                Patient Treatment & Bill Hitory Report
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <div class="control-group">
                                            <asp:Label ID="Label4" CssClass="control-label" runat="server" Text="File No "></asp:Label>
                                            <asp:TextBox ID="txtfileno" autofocus="" ClientIDMode="Static"  autocomplete="off"  runat="server" CssClass="txtfileno allownumericwithoutdecimal"></asp:TextBox>
                                                  <img src="/img/amchart/btn.png" id="btn_Patients" onclick="OpenPatients();" />
                                         
                                        </div>
                                        
                                      

                                        <div class="form-actions">
                                            <input onclick="OpenReport()" id="SFile" type="button" value="Search" class="btn medium btn-danger" />
                                           
                                        </div>

                                    </fieldset>
                                </div>
                            </div>
                        </div>
                    </article>
                </div>
            </section>
        </div>
    </div>
</asp:Content>
