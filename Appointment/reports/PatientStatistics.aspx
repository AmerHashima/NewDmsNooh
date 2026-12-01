<%@ Page Title="Report Patient Statistics Report" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="PatientStatistics.aspx.cs" Inherits="NEWDMS.Appointment.reports.PatientStatistics" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <script src="../../js/include/bootstrap-datepicker.min2.js"></script>
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

  <script>
        function OpenReport() {
           
            var str = $("#ContentPlaceHolder1_txtDate").val();
            var Month = str.split("/", 1);
            var Years = str.split("/" , 2);

            window.open("../../ReportViewer.aspx?type=PatientStatistics&FMonth=" + Month + "&BranchID=<%=Session["UserBranch"]%>&TYears=" + Years[1]
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

       

        $(function () {

            $(".dtpicker").datepicker({ minViewMode: 'months', viewMode: 'months', format: 'mm/yyyy' }).on('changeDate', function (e) {
                $(this).datepicker('hide');
              
            });
        });

    </script>


    <br /><br />
    <div id="page-content">      
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12"> 
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                              Patient Statistics Report
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="control-group">
                                            <asp:Label ID="Label3" CssClass="control-label" runat="server" Text="From"></asp:Label>
                                            <div class="controls">
                                                <input runat="server" id="txtDate"  readonly="readonly" class="span2 dtpicker" type="text" />
                                            </div>
                                        </div>
                                      
                                                    

                                       

                                         <div class="form-actions">
                                            <input onclick="OpenReport()" type="button" value="Search" class="btn medium btn-danger" />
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
