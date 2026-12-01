<%@ Page Title="Report Doctors Appointment Report" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="DoctorAppointments.aspx.cs" Inherits="NEWDMS.Appointment.reports.DoctorAppointments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>
        function OpenReport() {
            window.open("../../ReportViewer.aspx?type=DoctorAppt&FDate=" + $('#txtStartDate').val() + "&BranchID=" + $('#ddlBranch').val() + "&TDate=" + $('#txtEndDate').val() + "&A_DocID=" + $('#select_Doctor').val() + "&A_Status=" + $('#select_ApptStatus').val() + "&A_PPt_type=" + $('#select_ApptType').val() + "&A_Purpose=" + $('#select_ApptPurpose').val()
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        $(document).ready(function () {
            $('#txtStartDate, #txtEndDate').datepicker({ format: 'dd/mm/yyyy' });
            $('#txtStartDate').datepicker('setDate', new Date());
            $('#txtEndDate').datepicker('setDate', new Date());


            $('#TextBox1').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    $('#select_Doctor').val($('#TextBox1').val());
                    $("#select_Doctor option:selected").text();
                      return false;
                }
            });

        });


       
    </script>


    <br />
    <br />
    <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                                Doctors Appointment Report
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="control-group">
                                            <asp:Label ID="Label3" CssClass="control-label" runat="server" Text="From"></asp:Label>
                                            <div class="controls">
                                            <asp:TextBox ID="txtStartDate" autocomplete="off" ClientIDMode="Static" CssClass="form-control" runat="server"></asp:TextBox>
                                        </div>
                                            </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label2" CssClass="control-label" runat="server" Text="To"></asp:Label>
                                            <div class="controls">
                                            <asp:TextBox ID="txtEndDate" autocomplete="off" ClientIDMode="Static" CssClass="form-control" runat="server"></asp:TextBox>
                                        </div>
                                            </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label1" CssClass="control-label" runat="server" Text="Branch"></asp:Label>
                                            <div class="controls">
                                                <asp:DropDownList runat="server" ClientIDMode="Static" ID="ddlBranch" CssClass="span12"></asp:DropDownList>
                                            </div>
                                        </div>


                                        <div class="control-group">
                                            <div class="controls">

                                                <asp:Label ID="Label8" CssClass="control-label" runat="server" Text="Doctor "></asp:Label>
                                                <asp:TextBox ID="TextBox1" runat="server" autocomplete="off" ClientIDMode="Static" class="span2 allownumericwithoutdecimal" Style="width: 95px; font-weight: bold;"></asp:TextBox>
                                                <asp:DropDownList ID="select_Doctor" ClientIDMode="Static" runat="server"  Style="color: #2d2dff; font-size: 15px; font-weight: bold;"></asp:DropDownList>
                                            </div>
                                        </div>


                                        <div class="control-group">
                                            <asp:Label ID="Label6" class="control-label" runat="server" Text="Purpose"></asp:Label>
                                            <div class="controls">
                                                <asp:DropDownList ID="select_ApptPurpose" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 14px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                </asp:DropDownList>
                                            </div>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label4" class="control-label" runat="server" Text="Status"></asp:Label>
                                            <div class="controls">
                                                <asp:DropDownList ID="select_ApptStatus" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 14px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                    <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                                                    <asp:ListItem Text="Acive" Value="1"></asp:ListItem>
                                                    <asp:ListItem Text="Arrived" Value="2"></asp:ListItem>
                                                    <asp:ListItem Text="Treated" Value="3"></asp:ListItem>
                                                    <asp:ListItem Text="Didn't Come" Value="4"></asp:ListItem>
                                                    <asp:ListItem Text="Canceled" Value="0"></asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label7" class="control-label" runat="server" Text="Appt Type"></asp:Label>
                                            <div class="controls">
                                                <asp:DropDownList ID="select_ApptType" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 14px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                    <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                                                    <asp:ListItem Text="Appointment List" Value="1"></asp:ListItem>
                                                    <asp:ListItem Text="Emergency" Value="2"></asp:ListItem>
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
