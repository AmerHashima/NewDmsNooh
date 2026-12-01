<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="PhotoLab.aspx.cs" Inherits="NEWDMS.Lab.PhotoLab" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>
        $(document).ready(function () {
            Getlabphotobypatient();
        });

        function Getlabphotobypatient() {
            $.ajax({
                type: "POST",
                url: "PhotoLab.aspx/Getlabphotobypatient",
                data: '{"fileNo":"' + GetParameterByName("FileNo") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {


                    for (var i = 0; i < data.d.length; i++) {

                        $(".PHOTOONE").append('<img src="../labphoto/' + data.d[i].PHOTOONE + '"><br>');
                        $(".PHOTOTWO").append('<img src="../labphoto/' + data.d[i].PHOTOTWO + '"><br>');
                        $(".PHOTOTHREE").append('<img src="../labphoto/' + data.d[i].PHOTOTHREE + '"><br>');

                    }



                }
            });
        }


    </script>



    <article class="span12 sortable-grid ui-sortable">
        <!-- new widget -->
        <div class="jarviswidget jarviswidget-sortable">
            <header role="heading">
                <h2>Photo Tab Case</h2>
            </header>
            <div>


                <div class="inner-spacer">
                    <span class="PHOTOONE"></span>
                    <span class="PHOTOTWO"></span>
                    <span class="PHOTOTHREE"></span>
                </div>
                <!-- end content-->
            </div>
            <!-- end wrap div -->
        </div>
        <!-- end widget -->
    </article>

</asp:Content>
