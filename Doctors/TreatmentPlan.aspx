<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="TreatmentPlan.aspx.cs" Inherits="NEWDMS.Doctors.TreatmentPlan" %>

<%@ Register Src="~/UserControls/TPlanCtrl.ascx" TagName="TPlanCtrl" TagPrefix="uc1" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script src="../js/ipad/jquery.signature/jquery.signature.js"></script>
    <script src="../js/ipad/jquery.ui.touch-punch.js"></script>
    <script type="text/javascript" src="../js/ipad/signature_pad.min2.js"></script>


    <style type="text/css">
        #signature {
            width: 600px;
            height: 150px;
            border: 1px solid;
            background-color: white;
        }


        canvas {
            width: 600px;
            height: 150px;
            background-color: white;
        }


        #header {
            display: none;
        }

        .control-label {
            font-size: 14px;
            color: black;
        }
    </style>


    <script>
        var appID = GetParameterByName("appID");



        $(document).ready(function () {


            document.getElementById('DocPrice').addEventListener('keyup', function () {
                //alert($("#PtdTotal").html());
                //alert($("#DocPrice").val() );

                var Dis = $("#PtdTotal").html() - $("#DocPrice").val();
                $("#PtDOCDis").html(Dis);
            });


            $("#NoNeedTeethCheck").val("0");

            if (<%=Session["DESIGID"]%>  == "1") {
                $(".warning").show();
                $(".signature").hide();
            } else {
                $(".warning").hide();
                $(".signature").show();
            }



            BindTreatments();
            BindTreatmentsU();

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
            $(".ColectDisc").each(function () {
                var value = $(this).text();
                if (!isNaN(value) && value.length != 0) {
                    sum += parseFloat(value);
                }
                $(".tdColectDisc").html(parseFloat(sum).toFixed(3));

            });
            var sum = 0;
            $(".ColectDoc").each(function () {
                var value = $(this).text();
                if (!isNaN(value) && value.length != 0) {
                    sum += parseFloat(value);
                }
                $(".tdColectDoc").html(parseFloat(sum).toFixed(3));

            });
            $("#HidPatientID").val(GetParameterByName("FileNo"));

            document.getElementById('txtQty').addEventListener('keyup', function () {
                var Cloculet = $("#txtQty").val() * $("#PtdPrice").html();
                $("#PtdTotal").html(Cloculet);
            });



            $("#SELECTALLUPER").click(function () {
                if ($("input[id=SELECTALLUPER]").prop("checked")) {
                    $("#img18").addClass('hover');
                    $("#ToothNOEimg18").val($(".ClickInto_inputL8").text());
                    $("#img17").addClass('hover');
                    $("#ToothNOEimg17").val($(".ClickInto_inputL7").text());
                    $("#img16").addClass('hover');
                    $("#ToothNOEimg16").val($(".ClickInto_inputL6").text());
                    $("#img15").addClass('hover');
                    $("#ToothNOEimg15").val($(".ClickInto_inputL5").text());
                    $("#img14").addClass('hover');
                    $("#ToothNOEimg14").val($(".ClickInto_inputL4").text());
                    $("#img13").addClass('hover');
                    $("#ToothNOEimg13").val($(".ClickInto_inputL3").text());
                    $("#img12").addClass('hover');
                    $("#ToothNOEimg12").val($(".ClickInto_inputL2").text());
                    $("#img11").addClass('hover');
                    $("#ToothNOEimg11").val($(".ClickInto_inputL1").text());
                    $("#img21").addClass('hover');
                    $("#ToothNOEimg21").val($(".ClickInto_inputR1U").text());
                    $("#img22").addClass('hover');
                    $("#ToothNOEimg22").val($(".ClickInto_inputR2U").text());
                    $("#img23").addClass('hover');
                    $("#ToothNOEimg23").val($(".ClickInto_inputR3U").text());
                    $("#img24").addClass('hover');
                    $("#ToothNOEimg24").val($(".ClickInto_inputR4U").text());
                    $("#img25").addClass('hover');
                    $("#ToothNOEimg25").val($(".ClickInto_inputR5U").text());
                    $("#img26").addClass('hover');
                    $("#ToothNOEimg26").val($(".ClickInto_inputR6U").text());
                    $("#img27").addClass('hover');
                    $("#ToothNOEimg27").val($(".ClickInto_inputR7U").text());
                    $("#img28").addClass('hover');
                    $("#ToothNOEimg28").val($(".ClickInto_inputR8U").text());
                    if ($("#txtQty").val() == "0") {
                        $("#txtQty").val("16");
                    } else {
                        $("#txtQty").val("32");
                    }
                } else {
                    $("#img18").removeClass('hover');
                    $("#ToothNOEimg18").val('');
                    $("#img17").removeClass('hover');
                    $("#ToothNOEimg17").val('');
                    $("#img16").removeClass('hover');
                    $("#ToothNOEimg16").val('');
                    $("#img15").removeClass('hover');
                    $("#ToothNOEimg15").val('');
                    $("#img14").removeClass('hover');
                    $("#ToothNOEimg14").val('');
                    $("#img13").removeClass('hover');
                    $("#ToothNOEimg13").val('');
                    $("#img12").removeClass('hover');
                    $("#ToothNOEimg12").val('');
                    $("#img11").removeClass('hover');
                    $("#ToothNOEimg11").val('');
                    $("#img21").removeClass('hover');
                    $("#ToothNOEimg21").val('');
                    $("#img22").removeClass('hover');
                    $("#ToothNOEimg22").val('');
                    $("#img23").removeClass('hover');
                    $("#ToothNOEimg23").val('');
                    $("#img24").removeClass('hover');
                    $("#ToothNOEimg24").val('');
                    $("#img25").removeClass('hover');
                    $("#ToothNOEimg25").val('');
                    $("#img26").removeClass('hover');
                    $("#ToothNOEimg26").val('');
                    $("#img27").removeClass('hover');
                    $("#ToothNOEimg27").val('');
                    $("#img28").removeClass('hover');
                    $("#ToothNOEimg28").val('');
                    if ($("#txtQty").val() == "32") {
                        $("#txtQty").val("16");
                    } else {
                        $("#txtQty").val("0");
                    }
                }


            });

            $("#SELECTALLUPERKIDS").click(function () {
                if ($("input[id=SELECTALLUPERKIDS]").prop("checked")) {
                    $("#img55").addClass('hover');
                    $("#ToothNOEimg55").val($(".ClickInto_inputEL").text());
                    $("#img54").addClass('hover');
                    $("#ToothNOEimg54").val($(".ClickInto_inputDL").text());
                    $("#img53").addClass('hover');
                    $("#ToothNOEimg53").val($(".ClickInto_inputCL").text());
                    $("#img52").addClass('hover');
                    $("#ToothNOEimg52").val($(".ClickInto_inputBL").text());
                    $("#img51").addClass('hover');
                    $("#ToothNOEimg51").val($(".ClickInto_inputAL").text());
                    $("#img61").addClass('hover');
                    $("#ToothNOEimg61").val($(".ClickInto_inputAR").text());
                    $("#img62").addClass('hover');
                    $("#ToothNOEimg62").val($(".ClickInto_inputBR").text());
                    $("#img63").addClass('hover');
                    $("#ToothNOEimg63").val($(".ClickInto_inputCR").text());
                    $("#img64").addClass('hover');
                    $("#ToothNOEimg64").val($(".ClickInto_inputDR").text());
                    $("#img65").addClass('hover');
                    $("#ToothNOEimg65").val($(".ClickInto_inputER").text());

                    if ($("#txtQty").val() == "0") {
                        $("#txtQty").val("10");
                    } else {
                        $("#txtQty").val("20");
                    }

                } else {
                    $("#img55").removeClass('hover');
                    $("#ToothNOEimg55").val('');
                    $("#img54").removeClass('hover');
                    $("#ToothNOEimg54").val('');
                    $("#img53").removeClass('hover');
                    $("#ToothNOEimg53").val('');
                    $("#img52").removeClass('hover');
                    $("#ToothNOEimg52").val('');
                    $("#img51").removeClass('hover');
                    $("#ToothNOEimg51").val('');
                    $("#img61").removeClass('hover');
                    $("#ToothNOEimg61").val('');
                    $("#img62").removeClass('hover');
                    $("#ToothNOEimg62").val('');
                    $("#img63").removeClass('hover');
                    $("#ToothNOEimg63").val('');
                    $("#img64").removeClass('hover');
                    $("#ToothNOEimg64").val('');
                    $("#img65").removeClass('hover');
                    $("#ToothNOEimg65").val('');
                    if ($("#txtQty").val() == "20") {
                        $("#txtQty").val("10");
                    } else {
                        $("#txtQty").val("0");
                    }
                }
            });

            $("#NoNeedTeeth").click(function () {
                if ($("input[id=NoNeedTeeth]").prop("checked")) {
                    $("#NoNeedTeethCheck").val("1");
                } else {
                    $("#NoNeedTeethCheck").val("0");
                }

            });

            $("#SELECTALLOWER").click(function () {
                if ($("input[id=SELECTALLOWER]").prop("checked")) {
                    $("#img48").addClass('hover');
                    $("#ToothNOEimg48").val($(".ClickInto_inputL8D").text());
                    $("#img47").addClass('hover');
                    $("#ToothNOEimg47").val($(".ClickInto_inputL7D").text());
                    $("#img46").addClass('hover');
                    $("#ToothNOEimg46").val($(".ClickInto_inputL6D").text());
                    $("#img45").addClass('hover');
                    $("#ToothNOEimg45").val($(".ClickInto_inputL5D").text());
                    $("#img44").addClass('hover');
                    $("#ToothNOEimg44").val($(".ClickInto_inputL4D").text());
                    $("#img43").addClass('hover');
                    $("#ToothNOEimg43").val($(".ClickInto_inputL3D").text());
                    $("#img42").addClass('hover');
                    $("#ToothNOEimg42").val($(".ClickInto_inputL2D").text());
                    $("#img41").addClass('hover');
                    $("#ToothNOEimg41").val($(".ClickInto_inputL1D").text());
                    $("#img31").addClass('hover');
                    $("#ToothNOEimg31").val($(".ClickInto_inputR1D").text());
                    $("#img32").addClass('hover');
                    $("#ToothNOEimg32").val($(".ClickInto_inputR2D").text());
                    $("#img33").addClass('hover');
                    $("#ToothNOEimg33").val($(".ClickInto_inputR3D").text());
                    $("#img34").addClass('hover');
                    $("#ToothNOEimg34").val($(".ClickInto_inputR4D").text());
                    $("#img35").addClass('hover');
                    $("#ToothNOEimg35").val($(".ClickInto_inputR5D").text());
                    $("#img36").addClass('hover');
                    $("#ToothNOEimg36").val($(".ClickInto_inputR6D").text());
                    $("#img37").addClass('hover');
                    $("#ToothNOEimg37").val($(".ClickInto_inputR7D").text());
                    $("#img38").addClass('hover');
                    $("#ToothNOEimg38").val($(".ClickInto_inputR8D").text());

                    if ($("#txtQty").val() == "16") {
                        $("#txtQty").val("32");
                    } else {
                        $("#txtQty").val("16");
                    }
                } else {
                    $("#img48").removeClass('hover');
                    $("#ToothNOEimg48").val('');
                    $("#img47").removeClass('hover');
                    $("#ToothNOEimg47").val('');
                    $("#img46").removeClass('hover');
                    $("#ToothNOEimg46").val('');
                    $("#img45").removeClass('hover');
                    $("#ToothNOEimg45").val('');
                    $("#img44").removeClass('hover');
                    $("#ToothNOEimg44").val('');
                    $("#img43").removeClass('hover');
                    $("#ToothNOEimg43").val('');
                    $("#img42").removeClass('hover');
                    $("#ToothNOEimg42").val('');
                    $("#img41").removeClass('hover');
                    $("#ToothNOEimg41").val('');
                    $("#img31").removeClass('hover');
                    $("#ToothNOEimg31").val('');
                    $("#img32").removeClass('hover');
                    $("#ToothNOEimg32").val('');
                    $("#img33").removeClass('hover');
                    $("#ToothNOEimg33").val('');
                    $("#img34").removeClass('hover');
                    $("#ToothNOEimg34").val('');
                    $("#img35").removeClass('hover');
                    $("#ToothNOEimg35").val('');
                    $("#img36").removeClass('hover');
                    $("#ToothNOEimg36").val('');
                    $("#img37").removeClass('hover');
                    $("#ToothNOEimg37").val('');
                    $("#img38").removeClass('hover');
                    $("#ToothNOEimg38").val('');
                    if ($("#txtQty").val() == "32") {
                        $("#txtQty").val("16");
                    } else {
                        $("#txtQty").val("0");
                    }
                }


            });


            $("#SELECTALLOWERKIDS").click(function () {
                if ($("input[id=SELECTALLOWERKIDS]").prop("checked")) {
                    $("#img85").addClass('hover');
                    $("#ToothNOEimg85").val($(".ClickInto_inputELD").text());
                    $("#img84").addClass('hover');
                    $("#ToothNOEimg84").val($(".ClickInto_inputDLD").text());
                    $("#img83").addClass('hover');
                    $("#ToothNOEimg83").val($(".ClickInto_inputCLD").text());
                    $("#img82").addClass('hover');
                    $("#ToothNOEimg82").val($(".ClickInto_inputBLD").text());
                    $("#img81").addClass('hover');
                    $("#ToothNOEimg81").val($(".ClickInto_inputALD").text());
                    $("#img71").addClass('hover');
                    $("#ToothNOEimg71").val($(".ClickInto_inputARD").text());
                    $("#img72").addClass('hover');
                    $("#ToothNOEimg72").val($(".ClickInto_inputBRD").text());
                    $("#img73").addClass('hover');
                    $("#ToothNOEimg73").val($(".ClickInto_inputCRD").text());
                    $("#img74").addClass('hover');
                    $("#ToothNOEimg74").val($(".ClickInto_inputBRD").text());
                    $("#img75").addClass('hover');
                    $("#ToothNOEimg75").val($(".ClickInto_inputERD").text());

                    if ($("#txtQty").val() == "10") {
                        $("#txtQty").val("20");
                    } else {
                        $("#txtQty").val("10");
                    }

                } else {
                    $("#img85").removeClass('hover');
                    $("#ToothNOEimg85").val('');
                    $("#img84").removeClass('hover');
                    $("#ToothNOEimg84").val('');
                    $("#img83").removeClass('hover');
                    $("#ToothNOEimg83").val('');
                    $("#img82").removeClass('hover');
                    $("#ToothNOEimg82").val('');
                    $("#img81").removeClass('hover');
                    $("#ToothNOEimg81").val('');
                    $("#img71").removeClass('hover');
                    $("#ToothNOEimg71").val('');
                    $("#img72").removeClass('hover');
                    $("#ToothNOEimg72").val('');
                    $("#img73").removeClass('hover');
                    $("#ToothNOEimg73").val('');
                    $("#img74").removeClass('hover');
                    $("#ToothNOEimg74").val('');
                    $("#img75").removeClass('hover');
                    $("#ToothNOEimg75").val('');
                    if ($("#txtQty").val() == "20") {
                        $("#txtQty").val("10");
                    } else {
                        $("#txtQty").val("0");
                    }
                }
            });



            $(".ClickInto_inputL8").click(function () {
                if ($("#img18").attr('class') == "hover") {
                    $("#ToothNOEimg18").val($(".ClickInto_inputL8").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);

                } else {
                    $("#ToothNOEimg18").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });


            $(".ClickInto_inputL7").click(function () {
                if ($("#img17").attr('class') == "hover") {
                    $("#ToothNOEimg17").val($(".ClickInto_inputL7").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg17").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });


            $(".ClickInto_inputL6").click(function () {
                if ($("#img16").attr('class') == "hover") {
                    $("#ToothNOEimg16").val($(".ClickInto_inputL6").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg16").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputL5").click(function () {
                if ($("#img15").attr('class') == "hover") {
                    $("#ToothNOEimg15").val($(".ClickInto_inputL5").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg15").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputL4").click(function () {
                if ($("#img14").attr('class') == "hover") {
                    $("#ToothNOEimg14").val($(".ClickInto_inputL4").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg14").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputL3").click(function () {
                if ($("#img13").attr('class') == "hover") {
                    $("#ToothNOEimg13").val($(".ClickInto_inputL3").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg13").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputL2").click(function () {
                if ($("#img12").attr('class') == "hover") {
                    $("#ToothNOEimg12").val($(".ClickInto_inputL2").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg12").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputL1").click(function () {
                if ($("#img11").attr('class') == "hover") {
                    $("#ToothNOEimg11").val($(".ClickInto_inputL1").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg11").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });


            $(".ClickInto_inputEL").click(function () {
                if ($("#img55").attr('class') == "hover") {
                    $("#ToothNOEimg55").val($(".ClickInto_inputEL").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg55").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputDL").click(function () {
                if ($("#img54").attr('class') == "hover") {
                    $("#ToothNOEimg54").val($(".ClickInto_inputDL").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg54").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputCL").click(function () {
                if ($("#img53").attr('class') == "hover") {
                    $("#ToothNOEimg53").val($(".ClickInto_inputCL").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg53").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputBL").click(function () {
                if ($("#img52").attr('class') == "hover") {
                    $("#ToothNOEimg52").val($(".ClickInto_inputBL").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg52").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputAL").click(function () {
                if ($("#img51").attr('class') == "hover") {
                    $("#ToothNOEimg51").val($(".ClickInto_inputAL").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg51").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputELD").click(function () {
                if ($("#img85").attr('class') == "hover") {
                    $("#ToothNOEimg85").val($(".ClickInto_inputELD").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg85").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputDLD").click(function () {
                if ($("#img84").attr('class') == "hover") {
                    $("#ToothNOEimg84").val($(".ClickInto_inputDLD").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg84").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputCLD").click(function () {
                if ($("#img83").attr('class') == "hover") {
                    $("#ToothNOEimg83").val($(".ClickInto_inputCLD").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg83").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputBLD").click(function () {
                if ($("#img82").attr('class') == "hover") {
                    $("#ToothNOEimg82").val($(".ClickInto_inputBLD").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg82").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputALD").click(function () {
                if ($("#img81").attr('class') == "hover") {
                    $("#ToothNOEimg81").val($(".ClickInto_inputALD").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg81").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });


            $(".ClickInto_inputL8D").click(function () {
                if ($("#img48").attr('class') == "hover") {
                    $("#ToothNOEimg48").val($(".ClickInto_inputL8D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg48").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputL7D").click(function () {
                if ($("#img47").attr('class') == "hover") {
                    $("#ToothNOEimg47").val($(".ClickInto_inputL7D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg47").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputL6D").click(function () {
                if ($("#img46").attr('class') == "hover") {
                    $("#ToothNOEimg46").val($(".ClickInto_inputL6D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg46").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputL5D").click(function () {
                if ($("#img45").attr('class') == "hover") {
                    $("#ToothNOEimg45").val($(".ClickInto_inputL5D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg45").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputL4D").click(function () {
                if ($("#img44").attr('class') == "hover") {
                    $("#ToothNOEimg44").val($(".ClickInto_inputL4D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg44").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputL3D").click(function () {
                if ($("#img43").attr('class') == "hover") {
                    $("#ToothNOEimg43").val($(".ClickInto_inputL3D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg43").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputL2D").click(function () {
                if ($("#img42").attr('class') == "hover") {
                    $("#ToothNOEimg42").val($(".ClickInto_inputL2D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg42").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputL1D").click(function () {
                if ($("#img41").attr('class') == "hover") {
                    $("#ToothNOEimg41").val($(".ClickInto_inputL1D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg41").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR1U").click(function () {
                if ($("#img21").attr('class') == "hover") {
                    $("#ToothNOEimg21").val($(".ClickInto_inputR1U").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg21").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR2U").click(function () {
                if ($("#img22").attr('class') == "hover") {
                    $("#ToothNOEimg22").val($(".ClickInto_inputR2U").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg22").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });
            $(".ClickInto_inputR3U").click(function () {
                if ($("#img23").attr('class') == "hover") {
                    $("#ToothNOEimg23").val($(".ClickInto_inputR3U").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg23").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR4U").click(function () {
                if ($("#img24").attr('class') == "hover") {
                    $("#ToothNOEimg24").val($(".ClickInto_inputR4U").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg24").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR5U").click(function () {
                if ($("#img25").attr('class') == "hover") {
                    $("#ToothNOEimg25").val($(".ClickInto_inputR5U").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg25").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR6U").click(function () {
                if ($("#img26").attr('class') == "hover") {
                    $("#ToothNOEimg26").val($(".ClickInto_inputR6U").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg26").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR7U").click(function () {
                if ($("#img27").attr('class') == "hover") {
                    $("#ToothNOEimg27").val($(".ClickInto_inputR7U").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg27").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR8U").click(function () {
                if ($("#img28").attr('class') == "hover") {
                    $("#ToothNOEimg28").val($(".ClickInto_inputR8U").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg28").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputAR").click(function () {
                if ($("#img61").attr('class') == "hover") {
                    $("#ToothNOEimg61").val($(".ClickInto_inputAR").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg61").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputBR").click(function () {
                if ($("#img62").attr('class') == "hover") {
                    $("#ToothNOEimg62").val($(".ClickInto_inputBR").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg62").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputCR").click(function () {
                if ($("#img63").attr('class') == "hover") {
                    $("#ToothNOEimg63").val($(".ClickInto_inputCR").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg63").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputDR").click(function () {
                if ($("#img64").attr('class') == "hover") {
                    $("#ToothNOEimg64").val($(".ClickInto_inputDR").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg64").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputER").click(function () {
                if ($("#img65").attr('class') == "hover") {
                    $("#ToothNOEimg65").val($(".ClickInto_inputER").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg65").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputARD").click(function () {
                if ($("#img71").attr('class') == "hover") {
                    $("#ToothNOEimg71").val($(".ClickInto_inputARD").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg71").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputBRD").click(function () {
                if ($("#img72").attr('class') == "hover") {
                    $("#ToothNOEimg72").val($(".ClickInto_inputBRD").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg72").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputCRD").click(function () {
                if ($("#img73").attr('class') == "hover") {
                    $("#ToothNOEimg73").val($(".ClickInto_inputCRD").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg73").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputDRD").click(function () {
                if ($("#img74").attr('class') == "hover") {
                    $("#ToothNOEimg74").val($(".ClickInto_inputDRD").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg74").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputERD").click(function () {
                if ($("#img75").attr('class') == "hover") {
                    $("#ToothNOEimg75").val($(".ClickInto_inputERD").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg75").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR1D").click(function () {
                if ($("#img31").attr('class') == "hover") {
                    $("#ToothNOEimg31").val($(".ClickInto_inputR1D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg31").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });
            $(".ClickInto_inputR2D").click(function () {
                if ($("#img32").attr('class') == "hover") {
                    $("#ToothNOEimg32").val($(".ClickInto_inputR2D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg32").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR3D").click(function () {
                if ($("#img33").attr('class') == "hover") {
                    $("#ToothNOEimg33").val($(".ClickInto_inputR3D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg33").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR4D").click(function () {
                if ($("#img34").attr('class') == "hover") {
                    $("#ToothNOEimg34").val($(".ClickInto_inputR4D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg34").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR5D").click(function () {
                if ($("#img35").attr('class') == "hover") {
                    $("#ToothNOEimg35").val($(".ClickInto_inputR5D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg35").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR6D").click(function () {
                if ($("#img36").attr('class') == "hover") {
                    $("#ToothNOEimg36").val($(".ClickInto_inputR6D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg36").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR7D").click(function () {
                if ($("#img37").attr('class') == "hover") {
                    $("#ToothNOEimg37").val($(".ClickInto_inputR7D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg37").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });

            $(".ClickInto_inputR8D").click(function () {
                if ($("#img38").attr('class') == "hover") {
                    $("#ToothNOEimg38").val($(".ClickInto_inputR8D").text());
                    var value = parseInt($('#txtQty').val());
                    value++;
                    $('#txtQty').val(value);
                } else {
                    $("#ToothNOEimg38").val('');
                    var value = parseInt($('#txtQty').val());
                    if (value == 0) return;
                    value--;
                    $('#txtQty').val(value);
                }
            });





            // Initalize
            $('#signature').signature();



            // Clear signature area
            $('#clear').click(function () {
                $('#signature').signature('clear');
                return false;
            });


            var wrapper = document.getElementById("signature");
            var canvas = wrapper.querySelector("canvas");
            var signaturePad = new SignaturePad(canvas);

            function resizeCanvas() {
                var ratio = Math.max(window.devicePixelRatio || 1, 1);


                canvas.width = canvas.offsetWidth * ratio;
                canvas.height = canvas.offsetHeight * ratio;
                canvas.getContext("2d").scale(ratio, ratio);
                signaturePad.clear();
            }


            window.onresize = resizeCanvas;
            resizeCanvas();


            $("#SaveSignature").click(function () {
                var aa = document.getElementById("signature64").value = signaturePad.toDataURL();
                $('#signature64').val(aa);
            });

        });


        function BindTreatments() {
            $.ajax({
                type: "POST",
                url: "TreatmentPlan.aspx/LoadTreatments",
                data: '{"appID" : "' + appID + '","PatientID":"' + GetParameterByName("FileNo") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#tblTreatments tbody").empty();

                    var template = '';
                    for (var i = 0; i < data.d.length; i++) {
                        template = template +
                            '<tr>';

                        if (data.d[i].StatusT == "0") {
                            template = template +
                                '<td style="text-align: center;color:blue;">' + data.d[i].Treat_Name + '</td>';
                        } else {
                            template = template +
                                '<td style="text-align: center;color:blue;background: #5bb700;">' + data.d[i].Treat_Name + '</td>';
                        }

                        template = template +
                            '<td style="text-align: center;color:blue;">' + data.d[i].datePlan + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].Doc_NAME + '</td>' +
                            '<td style="text-align: center;color:blue;font-size: 20px;">' + (data.d[i].value1 + data.d[i].value2 + data.d[i].value3 + data.d[i].value4 + data.d[i].value5 + data.d[i].value6 + data.d[i].value7 + data.d[i].value8 + data.d[i].value9 + data.d[i].value10 + data.d[i].value11 + data.d[i].value12 + data.d[i].value13 + data.d[i].value14 + data.d[i].value15 + data.d[i].value16 + data.d[i].value17 + data.d[i].value18 + data.d[i].value19 + data.d[i].value20 + data.d[i].value21 + data.d[i].value22 + data.d[i].value23 + data.d[i].value24 + data.d[i].value25 + data.d[i].value26 + data.d[i].value27 + data.d[i].value28 + data.d[i].value29 + data.d[i].value30 + data.d[i].value31 + data.d[i].value32 + data.d[i].value33 + data.d[i].value34 + data.d[i].value35 + data.d[i].value36 + data.d[i].value37 + data.d[i].value38 + data.d[i].value39 + data.d[i].value40 + data.d[i].value41 + data.d[i].value42 + data.d[i].value43 + data.d[i].value44 + data.d[i].value45 + data.d[i].value46 + data.d[i].value47 + data.d[i].value48 + data.d[i].value49 + data.d[i].value50 + data.d[i].value51 + data.d[i].value52) + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].Treat_No + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].Treat_Code + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].TREATMENT_AMOUNT + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].PRICE + '</td>' +
                            '<td style="text-align: center;color:blue;" class="ColectTotal">' + (data.d[i].TREATMENT_AMOUNT * data.d[i].PRICE) + '</td>' +
                            '<td style="text-align: center;color:blue;" class="ColectDisc">' + (data.d[i].DocPrice == 0 ? 0 : (data.d[i].TREATMENT_AMOUNT * data.d[i].PRICE) - data.d[i].DocPrice) + '</td>' +
                            '<td style="text-align: center;color:blue;" class="ColectDoc">' + (data.d[i].DocPrice == 0 ? (data.d[i].TREATMENT_AMOUNT * data.d[i].PRICE) : data.d[i].DocPrice ) + '</td>';

                        if (<%=Session["DESIGID"]%>  == "1") {

                            if (data.d[i].datePlan < getcurrdate()) {
                                template = template +
                                    '<td  style="text-align: center;color:blue;"><button class="btn btn-danger" type="button" disabled><i class="cus-bin-closed"></i></button></td>';

                            } else {
                                template = template +
                                    '<td style="text-align: center;color:blue;"><button class="btn btn-danger DeleteTreated" type="button" onclick="DeleteTreatment(' + appID + ', ' + data.d[i].Treat_No + ')"><i class="cus-bin-closed"></i></button></td>';
                            }

                            if (data.d[i].StatusT == "0" && (data.d[i].LabID == "-1" || data.d[i].LabID == "")) {
                                template = template +
                                    '<td  style="text-align: center;color:blue;"><button class="btn btn-info btn-small" type="button" onclick="SaveTreat(' + appID + ', ' + data.d[i].Treat_No + ',' + data.d[i].TREATMENT_AMOUNT + ',' + data.d[i].PRICE + ',' + data.d[i].ToothNO + ')">TREAT</button></td>';
                            } else {
                                template = template +
                                    '<td style="text-align: center;color:blue;"><button class="btn btn-info btn-small" type="button" disabled>TREAT</button></td>';
                            }

                        }
                        template = template +

                            '</tr>'
                    }
                    $("#tblTreatments tbody").append(template);

                }
            });

        }

        function UpdateAppStatus() {
            $.ajax({
                type: "POST",
                url: "TreatmentPlan.aspx/UpdateAppStatus",
                data: '{"appID" : "' + appID + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                }
            });

        }


        function SaveTreat(appID, treatmentID, qty, price, ToothNO) {

            $.ajax({
                type: "POST",
                url: "TreatmentPlan.aspx/AddTreatmentForPlan",
                data: '{"appID" : "' + appID + '","treatmentID" : "' + treatmentID + '", "qty" : "' + qty + '","price" : "' + price + '","ToothNO":"' + ToothNO + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Done AND Success', 'Success');
                    BindTreatments();
                    UpdateAppStatus();

                }
            });

        }



        function BindTreatmentsU() {
            $.ajax({
                type: "POST",
                url: "TreatmentPlan.aspx/LoadTreatmentsU",
                data: '{"PatientID":"' + GetParameterByName("FileNo") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#tblTreatmentsu tbody").empty();

                    if (data.d != "") {
                        $("#SIGNATUREPHOTO").append('<img style="height: 84px;" src="../signatureT_Plan/' + data.d[0].SIGNATUREPHOTO + '" />');
                    }
                    var template = '';
                    for (var i = 0; i < data.d.length; i++) {
                        template = template +
                            '<tr>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].CREATED_DATE + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].EMP_NAME + '</td>' +
                            '<td style="text-align: center;color:blue;">' + data.d[i].NOTE + '</td>';

                        if (<%=Session["DESIGID"]%>  == "1") {

                            if (data.d[i].CREATED_DATE < getcurrdate()) {
                                template = template +
                                    '<td  style="text-align: center;color:blue;"><button class="btn btn-danger" type="button" disabled><i class="cus-bin-closed"></i></button></td>';

                            } else {
                                template = template +
                                    '<td style="text-align: center;color:blue;"><button class="btn btn-danger" type="button" onclick="DeleteNote(' + data.d[i].ID + ')"><i class="cus-bin-closed"></i></button></td>';
                            }
                        }
                        template = template +
                            '</tr>'
                    }
                    $("#tblTreatmentsu tbody").append(template);
                }
            });

        }





        function SaveTreatment() {
            if ($('#PtdNo').html() == '') {
                toastr.error('Choose a treatment at first', 'Error!');
                return;
            }

            if ($("#NoNeedTeethCheck").val() != '1') {

                if ($("#ToothNOEimg18").val() == '' && $("#ToothNOEimg17").val() == '' && $("#ToothNOEimg16").val() == ''
                    && $("#ToothNOEimg15").val() == '' && $("#ToothNOEimg14").val() == '' && $("#ToothNOEimg13").val() == ''
                    && $("#ToothNOEimg12").val() == '' && $("#ToothNOEimg11").val() == '' && $("#ToothNOEimg21").val() == ''
                    && $("#ToothNOEimg22").val() == '' && $("#ToothNOEimg23").val() == '' && $("#ToothNOEimg24").val() == ''
                    && $("#ToothNOEimg25").val() == '' && $("#ToothNOEimg26").val() == '' && $("#ToothNOEimg27").val() == ''
                    && $("#ToothNOEimg28").val() == '' && $("#ToothNOEimg55").val() == '' && $("#ToothNOEimg54").val() == ''
                    && $("#ToothNOEimg53").val() == '' && $("#ToothNOEimg52").val() == '' && $("#ToothNOEimg51").val() == ''
                    && $("#ToothNOEimg61").val() == '' && $("#ToothNOEimg62").val() == '' && $("#ToothNOEimg63").val() == ''
                    && $("#ToothNOEimg64").val() == '' && $("#ToothNOEimg65").val() == '' && $("#ToothNOEimg85").val() == ''
                    && $("#ToothNOEimg84").val() == '' && $("#ToothNOEimg83").val() == '' && $("#ToothNOEimg82").val() == ''
                    && $("#ToothNOEimg81").val() == '' && $("#ToothNOEimg71").val() == '' && $("#ToothNOEimg72").val() == ''
                    && $("#ToothNOEimg73").val() == '' && $("#ToothNOEimg74").val() == '' && $("#ToothNOEimg75").val() == ''
                    && $("#ToothNOEimg48").val() == '' && $("#ToothNOEimg47").val() == '' && $("#ToothNOEimg46").val() == ''
                    && $("#ToothNOEimg45").val() == '' && $("#ToothNOEimg44").val() == '' && $("#ToothNOEimg43").val() == ''
                    && $("#ToothNOEimg42").val() == '' && $("#ToothNOEimg41").val() == '' && $("#ToothNOEimg31").val() == ''
                    && $("#ToothNOEimg32").val() == '' && $("#ToothNOEimg33").val() == '' && $("#ToothNOEimg34").val() == ''
                    && $("#ToothNOEimg35").val() == '' && $("#ToothNOEimg36").val() == '' && $("#ToothNOEimg37").val() == '' && $("#ToothNOEimg38").val() == '') {

                    toastr.error('Please Choose a Teeth at first Uper Or Lower', 'Error!');
                    return;
                }

            }

            if ($('#txtQty').val() == '' || $('#txtQty').val() == '0')
                $('#txtQty').val('1');
            $.ajax({
                type: "POST",
                url: "TreatmentPlan.aspx/AddTreatment",
                data: '{"appID" : "' + appID + '", "ToothNO" : "' + $('#ToothNO').val() + '", "treatmentID" : "' + $('#PtdNo').html() + '", "qty" : "' + $('#txtQty').val() + '","price" : "' + $('#PtdPrice').html()
                    + '", "DocPrice" : "' + $('#DocPrice').val() + '","PatientID":"' + GetParameterByName("FileNo")
                    + '" ,"ToothNOEimg18":"' + $("#ToothNOEimg18").val().trim()
                    + '","ToothNOEimg17":"' + $("#ToothNOEimg17").val().trim()
                    + '","ToothNOEimg16":"' + $("#ToothNOEimg16").val().trim()
                    + '","ToothNOEimg15":"' + $("#ToothNOEimg15").val().trim()
                    + '","ToothNOEimg14":"' + $("#ToothNOEimg14").val().trim()
                    + '","ToothNOEimg13":"' + $("#ToothNOEimg13").val().trim()
                    + '","ToothNOEimg12":"' + $("#ToothNOEimg12").val().trim()
                    + '","ToothNOEimg11":"' + $("#ToothNOEimg11").val().trim()
                    + '","ToothNOEimg21":"' + $("#ToothNOEimg21").val().trim()
                    + '","ToothNOEimg22":"' + $("#ToothNOEimg22").val().trim()
                    + '","ToothNOEimg23":"' + $("#ToothNOEimg23").val().trim()
                    + '","ToothNOEimg24":"' + $("#ToothNOEimg24").val().trim()
                    + '","ToothNOEimg25":"' + $("#ToothNOEimg25").val().trim()
                    + '","ToothNOEimg26":"' + $("#ToothNOEimg26").val().trim()
                    + '","ToothNOEimg27":"' + $("#ToothNOEimg27").val().trim()
                    + '","ToothNOEimg28":"' + $("#ToothNOEimg28").val().trim()
                    + '","ToothNOEimg55":"' + $("#ToothNOEimg55").val().trim()
                    + '","ToothNOEimg54":"' + $("#ToothNOEimg54").val().trim()
                    + '","ToothNOEimg53":"' + $("#ToothNOEimg53").val().trim()
                    + '","ToothNOEimg52":"' + $("#ToothNOEimg52").val().trim()
                    + '","ToothNOEimg51":"' + $("#ToothNOEimg51").val().trim()
                    + '","ToothNOEimg61":"' + $("#ToothNOEimg61").val().trim()
                    + '","ToothNOEimg62":"' + $("#ToothNOEimg62").val().trim()
                    + '","ToothNOEimg63":"' + $("#ToothNOEimg63").val().trim()
                    + '","ToothNOEimg64":"' + $("#ToothNOEimg64").val().trim()
                    + '","ToothNOEimg65":"' + $("#ToothNOEimg65").val().trim()
                    + '","ToothNOEimg85":"' + $("#ToothNOEimg85").val().trim()
                    + '","ToothNOEimg84":"' + $("#ToothNOEimg84").val().trim()
                    + '","ToothNOEimg83":"' + $("#ToothNOEimg83").val().trim()
                    + '","ToothNOEimg82":"' + $("#ToothNOEimg82").val().trim()
                    + '","ToothNOEimg81":"' + $("#ToothNOEimg81").val().trim()
                    + '","ToothNOEimg71":"' + $("#ToothNOEimg71").val().trim()
                    + '","ToothNOEimg72":"' + $("#ToothNOEimg72").val().trim()
                    + '","ToothNOEimg73":"' + $("#ToothNOEimg73").val().trim()
                    + '","ToothNOEimg74":"' + $("#ToothNOEimg74").val().trim()
                    + '","ToothNOEimg75":"' + $("#ToothNOEimg75").val().trim()
                    + '","ToothNOEimg48":"' + $("#ToothNOEimg48").val().trim()
                    + '","ToothNOEimg47":"' + $("#ToothNOEimg47").val().trim()
                    + '","ToothNOEimg46":"' + $("#ToothNOEimg46").val().trim()
                    + '","ToothNOEimg45":"' + $("#ToothNOEimg45").val().trim()
                    + '","ToothNOEimg44":"' + $("#ToothNOEimg44").val().trim()
                    + '","ToothNOEimg43":"' + $("#ToothNOEimg43").val().trim()
                    + '","ToothNOEimg42":"' + $("#ToothNOEimg42").val().trim()
                    + '","ToothNOEimg41":"' + $("#ToothNOEimg41").val().trim()
                    + '","ToothNOEimg31":"' + $("#ToothNOEimg31").val().trim()
                    + '","ToothNOEimg32":"' + $("#ToothNOEimg32").val().trim()
                    + '","ToothNOEimg33":"' + $("#ToothNOEimg33").val().trim()
                    + '","ToothNOEimg34":"' + $("#ToothNOEimg34").val().trim()
                    + '","ToothNOEimg35":"' + $("#ToothNOEimg35").val().trim()
                    + '" ,"ToothNOEimg36":"' + $("#ToothNOEimg36").val().trim()
                    + '","ToothNOEimg37":"' + $("#ToothNOEimg37").val().trim()
                    + '","ToothNOEimg38":"' + $("#ToothNOEimg38").val().trim() + '" ,"LabID":"' + $("#PLabID").val() + '","NoNeedTeeth":"' + $("#NoNeedTeethCheck").val() + '"   }',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item saved successfully', 'Success');
                    BindTreatments();
                    $('#txtQty').attr("disabled", false);
                    ClearTreatment();

                    var sum = 0;
                    $(".ColectTotal").each(function () {
                        var value = $(this).text();
                        if (!isNaN(value) && value.length != 0) {
                            sum += parseFloat(value);
                        }
                        $(".tdColectTotal").html(parseFloat(sum).toFixed(2));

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

                }
            });


        }



        function DeleteTreatment(appID, treatmentID) {
            bootbox.confirm("Are you sure to delete ?", function (result) {
                if (result) {
                    $.ajax({
                        type: "POST",
                        url: "TreatmentPlan.aspx/RemoveTreatment",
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

        function DeleteNote(ID) {
            bootbox.confirm("Are you sure to delete ?", function (result) {
                if (result) {
                    $.ajax({
                        type: "POST",
                        url: "TreatmentPlan.aspx/DeleteNote",
                        data: '{"ID" : "' + ID + '"}',
                        contentType: "application/json",
                        dataType: "json",
                        async: false,
                        success: function (data) {
                            toastr.success('Item deleted successfully', 'Success');
                            BindTreatmentsU();
                        }
                    });

                }
            });
        }

        function ClearTreatment() {
            $('#hdnID').val('');
            $('#PtdNo').html('');
            $('#PtdCode').html('');
            //$('#txtQty').val('1');
            $('#tdArName').html('');
            $('#PtdEnName').html('');
            $('#PtdPrice').html('');
            $('#PtdTotal').html('');
            $("#OfferID").val('');
            // $("#ToothNO").val('');

            oldTreatment = '';
        }


        function TreatPaln() {
            window.open("../ReportViewer.aspx?type=TreatmentPlan&APPT=" + appID + "&PatientID=" + GetParameterByName("FileNo")
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }



        function SendTNote() {
            if ($('textarea[id*="txtTNotes"]').val() == "") {
                alert("The Note Must Not be Empty");
                return false;
            }

            $.ajax({
                type: "POST",
                url: "TreatmentPlan.aspx/SendTNote",
                data: '{"appID":"' + appID + '","FileNo":"' + GetParameterByName("FileNo") + '","notes":"' + $('textarea[id*="txtTNotes"]').val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    BindTreatmentsU();
                    toastr.success('Doctor Notes saved successfully', 'Success');
                    $('textarea[id*="txtTNotes"]').val('');
                }
            });
        }

        function SendTDiagnosis() {
            if ($('textarea[id*="txtDiagnosis"]').val() == "") {
                alert("The Diagnosis Must Not be Empty");
                return false;
            }

            $.ajax({
                type: "POST",
                url: "TreatmentPlan.aspx/SendTDiagnosis",
                data: '{"appID":"' + appID + '","FileNo":"' + GetParameterByName("FileNo") + '","Diagnosis":"' + $('textarea[id*="txtDiagnosis"]').val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    BindTreatmentsU();
                    toastr.success('Doctor Diagnosis saved successfully', 'Success');
                    $('textarea[id*="txtDiagnosis"]').val('');
                }
            });
        }



        $(function () {

            var t = document.getElementById("ContentPlaceHolder1_txtTNotes");
            t.addEventListener("input", function () {
                var str = this.value;
                if (str.search(/'|"/g) !== -1) {
                    $('textarea[id*="txtTNotes"]').val(str.replace(/"|'/g, ''));
                }
            }, false);

            var t = document.getElementById("ContentPlaceHolder1_txtDiagnosis");
            t.addEventListener("input", function () {
                var str = this.value;
                if (str.search(/'|"/g) !== -1) {
                    $('textarea[id*="txtDiagnosis"]').val(str.replace(/"|'/g, ''));
                }
            }, false);


            $("img").click(function () {

                $(this).toggleClass("hover");

            });

        });


        function choosetreat() {
            var w = 850;
            var h = 800;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("choosetreat.aspx", "Z", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=500, top=' + tops + ', left=' + left);

        }





    </script>


    <style>
        tr td img {
            border: 2px solid white;
            cursor: pointer;
        }

            tr td img:hover {
                border: 2px solid black;
            }

            tr td img.hover {
                border: 2px solid black;
            }
    </style>

    <body style="background: white;">

        <asp:HiddenField ID="HidPatientID" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="PLabID" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="NoNeedTeethCheck" ClientIDMode="Static" runat="server" />

        <div id="myModal" class="modal fade hide" style="width: 70%;">
            <div class="modal-dialog">
                <div class="modal-content">
                    <!-- dialog body -->
                    <div class="modal-body">
                        <uc1:TPlanCtrl ID="TPlanCtrl" runat="server" />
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



        <table style="width: 100%;">
            <tr>
                <td>
                    <table style="width: 100%;">
                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL8">18<br />
                                <img id="img18" style="width: 50px;" src="../img/dentals/8L.png" />
                            </td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL7">17<br />
                                <img id="img17" style="width: 50px;" src="../img/dentals/7L.png" />
                            </td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL6">16<br />
                                <img id="img16" style="width: 50px;" src="../img/dentals/6L.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL5">15<br />
                                <img id="img15" style="width: 50px;" src="../img/dentals/5L.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL4">14<br />
                                <img id="img14" style="width: 50px;" src="../img/dentals/4L.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL3">13<br />
                                <img id="img13" style="width: 50px;" src="../img/dentals/up/3L.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL2">12<br />
                                <img id="img12" style="width: 50px;" src="../img/dentals/up/2L.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL1">11<br />
                                <img id="img11" style="width: 50px;" src="../img/dentals/up/1L.png" /></td>
                        </tr>
                        <%--Small dentals--%>
                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold;" colspan="3">
                                <span style="color: darkblue;" class="warning">SELECT ALL UPER</span>
                                <input type="checkbox" id="SELECTALLUPER" class="warning" /><br />
                                <br />
                                <span style="color: darkblue;" class="warning">SELECT ALL UPER KIDS</span>
                                <input type="checkbox" id="SELECTALLUPERKIDS" class="warning" /><br />
                            </td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputEL">
                                <img id="img55" style="width: 50px;" src="../img/dentals/5L.png" /><br />
                                55 </td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputDL">
                                <img id="img54" style="width: 50px;" src="../img/dentals/4L.png" /><br />
                                54</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputCL">
                                <img id="img53" style="width: 50px;" src="../img/dentals/up/3L.png" /><br />
                                53</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputBL">
                                <img id="img52" style="width: 50px;" src="../img/dentals/up/2L.png" /><br />
                                52</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputAL">
                                <img id="img51" style="width: 50px;" src="../img/dentals/up/1L.png" /><br />
                                51</td>
                        </tr>

                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold;" colspan="3">
                                <span style="color: #b12200;" class="warning">SELECT ALL LOWER</span>
                                <input type="checkbox" id="SELECTALLOWER" class="warning" /><br />
                                <br />
                                <span style="color: #8b7500;" class="warning">SELECT ALL LOWER KIDS</span>
                                <input type="checkbox" id="SELECTALLOWERKIDS" class="warning" /><br />

                            </td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputELD">
                                <img id="img85" style="width: 50px;" src="../img/dentals/5L.png" /><br />
                                85</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputDLD">
                                <img id="img84" style="width: 50px;" src="../img/dentals/4L.png" /><br />
                                84</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputCLD">
                                <img id="img83" style="width: 50px;" src="../img/dentals/down/3L.png" /><br />
                                83</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputBLD">
                                <img id="img82" style="width: 50px;" src="../img/dentals/down/2L.png" /><br />
                                82</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputALD">
                                <img id="img81" style="width: 50px;" src="../img/dentals/down/1L.png" /><br />
                                81</td>
                        </tr>

                        <%-- End Small dentals--%>

                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL8D">
                                <img id="img48" style="width: 50px;" src="../img/dentals/8L.png" /><br />
                                48</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL7D">
                                <img id="img47" style="width: 50px;" src="../img/dentals/7L.png" /><br />
                                47</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL6D">
                                <img id="img46" style="width: 50px;" src="../img/dentals/6L.png" /><br />
                                46</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL5D">
                                <img id="img45" style="width: 50px;" src="../img/dentals/5L.png" /><br />
                                45</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL4D">
                                <img id="img44" style="width: 50px;" src="../img/dentals/4L.png" /><br />
                                44</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL3D">
                                <img id="img43" style="width: 50px;" src="../img/dentals/down/3L.png" /><br />
                                43</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL2D">
                                <img id="img42" style="width: 50px;" src="../img/dentals/down/2L.png" /><br />
                                42</td>
                            <td style="border: 1px solid; text-align: center; color: red; font-weight: bold; cursor: pointer" class="ClickInto_inputL1D">
                                <img id="img41" style="width: 50px;" src="../img/dentals/down/1L.png" /><br />
                                41</td>
                        </tr>
                    </table>
                </td>

                <td>
                    <table style="width: 100%;">
                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR1U">21
                                <br />
                                <img id="img21" style="width: 50px;" src="../img/dentals/up/1R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR2U">22
                                <br />
                                <img id="img22" style="width: 50px;" src="../img/dentals/up/2R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR3U">23
                                <br />
                                <img id="img23" style="width: 50px;" src="../img/dentals/up/3R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR4U">24
                                <br />
                                <img id="img24" style="width: 50px;" src="../img/dentals/4R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR5U">25
                                <br />
                                <img id="img25" style="width: 50px;" src="../img/dentals/5R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR6U">26
                                <br />
                                <img id="img26" style="width: 50px;" src="../img/dentals/6R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR7U">27
                                <br />
                                <img id="img27" style="width: 50px;" src="../img/dentals/7R.png" /></td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR8U">28
                                <br />
                                <img id="img28" style="width: 50px;" src="../img/dentals/8R.png" />
                            </td>

                        </tr>
                        <%--Small dentals--%>
                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputAR">
                                <img id="img61" style="width: 50px;" src="../img/dentals/up/1R.png" /><br />
                                61</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputBR">
                                <img id="img62" style="width: 50px;" src="../img/dentals/up/2R.png" /><br />
                                62</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputCR">
                                <img id="img63" style="width: 50px;" src="../img/dentals/up/3R.png" /><br />
                                63</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputDR">
                                <img id="img64" style="width: 50px;" src="../img/dentals/4R.png" /><br />
                                64</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputER">
                                <img id="img65" style="width: 50px;" src="../img/dentals/5R.png" /><br />
                                65</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold;" colspan="3">
                                <span style="color: #b12200;" class="warning">No Need Teeth</span>
                                <input type="checkbox" id="NoNeedTeeth" class="warning" /><br />
                            </td>
                        </tr>

                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputARD">
                                <img id="img71" style="width: 50px;" src="../img/dentals/down/1R.png" /><br />
                                71</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputBRD">
                                <img id="img72" style="width: 50px;" src="../img/dentals/down/2R.png" /><br />
                                72</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputCRD">
                                <img id="img73" style="width: 50px;" src="../img/dentals/down/3R.png" /><br />
                                73</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputDRD">
                                <img id="img74" style="width: 50px;" src="../img/dentals/4R.png" /><br />
                                74</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputERD">
                                <img id="img75" style="width: 50px;" src="../img/dentals/5R.png" /><br />
                                75</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold;" colspan="3"></td>
                        </tr>
                        <%-- END Small dentals--%>
                        <tr style="border: 1px solid;">
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR1D">
                                <img id="img31" style="width: 50px;" src="../img/dentals/down/1R.png" /><br />
                                31</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR2D">
                                <img id="img32" style="width: 50px;" src="../img/dentals/down/2R.png" /><br />
                                32</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR3D">
                                <img id="img33" style="width: 50px;" src="../img/dentals/down/3R.png" /><br />
                                33</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR4D">
                                <img id="img34" style="width: 50px;" src="../img/dentals/4R.png" /><br />
                                34</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR5D">
                                <img id="img35" style="width: 50px;" src="../img/dentals/5R.png" /><br />
                                35</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR6D">
                                <img id="img36" style="width: 50px;" src="../img/dentals/6R.png" /><br />
                                36</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR7D">
                                <img id="img37" style="width: 50px;" src="../img/dentals/7R.png" /><br />
                                37</td>
                            <td style="border: 1px solid; text-align: center; color: #23af23; font-weight: bold; cursor: pointer" class="ClickInto_inputR8D">
                                <img id="img38" style="width: 50px;" src="../img/dentals/8R.png" /><br />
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
                    <th class="warning" style="width: 90px; text-align: center;">Save</th>
                    <th class="warning" style="width: 90px; text-align: center;">Treat</th>
                </tr>
                <tr class="warning">
                    <td rowspan="2" style="text-align: center;">
                        <span id="PtdEnName"></span>
                        <br />
                        <a data-toggle="modal" href="#myModal" class="btn hidpay" type="button">
                            <i class="cus-magnifier"></i>
                        </a>

                    </td>
                    <td></td>
                    <td style="text-align: center;">
                        <input type="hidden" id="ToothNO" value="18,17,16,15,14,13,12,11,21,22,23,24,25,26,27,28,55,54,53,52,51,61,62,63,64,65,85,84,83,82,81,71,72,73,74,75,48,47,46,45,44,43,42,41,31,32,33,34,35,36,37,38" style="width: 90px; font-size: 15px; font-weight: bold" />

                        <input type="hidden" id="ToothNOEimg18" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg17" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg16" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg15" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg14" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg13" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg12" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg11" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg21" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg22" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg23" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg24" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg25" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg26" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg27" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg28" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg55" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg54" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg53" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg52" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg51" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg61" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg62" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg63" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg64" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg65" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg85" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg84" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg83" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg82" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg81" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg71" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg72" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg73" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg74" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg75" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg48" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg47" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg46" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg45" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg44" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg43" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg42" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg41" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg31" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg32" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg33" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg34" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg35" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg36" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg37" style="width: 20px" />
                        <input type="hidden" id="ToothNOEimg38" style="width: 20px" />

                    </td>
                    <td style="text-align: center;"></td>
                    <td style="text-align: center;" id="PtdNo"></td>
                    <td style="text-align: center;" id="PtdCode"></td>
                    <td style="text-align: center;">
                        <input type="text" id="txtQty" value="0" style="width: 40px; font-size: 15px; font-weight: bold" /></td>
                    <td style="text-align: center;" id="PtdPrice"></td>
                    <td style="text-align: center;" id="PtdTotal"></td>
                    <td style="text-align: center;" id="PtDOCDis"></td>
                    <td style="text-align: center;">
                        <input type="text" id="DocPrice" value="0" style="width: 40px; font-size: 15px; font-weight: bold" />
                    </td>
                    <td style="text-align: center;">
                        <button class="btn btn-primary" runat="server" id="btnSave" type="button" title="Save" onclick="SaveTreatment()">
                            <i class="cus-disk"></i>
                        </button>

                        <button class="btn" type="button" runat="server" id="btnClear" title="Clear" onclick="ClearTreatment()">
                            <i class="cus-page"></i>
                        </button>
                        <asp:HiddenField runat="server" ClientIDMode="Static" ID="hdnID" />
                    </td>
                    <td style="text-align: center;"></td>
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



            <%-- <tfoot>
                <tr>
                    <th colspan="6" runat="server" style="text-align: left; color: black; font-size: 17px; height: 50px;">
                        <img src="../img/PDF1.png" style="float: none; border: none;" onclick="TreatPaln();return false;" /><br />
                        Print Plan<br />
                        <br />
                    </th>
                    <th style="color: black; text-align: center; font-size: 20px;"></th>
                    <th colspan="2" runat="server" style="text-align: center"></th>
                </tr>
            </tfoot>--%>
        </table>



        <table class="table table-bordered table-striped" id="tblTreatmentsu">
            <thead>
                <tr style="height: 40px;">
                    <th style="color: black; text-align: center;">Date</th>
                    <th style="color: black; text-align: center;">Doctor Name</th>
                    <th style="color: black; text-align: center;">All Notes </th>
                    <th style="color: black; text-align: center;" class="warning">Delete</th>
                </tr>
            </thead>
            <tbody></tbody>
        </table>

        <br />
        <table style="width: 100%">
            <tr>
                <td>
                    <div class="control-group warning">
                        <label class="control-label" style="color: black; font-size: 18px;">Doctor Notes</label>
                        <div class="controls">
                            <textarea id="txtTNotes" runat="server" class="span6 uniform" style="color: black; font-size: 18px; margin-left: 0px;" rows="9"></textarea>
                            <br />
                            <button id="btnSendTNotes" class="btn btn-small btn-primary" type="button" onclick="SendTNote()">
                                Send
                            </button>
                        </div>


                    </div>
                </td>
                <td>

                    <div class="control-group warning">
                        <label class="control-label" style="color: black; font-size: 18px;">Doctor Diagnosis</label>
                        <div class="controls">
                            <textarea id="txtDiagnosis" runat="server" class="span6 uniform" style="color: black; font-size: 18px; margin-left: 0px;" rows="9"></textarea>
                            <br />
                            <button id="btnSendDiagnosis" class="btn btn-small btn-primary" type="button" onclick="SendTDiagnosis()">
                                Send
                            </button>
                        </div>
                    </div>
                </td>
            </tr>
            <tr>
                <td>
                    <div class="control-group signature">
                        <label class="control-label" style="color: black; font-size: 18px;">Patient Signature</label>
                        <div class="controls">
                            <div id="signature"></div>
                            <asp:TextBox ID="signature64" TextMode="MultiLine" ClientIDMode="Static" runat="server" Style="display: none"></asp:TextBox>
                            <button id="clear">Clear</button>
                            <asp:Button data-action="save" ID="SaveSignature" ClientIDMode="Static" runat="server" Text="Save" class="btn medium btn-primary" OnClick="SaveSignature_Click" />

                            <span id="SIGNATUREPHOTO"></span>

                        </div>
                    </div>
                </td>
                <td></td>
            </tr>
        </table>









    </body>
</asp:Content>
