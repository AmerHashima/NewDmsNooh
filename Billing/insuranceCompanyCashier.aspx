<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="insuranceCompanyCashier.aspx.cs" Inherits="NEWDMS.Billing.insuranceCompanyCashier" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <div id="page-content">
        <!-- page header -->
        
        <div class="fluid-container">

            <section id="widget-grid" class="">
             
                <!--Select all-->
                <div class="row-fluid">
                    <article class="span12 sortable-grid ui-sortable">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                             
                            </header>
                            <!-- wrap div -->

                            <div class="inner-spacer">
                                <div id="dtable_wrapper" class="dataTables_wrapper form-inline" role="grid">
                                    <!-- content goes here -->
                                    <asp:GridView ID="allGridView" runat="server" AutoGenerateColumns="False" GridLines="None"
                                        CssClass="table table-bordered table-striped responsive dtable">
                                        <Columns>
                                            <asp:BoundField DataField="ID" ItemStyle-CssClass="Proceduer" HeaderText="ID" />
                                            <asp:BoundField DataField="name_ar" HeaderText="Arabic Name " />
                                            <asp:BoundField DataField="CREATEDBY" HeaderText="CREATED BY " />
                                            <asp:BoundField DataField="CREATEDDATE" HeaderText="CREATED DATE" />
                                            <asp:BoundField DataField="OFFER_DESC" ItemStyle-ForeColor="Red" HeaderText="OFFER DESC" />
                                        </Columns>
                                    </asp:GridView>


                                </div>

                            </div>


                            <!-- end wrap div -->
                        </div>
                    </article>
                </div>

            </section>
        </div>
    </div>
</asp:Content>
