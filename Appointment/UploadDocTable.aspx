<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UploadDocTable.aspx.cs" Inherits="NEWDMS.Appointment.UploadDocTable" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script>

        //

        $(document).ready(function () { 

            $("#txtfileno").on('keypress', function () {
                setTimeout(function () {
                    GetPatientNameByFileNo();
                }, 8000);
            
        });

        });

        function GetPatientNameByFileNo() {
            $.ajax({
                type: "POST",
                url: "UploadDocTable.aspx/GetPatientNameByFileNo",
                data: '{"fileNo":"' + $(".txtfileno").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#ar_name").empty();
                    $("#ar_name").append(data.d[0].name_ar);
               
                }
            });
        }
    </script>

     <div class="row-fluid" style="margin-top: 30px;">
        <article class="span12">

            <!-- wrap div -->
            <div class="inner-spacer widget-content-padding" style="padding: 0px;">
                <div id="tabs">
                    <ul id="myTab" class="nav nav-tabs default-tabs" style="margin-left: 0px; margin-right: 0px;">
                        <li class="active">

                            <a href="#tabs-1" data-toggle="tab">
                                <asp:Label ID="Label28" runat="server" Text="PATIENT DOCUMENTS" Style="font-weight: bold; color: #ff4900; font-size: 15px;"></asp:Label>
                            </a>
                        </li>

                        
                       
                    </ul>


                    <div id="myTabContent" class="tab-content" style="margin-top: -20px;">

                        <div class="tab-pane fade in active" id="tabs-1">

                             <article class="span12 sortable-grid ui-sortable" style="margin-top: 0px;">
                                <!-- new widget -->

                                <div class="inner-spacer">
                                    <!-- content goes here -->
                                    <table class="table text-left table-hover">
                                        <thead>
                                            <tr>
                                                <th>PATIENT FILE DOCUMENTS</th>
                                                <th>Choose</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td style="text-align: center;">Patient File No</td>
                                                <td><asp:TextBox ID="txtfileno" ClientIDMode="Static" autocomplete="off"  runat="server" class="span4 txtfileno allownumericwithoutdecimal"></asp:TextBox> <span style="color:black" id="ar_name"></span></td>
                                            
                                            </tr>


                                            <tr>
                                                <td style="text-align: center;">Upload Civil ID Photo</td>
                                                <td>
                                                    <asp:FileUpload ID="UploadCivil_img" ClientIDMode="Static" runat="server" /></td>
                                            </tr>

                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload Insurande Card Photo</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="UploadInsurande_img" ClientIDMode="Static" runat="server" /></td>
                                            </tr>
                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload surgery documents Photo</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="Uploadsurgery_img" ClientIDMode="Static" runat="server" /></td>
                                            </tr>
                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload File 1</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="FileUpload1" ClientIDMode="Static" runat="server" /></td>
                                            </tr>

                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload File 2</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="FileUpload2" ClientIDMode="Static" runat="server" /></td>
                                            </tr>
                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload File 3</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="FileUpload3" ClientIDMode="Static" runat="server" /></td>
                                            </tr>
                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload File 4</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="FileUpload4" ClientIDMode="Static" runat="server" /></td>
                                            </tr>
                                            <tr>
                                                <td style="color: blue;text-align: center;">Upload File 5</td>
                                                <td style="color: blue">
                                                    <asp:FileUpload ID="FileUpload5" ClientIDMode="Static" runat="server" /></td>
                                            </tr>

                                            <tr>
                                                <td style="color: blue;text-align: center;">Action</td>
                                                <td>
                                                    <asp:Button ID="SaveUploads" ClientIDMode="Static" runat="server" Text="Upload DOCUMENTS" class="btn medium btn-primary" OnClick="SaveUploads_Click" />
                                                </td>
                                            </tr>
                                            
                                           
                                        </tbody>
                                    </table>
                                </div>
                                <!-- end content-->

                                <!-- end wrap div -->

                                <!-- end widget -->
                            </article>
                        </div>

                      
                        



                    </div>
                </div>
            </div>
        </article>
    </div>
</asp:Content>
