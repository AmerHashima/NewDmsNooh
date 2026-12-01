<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="InsuranceCompanies_popup.aspx.cs" Inherits="NEWDMS.Billing.InsuranceCompanies_popup" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

 


    <script type="text/javascript">
       
        $(document).ready(function () {
            GetAllInsCompany();

            $("#SearchBill").on("keyup", function () {
                var value = $(this).val().toLowerCase();
                $("#table_Patients tbody tr").filter(function () {
                    $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1)
                });
            });
        });

        function GetAllInsCompany() {
            $.ajax(
                {
                    type: "POST",
                    url: "InsuranceCompanies_popup.aspx/GetAllInsCompany",
                    data: '{}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#table_Patients").empty();
                        $("#table_Patients").append(
                            '<tr>' +
                            '<th>Code</th>' +
                            '<th>Category</th>' +
                            '<th>Arabic Name</th>' +
                            '<th>English Name</th>' +
                            '<th>Need Approve</th>' +
                            '<th>Default Discount</th>' +
                            '<th>COLLECTED RATE</th>' +
                            '</tr>'
                        );
                        for (var i = 0; i < data.d.length; i++) {
                            $("#table_Patients").append(
                                '<tr style="cursor: pointer;" id="' + data.d[i].ID + '" onclick="ClickCompanyID(this);">' +
                                '<td>' + data.d[i].ID + '</td>' +
                                '<td>' + data.d[i].category + '</td>' +
                                '<td>' + data.d[i].name_ar + '</td>' +
                                '<td>' + data.d[i].name_en + '</td>' +
                                '<td>' + data.d[i].needApprove + '</td>' +
                                '<td>' + data.d[i].default_discount + '</td>' +
                                '<td>' + data.d[i].COLLECTED_RATE + '</td>' +
                                '</tr>'
                            );
                        }
                    }
                });
        }

        function ClickCompanyID(tr) {
            var CompanyID = $(tr).children('td')[0].innerHTML;
          //  var category = $(tr).children('td')[1].innerHTML;
            var nameAr = $(tr).children('td')[2].innerHTML;
            var nameEn = $(tr).children('td')[3].innerHTML;
            var defaultdiscount = $(tr).children('td')[5].innerHTML;
            var COLLECTED_RATE = $(tr).children('td')[6].innerHTML;


            opener.ChangeCompanyID(CompanyID, nameAr, nameEn, defaultdiscount, COLLECTED_RATE);
            window.close();
        }
    </script>


    <br /><br />
    
    
    <div class="row-fluid">
        <article class="span12 sortable-grid ui-sortable">
            <div class="jarviswidget jarviswidget-sortable">
                <header role="heading">
    <asp:TextBox ID="SearchBill" ClientIDMode="Static" AutoCompleteType="Disabled" autofocus="" placeholder="Search" runat="server" CssClass="" Style="height: 20px; border: 2px solid gray; font-size: 20px;"></asp:TextBox>
                </header>
                <!-- wrap div -->
                
                <div class="inner-spacer">
                    <div id="dtable_wrapper" class="dataTables_wrapper form-inline" role="grid">
                        <table id="table_Patients" style="width: 100%" class="table table-bordered table-striped ">
                        </table>
                    </div>

                </div>


            </div>
        </article>
    </div>
</asp:Content>
