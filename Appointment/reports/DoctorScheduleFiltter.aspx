<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="DoctorScheduleFiltter.aspx.cs" Inherits="NEWDMS.Appointment.reports.DoctorScheduleFiltter" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <script src="/js/include/bootstrap-datepicker.min2.js"></script>
      <script>
        function OpenReport() {
           
            window.open("../../ReportViewer.aspx?type=DoctorScheduleReport&FDate=" + $('#txtStartDate').val() + "&BranchID=" + $('#ddlBranch').val() + "&A_DocID=" + $('#select_Doctor').val()
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
          }


          $(function () {
              $(".dtpicker").datepicker({ minViewMode: 'months', viewMode: 'months', format: 'mm/yyyy' }).on('changeDate', function (e) {
                  $(this).datepicker('hide');

              });
          });

        //$(document).ready(function () {
        //    $('#txtStartDate, #txtEndDate').datepicker({ format: 'dd/mm/yyyy' });
        //    $('#txtStartDate').datepicker('setDate', new Date());
        //    $('#txtEndDate').datepicker('setDate', new Date());
        //});
      </script>


    <br /><br />
    <div id="page-content">      
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12"> 
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                               New Open File With Appointment Report
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="control-group">
                                            <asp:Label ID="Label3" CssClass="control-label" runat="server" Text="Select Month"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtStartDate" autocomplete="off" ClientIDMode="Static" CssClass="form-control dtpicker" runat="server"></asp:TextBox>
                                            </div>
                                        </div>
                                      
                                        <div class="control-group">
                                            <asp:Label ID="Label1" CssClass="control-label" runat="server" Text="Branch"></asp:Label>
                                            <div class="controls">
                                               <asp:DropDownList runat="server" ClientIDMode="Static" ID="ddlBranch" CssClass="span12" AutoPostBack="True" OnSelectedIndexChanged="dropChangeDocBranch_SelectedIndexChanged"></asp:DropDownList>
                                            </div>
                                        </div>

                                         <div class="control-group">
                                            <asp:Label ID="Label5" class="control-label" runat="server" Text="Doctors"></asp:Label>
                                            <div class="controls">
                                                <asp:DropDownList ID="select_Doctor" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 14px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                </asp:DropDownList>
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
