<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="SMSCustom.aspx.cs" Inherits="NEWDMS.Appointment.SMSCustom" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<script>
        $(document).ready(function () {

            $("#TextBox1").val(getQuerystring('mobile'));
            $("#FileNo").val(getQuerystring('FileNumber'));

           

            $("#Button2").click(function () {
                $("#TextBox2").val("");
            });
            $("#Button3").click(function () {
                $("#TextBox2").val("نود تأكيد موعدك اليوم");
            });

            $("#Button4").click(function () {
                $("#TextBox2").val("عزيزنا العميل سيتم تأجيل موعدك اليوم لأن الطبيب المعالج في اجازة");
            });

            $("#Button5").click(function () {
                $("#TextBox2").val("عزيزنا العميل سيتم تأجيل موعد اليوم نظرا لعدم جاهزية تركيبات المختبر");
            });


            $('#FileNo').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    GetpatientsName($('#FileNo').val());
                    return false;
                }
            });
            
        });


        function GetpatientsName(fileNo) {
            $.ajax(
                       {
                           type: "POST",
                           url: "SMSCustom.aspx/GetpatientsName",
                           data: '{"fileNo":"' + fileNo + '"}',
                           contentType: "application/json",
                           dataType: "json",
                           async: false,
                           success: function (data) {
                             
                               $("#FileNo").val(data.d[0].fileNo);
                               $("#TextBox1").val(data.d[0].mobile);
                           }
                       });
        }


        function QuickSearch() {
            window.open("QuickSearch.aspx", "ARe", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=530, width=900");

        }

        function ChangePatient(fileNo) {
            $("#FileNo").val(fileNo);
            GetpatientsName(fileNo);
        }

    </script>

    <div class="row-fluid">
        <article class="span12 sortable-grid ui-sortable">
            <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                <header role="heading">
                </header>
                <!-- wrap div -->
                <div class="inner-spacer" style="background: antiquewhite;">

                    <div class="control-group">
                    <div class="controls" style="font-weight: bold;">
                     Patient File No: <br />
                    <asp:TextBox ID="FileNo" ClientIDMode="Static" required="required" runat="server"></asp:TextBox>
                     <img src="../img/amchart/btn.png" id="btn_Patients" onclick="QuickSearch();return false;" />
                    </div>

                    <div class="controls" style="font-weight: bold;">
                     Mobile Number: <br />
                    <asp:TextBox ID="TextBox1" ClientIDMode="Static" required="required"  runat="server"></asp:TextBox>
                   
                    </div>
                    </div>
                   
                    <div class="control-group">
                    <div class="controls" style="font-weight: bold;">
                    Send Only Arabic SMS Message <br />
                        <asp:TextBox ID="TextBox2" ClientIDMode="Static" AutoCompleteType="Disabled" runat="server" style="width: 450px; height: 80px; font-size:17px;direction:rtl"></asp:TextBox><br /><br />
                    </div>
                    </div>

                     <div class="control-group">
                    <div class="controls">
                    <asp:Button ID="Button1" runat="server" Text="Send" OnClick="Button1_Click" />

                        <br />
                        <asp:Button ID="Button2" runat="server" Style="margin-top: 6px; color: black; font-weight: bold; width: 160px;font-size: 14px;" ClientIDMode="Static" Text="EMPTY" CssClass="btn  btn-small" />
                        <asp:Button ID="Button3" runat="server" Style="margin-top: 6px; color: black; font-weight: bold; width: 160px;font-size: 14px;" ClientIDMode="Static" Text="CONFIRMATION" CssClass="btn  btn-small" />
                        <asp:Button ID="Button4" runat="server" Style="margin-top: 6px; color: black; font-weight: bold; width: 160px;font-size: 14px;" ClientIDMode="Static" Text="DENTIST VACATION" CssClass="btn  btn-small" />
                        <asp:Button ID="Button5" runat="server" Style="margin-top: 6px; color: black; font-weight: bold; width: 160px;font-size: 14px;" ClientIDMode="Static" Text="LAB NOT READY" CssClass="btn  btn-small" />

                    </div>
                    </div>
                    <asp:Label ID="lbl_Msg" ForeColor="Red" runat="server" Text=""></asp:Label>
                </div>
            </div>
        </article>

    </div>
</asp:Content>
