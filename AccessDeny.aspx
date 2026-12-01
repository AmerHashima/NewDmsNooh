<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AccessDeny.aspx.cs" Inherits="NEWDMS.AccessDeny" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <!-- main content -->
    <div id="page-content">
        <!-- page header -->
        

        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3" role="widget">
                            <header role="heading" style="text-align:center">
                                <asp:Label ID="Label8" runat="server" Text="الدخول غير مسموح"></asp:Label>
                            </header>
                            <!-- wrap div -->

                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="title" style="text-align:center;font-size:17px">
                                            <div>
                                            </div>
                                            <br />
                                            عفواَ ليست لديك صلاحية للدخول على هذه الصفحة. الرجاء التأكد من صلاحيات حسابك او
						قم بتسجيل الدخول مرة أخرى بحساب مختلف من <a href="Login.aspx">هنا</a>  او العودة


                                            <br /><br />
                                            <a href="../default.aspx" style="font-weight: bold; color: black; width: 100px; margin-left: 50px;" title="" class="btn  btn-small">Back</a>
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
