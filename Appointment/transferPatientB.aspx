<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="transferPatientB.aspx.cs" Inherits="NEWDMS.Appointment.transferPatientB" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <script>
         $(document).ready(function () {

             $('.txtfileno').bind("keydown", function (e) {
                 if (e.which == 13) {
                     e.preventDefault();
                     GetpatientsName($('.txtfileno').val());
                     return false;
                 }
             });

         });


         function GetpatientsName(fileNo) {
             $.ajax(
                 {
                     type: "POST",
                     url: "transferPatientB.aspx/GetpatientsName",
                     data: '{"fileNo":"' + fileNo + '"}',
                     contentType: "application/json",
                     dataType: "json",
                     async: false,
                     success: function (data) {
                         var d = new Date();
                         var strDate = d.getDate() + "/" + (d.getMonth() + 1) + "/" + d.getFullYear();
                         $("#txt_PatientName").val(data.d[0].name_en);
                         $("#SenderBranch").val(data.d[0].BrancName);
                         $("#DestinationBranch").val('<%=Session["UserBranchName"]%>');
                        $("#transferDate").val(strDate);
                        $("#transferBy").val('<%=Session["Uname"]%>');
                        $("#Paid").val(data.d[0].paid_done);

                        $("#SenderBranchhide").val(data.d[0].BRANCH_NO);
                    }
                });
         }


         function OpenPatients() {
             window.open("QuickSearch.aspx", "ARI", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=530, width=900");
         }



         function ChangePatient(fileNo) {
             $('.txtfileno').val(fileNo);
             GetpatientsName(fileNo);
         }

     </script>
    
    <asp:HiddenField ID="SenderBranchhide" runat="server" ClientIDMode="Static" />

    <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                            <header role="heading">
                                Transfer Patient Branch
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <div class="control-group">
                                            <asp:Label ID="Label4" CssClass="control-label" runat="server" Text="File No "></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtfileno" autofocus="" ClientIDMode="Static" autocomplete="off" runat="server" CssClass="txtfileno allownumericwithoutdecimal span3"></asp:TextBox>
                                                <asp:TextBox ID="txt_PatientName" runat="server" ClientIDMode="Static" AutoCompleteType="Disabled" CssClass="span5" Style="margin-left: 0px; font-size: 15px; font-weight: bold; color: #000080"></asp:TextBox>
                                                <img src="/img/amchart/btn.png" id="btn_Patients" style="margin-top: -10px;" onclick="OpenPatients();" />
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label2" CssClass="control-label" runat="server" Text="Sender Branch"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="SenderBranch" autocomplete="off" style="color:red" ClientIDMode="Static" runat="server"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label1" CssClass="control-label" runat="server" Text="Destination Branch"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="DestinationBranch" autocomplete="off" style="color: blue" ClientIDMode="Static" runat="server"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label13" CssClass="control-label" runat="server" Text="transfer Date"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="transferDate" autocomplete="off" ClientIDMode="Static" runat="server"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label3" CssClass="control-label" runat="server" Text="transfer By"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="transferBy" autocomplete="off" ClientIDMode="Static" runat="server"></asp:TextBox>
                                            </div>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label5" CssClass="control-label" runat="server" Text="Paid?"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="Paid" autocomplete="off" ClientIDMode="Static" runat="server"></asp:TextBox>
                                            </div>
                                        </div>

                                        <div class="form-actions">
                                            <asp:Button ToolTip="4" ID="SaveTransfet" ClientIDMode="Static" runat="server" Text=" Transfer " class="btn medium btn-primary"
                                                OnClick="SaveTransfet_Click" />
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
