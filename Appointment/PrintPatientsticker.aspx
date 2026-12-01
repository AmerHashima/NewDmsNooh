<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="PrintPatientsticker.aspx.cs" Inherits="NEWDMS.Appointment.PrintPatientsticker" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <style>
       body {
                   background: antiquewhite;
        }
       

    </style>
    <script>


        $(document).ready(function () {
            GetPatientNameByFileNo()
        });

        function GetPatientNameByFileNo() {
            $.ajax({
                type: "POST",
                url: "PrintPatientsticker.aspx/GetPatientNameByFileNo",
                data: '{"fileNo":"' + GetParameterByName('PatientID') + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $(".txtfileno").append(data.d[0].fileNo);
                    $("#en_name").append(data.d[0].name_en);
                    $("#txtcivilid").append(data.d[0].civilid);
                   

                   
                }
            });
        }

        function myFunction() {
            window.print();
        }

    </script>

    <table style="background: white;">
        <tr>
            <td style="text-align:center;font-size:12px"> File NO: <span class="txtfileno"></span></td>
        </tr>
        <tr>
            <td style="text-align:center;font-size:11px"><span id="en_name"></span></td>
        </tr>
        <tr>
            <td style="text-align:center;font-size:12px"> CIVIL: <span id="txtcivilid"></span></td>
        </tr>
        <tr>
            <td>
                <button onclick="myFunction();return false;" id="invoice-print" class="btn medium">
                    <i class="cus-printer"></i>Print Barcode
                 </button>
            </td>
        </tr>
    </table>

</asp:Content>
