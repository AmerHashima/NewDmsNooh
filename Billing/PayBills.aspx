<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="PayBills.aspx.cs" Inherits="NEWDMS.Billing.PayBills" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        input[type="text"] {
            width: 204px !important;
        }
    </style>
    <script type="text/javascript">

        //function done() {
        //    setTimeout(function () {
        //        AdvanceBalance();
        //        done();
        //    }, 300);
        //}

        $(document).ready(function () {
            GetAllPaymentTypes();
            GetBillAmount();
            showpaymentDetails();
          //  done();


            $("#keynet").hide();
            $("#creditcard").hide();


            $("#txtpaid").keyup(function () {
                var amount = parseFloat($("#txtamount").val()).toFixed(3);
                var paid = $("#txtpaid").val() == "" ? 0 : $("#txtpaid").val();
                $("#txtchange").val(Math.abs(parseFloat(amount - paid).toFixed(3)));
            });

            $("#Btn_Pay").click(function () {
                $("#Btn_Pay").hide();
            });

        });

        function closeme() {
            window.close();
        }

        
        function GetBillAmount() {
            $.ajax(
                {
                    type: "POST",
                    url: "PayBills.aspx/GetBillAmount",
                    data: '{"BILLNO":"' + GetParameterByName('ID') + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#prvAMT").val(data.d[0].prvAMT);
                        if (data.d[0].TOTAL_PRICE == "") {
                            $("#txtamount").val(parseFloat(GetParameterByName('Amount')).toFixed(3));
                        } else {
                            $("#txtamount").val(parseFloat(data.d[0].TOTAL_PRICE).toFixed(3));
                        }
                    }
                });
        }


        function AdvanceBalance() {
            $.ajax({
                type: "POST",
                url: "PayBills.aspx/GetPatientAdvance",
                data: '{"fileNo":"' + GetParameterByName('PFile') + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    // Paying from the account needs an account whose advance bill was paid.
                    if (!data.d || data.d.length == 0) {
                        alert("لا يوجد حساب مقدم لهذا المريض، لا يمكن الدفع من الحساب");
                        resetAccountPayMode();
                        return;
                    }
                    if (data.d[0].PAID_DONE != "Y") {
                        alert("لا يمكن الدفع من الحساب: فاتورة المقدم لم تُدفع بعد");
                        resetAccountPayMode();
                        return;
                    }
                    $('#AdvanceBalance').val(parseFloat(data.d[0].ACCBALANCE).toFixed(3));
                    $('#PAA_SEQ').val(data.d[0].PAA_SEQ);
                }
            });
        }

        function resetAccountPayMode() {
            $('#AdvanceBalance').val('');
            $('#PAA_SEQ').val('');
            $("#select_Payment").val("0");
            showpaymentDetails();
        }

        function GetAllPaymentTypes() {
            $.ajax(
                {
                    type: "POST",
                    url: "PayBills.aspx/GetAllPaymentTypes",
                    data: '{}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#select_Payment").empty();
                        $("#select_Payment").append('<option value="0" style="color:red">Choose Payment</option>');
                        for (var i = 0; i < data.d.length; i++) {
                            $("#select_Payment").append("<option value=" + data.d[i].ID + ">" + data.d[i].textvalue + " </option>");
                        }

                    }
                });
        }




        function showpaymentDetails() {
            $("#keynet").hide();
            $("#creditcard").hide();
            $("#txtpaid").val('');
            $("#txtchange").val('');
            if ($("#select_Payment").val() == "ACT")  {
                if (GetParameterByName('Adv') == "N") {
                    alert("you can not Select Account Pay Mode Because this Patient Has No Account");
                    window.close();
                }
            }

            if ($("#select_Payment").val() == "FREE") {
                $("#txtpaid").val("0");
                $("#txtpaid").prop("readonly", true);
            } else {
                $("#txtpaid").val(" ");
                $("#txtpaid").prop("readonly", false);
            }

            if ($("#select_Payment").val() == "CSH" || $("#select_Payment").val() == "ACT" || $("#select_Payment").val() == "FREE") {
                $("#keynet").hide();
                $("#creditcard").hide();
                $("#txtreceipt").val('');
                $("#AdvanceBalance").val('');
                $("#PAA_SEQ").val('');
            }
            else if ($("#select_Payment").val() == "CRC") {
                $("#keynet").show();
                $("#creditcard").show();
            } else if ($("#select_Payment").val() == 0) {
                $("#keynet").hide();
            }
            else
                $("#keynet").show();
            $("input[name*='Btn_Pay']").attr("disabled", false);


            if ($("#select_Payment").val() == "ACT") {
                AdvanceBalance();
            }
        }






        function InsertPayment() {
            if (GetParameterByName('type') == "ADVANCE" || GetParameterByName('type') == "RECHARGES") {

                if (parseFloat($("#txtpaid").val()) < parseFloat($("#txtamount").val())) {
                    alert("لابد من دفع الفاتورة بالكامل");
                    return false;
                }

            }

            if (GetParameterByName('type') == "RECHARGES" && $("#select_Payment").val() == "ACT") {
                alert("لا يمكنك دفع فاتورة الشحن من المقدم");
                return false;

            }


            if ($("#select_Payment").val() == "ACT" && parseFloat($("#txtpaid").val()) > $("#AdvanceBalance").val()) {
                alert("Your Advance Balance Not Enough to pay this bill");
                return;
            }


            if ($("#select_Payment").val() == 0) {
                alert("You Must Select Pay Mode ");
                return;
            }

            if (parseFloat($("#txtpaid").val()) > parseFloat($("#txtamount").val())) {
                alert("Paid Amount Should be less than or Equal Invoice value");
                return;
            }


            if ($("#txtpaid").val() == " ") {
                alert("Please enter paid money ");
                return;
            }

            if ($("#txtamount").val() != 0) {

                if ($("#txtpaid").val() == 0) {
                    alert("Can not Pay cash zero 0 Pay ");
                    return;
                }
            }

            var conf = confirm('Are you sure you want to pay this bill');
            if (!conf)
                return false;

            if (GetParameterByName('PARTIAL') == "N") {
                var Costs = GetParameterByName('Cost');
            } else {
                var Costs = "0";
            }


            $.ajax({
                type: "POST",
                url: "PayBills.aspx/InsertPayment",
                data: '{"BILLNO":"' + GetParameterByName('ID') + '","payment_method":"' + $("#select_Payment").val() + '","paid_amount":"' + $("#txtpaid").val() + '","receipt":"' + $("#txtreceipt").val() + '","txtchange":"' + $("#txtchange").val() + '","type":"' + GetParameterByName('type') + '","PFile":"' + GetParameterByName('PFile') + '","Paid":"' + $("#txtpaid").val() + '","PAASEQ":"' + $("#PAA_SEQ").val() + '","prvAMT":"' + $("#prvAMT").val() + '","cost":"' + Costs +'"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                 //   alert('Save Sucessfully');

                    if (GetParameterByName('type') == "OPEN FILE") {
                        PrintOpFile();
                    } else if (GetParameterByName('type') == "LAB") {
                        PrintLabBill();
                    } else if (GetParameterByName('type') == "ADVANCE") {
                        PrintAdvanceBill();
                    } else if (GetParameterByName('type') == "RECHARGES") {
                        PrintRechargeBill();
                    } else if (GetParameterByName('type') == "TREATMENT" && GetParameterByName('insur') == "N") {
                        PrintTreatmentBill();
                    } else if (GetParameterByName('type') == "TREATMENT" && GetParameterByName('insur') == "Y") {
                        PrintTreatmentIsuranceBill();
                    }

                    opener.GetpatientsName(GetParameterByName('PFile'));

                    window.close();
                },
                error: function (xhr) {
                    var message = xhr.responseJSON && xhr.responseJSON.Message
                        ? xhr.responseJSON.Message
                        : 'Payment failed';
                    alert(message);
                    $("#Btn_Pay").show();
                }
            });
        }


        function PrintOpFile() {
            window.open("../../ReportViewer.aspx?type=PrintOpFile&fno=" + GetParameterByName('PFile') + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }
        function PrintLabBill() {
            window.open("../../ReportViewer.aspx?type=Printlabbill&BILLNO=" + GetParameterByName('ID') + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }
        function PrintAdvanceBill() {
            window.open("../../ReportViewer.aspx?type=PrintAdvanceBill&BILLNO=" + GetParameterByName('ID') + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }
        function PrintRechargeBill() {
            window.open("../../ReportViewer.aspx?type=PrintRechargeBill&BILLNO=" + GetParameterByName('ID') + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        function PrintTreatmentBill() {
            window.open("../../ReportViewer.aspx?type=PrintTreatmentBill&BILLNO=" + GetParameterByName('ID') + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
            window.opener.Carddiscount();
        }

        function PrintTreatmentIsuranceBill() {
            window.open("../../ReportViewer.aspx?type=PrintTreatmentIsuranceBill&BILLNO=" + GetParameterByName('ID') + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }



    </script>

    <br />
    <!-- main content -->
    <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header id="myheader" role="heading">
                                <asp:Label ID="Label4" runat="server" Text="Payment"></asp:Label>
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <input id="PAA_SEQ" type="hidden" />
                                        <input id="prvAMT" type="hidden" />
                                        <input id="AdvanceBalance" type="hidden" />
                                        <div class="control-group">
                                            <asp:Label ID="Label1" class="control-label" runat="server" Text="Pay Mode"></asp:Label>
                                            <div class="controls">
                                                <select id="select_Payment" onchange="return showpaymentDetails();" name="select_Payment" style="font-size: 15px;">
                                                </select>
                                            </div>
                                        </div>
                                        <div class="control-group" id="creditcard">
                                            <div class="controls">
                                                <label class="radio">
                                                    <div class="radio" id="uniform-optionsRadios1">
                                                        <span class="">
                                                            <input type="radio" checked="" value="1" id="visa" name="optionsRadios" /></span>
                                                    </div>
                                                    VISA
                                                </label>
                                                <label class="radio">
                                                    <div class="radio" id="uniform-optionsRadios2">
                                                        <span class="checked">
                                                            <input type="radio" value="2" id="master" name="optionsRadios" /></span>
                                                    </div>
                                                    MASTER CARD
                                                </label>
                                                <label class="radio">
                                                    <div class="radio" id="uniform-optionsRadios3">
                                                        <span>
                                                            <input type="radio" value="3" id="american" name="optionsRadios" /></span>
                                                    </div>
                                                    AMERICAN EXPRESS
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label10" class="control-label" runat="server" Text="Bill Amount"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtamount" style="font-weight: bold;font-size: 15px;" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server" class="span6" Enabled="False"></asp:TextBox>
                                                <strong>K.D</strong>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label12" class="control-label" runat="server" Text="Paid Money"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtpaid" style="font-weight: bold;font-size: 15px;" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server" class="span3"></asp:TextBox>
                                                <strong>K.D</strong>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label11" class="control-label" runat="server" Text="Change"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtchange" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server" class="span6" Enabled="False"></asp:TextBox>
                                                <strong>K.D</strong>
                                            </div>
                                        </div>
                                        <div class="control-group" id="keynet">
                                            <asp:Label ID="Label2" class="control-label" runat="server" Text="Receipt"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtreceipt" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server" class="span6"></asp:TextBox>
                                                <strong>0-9</strong>
                                            </div>
                                        </div>
                                        <div class="form-actions">
                                            <input id="Btn_Pay"  onclick="InsertPayment();" class="btn medium btn-danger" value=" Pay" type="button" />
                                            <input id="Btn_Cancel" onclick="window.close();" class="btn medium btn-danger" value=" Back"
                                                type="button" />
                                            <asp:HiddenField ID="HDDID" ClientIDMode="Static" runat="server" />
                                            <asp:HiddenField ID="HDDCanUse" ClientIDMode="Static" runat="server" />
                                            <asp:HiddenField ID="HDDRaccid" ClientIDMode="Static" runat="server" />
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
