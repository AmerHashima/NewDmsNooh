<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Patient_Tablet_register.aspx.cs" Inherits="NEWDMS.Appointment.Patient_Tablet_register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">



    <script src="../js/ipad/jquery.signature/jquery.signature.js"></script>
    <script src="../js/ipad/jquery.ui.touch-punch.js"></script>
    <script type="text/javascript" src="../js/ipad/signature_pad.min2.js"></script>

    <script type="text/javascript">
        $(function () {

            $("#datemasked").attr("readonly", true);

            document.getElementById('txtcivilid').addEventListener('change', function () {

                var yy = this.value.substr(1, 2);
                var mm = this.value.substr(3, 2);
                var dd = this.value.substr(5, 2);
                var yys = $("#txtcivilid").val().slice(0, 1);
                if (yys == 2) {
                    document.getElementById('datemasked').value = dd + "/" + mm + "/19" + yy;
                } else {
                    document.getElementById('datemasked').value = dd + "/" + mm + "/20" + yy;
                }

                if ($("#txtcivilid").val() == "0" || $("#txtcivilid").val() == "00" || $("#txtcivilid").val() == "000" || $("#txtcivilid").val() == "0000" || $("#txtcivilid").val() == "00000") {
                    document.getElementById('datemasked').value = "";
                }


            });

            document.getElementById('txtcivilid').addEventListener('keyup', function () {
                var yy = this.value.substr(1, 2);
                var mm = this.value.substr(3, 2);
                var dd = this.value.substr(5, 2);
                var yys = $("#txtcivilid").val().slice(0, 1);
                if (yys == 2) {
                    document.getElementById('datemasked').value = dd + "/" + mm + "/19" + yy;
                } else {
                    document.getElementById('datemasked').value = dd + "/" + mm + "/20" + yy;
                }

                if ($("#txtcivilid").val() == "0" || $("#txtcivilid").val() == "00" || $("#txtcivilid").val() == "000" || $("#txtcivilid").val() == "0000" || $("#txtcivilid").val() == "00000") {
                    document.getElementById('datemasked').value = "";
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
            // save button
            //  var saveButton = wrapper.querySelector("[data-action=save]");

            // Adjust canvas coordinate space taking into account pixel ratio,
            // to make it look crisp on mobile devices.
            // This also causes canvas to be cleared.
            function resizeCanvas() {
                // When zoomed out to less than 100%, for some very strange reason,
                // some browsers report devicePixelRatio as less than 1
                // and only part of the canvas is cleared then.
                var ratio = Math.max(window.devicePixelRatio || 1, 1);

                // This part causes the canvas to be cleared
                canvas.width = canvas.offsetWidth * ratio;
                canvas.height = canvas.offsetHeight * ratio;
                canvas.getContext("2d").scale(ratio, ratio);
                // that the state of this library is consistent with visual state of the canvas, you
                // have to clear it manually.
                signaturePad.clear();
            }

            // On mobile devices it might make more sense to listen to orientation change,
            // rather than window resize events.
            window.onresize = resizeCanvas;
            resizeCanvas();


            $("#SavePatientTablet").click(function () {
                var aa = document.getElementById("signature64").value = signaturePad.toDataURL();
                $('#signature64').val(aa);
            });


        });



    </script>

    <style type="text/css">
        #signature {
            width: 300px;
            height: 150px;
            border: 1px solid;
            background-color: white;
        }


        canvas {
            width: 300px;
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


    <asp:HiddenField ID="Confirm" ClientIDMode="Static" runat="server" Value="N" />
    <div class="row-fluid" style="margin-top: 30px;">
        <article class="span12">

            <!-- wrap div -->
            <div class="inner-spacer widget-content-padding" style="padding: 0px;">
                <div id="tabs">
                    <ul id="myTab" class="nav nav-tabs default-tabs" style="margin-left: 0px; margin-right: 0px;">
                        <li class="active">

                            <a href="#tabs-1" data-toggle="tab">
                                <asp:Label ID="Label28" runat="server" Text="Personal Information" Style="font-weight: bold; color: #ff4900; font-size: 15px;"></asp:Label>
                            </a>
                        </li>

                        <li>

                            <asp:HyperLink ID="HyperLink3" ClientIDMode="Static" runat="server" NavigateUrl="~/Appointment/UploadDocTable.aspx" Target="_blank">
                             <strong style="color: blue; font-weight: bold"> PATIENT DOCUMENTS</strong>
                            </asp:HyperLink>

                           <%-- <a href="UploadDocTable.aspx" data-toggle="tab" style="color: blue; font-weight: bold">
                                <asp:Label ID="Label18" runat="server" Text="PATIENT DOCUMENTS"></asp:Label>
                            </a>--%>
                        </li>

                    </ul>


                    <div id="myTabContent" class="tab-content" style="margin-top: -20px;">

                        <div class="tab-pane fade in active" id="tabs-1">

                            <div class="inner-spacer">
                                <fieldset>

                                    <div class="well span6 dataTables_wrapper form-inline" style="background: #ffe0e0; padding: 10px; height: 580px;">
                                        <table width="100%">
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label3" class="control-label" runat="server" Text="Arabic Name"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="ar_name" autofocus="" runat="server" autocomplete="off" ClientIDMode="Static" Style="direction: rtl; font-size: 15px;" required="required" class="span12"></asp:TextBox></td>
                                                <td>
                                                    <asp:Label ID="Label4" class="control-label" runat="server" Text="الاسم بالعربى"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label2" class="control-label" runat="server" Text="English Name"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="en_name" runat="server" autocomplete="off" ClientIDMode="Static" Style="font-size: 15px;" required="required" class="span12"></asp:TextBox></td>
                                                <td>
                                                    <asp:Label ID="Label9" class="control-label" runat="server" Text="الاسم بالانجليزية"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label1" class="control-label" runat="server" Text="Civil ID"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="txtcivilid" autocomplete="off" MaxLength="12" runat="server" required="required" ClientIDMode="Static" class="span12 allownumericwithoutdecimal"></asp:TextBox></td>
                                                <td>
                                                    <asp:Label ID="Label10" class="control-label" runat="server" Text="الرقم المدنى"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label30" class="control-label" runat="server" Text="Birth Date"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="datemasked" ClientIDMode="Static" runat="server" class="span12"></asp:TextBox></td>
                                                <td>
                                                    <asp:Label ID="Label14" class="control-label" runat="server" Text="تاريخ الميلاد"></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label15" class="control-label" runat="server" Text="Nationality"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="DropNationality" required="" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff3535; font-size: 15px;"></asp:DropDownList></td>
                                                <td>
                                                    <asp:Label ID="Label21" class="control-label" runat="server" Text="الجنسية"></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label5" class="control-label" runat="server" Text="Gender"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="dropgender" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff3535; font-size: 15px;">
                                                        <asp:ListItem Value="M" Text="Male"></asp:ListItem>
                                                        <asp:ListItem Value="MK" Text="Male Child"></asp:ListItem>
                                                        <asp:ListItem Value="F" Text="Female"></asp:ListItem>
                                                        <asp:ListItem Value="FK" Text="Female child"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td>
                                                    <asp:Label ID="Label31" class="control-label" runat="server" Text="الجنس"></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label13" class="control-label" runat="server" Text="Status"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="dropmaritalstatus" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff3535; font-size: 15px;">
                                                        <asp:ListItem Value="S" Selected="True" Text="Single"></asp:ListItem>
                                                        <asp:ListItem Value="M" Text="Married"></asp:ListItem>
                                                        <asp:ListItem Value="W" Text="Widowed"></asp:ListItem>
                                                        <asp:ListItem Value="D" Text="Divorce"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td>
                                                    <asp:Label ID="Label32" class="control-label" runat="server" Text="الحالة الاجتماعية"></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label7" class="control-label" runat="server" Text="Mobile"></asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="txtmob1" Style="height: 35px;" MaxLength="8" autocomplete="off" ClientIDMode="Static" required="required" runat="server" class="span12 allownumericwithoutdecimal"></asp:TextBox></td>
                                                <td>
                                                    <asp:Label ID="Label33" class="control-label" runat="server" Text="رقم الجوال"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label6" class="control-label" runat="server" Text="Source"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="dropsource" required="" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff3535; font-size: 15px;"></asp:DropDownList></td>
                                                <td>
                                                    <asp:Label ID="Label8" class="control-label" runat="server" Text="من اين تعرفت علينا"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label34" class="control-label" runat="server" Text="Blood Type"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="BLOODTYPE" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff3535; font-size: 15px;">
                                                        <asp:ListItem Value="" Selected="True" Text=""></asp:ListItem>
                                                        <asp:ListItem Value="A+" Text="A+"></asp:ListItem>
                                                        <asp:ListItem Value="A-" Text="A-"></asp:ListItem>
                                                        <asp:ListItem Value="B" Text="B+"></asp:ListItem>
                                                        <asp:ListItem Value="AB+" Text="AB+"></asp:ListItem>
                                                        <asp:ListItem Value="AB-" Text="AB-"></asp:ListItem>
                                                        <asp:ListItem Value="O+" Text="O+"></asp:ListItem>
                                                        <asp:ListItem Value="O-" Text="O-"></asp:ListItem>
                                                    </asp:DropDownList></td>
                                                <td>
                                                    <asp:Label ID="Label35" class="control-label" runat="server" Text="فصيلة الدم"></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label19" class="control-label" runat="server" Text="State"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="dropState" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff3535; font-size: 15px;"></asp:DropDownList></td>
                                                <td>
                                                    <asp:Label ID="Label11" class="control-label" runat="server" Text="المحافظة"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label20" class="control-label" runat="server" Text="Area"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="dropArea" required="" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff3535; font-size: 15px;">
                                                        <asp:ListItem Text="SELECT" Value=""></asp:ListItem>
                                                    </asp:DropDownList></td>
                                                <td>
                                                    <asp:Label ID="Label12" class="control-label" runat="server" Text="المنطقة"></asp:Label></td>
                                            </tr>


                                            <tr>
                                                <td style="font-size: 12px; color: black;">
                                                    <asp:Label ID="Label55" class="control-label" runat="server" Text="Signature"></asp:Label></td>
                                                <td>
                                                    <div id="signature"></div>
                                                    <asp:TextBox ID="signature64" TextMode="MultiLine" ClientIDMode="Static" runat="server" Style="display: none"></asp:TextBox>
                                                </td>
                                                <td style="font-size: 12px; color: black;">
                                                    <div style="clear: both;">
                                                        <button id="clear">Clear</button></div>
                                                </td>
                                            </tr>


                                        </table>

                                    </div>


                                    <div class="well span6 dataTables_wrapper form-inline" style="background: #ffe0e0; padding: 10px; height: 580px;">
                                        <table width="100%">
                                            <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label16" class="" runat="server" Text="Have you Ever been admitted to hospital"></asp:Label></td>
                                                <td>

                                                    <asp:DropDownList ID="R1s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label17" class="" runat="server" Text="هل سبق ان دخلت المستشفى"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label24" class="" runat="server" Text="Heart Disease Problem"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="R2s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label25" class="" runat="server" Text="امراض القلب"></asp:Label></td>
                                            </tr>
                                            <tr>

                                                <td style="color: black;">
                                                    <asp:Label ID="Label26" class="" runat="server" Text="Kindey Problems"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="R3s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label27" class="" runat="server" Text="مشاكل فى الكلى"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label29" class="" runat="server" Text="Liver Problems"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="R4s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label36" class="" runat="server" Text="مشاكل فى الكبد"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label37" class="" runat="server" Text="lungs problems"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="R5s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label38" class="" runat="server" Text="امراض فى الرئة"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label39" class="" runat="server" Text="Asthama"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="R6s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label40" class="" runat="server" Text="الربو"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label41" class="" runat="server" Text="Allergic to Medcine"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="R7s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label42" class="" runat="server" Text="حساسية لاحد الادوية"></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label43" class="" runat="server" Text="Diabetic"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="R8s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label44" class="" runat="server" Text="مرض السكر"></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label45" class="" runat="server" Text="Prolong bleeding"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="R9s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label46" class="" runat="server" Text="النزيف بكثرة عند الجرح"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label47" class="" runat="server" Text="Blood Disease"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="R10s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label48" class="" runat="server" Text="مرض بالدم يسبب النزيف"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label49" class="" runat="server" Text="Blood Pressure"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="R11s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label50" class="" runat="server" Text="مرض ضغط الدم"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label51" class="" runat="server" Text="Take any medcine"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="R12s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>

                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label52" class="" runat="server" Text="هل تاخذ ادوية للضغط"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label53" class="" runat="server" Text="Pregnant"></asp:Label></td>
                                                <td>
                                                    <asp:DropDownList ID="R13s" ClientIDMode="Static" runat="server" CssClass="span12" Style="color: #ff00c8; font-weight: bold;">
                                                        <asp:ListItem Text="No" Value="N"></asp:ListItem>
                                                        <asp:ListItem Text="Yes" Value="Y"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label54" class="" runat="server" Text="هل انت حامل"></asp:Label></td>
                                            </tr>

                                             <tr>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label18" class="" runat="server" Text="If you have another disease </br> Or if you take medication, please state the name"></asp:Label></td>
                                                <td>
                                                    <textarea id="txtTother_problem" runat="server" class="span12 uniform" style="color: black; font-size: 18px; margin-left: 0px;" rows="3"></textarea>
                                                </td>
                                                <td style="color: black;">
                                                    <asp:Label ID="Label22" class="" runat="server" Text="اذا كان لديك مرض اخر </br>او اذا تاخذ دواء من فضلك ذكر الاسم "></asp:Label></td>
                                            </tr>



                                        </table>
                                        <br />
                                        <p style="text-align: center; color: black">if i have any changes in my health after signing this document, i will inform you</p>
                                        <p style="text-align: center; color: black">اذا كان هناك اى تغيير فى حالتى الصحية بعد هذا التاريخ فاننى سوف ابلغكم</p>

                                    </div>

                                </fieldset>


                            </div>
                        </div>


                    </div>
                </div>
            </div>
        </article>
    </div>


    <asp:Panel ID="FunPan" runat="server" CssClass="form-actions" Style="background: white;">




        <asp:Button ToolTip="4" data-action="save" ID="SavePatientTablet" ClientIDMode="Static" runat="server" Text="Save A File" class="btn medium btn-primary" OnClick="SavePatientTablet_Click" />


        <asp:HiddenField ID="HDDID" ClientIDMode="Static" runat="server" />
    </asp:Panel>






</asp:Content>
