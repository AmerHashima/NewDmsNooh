<%@ Page Title="Free Open File" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="FreeOpenFile.aspx.cs" Inherits="NEWDMS.Appointment.FreeOpenFile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <br /><br />
    
    <style type="text/css">
        .openDiscount {
            display: none;
        }
        .Save {
         display: none;
        }
   </style>

    <script>

        $(document).ready(function () {

            $("#Login").click(function () {
                GetOpenFreeUser();
            })
         

        });

          function GetOpenFreeUser() {
            $.ajax(
                       {
                           type: "POST",
                           url: "FreeOpenFile.aspx/GetOpenFreeUser",
                           data: '{"User":"' + $("#usernameTextBox").val() + '"}',
                           contentType: "application/json",
                           dataType: "json",
                           async: false,
                           success: function (data) {
                               if (data.d == "-1")
                               {
                                   opener.CheckOpenFree();
                                   window.close();
                               }
                               else if (data.d == "1")
                               { alert("This User Not has Access To Make Free Patient File !"); }


                           }
                       });
                   }
    </script>


    <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header id="myheader" role="heading">
                                <asp:Label ID="Label4" runat="server" Text="Free Open File Access"></asp:Label>
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer">
                                    <div class="control-group">
                                        <asp:TextBox ID="usernameTextBox" CssClass="input-block-level" placeholder="Username" onkeyup="this.value = this.value.toUpperCase();"
                                            required="required" runat="server" AutoCompleteType="Disabled" ClientIDMode="Static"></asp:TextBox>
                                    </div>
                                    <div class="control-group">
                                        <asp:TextBox ID="passwordTextBox" CssClass="input-block-level" placeholder="Password"
                                            required="required" TextMode="Password" runat="server" ClientIDMode="Static"></asp:TextBox>
                                    </div>

                                    <div class="control-group no-border">
                                        <div>
                                            <input class="btn medium btn-primary loginButton"  id="Login" value="Login" type="button" />
                                        </div>
                                    </div>


                                </div>
                            </div>
                        </div>
                    </article>
                </div>

            </section>
        </div>
    </div>
</asp:Content>
