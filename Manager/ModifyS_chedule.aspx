<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="ModifyS_chedule.aspx.cs" Inherits="NEWDMS.Manager.ModifyS_chedule" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script type="text/javascript">

        

        $(document).ready(function () {


            $(".ShowDate").datepicker().on('changeDate', function (e) {
                $(this).datepicker('hide');
            });

            $("#txtStartDate").change(function () {

                var date = $("#txtStartDate").val();
                Month = date.split('-')[1];
                Years = date.split('-')[0];
                GetModifySchedule(Month, Years);

                $.each(["0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20","21","22","23","24","25","26","27","28","29","30"], function (arr1, l) {
                    $('#hidDATEOFSCHDULE_' + arr1 + '').val($('input[name="DATEOFSCHDULE_' + arr1 + '"]').val());
                    $('#hidFROMSIFTONE_' + arr1 + '').val($('input[name="FROMSIFTONE_' + arr1 + '"]').val());
                    $('#hidTOSIFTONE_' + arr1 + '').val($('input[name="TOSIFTONE_' + arr1 + '"]').val());
                    $('#hidFROMSIFTTWO_' + arr1 + '').val($('input[name="FROMSIFTTWO_' + arr1 + '"]').val());
                    $('#hidTOSIFTTWO_' + arr1 + '').val($('input[name="TOSIFTTWO_' + arr1 + '"]').val());


                    $('input[name="DATEOFSCHDULE_' + arr1 + '"]').keyup(function () {
                        $('#hidDATEOFSCHDULE_' + arr1 + '').val($('input[name="DATEOFSCHDULE_' + arr1 + '"]').val());
                    });
                    $('input[name="FROMSIFTONE_' + arr1 + '"]').change(function () {
                        $('#hidFROMSIFTONE_' + arr1 + '').val($('input[name="FROMSIFTONE_' + arr1 + '"]').val());
                    });
                    $('input[name="TOSIFTONE_' + arr1 + '"]').change(function () {
                        $('#hidTOSIFTONE_' + arr1 + '').val($('input[name="TOSIFTONE_' + arr1 + '"]').val());
                    });
                    $('input[name="FROMSIFTTWO_' + arr1 + '"]').change(function () {
                        $('#hidFROMSIFTTWO_' + arr1 + '').val($('input[name="FROMSIFTTWO_' + arr1 + '"]').val());
                    });
                    $('input[name="TOSIFTTWO_' + arr1 + '"]').change(function () {
                        $('#hidTOSIFTTWO_' + arr1 + '').val($('input[name="TOSIFTTWO_' + arr1 + '"]').val());
                    });


                });

              


               
                });

                //$('#hidDATEOFSCHDULE').val($('input[name="DATEOFSCHDULE"]').val());
                //$('#hidFROMSIFTONE').val($('input[name="FROMSIFTONE"]').val());
                //$('#hidTOSIFTONE').val($('input[name="TOSIFTONE"]').val());
                //$('#hidFROMSIFTTWO').val($('input[name="FROMSIFTTWO"]').val());
                //$('#hidTOSIFTTWO').val($('input[name="TOSIFTTWO"]').val());



        });



        function GetModifySchedule(Month, Years) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/GetModifySchedule",
                data: '{"Month":"' + Month + '","Years":"' + Years + '","DocID":"' + GetParameterByName("DocID") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#tblTreatments tr:gt(0)").empty();
                    var template = '';
                    for (var i = 0; i < data.d.length; i++) {
                        template = template +
                            '<tr>' +
                            '<td style="text-align:center"><input type="text" value="' + data.d[i].DATEOFSCHDULE + '"  name="DATEOFSCHDULE_'+i+'"  class="span4 ShowDate"></td>' +
                            '<td style="text-align:center"><input type="time" value="' + data.d[i].FROMSIFTONE + '" name="FROMSIFTONE_' + i +'" class="span8"></td>' +
                            '<td style="text-align:center"><input type="time" value="' + data.d[i].TOSIFTONE + '" name="TOSIFTONE_' + i +'" class="span8"></td>' +
                            '<td style="text-align:center"><input type="time" value="' + data.d[i].FROMSIFTTWO + '" name="FROMSIFTTWO_' + i +'" class="span8"></td>' +
                            '<td style="text-align:center"><input type="time" value="' + data.d[i].TOSIFTTWO + '" name="TOSIFTTWO_' + i +'" class="span8"></td>' +
                            '<td style="text-align:center"><button class="btn btn-primary" type="button" onclick="UpdateTreatment_'+i+'(' + data.d[i].ID + ')"><i class="cus-disk"></i></button></td>' +
                            '<td style="text-align:center"><button class="btn btn-danger" type="button" onclick="DeleteTreatment(' + data.d[i].ID + ')"><i class="cus-bin-closed"></i></button></td>' +
                            '</tr>';
                    }
                    $("#tblTreatments").append(template);
                }
            });

        }



        function DeleteTreatment(appID) {
            bootbox.confirm("Are you sure to delete ?", function (result) {
                if (result) {
                    $.ajax({
                        type: "POST",
                        url: "ModifyS_chedule.aspx/RemoveRow",
                        data: '{"ID" : "' + appID + '"}',
                        contentType: "application/json",
                        dataType: "json",
                        async: false,
                        success: function (data) {
                            toastr.success('Item deleted successfully', 'Success');
                            var date = $("#txtStartDate").val();
                            Month = date.split('-')[1];
                            Years = date.split('-')[0];
                            GetModifySchedule(Month, Years);
                        }
                    });

                }
            });

        }


        function UpdateTreatment_0(ID) {
                $.ajax({
                type: "POST",
                    url: "ModifyS_chedule.aspx/UpdateSchedule",
                    data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_0").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_0").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_0").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_0").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_0").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                    success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

                });

        }

        function UpdateTreatment_1(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_1").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_1").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_1").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_1").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_1").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_2(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_2").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_2").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_2").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_2").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_2").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }


        function UpdateTreatment_3(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_3").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_3").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_3").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_3").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_3").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_4(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_4").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_4").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_4").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_4").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_4").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_5(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_5").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_5").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_5").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_5").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_5").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_6(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_6").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_6").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_6").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_6").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_6").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_7(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_7").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_7").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_7").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_7").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_7").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_8(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_8").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_8").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_8").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_8").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_8").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_9(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_9").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_9").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_9").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_9").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_9").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_10(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_10").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_10").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_10").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_10").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_10").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_11(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_11").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_11").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_11").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_11").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_11").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_12(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_12").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_12").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_12").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_12").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_12").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_13(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_13").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_13").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_13").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_13").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_13").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_14(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_14").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_14").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_14").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_14").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_14").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_15(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_15").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_15").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_15").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_15").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_15").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_16(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_16").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_16").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_16").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_16").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_16").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_17(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_17").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_17").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_17").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_17").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_17").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_18(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_18").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_18").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_18").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_18").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_18").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_19(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_19").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_19").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_19").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_19").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_19").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_20(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_20").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_20").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_20").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_20").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_20").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_21(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_21").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_21").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_21").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_21").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_21").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_22(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_22").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_22").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_22").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_22").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_22").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_23(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_23").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_23").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_23").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_23").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_23").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_24(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_24").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_24").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_24").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_24").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_24").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_25(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_25").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_25").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_25").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_25").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_25").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_26(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_26").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_26").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_26").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_26").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_26").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_27(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_27").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_27").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_27").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_27").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_27").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_28(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_28").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_28").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_28").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_28").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_28").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }

        function UpdateTreatment_29(ID) {
            $.ajax({
                type: "POST",
                url: "ModifyS_chedule.aspx/UpdateSchedule",
                data: '{"ID" : "' + ID + '","DATEOFSCHDULE" : "' + $("#hidDATEOFSCHDULE_29").val() + '","FROMSIFTONE" : "' + $("#hidFROMSIFTONE_29").val() + '","TOSIFTONE" : "' + $("#hidTOSIFTONE_29").val() + '","FROMSIFTTWO" : "' + $("#hidFROMSIFTTWO_29").val() + '","TOSIFTTWO" : "' + $("#hidTOSIFTTWO_29").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item Update successfully', 'Success');
                }

            });

        }
    </script>

    <style>
        
        input.span4, textarea.span4, .uneditable-input.span4 {
            font-size: 15px;
            font-weight: bold;
        }


        input.span8, textarea.span8, .uneditable-input.span8 {
            font-size: 15px;
            font-weight: bold;
        }
    </style>

        <input type="hidden" id="hidDATEOFSCHDULE_0" />
        <input type="hidden" id="hidDATEOFSCHDULE_1" />
        <input type="hidden" id="hidDATEOFSCHDULE_2" />
        <input type="hidden" id="hidDATEOFSCHDULE_3" />
        <input type="hidden" id="hidDATEOFSCHDULE_4" />
        <input type="hidden" id="hidDATEOFSCHDULE_5" />
        <input type="hidden" id="hidDATEOFSCHDULE_6" />
        <input type="hidden" id="hidDATEOFSCHDULE_7" />
        <input type="hidden" id="hidDATEOFSCHDULE_8" />
        <input type="hidden" id="hidDATEOFSCHDULE_9" />
        <input type="hidden" id="hidDATEOFSCHDULE_10" />
        <input type="hidden" id="hidDATEOFSCHDULE_11" />
        <input type="hidden" id="hidDATEOFSCHDULE_12" />
        <input type="hidden" id="hidDATEOFSCHDULE_13" />
        <input type="hidden" id="hidDATEOFSCHDULE_14" />
        <input type="hidden" id="hidDATEOFSCHDULE_15" />
        <input type="hidden" id="hidDATEOFSCHDULE_16" />
        <input type="hidden" id="hidDATEOFSCHDULE_17" />
        <input type="hidden" id="hidDATEOFSCHDULE_18" />
        <input type="hidden" id="hidDATEOFSCHDULE_19" />
        <input type="hidden" id="hidDATEOFSCHDULE_20" />
        <input type="hidden" id="hidDATEOFSCHDULE_21" />
        <input type="hidden" id="hidDATEOFSCHDULE_22" />
        <input type="hidden" id="hidDATEOFSCHDULE_23" />
        <input type="hidden" id="hidDATEOFSCHDULE_24" />
        <input type="hidden" id="hidDATEOFSCHDULE_25" />
        <input type="hidden" id="hidDATEOFSCHDULE_26" />
        <input type="hidden" id="hidDATEOFSCHDULE_27" />
        <input type="hidden" id="hidDATEOFSCHDULE_28" />
        <input type="hidden" id="hidDATEOFSCHDULE_29" />
    
        <input type="hidden" id="hidFROMSIFTONE_0" />
       <input type="hidden" id="hidFROMSIFTONE_1" />
        <input type="hidden" id="hidFROMSIFTONE_2" />
        <input type="hidden" id="hidFROMSIFTONE_3" />
        <input type="hidden" id="hidFROMSIFTONE_4" />
        <input type="hidden" id="hidFROMSIFTONE_5" />
        <input type="hidden" id="hidFROMSIFTONE_6" />
        <input type="hidden" id="hidFROMSIFTONE_7" />
        <input type="hidden" id="hidFROMSIFTONE_8" />
        <input type="hidden" id="hidFROMSIFTONE_9" />
        <input type="hidden" id="hidFROMSIFTONE_10" />
        <input type="hidden" id="hidFROMSIFTONE_11" />
        <input type="hidden" id="hidFROMSIFTONE_12" />
        <input type="hidden" id="hidFROMSIFTONE_13" />
        <input type="hidden" id="hidFROMSIFTONE_14" />
        <input type="hidden" id="hidFROMSIFTONE_15" />
        <input type="hidden" id="hidFROMSIFTONE_16" />
        <input type="hidden" id="hidFROMSIFTONE_17" />
        <input type="hidden" id="hidFROMSIFTONE_18" />
        <input type="hidden" id="hidFROMSIFTONE_19" />
        <input type="hidden" id="hidFROMSIFTONE_20" />
        <input type="hidden" id="hidFROMSIFTONE_21" />
        <input type="hidden" id="hidFROMSIFTONE_22" />
        <input type="hidden" id="hidFROMSIFTONE_23" />
        <input type="hidden" id="hidFROMSIFTONE_24" />
        <input type="hidden" id="hidFROMSIFTONE_25" />
        <input type="hidden" id="hidFROMSIFTONE_26" />
        <input type="hidden" id="hidFROMSIFTONE_27" />
        <input type="hidden" id="hidFROMSIFTONE_28" />
        <input type="hidden" id="hidFROMSIFTONE_29" />

        <input type="hidden" id="hidTOSIFTONE_0" />
       <input type="hidden" id="hidTOSIFTONE_1" />
        <input type="hidden" id="hidTOSIFTONE_2" />
        <input type="hidden" id="hidTOSIFTONE_3" />
        <input type="hidden" id="hidTOSIFTONE_4" />
        <input type="hidden" id="hidTOSIFTONE_5" />
        <input type="hidden" id="hidTOSIFTONE_6" />
        <input type="hidden" id="hidTOSIFTONE_7" />
        <input type="hidden" id="hidTOSIFTONE_8" />
        <input type="hidden" id="hidTOSIFTONE_9" />
        <input type="hidden" id="hidTOSIFTONE_10" />
        <input type="hidden" id="hidTOSIFTONE_11" />
        <input type="hidden" id="hidTOSIFTONE_12" />
        <input type="hidden" id="hidTOSIFTONE_13" />
        <input type="hidden" id="hidTOSIFTONE_14" />
        <input type="hidden" id="hidTOSIFTONE_15" />
        <input type="hidden" id="hidTOSIFTONE_16" />
        <input type="hidden" id="hidTOSIFTONE_17" />
        <input type="hidden" id="hidTOSIFTONE_18" />
        <input type="hidden" id="hidTOSIFTONE_19" />
        <input type="hidden" id="hidTOSIFTONE_20" />
        <input type="hidden" id="hidTOSIFTONE_21" />
        <input type="hidden" id="hidTOSIFTONE_22" />
        <input type="hidden" id="hidTOSIFTONE_23" />
        <input type="hidden" id="hidTOSIFTONE_24" />
        <input type="hidden" id="hidTOSIFTONE_25" />
        <input type="hidden" id="hidTOSIFTONE_26" />
        <input type="hidden" id="hidTOSIFTONE_27" />
        <input type="hidden" id="hidTOSIFTONE_28" />
        <input type="hidden" id="hidTOSIFTONE_29" />

        <input type="hidden" id="hidFROMSIFTTWO_0" />
        <input type="hidden" id="hidFROMSIFTTWO_1" />
        <input type="hidden" id="hidFROMSIFTTWO_2" />
        <input type="hidden" id="hidFROMSIFTTWO_3" />
        <input type="hidden" id="hidFROMSIFTTWO_4" />
        <input type="hidden" id="hidFROMSIFTTWO_5" />
        <input type="hidden" id="hidFROMSIFTTWO_6" />
        <input type="hidden" id="hidFROMSIFTTWO_7" />
        <input type="hidden" id="hidFROMSIFTTWO_8" />
        <input type="hidden" id="hidFROMSIFTTWO_9" />
        <input type="hidden" id="hidFROMSIFTTWO_10" />
        <input type="hidden" id="hidFROMSIFTTWO_11" />
        <input type="hidden" id="hidFROMSIFTTWO_12" />
        <input type="hidden" id="hidFROMSIFTTWO_13" />
        <input type="hidden" id="hidFROMSIFTTWO_14" />
        <input type="hidden" id="hidFROMSIFTTWO_15" />
        <input type="hidden" id="hidFROMSIFTTWO_16" />
        <input type="hidden" id="hidFROMSIFTTWO_17" />
        <input type="hidden" id="hidFROMSIFTTWO_18" />
        <input type="hidden" id="hidFROMSIFTTWO_19" />
        <input type="hidden" id="hidFROMSIFTTWO_20" />
        <input type="hidden" id="hidFROMSIFTTWO_21" />
        <input type="hidden" id="hidFROMSIFTTWO_22" />
        <input type="hidden" id="hidFROMSIFTTWO_23" />
        <input type="hidden" id="hidFROMSIFTTWO_24" />
        <input type="hidden" id="hidFROMSIFTTWO_25" />
        <input type="hidden" id="hidFROMSIFTTWO_26" />
        <input type="hidden" id="hidFROMSIFTTWO_27" />
        <input type="hidden" id="hidFROMSIFTTWO_28" />
        <input type="hidden" id="hidFROMSIFTTWO_29" />


        <input type="hidden" id="hidTOSIFTTWO_0" />
        <input type="hidden" id="hidTOSIFTTWO_1" />
        <input type="hidden" id="hidTOSIFTTWO_2" />
        <input type="hidden" id="hidTOSIFTTWO_3" />
        <input type="hidden" id="hidTOSIFTTWO_4" />
        <input type="hidden" id="hidTOSIFTTWO_5" />
        <input type="hidden" id="hidTOSIFTTWO_6" />
        <input type="hidden" id="hidTOSIFTTWO_7" />
        <input type="hidden" id="hidTOSIFTTWO_8" />
        <input type="hidden" id="hidTOSIFTTWO_9" />
        <input type="hidden" id="hidTOSIFTTWO_10" />
        <input type="hidden" id="hidTOSIFTTWO_11" />
        <input type="hidden" id="hidTOSIFTTWO_12" />
        <input type="hidden" id="hidTOSIFTTWO_13" />
        <input type="hidden" id="hidTOSIFTTWO_14" />
        <input type="hidden" id="hidTOSIFTTWO_15" />
        <input type="hidden" id="hidTOSIFTTWO_16" />
        <input type="hidden" id="hidTOSIFTTWO_17" />
        <input type="hidden" id="hidTOSIFTTWO_18" />
        <input type="hidden" id="hidTOSIFTTWO_19" />
        <input type="hidden" id="hidTOSIFTTWO_20" />
        <input type="hidden" id="hidTOSIFTTWO_21" />
        <input type="hidden" id="hidTOSIFTTWO_22" />
        <input type="hidden" id="hidTOSIFTTWO_23" />
        <input type="hidden" id="hidTOSIFTTWO_24" />
        <input type="hidden" id="hidTOSIFTTWO_25" />
        <input type="hidden" id="hidTOSIFTTWO_26" />
        <input type="hidden" id="hidTOSIFTTWO_27" />
        <input type="hidden" id="hidTOSIFTTWO_28" />
        <input type="hidden" id="hidTOSIFTTWO_29" />


    <div id="page-content">
        <!-- page header -->

        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                                <asp:Label ID="Label8" runat="server" Text="Modify Doctor schedule"></asp:Label>

                                <asp:Label ID="Label2" BackColor="Red" ForeColor="White" runat="server" Text="Select By Month"></asp:Label>
                                <asp:TextBox ID="txtStartDate" TextMode="Month" autocomplete="off" ClientIDMode="Static" CssClass="form-control" runat="server"></asp:TextBox>
                                <%--<asp:TextBox TextMode="Month" ID="txtDate" runat="server" AutoCompleteType="Disabled" AutoPostBack="True" OnTextChanged="dropregion_SelectedIndexChanged"></asp:TextBox> --%>
                            </header>
                            <!-- wrap div -->

                            <div>

                                <table id="tblTreatments" class="table table-bordered table-striped responsive css-serial">
                                    <tbody>
                                        <tr>
                                            <th style="color: black;text-align:center">Date</th>
                                            <th style="color: black;text-align:center">Time From</th>
                                            <th style="color: black;text-align:center">Time To</th>
                                            <th style="color: black;text-align:center">Time From</th>
                                            <th style="color: black;text-align:center">Time To</th>
                                            <th style="text-align:center">Edit</th>
                                            <th style="text-align:center">Delete</th>
                                        </tr>
                                    </tbody>
                                </table>

                                <%--  <div class="inner-spacer">
                                    <fieldset>
                                        <asp:GridView ID="allGridView" runat="server" AutoGenerateColumns="False" GridLines="None" Style="border-top: 1px solid #E7E7E7;"
                                            CssClass="table table-bordered table-striped responsive ">
                                            <Columns>
                                                <asp:TemplateField ControlStyle-ForeColor="Red" HeaderText="ID" >
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="ID"  style="width: 5px;" runat="server"  ClientIDMode="Static" Value='<%# Eval("ID") %>' CssClass="span2"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField ControlStyle-ForeColor="Red" HeaderText="Date">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="DATEOFSCHDULE" runat="server" ClientIDMode="Static" Value='<%# Eval("DATEOFSCHDULE", "{0:dd/MM/yyyy}") %>' CssClass="span5"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField ControlStyle-ForeColor="Red" HeaderText="Time From">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="FROMSIFTONE" TextMode="Time" style="width: 150px;" runat="server" ClientIDMode="Static" Value='<%# Eval("FROMSIFTONE") %>' CssClass="span4"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField ControlStyle-ForeColor="Red" HeaderText="Time To">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="TOSIFTONE" TextMode="Time" style="width: 150px;" runat="server" ClientIDMode="Static" Value='<%# Eval("TOSIFTONE") %>' CssClass="span4"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField ControlStyle-ForeColor="Red" HeaderText="Time From">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="FROMSIFTTWO" TextMode="Time" style="width: 150px;" runat="server" ClientIDMode="Static" Value='<%# Eval("FROMSIFTTWO") %>' CssClass="span4"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField ControlStyle-ForeColor="Red" HeaderText="Time To">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="TOSIFTTWO" TextMode="Time" style="width: 150px;" runat="server" ClientIDMode="Static" Value='<%# Eval("TOSIFTTWO") %>' CssClass="span4"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>


                                                <asp:TemplateField HeaderText=" Delete ">
                                                <ItemTemplate>
                                                    <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonDelete" runat="server"
                                                        OnClick="LinkButtonDelete_Click" OnClientClick="ConfirmDelete(this);return false;"
                                                        CssClass="cus-cross"></asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            </Columns>
                                        </asp:GridView>

                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">


                                             <asp:Button ToolTip="4" ID="UpdateSchedule" ClientIDMode="Static" runat="server" Text=" Save " class="btn btn-success medium"
                                                OnClick="UpdateSchedule_Click" />

                                            <asp:HiddenField ID="HDDID" ClientIDMode="Static" runat="server" />
                                        </asp:Panel>
                                    </fieldset>

                                </div>--%>
                            </div>
                        </div>
                    </article>
                </div>
            </section>
        </div>

    </div>
</asp:Content>
