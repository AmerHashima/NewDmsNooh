<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="DoctorLabRequest.aspx.cs" Inherits="NEWDMS.Doctors.DoctorLabRequest" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>

        $(document).ready(function () {

            LoadLabRequest();


            $('#select_ApptStatus').change(function () {
                LoadLabRequest();

            });


            $('#File_No').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    LoadLabRequest();
                    return false;
                }
            });


            $('#Request_No').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    LoadLabRequest();
                    return false;
                }
            });

        });

        function LoadLabRequest() {

            var Faa = $("#File_No").val();
            var Raa = $("#Request_No").val();

            $.ajax({
                type: "POST",
                url: "DoctorLabRequest.aspx/LoadLabRequest",
                data: '{"DOCID" : "' + <%=Session["UserId"]%> + '" ,"RequestNo":"' + (Raa == "" ? "-1" : Raa) + '","FileNo":"' + (Faa == "" ? "-1" : Faa) + '","LabStatus":"' + $("#select_ApptStatus").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#tblLabs_Request tr:gt(0)").empty();
                    var template = '';
                    for (var i = 0; i < data.d.length; i++) {
                        template = template +
                            '<tr>' +
                            '<td style="color:#666666;">' + data.d[i].REQUEST_NO + '</td>' +
                            '<td>' + data.d[i].LabCode + '</td>' +
                            '<td style="width: 320px;">' + data.d[i].Lab_Name + '</td>' +
                            '<td>' + data.d[i].QTY + '</td>' +
                            '<td style="width: 150px;">' + data.d[i].REQUEST_DATE + '</td>' +
                            '<td style="color:red" >' + data.d[i].DEAD_DATE + '</td>' +
                            '<td>' + data.d[i].PF_SEQ + '</td>' +
                            '<td style="color:#666666;font-size: 12px;">' + data.d[i].NAME + '</td>';
                        if (data.d[i].REQUESTSTATUS == 'NEW') {
                            template = template +
                                '<td  style="background-color: #C64184; color: #FFFFFF;font-size:14px">' + data.d[i].REQUESTSTATUS + '</td>';
                        }
                        else if (data.d[i].REQUESTSTATUS == 'READY') {
                            template = template +
                                '<td  style="background-color: #4eff53; color: #020202;font-size:14px">' + data.d[i].REQUESTSTATUS + '</td>';
                        }
                        else if (data.d[i].REQUESTSTATUS == 'In-Process') {
                            template = template +
                                '<td  style="background-color: yellow; color: #020202;font-size:14px">' + data.d[i].REQUESTSTATUS + '</td>';
                        }
                        else if (data.d[i].REQUESTSTATUS == 'Try') {
                            template = template +
                                '<td  style="background-color: #004fc6; color: #FFFFFF;font-size:14px">' + data.d[i].REQUESTSTATUS + '</td>';
                        }
                        else if (data.d[i].REQUESTSTATUS == 'After Try') {
                            template = template +
                                '<td  style="background-color: gray; color: #FFFFFF;font-size:14px">' + data.d[i].REQUESTSTATUS + '</td>';
                        }

                        template = template +
                            '<td   style="cursor: pointer;background-color: gray; color: #FFFFFF;font-size:14px;color:blue" onclick="Techeva(' + data.d[i].TechID + ')">' + data.d[i].TECHNICIANNAME + '</td>' +
                            '</tr>'
                    }

                    $('#tblLabs_Request').append(template);
                }
            });
        }

        function Techeva(ID) {
            var w = 900;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("Techevaluation.aspx?TechID=" + ID, "A", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=550, top=' + tops + ', left=' + left);

        }

    </script>

    <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                                <span style="color: firebrick">Doctor Lab Request Status &nbsp;&nbsp; <------------> </span>
                                <span class="first-child" style="color: firebrick; font-size: 15px;">&nbsp;&nbsp; Hello DR.<strong style="text-transform: uppercase;"><%=Session["NAME_Emp"]%></strong></span>
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        Request No
                                                <input id="Request_No" type="text" class="span2" style="color: red; font-weight: bold; font-size: 18px; margin-left: 0px;" />
                                        File No
                                                <input id="File_No" type="text" class="span2" style="color: red; font-weight: bold; font-size: 18px; margin-left: 0px;" />
                                        Status
                                                <asp:DropDownList ID="select_ApptStatus" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 17px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                    <asp:ListItem Text="All Status" Value="-1"></asp:ListItem>
                                                    <asp:ListItem Text="NEW" Value="N"></asp:ListItem>
                                                    <asp:ListItem Text="READY" Value="R"></asp:ListItem>
                                                    <asp:ListItem Text="In-Process" Value="P"></asp:ListItem>
                                                    <asp:ListItem Text="Try" Value="T"></asp:ListItem>
                                                    <asp:ListItem Text="After Try" Value="A"></asp:ListItem>
                                                </asp:DropDownList>


                                        <div style="height: 530px; overflow: auto;">
                                            <table id="tblLabs_Request" class="table table-bordered table-striped responsive css-serial">
                                                <tbody>
                                                    <tr>
                                                        <th style="background: #09b8fb; color: white; font-size: 12px;">Request No</th>
                                                        <th style="background: #09b8fb; color: white;">Lab Code </th>
                                                        <th style="background: #09b8fb; color: white;">Description</th>
                                                        <th style="background: #09b8fb; color: white;">Qty</th>
                                                        <th style="background: #09b8fb; color: white;">Request Date </th>
                                                        <th style="background: #09b8fb; color: white;">Dead Date</th>
                                                        <th style="background: #09b8fb; color: white;">File No</th>
                                                        <th style="background: #09b8fb; color: white;">Patient Name</th>
                                                        <th style="background: #09b8fb; color: white;">Status</th>
                                                        <th style="background: #09b8fb; color: white;">Tech evaluation</th>
                                                    </tr>
                                                </tbody>
                                            </table>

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
