<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="OffersIns.aspx.cs" Inherits="NEWDMS.Admin.OffersIns" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <script>
        $(function () {
            $("#txtStartDate").datepicker().on('changeDate', function (e) {
                $(this).datepicker('hide');
            });
           // $("#txtStartDate").datepicker('setDate', new Date());
        });
        $(function () {
            $("#txtEndDate").datepicker().on('changeDate', function (e) {
                $(this).datepicker('hide');
            });
           // $("#txtEndDate").datepicker('setDate', new Date());
        });
    </script>
    <div id="page-content">
        <!-- page header -->

        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                                <asp:Label ID="Label4" runat="server" Text="Offer Companies Details"></asp:Label>
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <div class="control-group">
                                            <asp:TextBox ID="OFFERID" ClientIDMode="Static" runat="server" class="span3" ReadOnly="true" placeholder="OFFER ID"></asp:TextBox>
                                            <asp:DropDownList ID="DropInsComp" ClientIDMode="Static" CssClass="span3" runat="server">
                                            </asp:DropDownList>
                                        </div>

                                        <div class="control-group">
                                            <asp:TextBox ID="txtStartDate" ClientIDMode="Static" runat="server"  class="span3 " placeholder="Start Date"></asp:TextBox>
                                            <asp:TextBox ID="txtEndDate" ClientIDMode="Static" runat="server"  class="span3 " placeholder="End Date"></asp:TextBox>
                                        </div>

                                        <div class="control-group">
                                            
                                            <asp:TextBox ID="Message_Box" style="width: 660px;" ClientIDMode="Static" TextMode="MultiLine" runat="server"></asp:TextBox>
                                        </div>




                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">

                      
                                            <asp:Button ToolTip="3" ID="BtnNew" runat="server" type="reset" class="btn medium btn-danger" Text="New" OnClick="BtnNew_Click"></asp:Button>
                                            <asp:Button ToolTip="4" ID="SaveInsuranceCompany" ClientIDMode="Static" runat="server" Text=" Save" class="btn medium btn-primary" OnClick="SaveInsuranceCompany_Click" />
                                            <asp:HyperLink ToolTip="23" ID="HyperLink38" runat="server" NavigateUrl="~/Admin/InsuranceCompany.aspx">
                                            <input class="btn btn-inverse" value="Back" style="width: 50px;" />  
                                            </asp:HyperLink>
                                            <asp:HiddenField ID="HDDID" ClientIDMode="Static" runat="server" />
                                        </asp:Panel>



                                    </fieldset>

                                </div>
                            </div>
                        </div>
                    </article>
                </div>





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
                                        CssClass="table table-bordered table-striped responsive ">
                                        <Columns>
                                            <asp:BoundField DataField="OFFERID" ItemStyle-CssClass="Proceduer" HeaderText="OFFER ID" />
                                            <asp:BoundField DataField="COMPID" HeaderText="COMP ID" />
                                            <asp:BoundField DataField="CompName" HeaderText="Comp Name " />
                                            <asp:BoundField DataField="OFFERDESC" HeaderText="OFFER DESC " />
                                            <asp:BoundField DataField="OFFERSTARTDATE" HeaderText="OFFER START DATE" />
                                            <asp:BoundField DataField="OFFERENDDATE" HeaderText="OFFER END DATE" />

                                            <asp:TemplateField HeaderText="Edit">
                                                <ItemTemplate>
                                                    <div style="text-align: center">
                                                        <asp:LinkButton ToolTip="4" CommandArgument='<%# Bind("OFFERID") %>' ClientIDMode="Static" ID="LinkButtonEdit" runat="server"
                                                            OnClick="LinkButtonEdit_Click" CssClass="cus-page-white-edit">
                                                        </asp:LinkButton>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Delete">
                                                <ItemTemplate>
                                                    <div style="text-align: center">
                                                        <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("OFFERID") %>' ID="LinkButtonDelete" runat="server"
                                                            OnClick="LinkButtonDelete_Click" OnClientClick="ConfirmDelete(this);return false;"
                                                            CssClass="cus-cross">
                                                        </asp:LinkButton>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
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
