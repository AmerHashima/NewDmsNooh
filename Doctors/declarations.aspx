<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="declarations.aspx.cs" Inherits="NEWDMS.Doctors.declarations" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <script>

        $(document).ready(function () {

            GetDocumentsList();

        });

         function GetDocumentsList() {
            $.ajax({
                type: "POST",
                url: "declarations.aspx/GetDocumentsList",
                data: '{}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#DocumentsList tr:gt(0)").empty();
                    var template = '';
                    for (var i = 0; i < data.d.length; i++) {
                        template = template +
                            '<tr>' +
                            '<td style="color:#318dff;font-size: 21px;"><a href=../DECLARATIONS/' + data.d[i].Path +' target="_blank">' + data.d[i].name_en + '</a></td>' +
                            '</tr>'
                    }

                    $('#DocumentsList').append(template);
                }
            });
        }
     </script>


     <div id="page-content">
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                                Declarations
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        
                                            <table id="DocumentsList" class="table table-bordered table-striped responsive css-serial">
                                                <tbody>
                                                    <tr>
                                                        <th style="background: #ffca52; color: white; font-size: 18px;">Name Of declarations</th>
                                                        
                                                    </tr>
                                                </tbody>
                                            </table>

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
