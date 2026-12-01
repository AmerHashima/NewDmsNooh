<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="PrintReadyTryFilter.aspx.cs" Inherits="NEWDMS.Lab.PrintReadyTryFilter" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>
        function OpenReport() {
            window.open("../ReportViewer.aspx?type=PrintReadyTryFilter&Branch=" + $("#ddlBranch").val() + "&Doc=" + $("#select_Doctor").val() 
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }


      
        $(document).ready(function () {
            DoctorSales();
            $('#ddlBranch').change(function () {
                DoctorSales();
            });

        });


        function DoctorSales() {
            $.ajax({
                type: "POST",
                url: "PrintReadyTryFilter.aspx/DoctorSales",
                data: '{"ddlBranch" : "' + $("#ddlBranch").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#select_Doctor").empty();
                    $("#select_Doctor").append('<option value="-1">All Doctors</option>');
                    for (var i = 0; i < data.d.length; i++) {
                        $("#select_Doctor").append("<option value=" + data.d[i].EMP_ID + ">" + data.d[i].EMP_NAME_AR + " </option>");
                    }

                }
            });

        }


    


       


       

    </script>

      <br />
    <br />
    <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" style="margin-top: -40px;">
                            <header role="heading">
                               Print Ready Try Reports
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="control-group">

                                            <asp:Label ID="Label4" CssClass="control-label" runat="server" Text="Branch" Style="padding-right: 58px;"></asp:Label>
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="ddlBranch" CssClass="span4" Style="width: 220px"></asp:DropDownList>

                                        </div>

                                         <div class="control-group">
                                            <asp:Label ID="Label5" CssClass="control-label" runat="server" Text="Doctors" Style="padding-right: 55px;"></asp:Label>
                                            <asp:DropDownList runat="server" ClientIDMode="Static" ID="select_Doctor" CssClass="span4" Style="width: 220px"></asp:DropDownList>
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
