<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="TreatmentList.aspx.cs" Inherits="NEWDMS.Doctors.TreatmentList" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

      <!-- main content -->
    <div id="page-content">

        <div class="fluid-container">


            <section id="widget-grid">
                <div class="row-fluid">
                    <div class="well span12 dataTables_wrapper form-inline">
                        <article class="span12 sortable-grid ui-sortable">
                            <div class="jarviswidget jarviswidget-sortable">
                                <header role="heading">
                                   
                                </header>
                                <!-- wrap div -->
                                <div class="inner-spacer">
                                    <div id="dtable_wrapper" class="dataTables_wrapper form-inline" role="grid">
                                        <!-- content goes here -->
                                        <asp:GridView ID="allGridView" runat="server" AutoGenerateColumns="False" GridLines="None" Style="border-top: 1px solid #E7E7E7;"
                                            CssClass="table table-bordered table-striped responsive  dtable">
                                            <Columns>
                                                <asp:BoundField DataField="ID" HeaderText="ID" />
                                                <asp:BoundField DataField="CodeNo" HeaderText="Code" />
                                                <asp:BoundField DataField="EnName" HeaderText="Treatment English Name" />
                                                <asp:BoundField DataField="ArName" HeaderText="Treatment Arabic Name" />
                                                <asp:BoundField DataField="price" HeaderText="Price" />     
                                                <asp:BoundField DataField="InsuPrice" HeaderText="Insurance Price" /> 
                                            </Columns>
                                        </asp:GridView>
                                        
                                    </div>

                                </div>


                                <!-- end wrap div -->
                            </div>
                        </article>
                    </div>
                </div>
            </section>
        </div>
    </div>
</asp:Content>
