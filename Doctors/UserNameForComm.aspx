<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="UserNameForComm.aspx.cs" Inherits="NEWDMS.Doctors.UserNameForComm" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script>

        $(document).ready(function () {

            $("#usernameTextBox").val('<%=Session["Uname"]%>');

        });

    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  
    <br />
    <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header id="myheader" role="heading">
                                <asp:Label ID="Label4" runat="server" Text="User Commission Access"></asp:Label>
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer">
                                    <div class="control-group">
                                        <asp:TextBox ID="usernameTextBox"  CssClass="input-block-level"  runat="server"  ClientIDMode="Static"></asp:TextBox>
                                    </div>
                                    <div class="control-group">
                                        <asp:TextBox ID="passwordTextBox" CssClass="input-block-level" placeholder="Password"
                                            required="required" TextMode="Password" runat="server" ClientIDMode="Static"></asp:TextBox>
                                    </div>

                                    <div class="control-group no-border">
                                        <div>
                                           <asp:Button ID="loginButton" OnClientClick="return SaveBranch();" ClientIDMode="Static" CssClass="btn btn-blue btn-block" runat="server" Text="Login" OnClick="loginButton_Click" />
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
