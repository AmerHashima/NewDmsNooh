<%@ Page Title="Quick Search" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="QuickSearch.aspx.cs" Inherits="NEWDMS.Appointment.QuickSearch" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <script type="text/javascript">


        $(document).ready(function () {

            var currentPageNumber = 1;
            GetAllpatients(currentPageNumber);



            $(window).scroll(function () {

                var nearToBottom = 12;
                if ($(window).scrollTop() + $(window).height() > $(document).height() - nearToBottom) {

                    currentPageNumber += 1;
                    GetAllpatients(currentPageNumber);

                }
            });


            $('#FlieNo').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    FillterOne();
                    return false;
                }
            });
            $('#mob1').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    FillterFour();
                    return false;
                }
            });
            $('#civilID').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    FillterFive();
                    return false;
                }
            });
            $('#enName').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    FillterTwo();
                    return false;
                }
            });
            $('#arName').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    FillterThree();
                    return false;
                }
            });

        });



        function ClickPatient(fileNo) {
            try {
                opener.ChangePatient(fileNo);
                opener.GetPatientNameByFileNo();
            } catch (e) {

            }
            window.close();
        }


        function GetAllpatients(currentPage) {

            $.ajax(
              {
                  type: "POST",
                  url: "QuickSearch.aspx/GetAllpatients",
                  data: '{"pageNumber":"' + currentPage + '","pageSize":"100"}',
                  contentType: "application/json",
                  dataType: "json",
                  async: false,
                  success: function (data) {
                      $("#DrawDepart tr:gt(0)").empty();
                      var template = '';
                      for (var i = 0; i < data.d.length; i++) {
                          template = template +

                      '<tr>' +
                          '<td><button class="btn" type="button" onclick="ClickPatient(' + data.d[i].fileNo + ')"  data-dismiss="modal"><i class="cus-accept"></i></button></td>' +
                          '<td>' + data.d[i].fileNo + '</td>' +
                          '<td>' + data.d[i].name_en + '</td>' +
                          '<td>' + data.d[i].name_ar + '</td>' +
                          '<td>' + data.d[i].mobile + '</td>' +
                          '<td>' + data.d[i].civil + '</td>' +
                     '</tr>';
                      }
                      $("#DrawDepart").append(template);


                  }
              });
        }

        function ClearFillter() {

            $("#FillterOne").hide();
            $("#FillterTwo").hide();
            $("#FillterThree").hide();
            $("#FillterFour").hide();
            $("#FillterFive").hide();

            $("#DrawDepart").show();

            $("#FlieNo").val('');
            $("#enName").val('');
            $("#arName").val('');
            $("#mob1").val('');
            $("#civilID").val('');

        }


        function GetAllpatientsFillter() {

            if ($("#FlieNo").val() != "") {
                FillterOne();
            } else if ($("#enName").val() != "") {
                FillterTwo();
            } else if ($("#arName").val() != "") {
                FillterThree();
            } else if ($("#mob1").val() != "") {
                FillterFour()
            } else {
                FillterFive();
            }


        }


        function FillterOne() {
            $("#DrawDepart").hide();
            $("#FillterTwo").hide();
            $("#FillterThree").hide();
            $("#FillterFour").hide();
            $("#FillterFive").hide();

            $("#FillterOne").show();
            $.ajax(
              {
                  type: "POST",
                  url: "QuickSearch.aspx/GetAllpatientsFillter",
                  data: '{"fileNo":"' + $("#FlieNo").val() + '"}',
                  contentType: "application/json",
                  dataType: "json",
                  async: false,
                  success: function (data) {
                      $("#FillterOne tr:gt(0)").empty();
                      var template = '';
               //       ' <tr><th>Ch</th><th>File No<br /></th><th>En.Name<br /></th><th>Ar.Name<br /></th><th>Mobile<br /></th><th>Civil ID<br /></th></tr >';
                      for (var i = 0; i < data.d.length; i++) {
                          template = template +
                      '<tr>' +
                          '<td><button class="btn" type="button" onclick="ClickPatient(' + data.d[i].fileNo + ')"  data-dismiss="modal"><i class="cus-accept"></i></button></td>' +
                          '<td>' + data.d[i].fileNo + '</td>' +
                          '<td>' + data.d[i].name_en + '</td>' +
                          '<td>' + data.d[i].name_ar + '</td>' +
                          '<td>' + data.d[i].mobile + '</td>' +
                          '<td>' + data.d[i].civil + '</td>' +
                     '</tr>';
                      }
                      $("#FillterOne").append(template);


                  }
              });
        }


        function FillterTwo() {
            $("#DrawDepart").hide();
            $("#FillterOne").hide();
            $("#FillterThree").hide();
            $("#FillterFour").hide();
            $("#FillterFive").hide();

            $("#FillterTwo").show();
            $.ajax(
              {
                  type: "POST",
                  url: "QuickSearch.aspx/GetAllpatientsFillter1",
                  data: '{"enName":"' + $("#enName").val() + '"}',
                  contentType: "application/json",
                  dataType: "json",
                  async: false,
                  success: function (data) {
                      $("#FillterTwo tr:gt(0)").empty();
                      var template = '';
                      for (var i = 0; i < data.d.length; i++) {
                          template = template +
                      '<tr>' +
                          '<td><button class="btn" type="button" onclick="ClickPatient(' + data.d[i].fileNo + ')"  data-dismiss="modal"><i class="cus-accept"></i></button></td>' +
                          '<td>' + data.d[i].fileNo + '</td>' +
                          '<td>' + data.d[i].name_en + '</td>' +
                          '<td>' + data.d[i].name_ar + '</td>' +
                          '<td>' + data.d[i].mobile + '</td>' +
                          '<td>' + data.d[i].civil + '</td>' +
                     '</tr>';
                      }
                      $("#FillterTwo").append(template);


                  }
              });
        }


        function FillterThree() {
            $("#DrawDepart").hide();
            $("#FillterOne").hide();
            $("#FillterTwo").hide();
            $("#FillterFour").hide();
            $("#FillterFive").hide();

            $("#FillterThree").show();
            $.ajax(
              {
                  type: "POST",
                  url: "QuickSearch.aspx/GetAllpatientsFillter2",
                  data: '{"arName":"' + $("#arName").val() + '"}',
                  contentType: "application/json",
                  dataType: "json",
                  async: false,
                  success: function (data) {
                      $("#FillterThree tr:gt(0)").empty();
                      var template = '';
                      for (var i = 0; i < data.d.length; i++) {
                          template = template +
                      '<tr>' +
                          '<td><button class="btn" type="button" onclick="ClickPatient(' + data.d[i].fileNo + ')"  data-dismiss="modal"><i class="cus-accept"></i></button></td>' +
                          '<td>' + data.d[i].fileNo + '</td>' +
                          '<td>' + data.d[i].name_en + '</td>' +
                          '<td>' + data.d[i].name_ar + '</td>' +
                          '<td>' + data.d[i].mobile + '</td>' +
                          '<td>' + data.d[i].civil + '</td>' +
                     '</tr>';
                      }
                      $("#FillterThree").append(template);


                  }
              });
        }


        function FillterFour() {
            $("#DrawDepart").hide();
            $("#FillterOne").hide();
            $("#FillterTwo").hide();
            $("#FillterThree").hide();
            $("#FillterFive").hide();


            $("#FillterFour").show();
            $.ajax(
              {
                  type: "POST",
                  url: "QuickSearch.aspx/GetAllpatientsFillter3",
                  data: '{"mob1":"' + $("#mob1").val() + '"}',
                  contentType: "application/json",
                  dataType: "json",
                  async: false,
                  success: function (data) {
                      $("#FillterFour tr:gt(0)").empty();
                      var template = '';
                      for (var i = 0; i < data.d.length; i++) {
                          template = template +
                      '<tr>' +
                          '<td><button class="btn" type="button" onclick="ClickPatient(' + data.d[i].fileNo + ')"  data-dismiss="modal"><i class="cus-accept"></i></button></td>' +
                          '<td>' + data.d[i].fileNo + '</td>' +
                          '<td>' + data.d[i].name_en + '</td>' +
                          '<td>' + data.d[i].name_ar + '</td>' +
                          '<td>' + data.d[i].mobile + '</td>' +
                          '<td>' + data.d[i].civil + '</td>' +
                     '</tr>';
                      }
                      $("#FillterFour").append(template);


                  }
              });
        }

        function FillterFive() {
            $("#DrawDepart").hide();
            $("#FillterOne").hide();
            $("#FillterTwo").hide();
            $("#FillterThree").hide();
            $("#FillterFour").hide();


            $("#FillterFive").show();
            $.ajax(
              {
                  type: "POST",
                  url: "QuickSearch.aspx/GetAllpatientsFillter4",
                  data: '{"civilID":"' + $("#civilID").val() + '"}',
                  contentType: "application/json",
                  dataType: "json",
                  async: false,
                  success: function (data) {
                      $("#FillterFive tr:gt(0)").empty();
                      var template = '';
                    
                      for (var i = 0; i < data.d.length; i++) {
                          template = template +
                      '<tr>' +
                          '<td><button class="btn" type="button" onclick="ClickPatient(' + data.d[i].fileNo + ')"  data-dismiss="modal"><i class="cus-accept"></i></button></td>' +
                          '<td>' + data.d[i].fileNo + '</td>' +
                          '<td>' + data.d[i].name_en + '</td>' +
                          '<td>' + data.d[i].name_ar + '</td>' +
                          '<td>' + data.d[i].mobile + '</td>' +
                          '<td>' + data.d[i].civil + '</td>' +
                     '</tr>';
                      }
                      $("#FillterFive").append(template);


                  }
              });
        }


      </script>


    <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12 sortable-grid ui-sortable">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">

                            <div class="inner-spacer">
                                <div id="dtable_wrapper" class="dataTables_wrapper form-inline" role="grid">
                                    <br />

                                    <button class="btn medium btn-danger" id="GetResult" type="button" onclick="GetAllpatientsFillter()">Search</button>
                                    <button class="btn medium btn-danger" type="button" onclick="ClearFillter()">New</button>

                                    <br />
                                    <br />

                                    <table id="DrawDepart" class="table table-bordered table-striped responsive ">
                                        <tbody>
                                            <tr>
                                                <th>Ch</th>
                                                <th>File No<br />
                                                    <input type="text" style="width: 80px" id="FlieNo" class="allownumericwithoutdecimal" />
                                                </th>
                                                <th>En.Name<br />
                                                    <input type="text" id="enName" />
                                                </th>
                                                <th>Ar.Name<br />
                                                    <input type="text" id="arName" />
                                                </th>
                                                <th>Mobile<br />
                                                    <input type="text" style="width: 80px" id="mob1" class="allownumericwithoutdecimal" />
                                                </th>
                                                <th>Civil ID<br />
                                                    <input type="text" style="width: 80px" id="civilID" class="allownumericwithoutdecimal" />
                                                </th>
                                            </tr>
                                        </tbody>
                                    </table>


                                    <table id="FillterOne" class="table table-bordered table-striped responsive">
                                        <tbody>
                                        </tbody>
                                    </table>


                                    <table id="FillterTwo" class="table table-bordered table-striped responsive ">
                                        <tbody>
                                        </tbody>

                                    </table>

                                    <table id="FillterThree" class="table table-bordered table-striped responsive ">
                                        <tbody>
                                        </tbody>

                                    </table>

                                    <table id="FillterFour" class="table table-bordered table-striped responsive ">
                                        <tbody>
                                        </tbody>

                                    </table>

                                    <table id="FillterFive" class="table table-bordered table-striped responsive ">
                                        <tbody>
                                        </tbody>

                                    </table>




                                </div>

                            </div>


                            <!-- end wrap div -->
                        </div>
                    </article>
                </div>

            </section>
        </div>
    </div>
</asp:Content>
