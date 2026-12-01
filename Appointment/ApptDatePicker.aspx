<%@ Page Title="Appt Date" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="ApptDatePicker.aspx.cs" Inherits="NEWDMS.Appointment.ApptDatePicker" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>

        function Click(td) {
            var h;
            var m;
            var ampm;

            if ($(td).next().html() == ':') {
                h = $(td).html();
                m = '00';
            }
            else {
                h = $(td).parent().children('td')[1].innerHTML;

                if (h == ':') {
                    h = $(td).parent().children('td')[0].innerHTML;
                }
                m = $(td).html();
            }

            ampm = $(td).parent().children('td')[$(td).parent().children('td').length - 1].innerHTML;
            var dt = $("#txt_Date").val() + ' ' + h + ':' + m + ' ' + ampm;
            opener.addDatePicker(dt);
            window.close();
        }


    </script>
    <style type="text/css">
        .top {
            border: 1px solid #CCCCCC;
            background-color: #FFFFB7;
            color:black;
            padding: 2px;
            border-radius: 5px;
            text-align: center;
            cursor: pointer;
            font-weight:bold;
            font-size:15px;
        }

        .top2 {
            border: 1px solid #CCCCCC;
            background-color: red;
            color:black;
            padding: 2px;
            border-radius: 5px;
            text-align: center;
            cursor: pointer;
            color: white;
            font-weight:bold;
            font-size:15px;
        }

        .auto-style1 {
            width: 100%;
        }

        .auto-style7 {
            width: 5px;
        }

        .auto-style10 {
            font-size: xx-large;
        }

        .auto-style13 {
            width: 22px;
        }

        .auto-style16 {
            width: 22px;
            font-weight: normal;
        }

        #txt_Date {
            width: 150px;
        }
    </style>



    <script>

        function done() {
            setTimeout(function () {
                ApptDate();
                done();
            }, 1000);
        }


        $(document).ready(function () {
            done();
            ApptDate();

            $("#txt_Date").change(function () {
                ApptDate();

            });

        });




        function validate(arr, item) {
            for (var i = 0; i < arr.length; i++) {

                if (arr[i] == item)
                    return true;
            }
            return false;
        }


        $(function () {
            $("#txt_Date").datepicker().on('changeDate', function (e) {
                setTimeout(function () {
                    $('#txt_Date').focus();
                }, 50)

                
            });
            $("#txt_Date").datepicker('setDate', new Date());

        });

        //$(function () {
        //    var date = new Date();
        //    date.setDate(date.getDate());

        //    $('#txt_Date').val(date.format("dd/MM/yyyy"));



        //    $('#txt_Date').datepicker({
        //        startDate: date

        //    });



        //});

        function ApptDate() {

            if (GetParameterByName('docID') == "" || GetParameterByName('docID') == "null") {
                alert("You Must Select Doctor");
                window.close();
            }

            $.ajax({
                type: "POST",
                url: "ApptDatePicker.aspx/ApptDate",
                data: '{"dt":"' + $("#txt_Date").val() + '","DocID":"' + GetParameterByName('docID') + '","BrID":"' + GetParameterByName('BrID') + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $(".GetRecentBill").empty();
                    var arr = new Array();
                    var hashSame = "";
                    var hash_15 = "";
                    var hash_30 = "";
                    var hash_45 = "";
                    var hash_60 = "";
                    var hash_75 = "";
                    var hash_90 = "";
                    var hash_120 = "";
                    var hash_135 = "";
                    var hash_150 = "";
                    var hash_165 = "";
                    var hash_180 = "";
                    var hash_195 = "";
                    var hash_210 = "";
                    var hash_225 = "";
                    var hash_240 = "";
                    var hash_255 = "";
                    var hash_270 = "";
                    var hash_285 = "";
                    var hash_300 = "";

                    for (var i = 0; i < data.d.length; i++) {

                        //  alert(data.d[i].app_time);


                        if (data.d[i].app_status != 0) {

                            //////// duration 15 minutes
                            if (data.d[i].duration == "15") {
                                hashSame = data.d[i].app_time;

                            }


                            //////// duration 30 minutes
                            if (data.d[i].duration == "30") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;


                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;



                            }

                            //////// duration 45 minutes
                            if (data.d[i].duration == "45") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }


                            //////// duration 60 minutes
                            if (data.d[i].duration == "60") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                               

                            }


                            //////// duration 75 minutes
                            if (data.d[i].duration == "75") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hour > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }




                            //////// duration 90 minutes
                            if (data.d[i].duration == "90") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }


                            //////// duration 105 minutes
                            if (data.d[i].duration == "105") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }

                            //////// duration 120 minutes

                            if (data.d[i].duration == "120") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }

                            //////// duration 135 minutes
                            if (data.d[i].duration == "135") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_135 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_135);
                                d.setMinutes(d.getMinutes() + 120);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_135 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }
                            //////// duration 150 minutes
                            if (data.d[i].duration == "150") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hour = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_135 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_135);
                                d.setMinutes(d.getMinutes() + 120);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_135 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_150 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_150);
                                d.setMinutes(d.getMinutes() + 135);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_150 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }

                            //////// duration 165 minutes
                            if (data.d[i].duration == "165") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_135 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_135);
                                d.setMinutes(d.getMinutes() + 120);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_135 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_150 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_150);
                                d.setMinutes(d.getMinutes() + 135);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_150 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_165 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_165);
                                d.setMinutes(d.getMinutes() + 150);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_165 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }

                            //////// 

                            if (data.d[i].duration == "180") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_135 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_135);
                                d.setMinutes(d.getMinutes() + 120);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_135 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_150 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_150);
                                d.setMinutes(d.getMinutes() + 135);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_150 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_165 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_165);
                                d.setMinutes(d.getMinutes() + 150);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_165 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_180 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_180);
                                d.setMinutes(d.getMinutes() + 165);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_180 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }

                            //////////////////// duration 195 minutes

                            if (data.d[i].duration == "195") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_135 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_135);
                                d.setMinutes(d.getMinutes() + 120);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_135 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_150 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_150);
                                d.setMinutes(d.getMinutes() + 135);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_150 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_165 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_165);
                                d.setMinutes(d.getMinutes() + 150);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_165 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_180 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_180);
                                d.setMinutes(d.getMinutes() + 165);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_180 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_195 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_195);
                                d.setMinutes(d.getMinutes() + 180);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_195 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }


                            //////////////////// duration 210 minutes

                            if (data.d[i].duration == "210") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_135 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_135);
                                d.setMinutes(d.getMinutes() + 120);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_135 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_150 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_150);
                                d.setMinutes(d.getMinutes() + 135);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_150 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_165 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_165);
                                d.setMinutes(d.getMinutes() + 150);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_165 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_180 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_180);
                                d.setMinutes(d.getMinutes() + 165);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_180 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_195 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_195);
                                d.setMinutes(d.getMinutes() + 180);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_195 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_210 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_210);
                                d.setMinutes(d.getMinutes() + 195);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_210 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }



                            //////////////////// duration 225 minutes

                            if (data.d[i].duration == "225") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_135 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_135);
                                d.setMinutes(d.getMinutes() + 120);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_135 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_150 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_150);
                                d.setMinutes(d.getMinutes() + 135);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_150 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_165 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_165);
                                d.setMinutes(d.getMinutes() + 150);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_165 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_180 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_180);
                                d.setMinutes(d.getMinutes() + 165);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_180 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_195 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_195);
                                d.setMinutes(d.getMinutes() + 180);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_195 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_210 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_210);
                                d.setMinutes(d.getMinutes() + 195);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_210 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_225 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_225);
                                d.setMinutes(d.getMinutes() + 210);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_225 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }


                            //////////////////// duration 240 minutes

                            if (data.d[i].duration == "240") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hour > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_135 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_135);
                                d.setMinutes(d.getMinutes() + 120);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_135 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_150 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_150);
                                d.setMinutes(d.getMinutes() + 135);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_150 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_165 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_165);
                                d.setMinutes(d.getMinutes() + 150);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_165 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_180 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_180);
                                d.setMinutes(d.getMinutes() + 165);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_180 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_195 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_195);
                                d.setMinutes(d.getMinutes() + 180);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_195 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_210 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_210);
                                d.setMinutes(d.getMinutes() + 195);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_210 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_225 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_225);
                                d.setMinutes(d.getMinutes() + 210);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_225 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_240 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_240);
                                d.setMinutes(d.getMinutes() + 225);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_240 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                            }


                            //////////////////// duration 255 minutes

                            if (data.d[i].duration == "255") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_135 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_135);
                                d.setMinutes(d.getMinutes() + 120);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_135 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_150 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_150);
                                d.setMinutes(d.getMinutes() + 135);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_150 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_165 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_165);
                                d.setMinutes(d.getMinutes() + 150);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_165 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_180 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_180);
                                d.setMinutes(d.getMinutes() + 165);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_180 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_195 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_195);
                                d.setMinutes(d.getMinutes() + 180);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_195 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_210 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_210);
                                d.setMinutes(d.getMinutes() + 195);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_210 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_225 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_225);
                                d.setMinutes(d.getMinutes() + 210);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_225 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_240 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_240);
                                d.setMinutes(d.getMinutes() + 225);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_240 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_255 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_255);
                                d.setMinutes(d.getMinutes() + 240);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_255 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }


                            //////////////////// duration 270 minutes

                            if (data.d[i].duration == "270") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hour = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hour = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_135 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_135);
                                d.setMinutes(d.getMinutes() + 120);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_135 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_150 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_150);
                                d.setMinutes(d.getMinutes() + 135);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_150 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_165 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_165);
                                d.setMinutes(d.getMinutes() + 150);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_165 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_180 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_180);
                                d.setMinutes(d.getMinutes() + 165);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_180 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_195 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_195);
                                d.setMinutes(d.getMinutes() + 180);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_195 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_210 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_210);
                                d.setMinutes(d.getMinutes() + 195);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_210 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_225 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_225);
                                d.setMinutes(d.getMinutes() + 210);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_225 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_240 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_240);
                                d.setMinutes(d.getMinutes() + 225);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_240 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_255 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_255);
                                d.setMinutes(d.getMinutes() + 240);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_255 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_270 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_270);
                                d.setMinutes(d.getMinutes() + 255);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_270 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }


                            //////////////////// duration 285 minutes

                            if (data.d[i].duration == "285") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hour - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_135 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_135);
                                d.setMinutes(d.getMinutes() + 120);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_135 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_150 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_150);
                                d.setMinutes(d.getMinutes() + 135);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_150 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_165 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_165);
                                d.setMinutes(d.getMinutes() + 150);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_165 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_180 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_180);
                                d.setMinutes(d.getMinutes() + 165);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_180 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_195 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_195);
                                d.setMinutes(d.getMinutes() + 180);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_195 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_210 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_210);
                                d.setMinutes(d.getMinutes() + 195);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_210 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_225 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_225);
                                d.setMinutes(d.getMinutes() + 210);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_225 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_240 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_240);
                                d.setMinutes(d.getMinutes() + 225);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_240 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_255 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_255);
                                d.setMinutes(d.getMinutes() + 240);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_255 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_270 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_270);
                                d.setMinutes(d.getMinutes() + 255);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_270 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_285 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_285);
                                d.setMinutes(d.getMinutes() + 270);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_285 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }


                            //////////////////// duration 300 minutes

                            if (data.d[i].duration == "300") {
                                hashSame = data.d[i].app_time;

                                hash_15 = data.d[i].app_time;
                                var dd = new Date("1970/01/01 " + hash_15);
                                dd.setMinutes(dd.getMinutes() + 15);
                                var hours = dd.getHours();
                                var PM_OR_AMs = dd.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AMs < 12) { PM_OR_AMs = "AM"; } else { PM_OR_AMs = "PM"; }
                                hash_15 = hours + ":" + ("0" + dd.getMinutes()).substr(-2) + " " + PM_OR_AMs;


                                hash_30 = data.d[i].app_time;
                                var dds = new Date("1970/01/01 " + hash_30);
                                dds.setMinutes(dds.getMinutes() + 30);
                                var hours = dds.getHours();
                                var PM_OR_AM = dds.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_30 = hours + ":" + ("0" + dds.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_45 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_45);
                                d.setMinutes(d.getMinutes() + 45);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_45 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_60 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_60);
                                d.setMinutes(d.getMinutes() + 60);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_60 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_75 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_75);
                                d.setMinutes(d.getMinutes() + 75);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_75 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_90 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_90);
                                d.setMinutes(d.getMinutes() + 90);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_90 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_120 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_120);
                                d.setMinutes(d.getMinutes() + 105);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_120 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_135 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_135);
                                d.setMinutes(d.getMinutes() + 120);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_135 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_150 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_150);
                                d.setMinutes(d.getMinutes() + 135);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_150 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_165 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_165);
                                d.setMinutes(d.getMinutes() + 150);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_165 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_180 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_180);
                                d.setMinutes(d.getMinutes() + 165);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_180 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_195 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_195);
                                d.setMinutes(d.getMinutes() + 180);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_195 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_210 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_210);
                                d.setMinutes(d.getMinutes() + 195);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_210 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_225 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_225);
                                d.setMinutes(d.getMinutes() + 210);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_225 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_240 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_240);
                                d.setMinutes(d.getMinutes() + 225);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_240 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;


                                hash_255 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_255);
                                d.setMinutes(d.getMinutes() + 240);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_255 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_270 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_270);
                                d.setMinutes(d.getMinutes() + 255);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_270 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_285 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_285);
                                d.setMinutes(d.getMinutes() + 270);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_285 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                                hash_300 = data.d[i].app_time;
                                var d = new Date("1970/01/01 " + hash_300);
                                d.setMinutes(d.getMinutes() + 285);
                                var hours = d.getHours();
                                var PM_OR_AM = d.getHours();
                                if (hours > 12)
                                    hours = hours - 12
                                else if (hours == "0")
                                    hours = "12";
                                if (PM_OR_AM < 12) { PM_OR_AM = "AM"; } else { PM_OR_AM = "PM"; }
                                hash_300 = hours + ":" + ("0" + d.getMinutes()).substr(-2) + " " + PM_OR_AM;

                            }

                                                        
                        }

                        arr.push(hashSame, hash_15, hash_30, hash_45, hash_60, hash_75, hash_90, hash_120, hash_135, hash_150, hash_165, hash_180, hash_195, hash_210, hash_225, hash_240, hash_255, hash_270, hash_285, hash_300);
                    }

                    var template = '';
                    template = template +
                    '<tr style="background-color: whitesmoke;">' +
                    '<td class="auto-style10" rowspan="13" style="text-align: center"><img src="../img/sun.png" width="80px" height="80px" /><strong style="color: orange;">AM</strong></td>';
                    if (validate(arr, "12:00 AM")) {
                        template = template +
                         '<td class="auto-style14 top2">12</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">12</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "12:15 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "12:30 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "12:45 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: #ff6a00;font-size:20px">AM</td>' +
                 '</tr>' +

                    '<tr style="background-color: whitesmoke;">';
                    if (validate(arr, "1:00 AM")) {
                        template = template +
                         '<td class="auto-style14 top2">1</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">1</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "1:15 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "1:30 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "1:45 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                        '<td class="auto-style13" style="color: #ff6a00;font-size:20px">AM</td>' +
                    '</tr>' +
                    '<tr style="background-color: whitesmoke;">';
                    if (validate(arr, "2:00 AM")) {
                        template = template +
                         '<td class="auto-style14 top2">2</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">2</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "2:15 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "2:30 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "2:45 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                        '<td class="auto-style13" style="color: #ff6a00;font-size:20px">AM</td>' +
                    '</tr>' +
                    '<tr style="background-color: whitesmoke;">';
                    if (validate(arr, "3:00 AM")) {
                        template = template +
                         '<td class="auto-style14 top2">3</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">3</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "3:15 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "3:30 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "3:45 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                        '<td class="auto-style13" style="color: #ff6a00;font-size:20px">AM</td>' +
                    '</tr>' +
                    '<tr style="background-color: whitesmoke;">';
                    if (validate(arr, "4:00 AM")) {
                        template = template +
                         '<td class="auto-style14 top2">4</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">4</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "4:15 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "4:30 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "4:45 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: #ff6a00;font-size:20px">AM</td>' +
                 '</tr>' +
                 '<tr style="background-color: whitesmoke;">';
                    if (validate(arr, "5:00 AM")) {
                        template = template +
                         '<td class="auto-style14 top2">5</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">5</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "5:15 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "5:30 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "5:45 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style16" style="color: #ff6a00;font-size:20px">AM</td>' +
                 '</tr>' +
                 '<tr style="background-color: whitesmoke;">';
                    if (validate(arr, "6:00 AM")) {
                        template = template +
                         '<td class="auto-style14 top2">6</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">6</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "6:15 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "6:30 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "6:45 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: #ff6a00;font-size:20px">AM</td>' +
                 '</tr>' +
                 '<tr style="background-color: whitesmoke;">';
                    if (validate(arr, "7:00 AM")) {
                        template = template +
                         '<td class="auto-style14 top2">7</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">7</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "7:15 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "7:30 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "7:45 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: #ff6a00;font-size:20px">AM</td>' +
                 '</tr>' +
                 '<tr style="background-color: whitesmoke;">';
                    if (validate(arr, "8:00 AM")) {
                        template = template +
                         '<td class="auto-style14 top2">8</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">8</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "8:15 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "8:30 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "8:45 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: #ff6a00;font-size:20px">AM</td>' +
                 '</tr>' +
                  '<tr style="background-color: whitesmoke;">';
                    if (validate(arr, "9:00 AM")) {
                        template = template +
                         '<td class="auto-style14 top2">9</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">9</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "9:15 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "9:30 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "9:45 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: #ff6a00;font-size:20px">AM</td>' +
                 '</tr>' +
                 '<tr style="background-color: whitesmoke;">';
                    if (validate(arr, "10:00 AM")) {
                        template = template +
                         '<td class="auto-style14 top2">10</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">10</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "10:15 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "10:30 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "10:45 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: #ff6a00;font-size:20px">AM</td>' +
                 '</tr>' +

                 '<tr style="background-color: whitesmoke;">';
                    if (validate(arr, "11:00 AM")) {
                        template = template +
                         '<td class="auto-style14 top2">11</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">11</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "11:15 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "11:30 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "11:45 AM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: #ff6a00;font-size:20px">AM</td>' +
                 '</tr>' +





                 '<tr style="background-color: whitesmoke;">';
                    if (validate(arr, "12:00 PM")) {
                        template = template +
                         '<td class="auto-style14 top2">12</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">12</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "12:15 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "12:30 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "12:45 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                        '<td class="auto-style13" style="color: #ff6a00;font-size:20px">PM</td>' +

                     '</tr>' +







                 '<tr style="background-color: rgb(75, 75, 199);">' +
                  '<td class="auto-style10" rowspan="12" style="text-align: center"><img src="../img/moon.png" width="80px" height="80px" /><strong style="color: white;">PM</strong></td>';
                    if (validate(arr, "1:00 PM")) {
                        template = template +
                         '<td class="auto-style14 top2">1</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">1</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "1:15 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "1:30 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "1:45 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: white;font-size:20px">PM</td>' +
                 '</tr>' +
                 '<tr style="background-color: rgb(75, 75, 199);">';
                    if (validate(arr, "2:00 PM")) {
                        template = template +
                         '<td class="auto-style14 top2">2</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">2</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "2:15 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "2:30 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "2:45 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: white;font-size:20px">PM</td>' +
                 '</tr>' +
                 '<tr style="background-color: rgb(75, 75, 199);">';
                    if (validate(arr, "3:00 PM")) {
                        template = template +
                         '<td class="auto-style14 top2">3</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">3</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "3:15 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "3:30 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "3:45 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: white;font-size:20px">PM</td>' +
                 '</tr>' +
                 '<tr style="background-color: rgb(75, 75, 199);">';
                    if (validate(arr, "4:00 PM")) {
                        template = template +
                         '<td class="auto-style14 top2">4</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">4</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "4:15 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "4:30 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "4:45 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: white;font-size:20px">PM</td>' +
                 '</tr>' +
                 '<tr style="background-color: rgb(75, 75, 199);">';
                    if (validate(arr, "5:00 PM")) {
                        template = template +
                         '<td class="auto-style14 top2">5</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">5</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "5:15 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "5:30 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "5:45 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: white;font-size:20px">PM</td>' +
                 '</tr>' +
                 '<tr style="background-color: rgb(75, 75, 199);">';
                    if (validate(arr, "6:00 PM")) {
                        template = template +
                         '<td class="auto-style14 top2">6</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">6</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "6:15 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "6:30 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "6:45 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: white;font-size:20px">PM</td>' +
                 '</tr>' +
                 '<tr style="background-color: rgb(75, 75, 199);">';
                    if (validate(arr, "7:00 PM")) {
                        template = template +
                         '<td class="auto-style14 top2">7</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">7</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "7:15 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "7:30 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "7:45 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: white;font-size:20px">PM</td>' +
                 '</tr>' +
                 '<tr style="background-color: rgb(75, 75, 199);">';
                    if (validate(arr, "8:00 PM")) {
                        template = template +
                         '<td class="auto-style14 top2">8</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">8</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "8:15 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "8:30 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "8:45 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: white;font-size:20px">PM</td>' +
                 '</tr>' +
                 '<tr style="background-color: rgb(75, 75, 199);">';
                    if (validate(arr, "9:00 PM")) {
                        template = template +
                         '<td class="auto-style14 top2">9</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">9</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "9:15 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "9:30 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "9:45 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: white;font-size:20px">PM</td>' +
                 '</tr>' +

                 '<tr style="background-color: rgb(75, 75, 199);">';
                    if (validate(arr, "10:00 PM")) {
                        template = template +
                         '<td class="auto-style14 top2">10</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">10</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "10:15 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "10:30 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "10:45 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }
                    template = template +
                     '<td class="auto-style13" style="color: white;font-size:20px">PM</td>' +
                 '</tr>' +


                 '<tr style="background-color: rgb(75, 75, 199);">';
                    if (validate(arr, "11:00 PM")) {
                        template = template +
                         '<td class="auto-style14 top2">11</td>';
                    } else {
                        template = template +
                          '<td class="auto-style14 top" onclick="Click(this);">11</td>';
                    }
                    template = template +
                   '<td class="auto-style7">:</td>';
                    if (validate(arr, "11:15 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">15</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">15</td>';
                    }

                    if (validate(arr, "11:30 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">30</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">30</td>';
                    }
                    if (validate(arr, "11:45 PM")) {
                        template = template +
                        '<td class="auto-style14 top2">45</td>';
                    } else {
                        template = template +
                        '<td class="auto-style14 top" onclick="Click(this);">45</td>';
                    }


                    template = template +
                     '<td class="auto-style13" style="color: white;font-size:20px">PM</td>' +
                 '</tr>';

                    $(".GetRecentBill").append(template);

                }
            });
        }


        $('#datepicker').datetimepicker({
            format: 'DD.MM.YYYY',
            keepOpen: true,
            inline: true,
            debug: true,
            icons: {
                date: 'fa fa-calendar',
                up: 'fa fa-chevron-up',
                down: 'fa fa-chevron-down',
                previous: 'fa fa-chevron-left',
                next: 'fa fa-chevron-right',
                today: 'fa fa-screenshot',
                clear: 'fa fa-trash',
                close: 'fa fa-remove'
            }
            //beforeShowDay:
            // daysOfWeekDisabled: [0,6]
        });
        $('#datepicker').data("DateTimePicker").keyBinds({ 'enter': null });

    </script>

    <%--<input id="txt_Date" type="text" />--%>



    <div class="input-append date">
        <input id="txt_Date" type="text" />
        <span class="add-on"><i class="cus-calendar-2"></i></span>
    </div>


    <table style="border: thin solid #666666; padding: 2px;" class="auto-style1 GetRecentBill">
    </table>
</asp:Content>
