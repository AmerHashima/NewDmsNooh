<%@ Page Title="Call Staff" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="Call_staff.aspx.cs" Inherits="NEWDMS.Appointment.Call_staff" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <script>

        $(document).ready(function () {
            CallNurse();
            CalldenralDoc();
            Callreception();
            Callcleaner();


        });

        function playAudio(URl) {
            new Audio(URl).play();
        }
       

        function CallNurse() {
            $.ajax(
                       {
                           type: "POST",
                           url: "Call_staff.aspx/CallNurse",
                           data: '{"branchID":"' + GetParameterByName("BranchID") + '"}',
                           contentType: "application/json",
                           dataType: "json",
                           async: false,
                           success: function (data) {

                               var template = '';
                               for (var i = 0; i < data.d.length; i++) {

                                   template = template +

                                       '<div id="image0.0">' +
                                        '<figure>' +
                                          '<img src="../img/dentalnurs.jpg" style="width: 60px;border-radius: 50px;padding: 20px;">' +
                                          '<figcaption style="font-size: 14px;font-weight: bold;text-align: center;"><button onclick="playAudio(\'../Voices/' + data.d[i].FILENAME + '\');return false;" style="font-weight: bold;color: #3636ff;" > ' + data.d[i].Name + '</button></figcaption>' +
                                        '</figure>' +
                                      '</div>';

                               }
                               $("#CallNurse").append(template);

                           }
                       });
        }

        function CalldenralDoc() {
            $.ajax(
                       {
                           type: "POST",
                           url: "Call_staff.aspx/CalldenralDoc",
                           data: '{"branchID":"' + GetParameterByName("BranchID") + '"}',
                           contentType: "application/json",
                           dataType: "json",
                           async: false,
                           success: function (data) {

                               var template = '';
                               for (var i = 0; i < data.d.length; i++) {

                                   template = template +

                                        '<div id="image0.0">' +
                                        '<figure>' +
                                          '<img src="../img/denralDoc.jpg" style="width: 60px;border-radius: 50px;padding: 20px;">' +
                                          '<figcaption style="font-size: 14px;font-weight: bold;text-align: center;"><button onclick="playAudio(\'../Voices/' + data.d[i].FILENAME + '\');return false;" style="font-weight: bold;color: #3636ff;" > ' + data.d[i].Name + '</button></figcaption>' +
                                        '</figure>' +
                                      '</div>';


                               }
                               $("#CalldenralDoc").append(template);

                           }
                       });
        }

        function Callreception() {
            $.ajax(
                       {
                           type: "POST",
                           url: "Call_staff.aspx/Callreception",
                           data: '{"branchID":"' + GetParameterByName("BranchID") + '"}',
                           contentType: "application/json",
                           dataType: "json",
                           async: false,
                           success: function (data) {

                               var template = '';
                               for (var i = 0; i < data.d.length; i++) {

                                   template = template +


                                        '<div id="image0.0">' +
                                        '<figure>' +
                                          '<img src="../img/dentalreception.jpg" style="width: 60px;border-radius: 50px;padding: 20px;">' +
                                          '<figcaption style="font-size: 14px;font-weight: bold;text-align: center;"><button onclick="playAudio(\'../Voices/' + data.d[i].FILENAME + '\');return false;" style="font-weight: bold;color: #3636ff;" > ' + data.d[i].Name + '</button></figcaption>' +
                                        '</figure>' +
                                      '</div>';



                               }
                               $("#Callreception").append(template);

                           }
                       });
        }

        function Callcleaner() {
            $.ajax(
                       {
                           type: "POST",
                           url: "Call_staff.aspx/Callcleaner",
                           data: '{"branchID":"' + GetParameterByName("BranchID") + '"}',
                           contentType: "application/json",
                           dataType: "json",
                           async: false,
                           success: function (data) {

                               var template = '';
                               for (var i = 0; i < data.d.length; i++) {

                                   template = template +
                                         '<div id="image0.0">' +
                                        '<figure>' +
                                          '<img src="../img/dentalcleaner.png" style="width: 60px;border-radius: 50px;padding: 20px;">' +
                                         '<figcaption style="font-size: 14px;font-weight: bold;text-align: center;"><button onclick="playAudio(\'../Voices/' + data.d[i].FILENAME + '\');return false;" style="font-weight: bold;color: #3636ff;" > ' + data.d[i].Name + '</button></figcaption>' +
                                        '</figure>' +
                                      '</div>';

                               }
                               $("#Callcleaner").append(template);

                           }
                       });
        }

    </script>


    <style>
        .imagegroup0 div {
            display: inline-block;
        }

        #imagegroup1 div {
            display: inline-block;
            width: 30%;
        }
    </style>







    <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" class="" style="display: flex;">
               
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading" style="text-align: center; color: crimson;">
                                Nurse Group
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <%-- Start--%>
                                        <div class="imagegroup0" id="CallNurse"></div>
                                        <%-- end--%>
                                    </fieldset>
                                </div>
                            </div>
                        </div>
                    </article>
                </div>

                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading" style="text-align: center; color: crimson;">
                                Dentist Group
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <%-- Start--%>
                                         <div class="imagegroup0" id="CalldenralDoc"></div>
                                        <%-- end--%>
                                    </fieldset>
                                </div>
                            </div>
                        </div>
                    </article>
                </div>
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading" style="text-align: center; color: crimson;">
                                Reception Group
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <%-- Start--%>
                                         <div class="imagegroup0" id="Callreception"></div>
                                        <%-- end--%>
                                    </fieldset>
                                </div>
                            </div>
                        </div>
                    </article>
                </div>
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading" style="text-align: center; color: crimson;">
                                Cleaner Group
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <%-- Start--%>
                                         <div class="imagegroup0" id="Callcleaner"></div>
                                        <%-- end--%>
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
