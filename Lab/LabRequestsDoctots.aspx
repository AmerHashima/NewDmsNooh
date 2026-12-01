<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="LabRequestsDoctots.aspx.cs" Inherits="NEWDMS.Lab.LabRequestsDoctots" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script>

        $(document).ready(function () {




            $('#select_ApptStatus').change(function () {
                LoadLabRequest();

            });

            

            $('#File_No').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    LoadLabRequest();
                    GetAllTechinchan();
                    return false;
                }
            });


            //$('#Request_No').bind("keydown", function (e) {
            //    if (e.which == 13) {
            //        e.preventDefault();
            //        LoadLabRequest();
            //        return false;
            //    }
            //});

            



        });


        function OpenReport() {
            LoadLabRequest();
            GetAllTechinchan();

        }

        function GetAllTechinchan() {


            $.ajax(
                {
                    type: "POST",
                    url: "LabRequestsDoctots.aspx/GetAllTechinchan",
                    data: '{}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $(".select_Techinchan").empty();
                        $(".select_Techinchan").append('<option value="-1">Chosse Tech</option>');
                        for (var i = 0; i < data.d.length; i++) {
                            $(".select_Techinchan").append("<option value=" + data.d[i].ID + ">" + data.d[i].Name.toUpperCase() + " </option>");
                           
                        }

                        $('.select_Techinchan').on('change', function () {
                          //  var optionSelected = $("option:selected", this);
                            var valueSelected = this.value;
                            $("#HidTechID").val(valueSelected);
                            //alert(valueSelected);
                        });

                        
                    }
                });
        }


        

       

        function LoadLabRequest() {

            var Faa = $("#File_No").val();
            var Raa = $("#Request_No").val();

            $.ajax({
                type: "POST",
                url: "LabRequestsDoctots.aspx/LoadLabRequest",
                data: '{"DOCID" : "' + $("#select_Doctor").val() + '" ,"RequestNo":"' + (Raa == "" ? "-1" : Raa) + '","FileNo":"' + (Faa == "" ? "-1" : Faa) + '","LabStatus":"' + $("#select_ApptStatus").val() + '"}',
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
                            '<td>' + data.d[i].N_tech+'</td>' +
                            '<td><select   class="span6 select_Techinchan"></select ></td>' +

                            '<td><input onclick="SaveTechName(' + data.d[i].REQUEST_NO +')" type="button" value="Save" class="btn medium btn-danger" style="margin-top: -10px;" /></td>' +

                            '</tr>'
                    }

                    $('#tblLabs_Request').append(template);
                }
            });
        }


        function SaveTechName(REQUESTNO) {
            $.ajax(
                {
                    type: "POST",
                    url: "LabRequestsDoctots.aspx/SaveTechName",
                    data: '{"REQUESTNO" : "' + REQUESTNO + '","HidTechID":"' + $("#HidTechID").val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {

                        alert('save Done');
                       
                    }
                });

        }


        function PhtotoPatient() {
            var w = 1700;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("PhotoLab.aspx?FileNo=" + $('#File_No').val(), "TT", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=900, top=' + tops + ', left=' + left);
            return false;

        }


    </script>

    <input type="hidden" id="HidTechID" />
    <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                                <span style="color: firebrick">Lab Request Doctors </span>

                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        Branch
                                               <asp:DropDownList runat="server" ClientIDMode="Static" ID="ddlBranch" CssClass="span2" AutoPostBack="True" OnSelectedIndexChanged="DropBranch_SelectedIndexChanged"></asp:DropDownList>
                                        Doctors
                                                <asp:DropDownList ID="select_Doctor" ClientIDMode="Static" CssClass="span2" runat="server" Style="font-size: 14px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                </asp:DropDownList>
                                        Status
                                                <asp:DropDownList ID="select_ApptStatus" ClientIDMode="Static" runat="server" Style="font-size: 17px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                                    <asp:ListItem Text="All Status" Value="-1"></asp:ListItem>
                                                    <asp:ListItem Text="NEW" Value="N"></asp:ListItem>
                                                    <asp:ListItem Text="READY" Value="R"></asp:ListItem>
                                                    <asp:ListItem Text="In-Process" Value="P"></asp:ListItem>
                                                    <asp:ListItem Text="Try" Value="T"></asp:ListItem>
                                                    <asp:ListItem Text="After Try" Value="A"></asp:ListItem>
                                                </asp:DropDownList>
                                        File No
                                        <input id="File_No" type="text"  style="color: red; font-weight: bold; font-size: 18px; margin-left: 0px;" />

                                        <input onclick="OpenReport()" type="button" value="Search" class="btn medium btn-danger" style="margin-top: -10px;" />

                                        <img src="../img/Lab.jpg" onclick="PhtotoPatient()" title="Photos From Doctor" style="margin-left: 250px; width: 100px;" />
                                        <%-- Request No--%>
                                        <input id="Request_No" type="text" class="hidden" style="color: red; font-weight: bold; font-size: 18px; margin-left: 0px;" />
                                        


                                        <div style="height: 730px; overflow: auto;">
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
                                                        <th style="background: #09b8fb; color: white;">Technician Name</th>
                                                        <th style="background: #09b8fb; color: white;">Choose Name</th>
                                                        <th style="background: #09b8fb; color: white;">Save</th>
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
