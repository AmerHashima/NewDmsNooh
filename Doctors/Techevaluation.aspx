<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="Techevaluation.aspx.cs" Inherits="NEWDMS.Doctors.Techevaluation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <script>

        $(document).ready(function () {

            LoadLabRequest();


            $("#EvalOne").click(function () {
                $("#EvalOne").addClass("active");
                $("#EvalTwo").removeClass("active");
                $("#EvalThree").removeClass("active");
                $("#EvalFour").removeClass("active");
                $("#EvalFive").removeClass("active");
                $("#EvalNumber").val("1");
            });

            $("#EvalTwo").click(function () {
                $("#EvalTwo").addClass("active");
                $("#EvalOne").removeClass("active");
                $("#EvalThree").removeClass("active");
                $("#EvalFour").removeClass("active");
                $("#EvalFive").removeClass("active");
                $("#EvalNumber").val("2");
            });

            $("#EvalThree").click(function () {
                $("#EvalThree").addClass("active");
                $("#EvalOne").removeClass("active");
                $("#EvalTwo").removeClass("active");
                $("#EvalFour").removeClass("active");
                $("#EvalFive").removeClass("active");
                $("#EvalNumber").val("3");
            });

            $("#EvalFour").click(function () {
                $("#EvalFour").addClass("active");
                $("#EvalOne").removeClass("active");
                $("#EvalTwo").removeClass("active");
                $("#EvalThree").removeClass("active");
                $("#EvalFive").removeClass("active");
                $("#EvalNumber").val("4");
            });

            $("#EvalFive").click(function () {
                $("#EvalFive").addClass("active");
                $("#EvalOne").removeClass("active");
                $("#EvalTwo").removeClass("active");
                $("#EvalThree").removeClass("active");
                $("#EvalFour").removeClass("active");
                $("#EvalNumber").val("5");
            });




        });

        $(function () {
            var t = document.getElementById("ContentPlaceHolder1_txtNote");
            t.addEventListener("input", function () {
                var str = this.value;
                if (str.search(/'|"/g) !== -1) {
                    $('textarea[id*="txtNote"]').val(str.replace(/"|'/g, ''));
                }
            }, false);

        });

        function LoadLabRequest() {
            $.ajax({
                type: "POST",
                url: "Techevaluation.aspx/LoadLabRequest",
                data: '{"DOCID" : "' + <%=Session["UserId"]%> + '" ,"RequestNo":"-1","FileNo":"-1","LabStatus":"-1","TechID":"' + GetParameterByName('TechID') + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                    $("#TECHNICIANNAME").append(data.d[0].TECHNICIANNAME);
                    $("#TECHNICIANIMG").append('<img src="../PhotoLabTechnician/' + data.d[0].TECHNICIANIMG + '" width="114" height="114" alt="invoice icon" />');
                    $("#LabName").append(data.d[0].Lab_Name);
                    $("#REQUESTNO").append(data.d[0].REQUEST_NO);
                    $("#NAME").append(data.d[0].NAME);
                    $("#REQUEST_NO_Hid").val(data.d[0].REQUEST_NO);

                }

            });
        }

        function SaveEvaluation() {
            $.ajax({
                type: "POST",
                url: "Techevaluation.aspx/FunSaveEvaluation",
                data: '{"DOCID" : "' + <%=Session["UserId"]%> + '","TechID":"' + GetParameterByName('TechID') + '","EvalNumber":"' + $("#EvalNumber").val() + '","txtNote":"' + $('textarea[id*="txtNote"]').val() + '","REQUESTNO":"' + $("#REQUEST_NO_Hid").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    alert("Data Evaluation Save Done!");

                }

            });

        }

    </script>

    <input type="hidden" id="EvalNumber" />
    <input type="hidden" id="REQUEST_NO_Hid" />
    <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                                <span style="color: firebrick">Laboratory technician evaluation</span>

                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div style="height: 530px; overflow: auto;">
                                            <div id="invoice-id-01" class="invoice" style="width: 100%;">
                                                <div class="invoice-header">
                                                    <span id="TECHNICIANIMG"></span>
                                                    <div class="invoice-company-info pull-right">
                                                        <strong><span id="TECHNICIANNAME"></span></strong>
                                                        <br>
                                                        <span id="LabName"></span>
                                                        <br>
                                                        <span id="NAME"></span>
                                                        <br>
                                                        <span id="REQUESTNO"></span>
                                                        <br>
                                                    </div>
                                                </div>


                                                <div class="invoice-footer">


                                                    <div class="pagination pagination-large" style="text-align: center">
                                                        <h6>
                                                            <code>Evaluation score
                                                            </code></h6>
                                                        <ul>
                                                            <li id="EvalOne">
                                                                <a href="javascript:void(0);">1</a>
                                                            </li>
                                                            <li id="EvalTwo">
                                                                <a href="javascript:void(0);">2</a>
                                                            </li>
                                                            <li id="EvalThree">
                                                                <a href="javascript:void(0);">3</a>
                                                            </li>
                                                            <li id="EvalFour">
                                                                <a href="javascript:void(0);">4</a>
                                                            </li>
                                                            <li id="EvalFive">
                                                                <a href="javascript:void(0);">5</a>
                                                            </li>
                                                        </ul>


                                                        <div class="control-group warning">
                                                            <label class="control-label" style="color: black; font-size: 18px;">Doctor Note</label>
                                                            <div class="controls">
                                                                <textarea id="txtNote" runat="server" class="span6 uniform" style="color: black; font-size: 18px; margin-left: 0px;" rows="4"></textarea>

                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div class="">
                                                        <h3>
                                                            <input onclick="SaveEvaluation();" type="button" value="Save Evaluation" class="btn medium btn-danger" style="margin-top: -10px;" /></h3>
                                                    </div>
                                                </div>
                                            </div>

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
