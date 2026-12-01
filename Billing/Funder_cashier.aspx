<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="Funder_cashier.aspx.cs" Inherits="NEWDMS.Billing.Funder_cashier" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <style>
        .TextBox21 {
            border: 1px solid black;
            height: 150px;
            width: calc(100% - 2em);
            background: white;
            direction: rtl;
            overflow: auto;
            font-size: 18px;
        }
    </style>

    <script>
        $(document).ready(function () {

            $('#txt_FileNo').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    GetpatientsName($('#txt_FileNo').val());
                    return false;
                }
            });


            $("#Button1").click(function () {
                $(".TextBox21").append("علاجات عصب لعدد 3 أسنان &#13;&#10;");
                return false;
            });
            $("#Button2").click(function () {
                $(".TextBox21").append("سحب عصب لعدد 5 أسنان مع تيجان  للحماية &#13;&#10;");
                return false;
            });
            $("#Button3").click(function () {
                $(".TextBox21").append(" سحب عصب لعدد 2 سن مع تيجان  للحماية - علوي رقم 5 يمين و سفلي رقم 4 يمين &#13;&#10; ");
                return false;
            });
            $("#Button4").click(function () {
                $(".TextBox21").append("زراعة عدد 5 أسنان في الفك السفلي يسار مع تيجان لتعويض الأسنان المفقودة - نوع زرعة اكسايف الماني &#13;&#10;");
                return false;
            });
            $("#Button5").click(function () {
                $(".TextBox21").append("زراعة عدد 3 أسنان مع جسور سنة لتعويض فقدان الاسنان في الفك العلوي &#13;&#10;");
                return false;
            });
            $("#Button6").click(function () {
                $(".TextBox21").append("زراعة عظم في الفك العلوي يمين لعدم وجود عظم ازراعة الاسنان &#13;&#10;");
                return false;
            });
            $("#Button7").click(function () {
                $(".TextBox21").append("عدد 4 حشوات سنية بيضاء لتعويض تهالك الأسنان &#13;&#10;");
                return false;
            });
            $("#Button8").click(function () {
                $(".TextBox21").append(" عدد 3 حشوات ترميمية بيضاء للاسنان المتهالكة في الفك السفلي من الخلف &#13;&#10;");
                return false;
            });
            $("#Button9").click(function () {
                $(".TextBox21").append(" عدد 2 حشوات ترميمية بيضاء للاسنان المتهالكة في الفك العلوي من الخلف &#13;&#10;");
                return false;
            });
            $("#Button10").click(function () {
                $(".TextBox21").append("جلع جراحي لضرس العقل المضمور &#13;&#10;");
                return false;
            });
            $("#Button11").click(function () {
                $(".TextBox21").append("خلع عدد 2 سن لوجود التهاب أدى لخراج &#13;&#10;");
                return false;
            });
            $("#Button12").click(function () {
                $(".TextBox21").append(" جراحة ازالة الجزور المضمورة لعدد &#13;&#10;");
                return false;
            });
            $("#Button13").click(function () {
                $(".TextBox21").append("جراحة خلع سن مضمور في العظم &#13;&#10;");
                return false;
            });
            $("#Button14").click(function () {
                $(".TextBox21").append("عملية جراحية لازالة الجزور الضاغطة على الجيوب الأنفية &#13;&#10;");
                return false;
            });



            $("#RequestedAmount").change(function () {

                var a = +$("#RequestedAmount").val() / 100 * 10;
                var b = +$("#RequestedAmount").val();
                var total = a + b;
                $('#Total').val(Math.round(parseFloat(total)));
                $("#RadioButtonAdd10").trigger("change");
            });


            $("#RadioButtonAdd10").change(function () {
                if ($("#RadioButtonAdd10 input[type='radio']:checked").val() == "Y") {
                    $('#Total').attr("disabled", false);
                    $("#Total").keypress(function (event) { event.preventDefault(); });
                    var a = +$("#RequestedAmount").val() / 100 * 10;
                    var b = +$("#RequestedAmount").val();
                    var total = a + b;
                    $('#Total').val(Math.round(parseFloat(total)));
                } else if ($("#RadioButtonAdd10 input[type='radio']:checked").val() == "N") {
                    $('#Total').val("");
                    $('#Total').attr("disabled", true);
                }
            });

        });



        function GetpatientsName(fileNo) {
            $.ajax(
                {
                    type: "POST",
                    url: "Funder_cashier.aspx/GetpatientsName",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {

                        $(".txt_PatientName").val(data.d[0].name_en);

                    }
                });
        }



        function ChangePatient(fileNo) {
            $("#txt_FileNo").val(fileNo);
            GetpatientsName(fileNo);
        }


        function SearchFunder() {
            $.ajax(
                {
                    type: "POST",
                    url: "Funder_cashier.aspx/GetpatientsFunder",
                    data: '{"fileNo":"' + $("#txt_FileNo").val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {

                        $("#RequestNo").val(data.d[0].PT_SEQ);
                        $(".txt_PatientName").val(data.d[0].NAME);
                        $("#DropFunder").val(data.d[0].PROVIDER_ID);
                        $("#RequestedAmount").val(data.d[0].AMOUNT);
                        if (data.d[0].APPROVED == "N") {
                            $("#uniform-ContentPlaceHolder1_RadioButtonApproval_0 span").parent().find('span').addClass("checked");
                            $("#uniform-ContentPlaceHolder1_RadioButtonApproval_1 span").parent().find('span').removeClass("checked");
                        } else if (data.d[0].APPROVED == "Y") {
                            $("#uniform-ContentPlaceHolder1_RadioButtonApproval_0 span").parent().find('span').removeClass("checked");
                            $("#uniform-ContentPlaceHolder1_RadioButtonApproval_1 span").parent().find('span').addClass("checked");

                        }

                        if (data.d[0].COLLECTED == "N") {
                            $("#uniform-ContentPlaceHolder1_RadioButtonCollected_1 span").parent().find('span').addClass("checked");
                            $("#uniform-ContentPlaceHolder1_RadioButtonCollected_0 span").parent().find('span').removeClass("checked");
                        } else if (data.d[0].COLLECTED == "Y") {
                            $("#uniform-ContentPlaceHolder1_RadioButtonCollected_0 span").parent().find('span').addClass("checked");
                            $("#uniform-ContentPlaceHolder1_RadioButtonCollected_1 span").parent().find('span').removeClass("checked");

                        }

                        if (data.d[0].ADD_PERS == "N") {
                            $("#uniform-RadioButtonAdd10_1 span").parent().find('span').addClass("checked");
                            $("#uniform-RadioButtonAdd10_0 span").parent().find('span').removeClass("checked");
                            $('#Total').val("");
                        } else if (data.d[0].ADD_PERS == "Y") {
                            $("#uniform-RadioButtonAdd10_0").parent().find('span').addClass("checked");
                            $("#uniform-RadioButtonAdd10_1 span").parent().find('span').removeClass("checked");
                            var a = +$("#RequestedAmount").val() / 100 * 10;
                            var b = +$("#RequestedAmount").val();
                            var total = a + b;
                            $('#Total').val(Math.round(parseFloat(total)));

                        }

                        $("#createby").val(data.d[0].CREATED_BY);
                        $("#createdate").val(data.d[0].CREATED_DATE);
                        $("#TextBox21").val(data.d[0].TREAT_DESC);
                        $("#dropgender").val(data.d[0].SESSION_NO);
                        $("#CollectedDate").val(data.d[0].COLLECTED_DATE);
                        $("#ApprovedDate").val(data.d[0].APPROVED_DATE);
                        $("#Updateby").val(data.d[0].UPDATED_BY);
                        $("#Updatedate").val(data.d[0].UPDATED_DATE);

                        $("#HDDID").val(data.d[0].PT_SEQ);



                    }
                });

        }

        function OpenPatients() {
            window.open("../Appointment/QuickSearch.aspx", "AM", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=530, width=900");
        }


        function PrintRequest() {
            window.open("../../ReportViewer.aspx?type=CashierPrintRequest&R_No=" + $("#RequestNo").val()
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }
        function PrintBillRequest() {
            window.open("../../ReportViewer.aspx?type=CashierPrintBillRequest&R_No=" + $("#RequestNo").val()
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }


    </script>

    <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                            <header role="heading">
                                <asp:Label ID="Label4" runat="server" Text="Funder Request"></asp:Label>
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer dataTables_wrapper form-inline">
                                    <fieldset>
                                        <div class="control-group">
                                            <asp:Label ID="Label2" class="control-label" runat="server" Text="Request No"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="RequestNo" ClientIDMode="Static" runat="server" Enabled="false" required="required" CssClass="span2"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label9" CssClass="control-label" Style="font-weight: bold;" runat="server" Text="File No"></asp:Label>
                                            <asp:Label ID="Label10" CssClass="control-label" Style="font-weight: bold; margin-left: 175px; margin-right: 700px;" runat="server" Text="Name Patient"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txt_FileNo" AutoCompleteType="Disabled" ClientIDMode="Static" required="required" runat="server" CssClass="span2 txt_FileNo allownumericwithoutdecimal"></asp:TextBox>
                                                <asp:TextBox ID="txt_PatientName" AutoCompleteType="Disabled" runat="server" CssClass="span4 txt_PatientName"></asp:TextBox>
                                                <img src="../img/amchart/btn.png" id="btn_Patients" onclick="OpenPatients();" />
                                                <input id="NEW" onclick="SearchFunder();return false;" runat="server" class="btn medium btn-danger" value="Search Funder" type="button" />
                                            </div>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label7" CssClass="control-label" runat="server" Text="Funder"></asp:Label>
                                            <div class="controls">
                                                <asp:DropDownList ID="DropFunder" ClientIDMode="Static" CssClass="span6" runat="server">
                                                </asp:DropDownList>
                                            </div>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label1" class="control-label" runat="server" Text="Requested Amount"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="RequestedAmount" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server" required="required" class="span2 allownumericwithoutdecimal"></asp:TextBox>
                                                <span style="color: red">K.D</span>
                                                <asp:RadioButtonList ID="RadioButtonAdd10" ClientIDMode="Static" runat="server" RepeatDirection="Horizontal" CssClass="funder">
                                                    <asp:ListItem Value="Y" style="color: blue;" Text="Add 10%"></asp:ListItem>
                                                    <asp:ListItem Value="N" Selected="True" style="color: red" Text="Don't Add 10%"></asp:ListItem>
                                                </asp:RadioButtonList>

                                                <asp:TextBox ID="Total" ClientIDMode="Static" AutoCompleteType="Disabled" Enabled="false" runat="server" Style="width: 125px" CssClass="ToT"></asp:TextBox>

                                            </div>
                                        </div>

                                        <%-- <div class="control-group">
                                            <asp:Label ID="Label3" class="control-label" runat="server" Text="Purchase Order No"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="PurchaseOrderNo" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server" required="required" class="span6 allownumericwithoutdecimal"></asp:TextBox>
                                            </div>
                                        </div>--%>

                                        <div class="control-group">
                                            <div class="controls" style="font-weight: bold;">
                                                Treatments
                                               <br />
                                                <asp:TextBox ID="TextBox21" TextMode="MultiLine" CssClass="TextBox21" ClientIDMode="Static" AutoCompleteType="Disabled" runat="server"></asp:TextBox><br />
                                                <br />
                                            </div>
                                        </div>

                                        <div class="control-group">
                                            <asp:Button ID="Button1" runat="server" Style="margin-top: 6px; color: black; font-weight: bold; width: 80px; font-size: 14px;" ClientIDMode="Static" Text="عصب 1" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button2" runat="server" Style="margin-top: 6px; color: black; font-weight: bold; width: 80px; font-size: 14px;" ClientIDMode="Static" Text="عصب 2" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button3" runat="server" Style="margin-top: 6px; color: black; font-weight: bold; width: 80px; font-size: 14px;" ClientIDMode="Static" Text="عصب 3" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button4" runat="server" Style="margin-top: 6px; color: yellow; font-weight: bold; width: 80px; font-size: 14px; background: #ff4e26;" ClientIDMode="Static" Text="زراعة 1" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button5" runat="server" Style="margin-top: 6px; color: yellow; font-weight: bold; width: 80px; font-size: 14px; background: #ff4e26;" ClientIDMode="Static" Text="زراعة 2" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button6" runat="server" Style="margin-top: 6px; color: yellow; font-weight: bold; width: 80px; font-size: 14px; background: #ff4e26;" ClientIDMode="Static" Text="زراعة 3" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button7" runat="server" Style="margin-top: 6px; color: blue; font-weight: bold; width: 80px; font-size: 14px; background: #ff3102;" ClientIDMode="Static" Text="حشوات 1" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button8" runat="server" Style="margin-top: 6px; color: blue; font-weight: bold; width: 80px; font-size: 14px; background: #ff3102;" ClientIDMode="Static" Text="حشوات 2" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button9" runat="server" Style="margin-top: 6px; color: blue; font-weight: bold; width: 80px; font-size: 14px; background: #ff3102;" ClientIDMode="Static" Text="حشوات 3" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button10" runat="server" Style="margin-top: 6px; color: white; font-weight: bold; width: 80px; font-size: 14px; background: green;" ClientIDMode="Static" Text="خلع 1" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button11" runat="server" Style="margin-top: 6px; color: white; font-weight: bold; width: 80px; font-size: 14px; background: green;" ClientIDMode="Static" Text="خلع 2" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button12" runat="server" Style="margin-top: 6px; color: blue; font-weight: bold; width: 80px; font-size: 14px; background: yellow;" ClientIDMode="Static" Text="جراحة 1" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button13" runat="server" Style="margin-top: 6px; color: blue; font-weight: bold; width: 80px; font-size: 14px; background: yellow;" ClientIDMode="Static" Text="جراحة 2" CssClass="btn  btn-small" />
                                            <asp:Button ID="Button14" runat="server" Style="margin-top: 6px; color: blue; font-weight: bold; width: 80px; font-size: 14px; background: yellow;" ClientIDMode="Static" Text="جراحة 3" CssClass="btn  btn-small" />

                                        </div>

                                        <div class="control-group">
                                            <div class="controls" style="font-weight: bold;">
                                                Session No &nbsp;&nbsp
                                               
                                                <asp:DropDownList ID="dropgender" ClientIDMode="Static" runat="server" CssClass="span4" Style="color: #ff3535; font-size: 15px;">
                                                    <asp:ListItem Value="1" Text="جلسة 1"></asp:ListItem>
                                                    <asp:ListItem Value="2" Text="جلسة 2"></asp:ListItem>
                                                    <asp:ListItem Value="3" Text="جلسة 3"></asp:ListItem>
                                                    <asp:ListItem Value="4" Text="جلسة 4"></asp:ListItem>
                                                    <asp:ListItem Value="5" Text="جلسة 5"></asp:ListItem>
                                                    <asp:ListItem Value="6" Text="جلسة 6"></asp:ListItem>
                                                    <asp:ListItem Value="7" Text="جلسة 7"></asp:ListItem>
                                                    <asp:ListItem Value="8" Text="جلسة 8"></asp:ListItem>
                                                    <asp:ListItem Value="9" Text="جلسة 9"></asp:ListItem>
                                                    <asp:ListItem Value="10" Text="جلسة 10"></asp:ListItem>
                                                    <asp:ListItem Value="11" Text="جلسة 11"></asp:ListItem>
                                                    <asp:ListItem Value="12" Text="جلسة 12"></asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>

                                        <div class="control-group" style="width: 100%;">
                                            <fieldset style="width: 30%; float: left; border: 2px solid red; margin-right: 20px;">
                                                <legend>
                                                    <asp:Label ID="Label5" CssClass="control-label" for="input01" runat="server" Text="Approval"></asp:Label></legend>
                                                <div class="controls">
                                                    <asp:RadioButtonList ID="RadioButtonApproval" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="N" Enabled="false" Selected="True" Text="Waiting Approve"></asp:ListItem>
                                                        <asp:ListItem Value="Y" Enabled="false" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="3" Enabled="false" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>
                                                </div>
                                            </fieldset>
                                            <fieldset style="width: 30%; border: 2px solid red;">
                                                <legend>
                                                    <asp:Label ID="Label8" CssClass="control-label" for="input01" runat="server" Text="Collected"></asp:Label></legend>
                                                <div class="controls">
                                                    <asp:RadioButtonList ID="RadioButtonCollected" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" Enabled="false" Text="Yes"></asp:ListItem>
                                                        <asp:ListItem Value="N" Enabled="false" Selected="True" Text="No"></asp:ListItem>
                                                    </asp:RadioButtonList>
                                                </div>
                                            </fieldset>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label6" class="control-label" runat="server" Text="Approved Date" Style="margin-right: 230px;"></asp:Label>
                                            <asp:Label ID="Label16" class="control-label" runat="server" Text="Collected Date"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="ApprovedDate" ClientIDMode="Static" runat="server" ReadOnly="true" required="required" class="span3"></asp:TextBox>
                                                <asp:TextBox ID="CollectedDate" ClientIDMode="Static" runat="server" ReadOnly="true" required="required" CssClass="span3"></asp:TextBox>
                                            </div>
                                        </div>


                                        <div class="control-group">

                                            <asp:Label ID="Label12" class="control-label" runat="server" Text="Create by" Style="margin-right: 155px;"></asp:Label>
                                            <asp:Label ID="Label13" class="control-label" runat="server" Text="Create date" Style="margin-right: 145px;"></asp:Label>

                                            <asp:Label ID="Label14" class="control-label" runat="server" Text="Update by" Style="margin-right: 145px;"></asp:Label>
                                            <asp:Label ID="Label15" class="control-label" runat="server" Text="Update date"></asp:Label>
                                            <div class="controls">

                                                <asp:TextBox ID="createby" runat="server" ClientIDMode="Static" ReadOnly="true" required="required" CssClass="span2"></asp:TextBox>
                                                <asp:TextBox ID="createdate" runat="server" ClientIDMode="Static" ReadOnly="true" required="required" CssClass="span2"></asp:TextBox>

                                                <asp:TextBox ID="Updateby" ClientIDMode="Static" runat="server" ReadOnly="true" required="required" CssClass="span2"></asp:TextBox>
                                                <asp:TextBox ID="Updatedate" ClientIDMode="Static" runat="server" ReadOnly="true" required="required" CssClass="span2"></asp:TextBox>

                                            </div>
                                        </div>




                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <asp:HiddenField ID="HDDID" ClientIDMode="Static" runat="server" />

                                            <asp:Button ID="FunderRequest1" ClientIDMode="Static" runat="server" Text="Save" Style="margin-right: 900px;" class="btn medium btn-primary" OnClick="FunderRequest1_Click" />
                                            <a class="marginBut">
                                                <img src="../img/PDF1.png" onclick="PrintRequest()" title="Print Requests" /></a>
                                            <a class="marginBut">
                                                <img src="../img/PDF1.png" onclick="PrintBillRequest()" title="Bill Requests" /></a>
                                            <a class="marginBut">
                                                <img src="../img/PDF1.png" onclick="FunderRequests()" title="Funder Requests" /></a>
                                        </asp:Panel>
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
