<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="Consultation_Popup.aspx.cs" Inherits="NEWDMS.Doctors.Consultation_Popup" %>

<%@ Register Src="~/UserControls/TreatmentCtrl.ascx" TagName="TreatmentCtrl" TagPrefix="uc1" %>
<%@ Register Src="~/UserControls/TreatmentCtrlFavorit.ascx" TagName="TreatmentCtrlFavorit" TagPrefix="uc3" %>

<%@ Register Src="~/UserControls/LabCtrl1.ascx" TagName="LabCtrl" TagPrefix="uc2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .smooth-click-region {
            overflow: hidden;
            width: 100%;
            background: #ff0000;
            border: inset 1px dotted;
            border-style: double;
            color: white;
        }

        .click-here-for-a span {
            font-weight: bold;
        }

        .click-here-for-a {
            display: block;
            text-align: left;
            font-size: 11pt;
            margin-top: 5px;
            margin-left: 10px;
        }

        .intro-offer-on-home-delivery {
            font-size: 9pt;
            text-align: center;
            font-weight: bold;
        }

        .intro-offer {
            margin-left: auto;
            margin-right: auto;
        }

        .on-home-delivery {
            margin-left: auto;
            margin-right: auto;
        }

        .discount-description {
            font-size: 9pt;
            height: 12px;
            text-align: center;
        }
    </style>

    <script type="text/javascript">
        var appID = GetParameterByName("appID");
        var oldTreatment = '';

        function done() {
            setTimeout(function () {

                BindTreatments();
                CHECK_TREAT_PAY();
                BindLabs();
                done();
            }, 200);
        }

        $(document).ready(function () {
            $("#HDDID").val(GetParameterByName("FileNo"));
            done();
            GetPatientNameByFileNo();
            Getlabphotobypatient();
            GetAllOffers();

            BindTreatments();
            BindLabs();

            LoadCashierNot();
            LoadLabsNotes();

            $(".showpay").hide();

            var $checkboxes = $('#devel-generate-content-form td input[type="checkbox"]');
            $checkboxes.change(function () {
                var countCheckedCheckboxes = $checkboxes.filter(':checked').length;
                $('#txtLQty').text(countCheckedCheckboxes);
                $('#txtLQty').val(countCheckedCheckboxes);

                var ClLab = $("#txtLQty").val() * $("#tdLPrice").html();
                $("#tdLTotal").html(ClLab);

            });




            var sum = 0;
            $(".ColectTotal").each(function () {
                var value = $(this).text();
                if (!isNaN(value) && value.length != 0) {
                    sum += parseFloat(value);
                }
                $(".tdColectTotal").html(parseFloat(sum).toFixed(3));


            });

            var sum = 0;
            $(".tblLabsTot").each(function () {
                var value = $(this).text();
                if (!isNaN(value) && value.length != 0) {
                    sum += parseFloat(value);
                }
                $(".tdtblLabsTot").html(parseFloat(sum).toFixed(3));

            });




            document.getElementById('txtQty').addEventListener('keyup', function () {
                var Cloculet = $("#txtQty").val() * $("#tdPrice").html();
                $("#tdTotal").html(Cloculet);
            });


            document.getElementById('txtLQty').addEventListener('keyup', function () {
                var Cloculet = $("#txtLQty").val() * $("#tdLPrice").html();
                $("#tdLTotal").html(Cloculet);
            });



            Calc();



        });


        function LoadCashierNot() {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/LoadCashierNot",
                data: '{"appID" : "' + appID + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    if (data.d != "") {
                        $('textarea[id*="txtTNotes"]').val(data.d[0].CASHIERNOTE);
                    }
                }

            });

        }

        function BindTreatments() {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/LoadTreatments",
                data: '{"appID" : "' + appID + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#tblTreatments tbody").empty();

                    var template = '';
                    for (var i = 0; i < data.d.length; i++) {
                        // $('textarea[id*="txtTNotes"]').val(data.d[0].CASHIERNOTE);
                        template = template +
                            '<tr>' +
                            '<td></td>' +
                            '<td>' + data.d[i].Treat_No + '</td>' +
                            '<td>' + data.d[i].Treat_Code + '</td>' +
                            '<td>' + data.d[i].TREATMENT_AMOUNT + '</td>' +
                            '<td>' + data.d[i].Treat_Name + '</td>' +
                            '<td>' + data.d[i].PRICE + '</td>' +
                            '<td class="ColectTotal">' + (data.d[i].TREATMENT_AMOUNT * data.d[i].PRICE) + '</td>' +
                            '<td><button class="btn btn-danger DeleteTreated" type="button" onclick="DeleteTreatment(' + appID + ', ' + data.d[i].Treat_No + ')"><i class="cus-bin-closed"></i></button></td>' +
                            //if (data.d[i].PAYDATE == "") {
                            //    template = template +
                            //        '<td><button class="btn btn-danger" type="button" onclick="DeleteTreatment(' + appID + ', ' + data.d[i].Treat_No + ')"><i class="cus-bin-closed"></i></button></td>';
                            //} else {
                            //    template = template +
                            //        '<td><button class="btn btn-danger" disabled type="button" onclick=""><i class="cus-bin-closed"></i></button></td>';
                            //}
                            //template = template +

                            '</tr>'
                    }
                    $("#tblTreatments tbody").append(template);
                }
            });

        }


        function CHECK_TREAT_PAY() {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/CHECK_TREAT_PAY",
                data: '{"appID" : "' + appID + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                    for (var i = 0; i < data.d.length; i++) {

                        if (data.d[i].PAIDDONE == "Y") {
                            $(".DeleteTreated").attr("disabled", true);
                            $(".showpay").show();
                            $(".showpay").attr("disabled", true);
                            $(".hidpay").hide();
                            UpdateLabToFinish(data.d[i].LAB_REQUESTNO);
                        }
                    }

                }
            });

        }


        function UpdateLabToFinish(LAB_REQUESTNO) {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/UpdateLabToFinish",
                data: '{"LABREQUESTNO" : "' + LAB_REQUESTNO + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                }
            });

        }




        function GetAllOffers() {
            $.ajax(
                {
                    type: "POST",
                    url: "Consultation_Popup.aspx/GetAllOffers",
                    data: '{}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        for (var i = 0; i < data.d.length; i++) {
                            $(".OfferName").append('<div class="smooth-click-region"><div class="click-here-for-a"><span style="cursor: pointer;" onclick="GetofferItems(' + data.d[i].OfferID + ')">' + data.d[i].nameOffer + ' <span style="background: black;">( End Offer Date  ' + data.d[i].EndDate + ' )</span> </span></div></div>');
                        }
                    }
                });
        }



        function GetofferItems(OfferID) {
            $.ajax(
                {
                    type: "POST",
                    url: "Consultation_Popup.aspx/GetofferItems",
                    data: '{"OFFERID":"' + OfferID + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#table_OfferDetails tr:gt(0)").empty();
                        var template = '';
                        for (var i = 0; i < data.d.length; i++) {
                            template = template +
                                '<tr class="warning">' +
                                '<td  style="cursor: pointer;color:black;font-size:14px;text-align:center" onclick="SelectTreatment(' + data.d[i].ID + ',\'' + data.d[i].code + '\',\'' + data.d[i].treatmentname + '\',' + data.d[i].OfferPrice + ',' + data.d[i].LabCode + ',\'' + data.d[i].LabName + '\')">';
                            if (data.d[i].LabNo == "-1") {
                                template = template +
                                    "";
                            } else {
                                template = template +
                                    data.d[i].LabNo;
                            }
                            template = template +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;font-size:14px;text-align:center" onclick="SelectTreatment(' + data.d[i].ID + ',\'' + data.d[i].code + '\',\'' + data.d[i].treatmentname + '\',' + data.d[i].OfferPrice + ',' + data.d[i].LabCode + ',\'' + data.d[i].LabName + '\')">' +
                                data.d[i].treatmentname +
                                '</td>' +
                                '<td  style="cursor: pointer;color:red;font-size:14px;text-align:center" onclick="SelectTreatment(' + data.d[i].ID + ',\'' + data.d[i].code + '\',\'' + data.d[i].treatmentname + '\',' + data.d[i].OfferPrice + ',' + data.d[i].LabCode + ',\'' + data.d[i].LabName + '\')">' +
                                data.d[i].OfferPrice +
                                '</td>' +
                                '<td  style="cursor: pointer;color:black;font-size:14px;text-align:center" onclick="SelectTreatment(' + data.d[i].ID + ',\'' + data.d[i].code + '\',\'' + data.d[i].treatmentname + '\',' + data.d[i].OfferPrice + ',' + data.d[i].LabCode + ',\'' + data.d[i].LabName + '\')">' +
                                data.d[i].BeforPrice +
                                '</td>' +
                                '</tr>'
                            $("#OfferID").val(data.d[i].offertID);
                        }
                        $("#table_OfferDetails").append(template);
                    }
                });
        }





        function GetPatientNameByFileNo() {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/GetPatientNameByFileNo",
                data: '{"fileNo":"' + GetParameterByName("FileNo") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                    $("#lblFileNo").append(data.d[0].fileNo);
                    $("#lblNameEn").append(data.d[0].name_en);
                    $("#lblSex").append(data.d[0].Gender);

                }
            });
        }

        function Getlabphotobypatient() {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/Getlabphotobypatient",
                data: '{"fileNo":"' + GetParameterByName("FileNo") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                    
                    for (var i = 0; i < data.d.length; i++) {

                        $(".PHOTOONE").append('<img src="../labphoto/' + data.d[i].PHOTOONE + '"><br>');
                        $(".PHOTOTWO").append('<img src="../labphoto/' + data.d[i].PHOTOTWO + '"><br>');
                        $(".PHOTOTHREE").append('<img src="../labphoto/' + data.d[i].PHOTOTHREE + '"><br>');
                           
                            
                            
                     }

                   

                }
            });
        }


        function LoadLabsNotes() {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/LoadLabsNotes",
                data: '{"fileNo" : "' + GetParameterByName("FileNo") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    if (data.d != "") {
                        $('textarea[id*="txtLNotes"]').val(data.d[0].CASHIER_NOTE);
                        $('textarea[id*="txtToLab"]').val(data.d[0].LAB_NOTE);
                    }
                }

            });

        }


        function BindLabs() {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/LoadLabs",
                data: '{"fileNo" : "' + GetParameterByName("FileNo") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                    $("#tblLabs tbody").empty();
                    var template = '';
                    for (var i = 0; i < data.d.length; i++) {
                        // $('textarea[id*="txtLNotes"]').val(data.d[0].CASHIER_NOTE);
                        //   $('textarea[id*="txtToLab"]').val(data.d[0].LAB_NOTE);
                        template = template +
                            '<tr>' +
                            '<td></td>' +
                            '<td>' + data.d[i].LabCode + '</td>' +
                            '<td>' + data.d[i].QTY + '</td>' +
                            '<td>' + data.d[i].Lab_Name + '</td>' +
                            '<td>' + data.d[i].REQUEST_NO + '</td>' +
                            '<td>' + data.d[i].DEAD_DATE + '</td>' +
                            '<td>' + data.d[i].Lab_Price + '</td>' +
                            '<td class="tblLabsTot">' + (data.d[i].QTY * data.d[i].Lab_Price) + '</td>' +
                            '<td>' + data.d[i].REQUESTSTATUS + '</td>' +
                            '<td></td>';
                        if (data.d[i].PAYDATE == "") {
                            template = template +
                                '<td><button class="btn btn-danger" type="button" onclick="DeleteLab(' + data.d[i].REQUEST_NO + ')"><i class="cus-bin-closed"></i></button></td>';
                        } else {
                            template = template +
                                '<td><button class="btn btn-danger" type="button" disabled onclick=""><i class="cus-bin-closed"></i></button></td>';

                        }

                        if (data.d[i].REQUESTSTATUS == "READY") {
                            template = template +
                                '<td><button class="btn btn-primary" type="button" onclick="delivery(' + data.d[i].treatmentName + ',' + data.d[i].QTY + ',' + data.d[i].treatmentPrice + ',' + data.d[i].REQUEST_NO + ')"><i class="icon-shopping-cart icon-white"></i> delivery</button></td>';
                        } else {
                            template = template +
                                '<td><button class="btn btn-primary" type="button" disabled onclick=""><i class="icon-shopping-cart icon-white"></i> delivery</button></td>';

                        }
                        template = template +

                            '</tr>'
                    }

                    $('#tblLabs tbody').append(template);
                }
            });
        }


        function delivery(treatmentName, QTY, treatmentPrice, LAbRequestNo) {

            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/SaveTreatmentdelivery",
                data: '{"appID" : "' + GetParameterByName("appID") + '","treatmentID" : "' + treatmentName + '", "qty" : "' + QTY + '","price" : "' + treatmentPrice + '","LAbRequestNo":"' + LAbRequestNo + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item saved successfully', 'Success');
                    BindTreatments();
                    $('#txtQty').attr("disabled", false);
                    ClearTreatment();
                    UpdateAppStatus();
                    opener.GetDoctorAppointment();

                    var sum = 0;
                    $(".ColectTotal").each(function () {
                        var value = $(this).text();
                        if (!isNaN(value) && value.length != 0) {
                            sum += parseFloat(value);
                        }
                        $(".tdColectTotal").html(parseFloat(sum).toFixed(2));

                    });

                }
            });

            Calc();


        }



        function ClearTreatment() {
            $('#hdnID').val('');
            $('#tdNo').html('');
            $('#tdCode').html('');
            $('#txtQty').val('1');
            $('#tdArName').html('');
            $('#tdEnName').html('');
            $('#tdPrice').html('');
            $('#tdTotal').html('');
            $("#OfferID").val('');


            oldTreatment = '';
        }

        function ClearLab() {
            $('#hdnLID').val('');
            $('#tdLNo').html('');
            $('#tdLCode').html('');
            $('#txtLQty').val('1');
            $('#tdLName').html('');
            $('#tdLRequestNo').html('');
            $('#tdLRequestDate').html('');
            $('#tdLFinishDate').html('');
            $('#tdLPrice').html('');
            $('#tdLTotal').html('');
            $('#tdLStatus').html('');
            $('input[name="redRadio"]').removeAttr('checked').parent().removeClass('checked');
            $('input[name="blueRadio"]').removeAttr('checked').parent().removeClass('checked');
            $('input[name="greenRadio"]').removeAttr('checked').parent().removeClass('checked');
            $('input[id*=chk]').removeAttr('checked');
            $('textarea[id*="txtLNotes"]').val('');
            $('textarea[id*="txtToLab"]').val('');
        }



        function LoadLab(id, labtID, code, qty, name, rdate, price, total, fdate, status, note, cNote) {
            $('#hdnLID').val(id);
            $('#tdLNo').html(labtID);
            $('#tdLCode').html(code);
            $('#txtLQty').val(Math.abs(qty));
            $('#tdLName').html(name);
            $('#tdLRequestNo').html(id);
            $('#tdLRequestDate').html(rdate);
            $('#tdLFinishDate').html(fdate);
            $('#tdLPrice').html(price);
            $('#tdLTotal').html(total);
            $('#tdLStatus').html(status);
            $('textarea[id*="txtLNotes"]').val(cNote);
            $('textarea[id*="txtToLab"]').val(note);
            OpenMap();
        }

        function UpdateAppStatus() {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/UpdateAppStatus",
                data: '{"appID" : "' + appID + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                }
            });

        }

        function ClickUpdateAppStatusEmerg() {
            UpdateAppStatusEmerg();
        }


        function UpdateAppStatusEmerg() {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/UpdateAppStatusEmerg",
                data: '{"appID" : "' + appID + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    opener.GetDoctorAppointment();
                }
            });

        }




        function SaveTreatment() {
            if ($('#tdNo').html() == '') {
                toastr.error('Choose a treatment at first', 'Error!');
                return;
            }
            if ($('#txtQty').val() == '' || $('#txtQty').val() == '0')
                $('#txtQty').val('1');
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/AddTreatment",
                data: '{"appID" : "' + appID + '","treatmentID" : "' + $('#tdNo').html() + '", "qty" : "' + $('#txtQty').val() + '","price" : "' + $('#tdPrice').html() + '","OfferID":"' + $("#OfferID").val() + '","LAbRequestNo":"' + $("#LAbRequestNo").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item saved successfully', 'Success');
                    BindTreatments();
                    $('#txtQty').attr("disabled", false);
                    ClearTreatment();
                    UpdateAppStatus();
                    opener.GetDoctorAppointment();

                    var sum = 0;
                    $(".ColectTotal").each(function () {
                        var value = $(this).text();
                        if (!isNaN(value) && value.length != 0) {
                            sum += parseFloat(value);
                        }
                        $(".tdColectTotal").html(parseFloat(sum).toFixed(2));

                    });

                    if ($("#LAbRequestNo").val() != "") {
                        UpdateLabToFinish($("#LAbRequestNo").val());
                    }



                }
            });

            Calc();
        }

        function SaveLab() {
            if ($('#tdLNo').html() == '') {
                toastr.error('Choose a check at first', 'Error!');
                return;
            }

            var red = $('input[name="redRadio"]:checked').val();
            var blue = $('input[name="blueRadio"]:checked').val();
            var green = $('input[name="greenRadio"]:checked').val();
            var teethChk = $('input[id*=chk]:checked');
            var teeth = '';
            for (var i = 0; i < teethChk.length; i++) {
                teeth += '$' + teethChk[i].id;
            }
            if (!red && !blue && !green) {
                toastr.error('You must choose at least one shade for the requested lab', 'Error!');
                return;
            }

            if ($('#txtLQty').val() == '' || $('#txtLQty').val() == '0') {
                $('#txtLQty').val('1');
            } else {
                $.ajax({
                    type: "POST",
                    url: "Consultation_Popup.aspx/AddLab",
                    data: '{"labID" : "' + $('#tdLCode').html() + '","FileNo":"' + $("#lblFileNo").html() + '","fdate" : "' + $('#tdLFinishDate').html() + '","Branch":"' + GetParameterByName("Branch") + '","qty" : "' + $('#txtLQty').val() + '", "cNotes" : "' + $('textarea[id*="txtLNotes"]').val() + '", "notes" : "' + $('textarea[id*="txtToLab"]').val() + '", "appID" : "' + appID + '", "red" : "' + (red ? red : '') + '", "blue" : "' + (blue ? blue : '') + '","green" : "' + (green ? green : '') + '" }',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        toastr.success('Item saved successfully', 'Success');
                        BindLabs();
                        ClearLab();

                        var sum = 0;
                        $(".tblLabsTot").each(function () {
                            var value = $(this).text();
                            if (!isNaN(value) && value.length != 0) {
                                sum += parseFloat(value);
                            }
                            $(".tdtblLabsTot").html(parseFloat(sum).toFixed(3));

                        });

                    }
                });

            }

            Calc();
        }




        function DeleteTreatment(appID, treatmentID) {
            bootbox.confirm("Are you sure to delete ?", function (result) {
                if (result) {
                    $.ajax({
                        type: "POST",
                        url: "Consultation_Popup.aspx/RemoveTreatment",
                        data: '{"treatmentID" : "' + treatmentID + '","appID" : "' + appID + '"}',
                        contentType: "application/json",
                        dataType: "json",
                        async: false,
                        success: function (data) {
                            toastr.success('Item deleted successfully', 'Success');
                            BindTreatments();
                            ClearTreatment();



                        }
                    });

                }
            });



        }

        function DeleteLab(REQUESTNO) {
            bootbox.confirm("Are you sure to delete ?", function (result) {
                if (result) {
                    $.ajax({
                        type: "POST",
                        url: "Consultation_Popup.aspx/DeleteLab",
                        data: '{"REQUESTNO" : "' + REQUESTNO + '"}',
                        contentType: "application/json",
                        dataType: "json",
                        async: false,
                        success: function (data) {
                            toastr.success('Item deleted successfully', 'Success');
                            BindLabs();
                            ClearLab();
                        }
                    });
                }
            });


        }



        function Calc() {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/GetPatientAdvance",
                data: '{"fileNo":"' + GetParameterByName("FileNo") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $('#lblAdvanc').html('This Patient Has Advance Account With Balance <span style="color:white">( ' + data.d[0].ACCBALANCE + ' )</span> K.D');
                    // $('#lblUnpaid').html('This patient has unpaid bills with total money ' + data.d.split('^')[0] + ' K.D');
                }
            });
        }


        function OpenMap() {
            $('#lblLab').html($('#tdLName').html());
            if ($('#hdnLID').val() == '') {
                $('#lblLabQty').html('1');
                return;
            }

            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/LoadLab",
                data: '{"id" : "' + $('#hdnLID').val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $('#lblLabQty').html(data.d.quantity);
                    if (data.d.incisal_shade != null && data.d.incisal_shade != '')
                        $($('input[value="' + data.d.incisal_shade + '"]')[0]).prop('checked', true).parent().addClass('checked');
                    if (data.d.body_shade != null && data.d.body_shade != '')
                        $($('input[value="' + data.d.body_shade + '"]')[1]).prop('checked', true).parent().addClass('checked');
                    if (data.d.cervical_shade != null && data.d.cervical_shade != '')
                        $($('input[value="' + data.d.cervical_shade + '"]')[2]).prop('checked', true).parent().addClass('checked');
                    if (data.d.selected_teeth != null && data.d.selected_teeth != '') {
                        var teeth = data.d.selected_teeth.split('$');
                        for (var i = 0; i < teeth.length; i++) {
                            $('#' + teeth[i]).prop('checked', true);
                        }
                    }
                }
            });
        }

        function SendTNote() {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/SendTNote",
                data: '{"appID":"' + appID + '","notes":"' + $('textarea[id*="txtTNotes"]').val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Notes To Cashier saved successfully', 'Success');

                }
            });
        }



        function TreatmentPlan() {
            var w = 1700;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("TreatmentPlan.aspx?appID=" + appID + "&FileNo=" + GetParameterByName("FileNo"), "TT", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=900, top=' + tops + ', left=' + left);
            return false;
        }


        function ServiceRendered() {
            var w = 1700;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("TServiceRendered.aspx?appID=" + appID + "&PatientID=" + GetParameterByName("FileNo") + "&Name=" + $("#lblNameEn").text(), "TF", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=900, top=' + tops + ', left=' + left);
            return false;
        }


        //function NewPrintPatientFile() {

        //    window.open("../Appointment/NewPrintPatientFile.aspx?fno=" + GetParameterByName("FileNo"), "C", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1500");

        //}

        function PatientFileClick() {
            window.open("../Appointment/PatientFileClick.aspx?FileNo=" + GetParameterByName("FileNo"), "Ap", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=550, width=1050");
        }


    </script>

    
    <asp:HiddenField runat="server" ID="HDDID" ClientIDMode="Static" />
    <asp:HiddenField runat="server" ID="LAbRequestNo" ClientIDMode="Static" />
    <asp:HiddenField runat="server" ID="OfferID" ClientIDMode="Static" />
    <body style="background: cadetblue;">

        <div id="teethModal" class="modal fade hide" style="top: 5% !important">
            <div class="modal-dialog">
                <div class="modal-content">
                    <!-- dialog body -->
                    <div class="modal-body" style="max-height: 620px !important">
                        <div style="border: 1px solid red; padding: 5px 15px">
                            <span id="lblLab"></span>
                            <br />
                            <span id="lblLabQty"></span>
                        </div>
                        <table style="border-collapse: separate; border-spacing: 1px; width: 100%" id="devel-generate-content-form">
                            <tr>
                                <td style="color: red">Incisal Shade
                                </td>
                                <td style="color: blue">Body Shade
                                </td>
                                <td style="color: green">Cervical Shade
                                </td>
                                <td rowspan="2" style="text-align: center; position: relative">
                                    <input type="checkbox" id="chk1" style="left: 20px; position: absolute; top: 240px;" />
                                    <input type="checkbox" id="chk2" style="left: 20px; position: absolute; top: 205px;" />
                                    <input type="checkbox" id="chk3" style="left: 27px; position: absolute; top: 169px;" />
                                    <input type="checkbox" id="chk4" style="left: 39px; position: absolute; top: 137px;" />
                                    <input type="checkbox" id="chk5" style="left: 50px; position: absolute; top: 109px;" />
                                    <input type="checkbox" id="chk6" style="left: 75px; position: absolute; top: 68px;" />
                                    <input type="checkbox" id="chk7" style="left: 104px; position: absolute; top: 54px;" />
                                    <input type="checkbox" id="chk8" style="left: 138px; position: absolute; top: 42px;" />
                                    <input type="checkbox" id="chk9" style="left: 184px; position: absolute; top: 42px;" />
                                    <input type="checkbox" id="chk10" style="left: 218px; position: absolute; top: 54px;" />
                                    <input type="checkbox" id="chk11" style="left: 248px; position: absolute; top: 68px;" />
                                    <input type="checkbox" id="chk12" style="left: 272px; position: absolute; top: 109px;" />
                                    <input type="checkbox" id="chk13" style="left: 281px; position: absolute; top: 137px;" />
                                    <input type="checkbox" id="chk14" style="left: 294px; position: absolute; top: 169px;" />
                                    <input type="checkbox" id="chk15" style="left: 300px; position: absolute; top: 205px;" />
                                    <input type="checkbox" id="chk16" style="left: 300px; position: absolute; top: 240px;" />

                                    <input type="checkbox" id="chk17" style="left: 28px; position: absolute; top: 342px;" />
                                    <input type="checkbox" id="chk18" style="left: 41px; position: absolute; top: 371px;" />
                                    <input type="checkbox" id="chk19" style="left: 50px; position: absolute; top: 404px;" />
                                    <input type="checkbox" id="chk20" style="left: 62px; position: absolute; top: 437px;" />
                                    <input type="checkbox" id="chk21" style="left: 73px; position: absolute; top: 462px;" />
                                    <input type="checkbox" id="chk22" style="left: 86px; position: absolute; top: 490px;" />
                                    <input type="checkbox" id="chk23" style="left: 116px; position: absolute; top: 506px;" />
                                    <input type="checkbox" id="chk24" style="left: 145px; position: absolute; top: 516px;" />
                                    <input type="checkbox" id="chk25" style="left: 177px; position: absolute; top: 516px;" />
                                    <input type="checkbox" id="chk26" style="left: 206px; position: absolute; top: 506px;" />
                                    <input type="checkbox" id="chk27" style="left: 235px; position: absolute; top: 490px;" />
                                    <input type="checkbox" id="chk28" style="left: 250px; position: absolute; top: 462px;" />
                                    <input type="checkbox" id="chk29" style="left: 261px; position: absolute; top: 437px;" />
                                    <input type="checkbox" id="chk30" style="left: 272px; position: absolute; top: 404px;" />
                                    <input type="checkbox" id="chk31" style="left: 282px; position: absolute; top: 371px;" />
                                    <input type="checkbox" id="chk32" style="left: 293px; position: absolute; top: 342px;" />
                                    <img src="/img/teeth.png" />
                                </td>
                            </tr>
                            <tr>
                                <td style="background-color: red; color: white; width: 60px;">
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="BL1" />
                                        BL1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="BL2" />
                                        BL2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="BL3" />
                                        BL3
                                    </label>
                                    <label class="radio" style="border-bottom: 1px solid white">
                                        <input type="radio" name="redRadio" value="BL4" />
                                        BL4
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="A1" />
                                        A1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="A2" />
                                        A2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="A3" />
                                        A3
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="A3.5" />
                                        A3.5
                                    </label>
                                    <label class="radio" style="border-bottom: 1px solid white">
                                        <input type="radio" name="redRadio" value="A4" />
                                        A4
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="B1" />
                                        B1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="B2" />
                                        B2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="B3" />
                                        B3
                                    </label>
                                    <label class="radio" style="border-bottom: 1px solid white">
                                        <input type="radio" name="redRadio" value="B4" />
                                        B4
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="C1" />
                                        C1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="C2" />
                                        C2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="C3" />
                                        C3
                                    </label>
                                    <label class="radio" style="border-bottom: 1px solid white">
                                        <input type="radio" name="redRadio" value="C4" />
                                        C4
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="D1" />
                                        D1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="D2" />
                                        D2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="D3" />
                                        D3
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="redRadio" value="D4" />
                                        D4
                                    </label>
                                </td>
                                <td style="background-color: blue; color: white; width: 60px;">
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="BL1" />
                                        BL1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="BL2" />
                                        BL2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="BL3" />
                                        BL3
                                    </label>
                                    <label class="radio" style="border-bottom: 1px solid white">
                                        <input type="radio" name="blueRadio" value="BL4" />
                                        BL4
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="A1" />
                                        A1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="A2" />
                                        A2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="A3" />
                                        A3
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="A3.5" />
                                        A3.5
                                    </label>
                                    <label class="radio" style="border-bottom: 1px solid white">
                                        <input type="radio" name="blueRadio" value="A4" />
                                        A4
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="B1" />
                                        B1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="B2" />
                                        B2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="B3" />
                                        B3
                                    </label>
                                    <label class="radio" style="border-bottom: 1px solid white">
                                        <input type="radio" name="blueRadio" value="B4" />
                                        B4
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="C1" />
                                        C1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="C2" />
                                        C2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="C3" />
                                        C3
                                    </label>
                                    <label class="radio" style="border-bottom: 1px solid white">
                                        <input type="radio" name="blueRadio" value="C4" />
                                        C4
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="D1" />
                                        D1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="D2" />
                                        D2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="D3" />
                                        D3
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="blueRadio" value="D4" />
                                        D4
                                    </label>
                                </td>
                                <td style="background-color: green; color: white; width: 60px;">
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="BL1" />
                                        BL1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="BL2" />
                                        BL2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="BL3" />
                                        BL3
                                    </label>
                                    <label class="radio" style="border-bottom: 1px solid white">
                                        <input type="radio" name="greenRadio" value="BL4" />
                                        BL4
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="A1" />
                                        A1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="A2" />
                                        A2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="A3" />
                                        A3
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="A3.5" />
                                        A3.5
                                    </label>
                                    <label class="radio" style="border-bottom: 1px solid white">
                                        <input type="radio" name="greenRadio" value="A4" />
                                        A4
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="B1" />
                                        B1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="B2" />
                                        B2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="B3" />
                                        B3
                                    </label>
                                    <label class="radio" style="border-bottom: 1px solid white">
                                        <input type="radio" name="greenRadio" value="B4" />
                                        B4
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="C1" />
                                        C1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="C2" />
                                        C2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="C3" />
                                        C3
                                    </label>
                                    <label class="radio" style="border-bottom: 1px solid white">
                                        <input type="radio" name="greenRadio" value="C4" />
                                        C4
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="D1" />
                                        D1
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="D2" />
                                        D2
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="D3" />
                                        D3
                                    </label>
                                    <label class="radio">
                                        <input type="radio" name="greenRadio" value="D4" />
                                        D4
                                    </label>
                                </td>
                            </tr>
                        </table>
                    </div>
                    <!-- dialog buttons -->
                    <div class="modal-footer no-margin-top">
                        <button class="btn btn-sm btn-danger" data-dismiss="modal">
                            <i class="icon-remove"></i>
                            Close
                        </button>
                    </div>
                </div>
            </div>
        </div>
        <div id="myModal" class="modal fade hide" style="width: 70%;">
            <div class="modal-dialog">
                <div class="modal-content">
                    <!-- dialog body -->
                    <div class="modal-body">
                        <uc1:TreatmentCtrl ID="TreatmentCtrl1" runat="server" />
                    </div>
                    <!-- dialog buttons -->
                    <div class="modal-footer no-margin-top">
                        <button class="btn btn-sm btn-danger" data-dismiss="modal">
                            <i class="icon-remove"></i>
                            Close
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <div id="myModalFavorit" class="modal fade hide" style="width: 70%;">
            <div class="modal-dialog">
                <div class="modal-content">
                    <!-- dialog body -->
                    <div class="modal-body">
                        <uc3:TreatmentCtrlFavorit ID="TreatmentCtrlFavorit" runat="server" />
                    </div>
                    <!-- dialog buttons -->
                    <div class="modal-footer no-margin-top">
                        <button class="btn btn-sm btn-danger" data-dismiss="modal">
                            <i class="icon-remove"></i>
                            Close
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <div id="labModal" class="modal fade hide" style="width: 50%;">
            <div class="modal-dialog">
                <div class="modal-content">
                    <!-- dialog body -->
                    <div class="modal-body">
                        <uc2:LabCtrl ID="LabCtrl1" runat="server" />
                    </div>
                    <!-- dialog buttons -->
                    <div class="modal-footer no-margin-top">
                        <button class="btn btn-sm btn-danger" data-dismiss="modal">
                            <i class="icon-remove"></i>
                            Close
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <div id="page-content">
            <div class="fluid-container">
                <section id="widget-grid" class="">
                    <div class="row-fluid">

                        <article class="span8 sortable-grid ui-sortable">
                            <div class="jarviswidget jarviswidget-sortable" style="width: 945px;" id="widget-id-3">
                                <header role="heading">
                                    File No  :  <span id="lblFileNo"></span>&nbsp; &nbsp; &nbsp; &nbsp;
                                    <span id="lblNameEn"></span>
                                    &nbsp; &nbsp; &nbsp; &nbsp; <span id="lblSex"></span>

                                    <button class="btn btn-info btn-small" onclick="ClickUpdateAppStatusEmerg();return false;" style="margin-top: -6px; color: white; font-weight: bold; width: 150px; font-size: 14px;">
                                        Update To Treated
                                    </button>
                                    <span class="jarviswidget-loader"></span>

                                </header>

                                <div class="inner-spacer" style="background: cadetblue">
                                    <div class="control-group" style="text-align: center">
                                        <span id="lblUnpaid"></span>
                                        <br />
                                        <span id="lblAdvanc" style="font-size: 20px; font-weight: bold;"></span>
                                    </div>

                                    <button onclick="PatientFileClick();return false;" class="btn medium" style="">
                                        <i class="cus-smiley-cry"></i>
                                        Patient File
                                    </button>

                                    <button class="btn btn-medium" data-toggle="modal" href="#myModalFavorit" style="color: #a9a900; font-weight: bold; width: 180px; font-size: 14px;">
                                        <i class=" cus-star-2"></i>
                                        Favorit Treatment
                                    </button>


                                    <%--  <button class="btn  btn-medium" onclick="TreatmentPlan();return false;"  style="color: #0037ff; font-weight: bold; width: 180px; font-size: 14px;">
                                        <i class="cus-clipboard-text"></i>
                                        Treatment Plan
                                    </button>

                                    <button class="btn  btn-medium" onclick="ServiceRendered();return false;"  style="color: red; font-weight: bold; width: 180px; font-size: 14px;">
                                        <i class="cus-buildings"></i>
                                        Service Rendered
                                    </button>--%>


                                    <hr style="height: 3px; border-top: 1px solid cadetblue; border-bottom: 1px solid cadetblue;"></hr>

                                    <table class="table table-bordered table-striped" id="tblTreatments">
                                        <thead>
                                            <tr>
                                                <th style="color: black;">Treatment</th>
                                                <th style="color: black;">No.</th>
                                                <th style="color: black;">Code</th>
                                                <th style="color: black;">Qty</th>
                                                <th style="color: black;">Treatment Name</th>
                                                <th style="color: black;">Price</th>
                                                <th style="color: black;">Total</th>
                                                <th style="width: 90px;"></th>
                                            </tr>
                                            <tr class="warning">
                                                <td rowspan="2">
                                                    <a data-toggle="modal" href="#myModal" class="btn hidpay" type="button">
                                                        <i class="cus-magnifier"></i>
                                                    </a>
                                                    <a data-toggle="modal" href="#" class="btn showpay" type="button">
                                                        <i class="cus-magnifier"></i>
                                                    </a>
                                                </td>
                                                <td id="tdNo"></td>
                                                <td id="tdCode"></td>
                                                <td>
                                                    <input type="text" id="txtQty" value="1" style="width: 18px; font-size: 15px; font-weight: bold" />
                                                </td>
                                                <td id="tdEnName"></td>
                                                <td id="tdPrice"></td>
                                                <td id="tdTotal"></td>

                                                <td>
                                                    <button class="btn btn-primary" runat="server" id="btnSave" type="button" title="Save" onclick="SaveTreatment()">
                                                        <i class="cus-disk"></i>
                                                    </button>

                                                    <button class="btn" type="button" runat="server" id="btnClear" title="Clear" onclick="ClearTreatment()">
                                                        <i class="cus-page"></i>
                                                    </button>
                                                    <asp:HiddenField runat="server" ClientIDMode="Static" ID="hdnID" />
                                                </td>
                                            </tr>

                                        </thead>
                                        <tbody></tbody>
                                        <tfoot>
                                            <tr>
                                                <th colspan="6" runat="server" style="text-align: left; color: black;">Total Treatment Price 
                                                </th>
                                                <th class="tdColectTotal" style="color: blue"></th>
                                                <th colspan="2" runat="server"></th>
                                            </tr>
                                        </tfoot>
                                    </table>
                                    <div class="control-group">
                                        <label class="control-label" style="color: white; font-size: 18px;">Notes To Cashier </label>
                                        <div class="controls">
                                            <textarea id="txtTNotes" runat="server" class="span12 uniform" style="color: black; font-size: 18px" rows="3"></textarea>
                                            <button id="btnSendTNotes" class="btn btn-small btn-primary" type="button" onclick="SendTNote()">
                                                Send
                                            </button>
                                        </div>
                                    </div>
                                    <div class="control-group">&nbsp;</div>
                                    <table class="table table-bordered table-striped" id="tblLabs">
                                        <thead>
                                            <tr>
                                                <th style="color: black;">Lab</th>
                                                <th style="color: black;">Lab Code</th>
                                                <th style="color: black;">Qty</th>
                                                <th style="color: black;">Lab Name</th>
                                                <th style="color: black;">Request No</th>
                                                <th style="color: black;">Finish Date</th>
                                                <th style="color: black;">Price</th>
                                                <th style="color: black;">Total</th>
                                                <th style="color: black;">Status</th>
                                                <th></th>
                                                <th style="width: 90px;"></th>
                                                <th style="width: 90px;">delivery</th>
                                            </tr>
                                            <tr class="warning">
                                                <td>
                                                    <a data-toggle="modal" href="#labModal" class="btn" type="button">
                                                        <i class="cus-magnifier"></i>
                                                    </a>
                                                </td>

                                                <td id="tdLCode"></td>
                                                <td>
                                                    <input type="text" id="txtLQty" value="1" style="width: 18px; font-size: 15px; font-weight: bold" />
                                                </td>
                                                <td id="tdLName"></td>
                                                <td id="tdLRequestNo"></td>
                                                <td id="tdLFinishDate"></td>
                                                <td id="tdLPrice"></td>
                                                <td id="tdLTotal"></td>
                                                <td id="tdLStatus"></td>
                                                <td>
                                                    <a data-toggle='modal' href='#teethModal' class='btn' onclick='OpenMap()' type='button'><i class='cus-nuclear'></i></a>
                                                </td>
                                                <td>
                                                    <button class="btn btn-primary" runat="server" id="btnLSave" type="button" title="Save" onclick="SaveLab()">
                                                        <i class="cus-disk"></i>
                                                    </button>

                                                    <button class="btn" type="button" runat="server" id="btnLClear" title="Clear" onclick="ClearLab()">
                                                        <i class="cus-page"></i>
                                                    </button>
                                                    <asp:HiddenField runat="server" ClientIDMode="Static" ID="hdnLID" />
                                                </td>
                                                <td></td>
                                            </tr>
                                            <tr class="warning">
                                                <td colspan="6">
                                                    <textarea id="txtLNotes" class="span12 uniform" rows="3"
                                                        placeholder="Notes To Cashier"></textarea>
                                                </td>
                                                <td colspan="6">
                                                    <textarea id="txtToLab" class="span12 uniform" rows="3"
                                                        placeholder="Notes To Lab"></textarea>
                                                </td>
                                            </tr>
                                        </thead>
                                        <tbody></tbody>
                                        <tfoot>
                                            <tr>
                                                <th colspan="7" runat="server" style="text-align: left; color: black">Total Lab Price 
                                                </th>
                                                <th class="tdtblLabsTot" style="color: blue"></th>

                                                <th colspan="4" runat="server"></th>
                                            </tr>
                                        </tfoot>
                                    </table>
                                </div>
                            </div>

                        </article>


                        <article class="span4 sortable-grid ui-sortable">
                            <!-- new widget -->
                            <div class="jarviswidget jarviswidget-sortable" id="widget-id-5">
                                <header role="heading">
                                    <h2>Offers Tab</h2>
                                </header>
                                <!-- wrap div -->

                                <span class="OfferName"></span>
                                <div>


                                    <div class="inner-spacer">
                                        <!-- content goes here -->
                                        <table id="table_OfferDetails" class="table text-left" style="height: 550px; background: #fcf8e3;">
                                            <thead>
                                                <tr>
                                                    <th>Lab Requ</th>
                                                    <th>Treatment</th>
                                                    <th>Offer Price</th>
                                                    <th>Before Price</th>

                                                </tr>
                                            </thead>
                                            <tbody></tbody>
                                        </table>

                                    </div>
                                    <!-- end content-->
                                </div>
                                <!-- end wrap div -->
                            </div>
                            <!-- end widget -->
                        </article>


                        <article class="span4 sortable-grid ui-sortable">
                            <!-- new widget -->
                            <div class="jarviswidget jarviswidget-sortable">
                                <header role="heading">
                                    <h2>Photo Tab Case</h2>
                                </header>
                                <div>


                                    <div class="inner-spacer">
                                        <!-- content goes here -->
                                        <table id="PhotoTabCase" class="table text-left" style="height: 0px; background: #fcf8e3;">
                                            <thead>
                                                <tr>
                                                    <th>
                                                        <asp:FileUpload ID="UploadLab_one" ClientIDMode="Static" runat="server" Style="width: 90px;" /></th>
                                                    <th>
                                                        <asp:FileUpload ID="UploadLab_two" ClientIDMode="Static" runat="server" Style="width: 90px;" /></th>
                                                    <th>
                                                        <asp:FileUpload ID="UploadLab_three" ClientIDMode="Static" runat="server" Style="width: 92px;" /></th>
                                                    <th>
                                                        <asp:Button ID="SaveUploads" ClientIDMode="Static" runat="server" Text="Upload" class="btn medium btn-primary" OnClick="SaveUploads_Click" /></th>

                                                </tr>
                                            </thead>
                                            <tbody>
                                              
                                            </tbody>
                                        </table>
                                         <span class="PHOTOONE"></span>
                                                <span class="PHOTOTWO"></span>
                                                <span class="PHOTOTHREE"></span>
                                    </div>
                                    <!-- end content-->
                                </div>
                                <!-- end wrap div -->
                            </div>
                            <!-- end widget -->
                        </article>
                    </div>
                </section>
            </div>
        </div>

    </body>
</asp:Content>
