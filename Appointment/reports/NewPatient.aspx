<%@ Page Title="Report New Patient Report" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="NewPatient.aspx.cs" Inherits="NEWDMS.Appointment.reports.NewPatient" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
       <script>
        function OpenReport() {
           
            window.open("../../ReportViewer.aspx?type=NewPatient&FDate=" + $('#txtStartDate').val() + "&BranchID=" + $('#ddlBranch').val() + "&TDate=" + $('#txtEndDate').val() + "&A_Req=" + $('#A_Req').val() + "&A_DocID=" + $('#select_Doctor').val()
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        $(document).ready(function () {
            $('#txtStartDate, #txtEndDate').datepicker({ format: 'dd/mm/yyyy' });
            $('#txtStartDate').datepicker('setDate', new Date());
            $('#txtEndDate').datepicker('setDate', new Date());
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
                               New Patient Report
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
                                            <asp:Label ID="Label4" class="control-label" runat="server" Text="Request" Style="color: #ff00c8; font-weight: bold;"></asp:Label>
                                            <div class="controls">
                                               <asp:DropDownList ID="A_Req" ClientIDMode="Static" runat="server" CssClass="span8" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="ALL" Value="-1"></asp:ListItem>
                                                        <asp:ListItem Text="Only who request a dentist" Value="Y"></asp:ListItem>
                                                        <asp:ListItem Text="Only who didn't request a dentist" Value="N"></asp:ListItem>
                                                    </asp:DropDownList>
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
