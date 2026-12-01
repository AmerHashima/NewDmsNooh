<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="NewPrintPatientFile.aspx.cs" Inherits="NEWDMS.Appointment.NewPrintPatientFile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script>
        // create a function to update the date and time
        function updateDateTime() {
            // create a new `Date` object
            const now = new Date();

            // get the current date and time as a string
            const currentDateTime = now.toUTCString();

            // update the `textContent` property of the `span` element with the `id` of `datetime`
            document.querySelector('#datetime').textContent = currentDateTime;
        }

        // call the `updateDateTime` function every second
        setInterval(updateDateTime, 1000);

        $(document).ready(function () {
            FunPrintPatientFile();

            BindTreatments();
            BindTreatmentsU();
            TSBindTreatments();
            PATIENT_FILE_DOCUMENTS();

            var sum = 0;
            $(".ColectTotal").each(function () {
                var value = $(this).text();
                if (!isNaN(value) && value.length != 0) {
                    sum += parseFloat(value);
                }
                $(".tdColectTotal").html(parseFloat(sum).toFixed(3));


            });

            var sum = 0;
            $(".ColectDisc").each(function () {
                var value = $(this).text();
                if (!isNaN(value) && value.length != 0) {
                    sum += parseFloat(value);
                }
                $(".tdColectDisc").html(parseFloat(sum).toFixed(2));

            });

            var sum = 0;
            $(".ColectDoc").each(function () {
                var value = $(this).text();
                if (!isNaN(value) && value.length != 0) {
                    sum += parseFloat(value);
                }
                $(".tdColectDoc").html(parseFloat(sum).toFixed(2));

            });
        });


        function FunPrintPatientFile() {
            $.ajax(
                {
                    type: "POST",
                    url: "NewPrintPatientFile.aspx/FunPrintPatientFile",
                    data: '{"fno":"' + GetParameterByName('fno') + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {

                        $("#FILE_DATE").append(data.d[0].FILE_DATE);
                        $("#FILE_NO").append(data.d[0].FILE_NO);
                        $("#BRANCH_NAME").append(data.d[0].BRANCH_NAME);
                        $("#NAME_AR").append(data.d[0].NAME_AR);
                        $("#NAME_AR1").append(data.d[0].NAME_AR);
                        $("#NAME").append(data.d[0].NAME);
                        $("#CIVIL_ID").append(data.d[0].CIVIL_ID);
                        $("#BIRTH_DATE").append(data.d[0].BIRTH_DATE);
                        $("#NATIONALITY").append(data.d[0].NATIONALITY);
                        $("#GENDER").append(data.d[0].GENDER);
                        $("#MARITAL").append(data.d[0].MARITAL);
                        $("#PATIENT_MOBILE").append(data.d[0].PATIENT_MOBILE);
                        $("#PSOURCE").append(data.d[0].PSOURCE);
                        $("#STATE_NAME").append(data.d[0].STATE_NAME);
                        $("#AREA_NAME").append(data.d[0].AREA_NAME);
                        $("#SIGNATUREPHOTO").append('<img style="height: 84px;" src="../signaturePhotos/' + data.d[0].SIGNATUREPHOTO + '" />');



                        if (data.d[0].HOSPITAL_IN == "Y") {
                            $("#HOSPITAL_IN").append(data.d[0].HOSPITAL_IN);
                            $("#HOSPITAL_IN_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#HOSPITAL_IN").append(data.d[0].HOSPITAL_IN);
                        }

                        if (data.d[0].ALLERGIC_MEDICNE == "Y") {
                            $("#ALLERGIC_MEDICNE").append(data.d[0].ALLERGIC_MEDICNE);
                            $("#ALLERGIC_MEDICNE_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#ALLERGIC_MEDICNE").append(data.d[0].ALLERGIC_MEDICNE);
                        }

                        if (data.d[0].BLOOD_DISEASE == "Y") {
                            $("#BLOOD_DISEASE").append(data.d[0].BLOOD_DISEASE);
                            $("#BLOOD_DISEASE_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#BLOOD_DISEASE").append(data.d[0].BLOOD_DISEASE);
                        }

                        if (data.d[0].IS_HEART_DISEASE == "Y") {
                            $("#IS_HEART_DISEASE").append(data.d[0].IS_HEART_DISEASE);
                            $("#IS_HEART_DISEASE_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#IS_HEART_DISEASE").append(data.d[0].IS_HEART_DISEASE);
                        }

                        if (data.d[0].IS_KIDNEY_PROBLEM == "Y") {
                            $("#IS_KIDNEY_PROBLEM").append(data.d[0].IS_KIDNEY_PROBLEM);
                            $("#IS_KIDNEY_PROBLEM_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#IS_KIDNEY_PROBLEM").append(data.d[0].IS_KIDNEY_PROBLEM);
                        }

                        if (data.d[0].IS_LIVER_PROBLEM == "Y") {
                            $("#IS_LIVER_PROBLEM").append(data.d[0].IS_LIVER_PROBLEM);
                            $("#IS_LIVER_PROBLEM_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#IS_LIVER_PROBLEM").append(data.d[0].IS_LIVER_PROBLEM);
                        }


                        if (data.d[0].IS_LUNG_PROBLEMS == "Y") {
                            $("#IS_LUNG_PROBLEMS").append(data.d[0].IS_LUNG_PROBLEMS);
                            $("#IS_LUNG_PROBLEMS_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#IS_LUNG_PROBLEMS").append(data.d[0].IS_LUNG_PROBLEMS);
                        }

                        if (data.d[0].IS_ASTHAMA == "Y") {
                            $("#IS_ASTHAMA").append(data.d[0].IS_ASTHAMA);
                            $("#IS_ASTHAMA_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#IS_ASTHAMA").append(data.d[0].IS_ASTHAMA);
                        }

                        if (data.d[0].IS_DIABTIC == "Y") {
                            $("#IS_DIABTIC").append(data.d[0].IS_DIABTIC);
                            $("#IS_DIABTIC_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#IS_DIABTIC").append(data.d[0].IS_DIABTIC);
                        }


                        if (data.d[0].IS_PROLONGED_BLEEDING == "Y") {
                            $("#IS_PROLONGED_BLEEDING").append(data.d[0].IS_PROLONGED_BLEEDING);
                            $("#IS_PROLONGED_BLEEDING_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#IS_PROLONGED_BLEEDING").append(data.d[0].IS_PROLONGED_BLEEDING);
                        }


                        if (data.d[0].IS_HIGH_BLOOD_PRESSURE == "Y") {
                            $("#IS_HIGH_BLOOD_PRESSURE").append(data.d[0].IS_HIGH_BLOOD_PRESSURE);
                            $("#IS_HIGH_BLOOD_PRESSURE_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#IS_HIGH_BLOOD_PRESSURE").append(data.d[0].IS_HIGH_BLOOD_PRESSURE);
                        }

                        if (data.d[0].IS_HIGH_BLOOD_PRESSURE_MEDCINE == "Y") {
                            $("#IS_HIGH_BLOOD_PRESSURE_MEDCINE").append(data.d[0].IS_HIGH_BLOOD_PRESSURE_MEDCINE);
                            $("#IS_HIGH_BLOOD_PRESSURE_MEDCINE_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#IS_HIGH_BLOOD_PRESSURE_MEDCINE").append(data.d[0].IS_HIGH_BLOOD_PRESSURE_MEDCINE);
                        }

                        if (data.d[0].IS_PREGNANT == "Y") {
                            $("#IS_PREGNANT").append(data.d[0].IS_PREGNANT);
                            $("#IS_PREGNANT_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#IS_PREGNANT").append(data.d[0].IS_PREGNANT);
                        }

                        if (data.d[0].otherProb != "") {
                            $("#otherProb").append(data.d[0].otherProb);
                            $("#otherProb_COLOR").css('background', 'chartreuse');
                        } else {
                            $("#otherProb").append(data.d[0].otherProb);
                        }



                    }
                });
        }


        function PATIENT_FILE_DOCUMENTS() {
            $.ajax(
                {
                    type: "POST",
                    url: "NewPrintPatientFile.aspx/PATIENT_FILE_DOCUMENTS",
                    data: '{"fno":"' + GetParameterByName('fno') + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        for (var i = 0; i < data.d.length; i++) {

                            $("#P_CIVIL_ID").append('<img style="height:auto;width:auto;" src="../DOCUMENTS/' + data.d[i].P_CIVIL_ID + '" />');
                            $("#P_INS_CARD").append('<img style="height:auto;width:auto" src="../DOCUMENTS/' + data.d[i].P_INS_CARD + '" />');
                            $("#P_UPLOAD_SURGERY").append('<img style="height:auto;width: auto" src="../DOCUMENTS/' + data.d[i].P_UPLOAD_SURGERY + '" />');
                            $("#FILEUPLOAD1").append('<img style="height:auto;width: auto" src="../DOCUMENTS/' + data.d[i].FILEUPLOAD1 + '" />');
                            $("#FILEUPLOAD2").append('<img style="height:auto;width: auto" src="../DOCUMENTS/' + data.d[i].FILEUPLOAD2 + '" />');
                            $("#FILEUPLOAD3").append('<img style="height:auto;width: auto" src="../DOCUMENTS/' + data.d[i].FILEUPLOAD3 + '" />');
                            $("#FILEUPLOAD4").append('<img style="height:auto;width: auto" src="../DOCUMENTS/' + data.d[i].FILEUPLOAD4 + '" />');
                            $("#FILEUPLOAD5").append('<img style="height:auto;width: auto" src="../DOCUMENTS/' + data.d[i].FILEUPLOAD5 + '" />');

                            //if (data.d[i].P_CIVIL_ID != "") {

                            //} else {
                            //    $("#P_CIVIL_ID").hide();
                            //}

                            //if (data.d[i].P_INS_CARD != "") {

                            //} else {
                            //    $("#P_INS_CARD").hide();
                            //}

                            //if (data.d[i].P_UPLOAD_SURGERY != "") {

                            //} else {
                            //    $("#P_UPLOAD_SURGERY").hide();
                            //}

                            //if (data.d[i].FILEUPLOAD1 != "") {

                            //} else {
                            //    $("#FILEUPLOAD1").hide();
                            //}

                            //if (data.d[i].FILEUPLOAD2 != "") {

                            //} else {
                            //    $("#FILEUPLOAD2").hide();
                            //}

                            //if (data.d[i].FILEUPLOAD3 != "") {

                            //} else {
                            //    $("#FILEUPLOAD3").hide();
                            //}

                            //if (data.d[i].FILEUPLOAD4 != "") {

                            //} else {
                            //    $("#FILEUPLOAD4").hide();
                            //}

                            //if (data.d[i].FILEUPLOAD5 != "") {

                            //} else {
                            //    $("#FILEUPLOAD5").hide();
                            //}


                        }

                    }
                });
        }


        function BindTreatments() {
            $.ajax({
                type: "POST",
                url: "NewPrintPatientFile.aspx/LoadTreatments",
                data: '{"appID" : "' + 0 + '","PatientID":"' + GetParameterByName("fno") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#tblTreatments tbody").empty();

                    var template = '';
                    for (var i = 0; i < data.d.length; i++) {
                        template = template +
                            '<tr>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].Treat_Name + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].datePlan + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].Doc_NAME + '</td>' +
                            '<td style="text-align: center;color:blue;font-size: 20px;">' + (data.d[i].value1 + data.d[i].value2 + data.d[i].value3 + data.d[i].value4 + data.d[i].value5 + data.d[i].value6 + data.d[i].value7 + data.d[i].value8 + data.d[i].value9 + data.d[i].value10 + data.d[i].value11 + data.d[i].value12 + data.d[i].value13 + data.d[i].value14 + data.d[i].value15 + data.d[i].value16 + data.d[i].value17 + data.d[i].value18 + data.d[i].value19 + data.d[i].value20 + data.d[i].value21 + data.d[i].value22 + data.d[i].value23 + data.d[i].value24 + data.d[i].value25 + data.d[i].value26 + data.d[i].value27 + data.d[i].value28 + data.d[i].value29 + data.d[i].value30 + data.d[i].value31 + data.d[i].value32 + data.d[i].value33 + data.d[i].value34 + data.d[i].value35 + data.d[i].value36 + data.d[i].value37 + data.d[i].value38 + data.d[i].value39 + data.d[i].value40 + data.d[i].value41 + data.d[i].value42 + data.d[i].value43 + data.d[i].value44 + data.d[i].value45 + data.d[i].value46 + data.d[i].value47 + data.d[i].value48 + data.d[i].value49 + data.d[i].value50 + data.d[i].value51 + data.d[i].value52) + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].Treat_No + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].Treat_Code + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].TREATMENT_AMOUNT + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].PRICE + '</td>' +
                            '<td style="text-align: center;color:blue;" class="ColectTotal">' + (data.d[i].TREATMENT_AMOUNT * data.d[i].PRICE) + '</td>' +
                            '<td style="text-align: center;color:blue;" class="ColectDisc">' + (data.d[i].DocPrice == 0 ? 0 : (data.d[i].TREATMENT_AMOUNT * data.d[i].PRICE) - data.d[i].DocPrice) + '</td>' +
                            '<td style="text-align: center;color:blue;" class="ColectDoc">' + (data.d[i].DocPrice == 0 ? (data.d[i].TREATMENT_AMOUNT * data.d[i].PRICE) : data.d[i].DocPrice) + '</td>' +
                            '</tr>'
                    }
                    $("#tblTreatments tbody").append(template);
                }
            });

        }



        function BindTreatmentsU() {
            $.ajax({
                type: "POST",
                url: "NewPrintPatientFile.aspx/LoadTreatmentsU",
                data: '{"PatientID":"' + GetParameterByName("fno") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#tblTreatmentsu tbody").empty();

                    if (data.d != "") {
                        $("#SIGNATUREPHOTOPLANT").append('<img style="height: 84px;" src="../signatureT_Plan/' + data.d[0].SIGNATUREPHOTO + '" />');
                    }
                    var template = '';
                    for (var i = 0; i < data.d.length; i++) {
                        template = template +
                            '<tr>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].CREATED_DATE + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].EMP_NAME + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].NOTE + '</td>' +
                            '</tr>'
                    }
                    $("#tblTreatmentsu tbody").append(template);
                }
            });

        }



        function TSBindTreatments() {
            $.ajax({
                type: "POST",
                url: "NewPrintPatientFile.aspx/TSLoadTreatments",
                data: '{"PatientID":"' + GetParameterByName("fno") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#tSblTreatments tbody").empty();

                    var template = '';
                    for (var i = 0; i < data.d.length; i++) {
                        template = template +
                            '<tr>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].DATE_SR + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].S_RENDERED + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].DIAGNOSIS + '</td>' +

                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].CODE_NO + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].IMPLANT + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].DOCTORS + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].CASHIER + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].INVOICE_NO + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff">' + data.d[i].PAID + '</td>' +
                            '<td style="text-align: center;color:black;border: 1px solid #5893ff" class="ColectTotal">' + data.d[i].BALANCE + '</td>' +
                            '</tr>'
                    }
                    $("#tSblTreatments tbody").append(template);
                }
            });

        }


    </script>

    <body style="background: white;">


        <table style="width: 100%; margin-left: 10px;">
            <tr>
                <td>
                    <table style="width: 100%; margin-left: 40px; margin-top: -90px;">
                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: black;">Health Problem </td>
                            <td style="border: 1px solid; text-align: center; color: black;">Yes / No </td>
                        </tr>
                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: black;">Doc. Request</td>
                            <td style="border: 1px solid; text-align: center; color: black;">_______ </td>
                        </tr>
                    </table>
                </td>

                <td style="text-align: center">
                    <img style="width: 200px; padding: 50px;" src="../img/tijan_login.png" /></td>

                <td>
                    <table style="width: 50%; margin-left: 10px; margin-top: -90px;">
                        <tr>
                            <td style="text-align: center; color: black;">Printed On:</td>
                        </tr>
                        <tr>
                            <td style="text-align: center; color: black;"><span id="datetime"></span></td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>

        <br />
        <br />

        <table style="width: 100%; line-height: 50px;">
            <tr>
                <td style="text-align: center; font-size: 30px;">عيادات تخصصية فى امراض الفم والاسنان</td>
            </tr>
            <tr>
                <td style="text-align: center; font-size: 30px;">( ORAL HEALTH SERVICES )   </td>
            </tr>
        </table>


        <br />
        <br />
        <br />
        <br />

        <table style="width: 95%; direction: rtl; font-size: 25px; line-height: 80px; margin-left: auto; margin-right: auto;">
            <tr>
                <td>التاريخ :</td>
                <td style="text-align: center; border-bottom-style: dotted; color: black;"><span id="FILE_DATE"></span></td>
                <td>رقم الملف : </td>
                <td style="text-align: center; border-bottom-style: dotted; color: black;"><span id="FILE_NO"></span></td>
                <td>الفرع : </td>
                <td style="text-align: center; border-bottom-style: dotted; color: black;"><span id="BRANCH_NAME"></span></td>
            </tr>

        </table>
        <table style="width: 95%; direction: rtl; font-size: 25px; line-height: 80px; margin-left: auto; margin-right: auto;">
            <tr>
                <td>الاسم :</td>
                <td style="text-align: right; border-bottom-style: dotted; color: black;"><span id="NAME_AR"></span></td>
                <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
            </tr>

        </table>


        <br />
        <br />
        <br />
        <br />


        <table style="width: 90%; margin-left: auto; margin-right: auto;">
            <tr>
                <td>

                    <table style="width: 100%;">
                        <tr style="border: 1px solid; line-height: 40px;">
                            <td style="border: 1px solid; text-align: center; color: black;">Arabic Name </td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="NAME_AR1"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">الاسم بالعربى</td>

                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;">
                            <td style="border: 1px solid; text-align: center; color: black;">English Name</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="NAME"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">الاسم بالانجليزية</td>
                        </tr>

                        <tr style="border: 1px solid; line-height: 40px;">
                            <td style="border: 1px solid; text-align: center; color: black;">Civil ID</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="CIVIL_ID"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">الرقم المدنى </td>

                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;">
                            <td style="border: 1px solid; text-align: center; color: black;">Birth Date</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="BIRTH_DATE"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">تاريخ الميلاد </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;">
                            <td style="border: 1px solid; text-align: center; color: black;">Nationality </td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="NATIONALITY"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">الجنسية </td>

                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;">
                            <td style="border: 1px solid; text-align: center; color: black;">Gender</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="GENDER"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">الجنس </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;">
                            <td style="border: 1px solid; text-align: center; color: black;">Status </td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="MARITAL"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">الحالة الاجتماعية </td>

                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;">
                            <td style="border: 1px solid; text-align: center; color: black;">Mobile</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="PATIENT_MOBILE"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">رقم الجوال </td>
                        </tr>

                        <tr style="border: 1px solid; line-height: 40px;">
                            <td style="border: 1px solid; text-align: center; color: black;">Source</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="PSOURCE"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">من اين تعرفت علينا </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;">
                            <td style="border: 1px solid; text-align: center; color: black;">State</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="STATE_NAME"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">المحافظة </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;">
                            <td style="border: 1px solid; text-align: center; color: black;">Area</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="AREA_NAME"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">المنطقة </td>
                        </tr>

                        <tr style="border: 1px solid; line-height: 40px;">
                            <td style="border: 1px solid; text-align: center; color: black;">SIGNATURE / التوقيع </td>
                            <td colspan="2" style="border: 1px solid; text-align: center; color: black;"><span id="SIGNATUREPHOTO"></span></td>

                        </tr>


                    </table>
                </td>




                <td>
                    <table style="width: 100%;">
                        <tr style="border: 1px solid; line-height: 40px;" id="HOSPITAL_IN_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">Have you Ever been admitted to hospital	 </td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="HOSPITAL_IN"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">هل سبق ان دخلت المستشفى </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;" id="IS_HEART_DISEASE_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">Heart Disease Problem</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="IS_HEART_DISEASE"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">امراض القلب </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;" id="IS_KIDNEY_PROBLEM_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">Kindey Problems </td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="IS_KIDNEY_PROBLEM"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">مشاكل فى الكلى </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;" id="IS_LIVER_PROBLEM_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">Liver Problems</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="IS_LIVER_PROBLEM"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">مشاكل فى الكبد </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;" id="IS_LUNG_PROBLEMS_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">lungs problems </td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="IS_LUNG_PROBLEMS"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">امراض فى الرئة </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;" id="IS_ASTHAMA_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">Asthama</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="IS_ASTHAMA"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">الربو </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;" id="ALLERGIC_MEDICNE_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">Allergic to Medcine </td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="ALLERGIC_MEDICNE"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">حساسية لاحد الادوية </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;" id="IS_DIABTIC_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">Diabetic</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="IS_DIABTIC"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">مرض السكر </td>
                        </tr>

                        <tr style="border: 1px solid; line-height: 40px;" id="IS_PROLONGED_BLEEDING_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">Prolong bleeding</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="IS_PROLONGED_BLEEDING"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">النزيف بكثرة عند الجرح </td>
                        </tr>

                        <tr style="border: 1px solid; line-height: 40px;" id="BLOOD_DISEASE_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">Blood Disease</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="BLOOD_DISEASE"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">مرض بالدم يسبب النزيف </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;" id="IS_HIGH_BLOOD_PRESSURE_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">Blood Pressure</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="IS_HIGH_BLOOD_PRESSURE"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">مرض ضغط الدم </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;" id="IS_HIGH_BLOOD_PRESSURE_MEDCINE_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">Take any medcine</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="IS_HIGH_BLOOD_PRESSURE_MEDCINE"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">هل تاخذ ادوية للضغط </td>
                        </tr>
                        <tr style="border: 1px solid; line-height: 40px;" id="IS_PREGNANT_COLOR">
                            <td style="border: 1px solid; text-align: center; color: black;">Pregnant</td>
                            <td style="border: 1px solid; text-align: center; color: black;"><span id="IS_PREGNANT"></span></td>
                            <td style="border: 1px solid; text-align: center; color: black;">هل انت حامل </td>
                        </tr>


                    </table>

                </td>
            </tr>
        </table>

        <table style="width: 90%; margin-left: auto; margin-right: auto; ">
            <tr style="border: 1px solid; line-height: 40px;" >
                <td style="border: 1px solid; text-align: center; color: black;">If you have another disease Or if you take medication, please state the name</td>
                <td style="border: 1px solid; text-align: center; color: black;" id="otherProb_COLOR"><span id="otherProb"></span></td>
                <td style="border: 1px solid; text-align: center; color: black;">اذا كان لديك مرض اخر او اذا تاخذ دواء من فضلك ذكر الاسم </td>
            </tr>
        </table>
        <br />
        <br />

        <table style="width: 90%; margin-left: auto; margin-right: auto; direction: rtl;">
            <tr>
                <td style="font-size: 15px; text-align: right;">اذا كان هناك اى تغيير فى حالتى الصحية بعد هذا التاريخ فاننى سوف ابلغكم</td>
                <td style="font-size: 15px; text-align: left;">if i have any changes in my health after signing this document, i will inform you  </td>
            </tr>
            <tr>
                <td style="font-size: 15px; text-align: right;">فى حالة المرضى القاصرين تكون عملية الابلاغ مسؤولية الوالدين  </td>
                <td style="font-size: 15px; text-align: left;">For minors consent and signature of a parent quardian is needed </td>
            </tr>

            <tr>
                <td style="font-size: 15px; text-align: right; color: red">ملاحظة * </td>
                <td style="font-size: 15px; text-align: left; color: red">* Remarks </td>
            </tr>

            <tr>
                <td style="font-size: 15px; text-align: right;">لتقديم خدمة جيدة لك ولعائلتك الرجاء التكرم بالمحافظة على المواعيد </td>
                <td style="font-size: 15px; text-align: left;">Our center has an appointment system please keep your appointment in case of cancellation please contact us </td>
            </tr>

            <tr>
                <td style="font-size: 15px; text-align: right;">للمحافظة على صحتك وصحة عائلتك الرجاء الاجابة بقدر الامكان على الاسئلة الموجودة </td>
                <td style="font-size: 15px; text-align: left;">Please answer carefully all questions in this page 
                </td>
            </tr>
        </table>


        <br />
        <br />
        <br />
        <br />
        <br />
        <br />

        <h3 style="text-align: center">TREATMENT PLAN </h3>
        <table style="width: 100%;">
            <tr>
                <td>
                    <table style="width: 100%;">
                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL8">18<br />
                                <img class="img-L8-White" style="width: 50px;" src="../img/dentals/8L.png" />
                                <%--<img class="img-L8-red" style="width: 50px;" src="../img/dentals/8L-red.png" />--%>
                            </td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL7">17<br />
                                <img class="img-L7-White" style="width: 50px;" src="../img/dentals/7L.png" />
                                <%-- <img class="img-L7-red" style="width: 50px;" src="../img/dentals/7L-red.png" />--%>
                            </td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL6">16<br />
                                <img style="width: 50px;" src="../img/dentals/6L.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL5">15<br />
                                <img style="width: 50px;" src="../img/dentals/5L.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL4">14<br />
                                <img style="width: 50px;" src="../img/dentals/4L.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL3">13<br />
                                <img style="width: 50px;" src="../img/dentals/up/3L.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL2">12<br />
                                <img style="width: 50px;" src="../img/dentals/up/2L.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL1">11<br />
                                <img style="width: 50px;" src="../img/dentals/up/1L.png" /></td>
                        </tr>
                        <%--Small dentals--%>
                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold;" colspan="3"></td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputEL">
                                <img style="width: 50px;" src="../img/dentals/5L.png" /><br />
                                55 </td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputDL">
                                <img style="width: 50px;" src="../img/dentals/4L.png" /><br />
                                54</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputCL">
                                <img style="width: 50px;" src="../img/dentals/up/3L.png" /><br />
                                53</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputBL">
                                <img style="width: 50px;" src="../img/dentals/up/2L.png" /><br />
                                52</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputAL">
                                <img style="width: 50px;" src="../img/dentals/up/1L.png" /><br />
                                51</td>
                        </tr>

                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold;" colspan="3"></td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputELD">
                                <img style="width: 50px;" src="../img/dentals/5L.png" /><br />
                                85</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputDLD">
                                <img style="width: 50px;" src="../img/dentals/4L.png" /><br />
                                84</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputCLD">
                                <img style="width: 50px;" src="../img/dentals/down/3L.png" /><br />
                                83</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputBLD">
                                <img style="width: 50px;" src="../img/dentals/down/2L.png" /><br />
                                82</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputALD">
                                <img style="width: 50px;" src="../img/dentals/down/1L.png" /><br />
                                81</td>
                        </tr>

                        <%-- End Small dentals--%>

                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL8D">
                                <img style="width: 50px;" src="../img/dentals/8L.png" /><br />
                                48</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL7D">
                                <img style="width: 50px;" src="../img/dentals/7L.png" /><br />
                                47</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL6D">
                                <img style="width: 50px;" src="../img/dentals/6L.png" /><br />
                                46</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL5D">
                                <img style="width: 50px;" src="../img/dentals/5L.png" /><br />
                                45</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL4D">
                                <img style="width: 50px;" src="../img/dentals/4L.png" /><br />
                                44</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL3D">
                                <img style="width: 50px;" src="../img/dentals/down/3L.png" /><br />
                                43</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL2D">
                                <img style="width: 50px;" src="../img/dentals/down/2L.png" /><br />
                                42</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL1D">
                                <img style="width: 50px;" src="../img/dentals/down/1L.png" /><br />
                                41</td>
                        </tr>
                    </table>
                </td>

                <td>
                    <table style="width: 100%;">
                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR1U">21
                                <br />
                                <img style="width: 50px;" src="../img/dentals/up/1R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR2U">22
                                <br />
                                <img style="width: 50px;" src="../img/dentals/up/2R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR3U">23
                                <br />
                                <img style="width: 50px;" src="../img/dentals/up/3R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR4U">24
                                <br />
                                <img style="width: 50px;" src="../img/dentals/4R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR5U">25
                                <br />
                                <img style="width: 50px;" src="../img/dentals/5R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR6U">26
                                <br />
                                <img style="width: 50px;" src="../img/dentals/6R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR7U">27
                                <br />
                                <img style="width: 50px;" src="../img/dentals/7R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR8U">28
                                <br />
                                <img style="width: 50px;" src="../img/dentals/8R.png" /></td>

                        </tr>
                        <%--Small dentals--%>
                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputAR">
                                <img style="width: 50px;" src="../img/dentals/up/1R.png" /><br />
                                61</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputBR">
                                <img style="width: 50px;" src="../img/dentals/up/2R.png" /><br />
                                62</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputCR">
                                <img style="width: 50px;" src="../img/dentals/up/3R.png" /><br />
                                63</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputDR">
                                <img style="width: 50px;" src="../img/dentals/4R.png" /><br />
                                64</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputER">
                                <img style="width: 50px;" src="../img/dentals/5R.png" /><br />
                                65</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold;" colspan="3"></td>
                        </tr>

                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputARD">
                                <img style="width: 50px;" src="../img/dentals/down/1R.png" /><br />
                                71</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputBRD">
                                <img style="width: 50px;" src="../img/dentals/down/2R.png" /><br />
                                72</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputCRD">
                                <img style="width: 50px;" src="../img/dentals/down/3R.png" /><br />
                                73</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputDRD">
                                <img style="width: 50px;" src="../img/dentals/4R.png" /><br />
                                74</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputERD">
                                <img style="width: 50px;" src="../img/dentals/5R.png" /><br />
                                75</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold;" colspan="3"></td>
                        </tr>
                        <%-- END Small dentals--%>
                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR1D">
                                <img style="width: 50px;" src="../img/dentals/down/1R.png" /><br />
                                31</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR2D">
                                <img style="width: 50px;" src="../img/dentals/down/2R.png" /><br />
                                32</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR3D">
                                <img style="width: 50px;" src="../img/dentals/down/3R.png" /><br />
                                33</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR4D">
                                <img style="width: 50px;" src="../img/dentals/4R.png" /><br />
                                34</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR5D">
                                <img style="width: 50px;" src="../img/dentals/5R.png" /><br />
                                35</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR6D">
                                <img style="width: 50px;" src="../img/dentals/6R.png" /><br />
                                36</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR7D">
                                <img style="width: 50px;" src="../img/dentals/7R.png" /><br />
                                37</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR8D">
                                <img style="width: 50px;" src="../img/dentals/8R.png" /><br />
                                38</td>

                        </tr>
                    </table>

                </td>
            </tr>


        </table>


        <table class="table table-bordered table-striped" id="tblTreatments">
            <thead>
                <tr style="height: 40px;">
                    <th style="color: black; text-align: center;">Treatment</th>
                    <th style="color: black; text-align: center;">Plan Treat Date</th>
                    <th style="color: black; text-align: center;">Doc Name.</th>
                    <th style="color: black; text-align: center;">Tooth NO.</th>
                    <th style="color: black; text-align: center;">No.</th>
                    <th style="color: black; text-align: center;">Code</th>
                    <th style="color: black; text-align: center;">Qty</th>
                    <th style="color: black; text-align: center;">Price</th>
                    <th style="color: black; text-align: center;">Total</th>
                    <th style="color: black; text-align: center;">Discount</th>
                    <th style="color: black; text-align: center;">Doc.Price</th>
                </tr>
            </thead>
            <tbody></tbody>
            <tfoot>
                <tr>
                    <th colspan="8" runat="server" style="text-align: left; color: black; font-size: 15px; height: 30px;"></th>
                    <th class="tdColectTotal" style="color: black; text-align: center; font-size: 15px;"></th>
                    <th class="tdColectDisc" style="text-align: center"></th>
                    <th class="tdColectDoc" style="text-align: center"></th>
                    <th colspan="2" style="text-align: center"></th>
                </tr>
            </tfoot>
        </table>

        <table class="table table-bordered table-striped" id="tblTreatmentsu">
            <thead>
                <tr style="height: 40px;">
                    <th style="color: black; text-align: center;">Date</th>
                    <th style="color: black; text-align: center;">Doctor Name</th>
                    <th style="color: black; text-align: center;">All Notes </th>
                </tr>
            </thead>
            <tbody></tbody>
        </table>

        <span id="SIGNATUREPHOTOPLANT"></span>



        <h3 style="text-align: center">Service Rendered History </h3>


        <table class="table table-bordered table-striped" id="tSblTreatments" style="border: 1px solid #5893ff">
            <thead>
                <tr style="height: 40px;">
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Date</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Service Rendered</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Diagnosis</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Code No</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Implant Type</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Doctors</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Cashier</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">invoice No</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Paid</th>
                    <th style="color: black; text-align: center; border: 1px solid #5893ff">Balance</th>

                </tr>
            </thead>
            <tbody>
            </tbody>
        </table>

        <h3 style="text-align: center">Patient DOCUMENTS</h3>

        <span id="P_CIVIL_ID"></span>

        <span id="P_INS_CARD"></span>
        <span id="P_UPLOAD_SURGERY"></span>
        <span id="FILEUPLOAD1"></span>
        <span id="FILEUPLOAD2"></span>
        <span id="FILEUPLOAD3"></span>
        <span id="FILEUPLOAD4"></span>
        <span id="FILEUPLOAD5"></span>
    </body>

</asp:Content>
