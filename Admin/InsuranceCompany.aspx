<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="InsuranceCompany.aspx.cs" Inherits="NEWDMS.Admin.InsuranceCompany" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script>
        $(function () {
            $("#txtCreateDate").datepicker().on('changeDate', function (e) {
                $(this).datepicker('hide');
            });
            $("#txtCreateDate").datepicker('setDate', new Date());
        });
    </script>

     <div id="page-content">
        <!-- page header -->
        
        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" >
                            <header role="heading">
                              <asp:Label ID="Label4" runat="server" Text="Insurance Companies"></asp:Label>
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <div class="control-group">
                                            <asp:TextBox ID="CompID"  ClientIDMode="Static" runat="server" class="span3" ReadOnly="true" placeholder="Company ID"></asp:TextBox>
                                            <asp:TextBox ID="txtname_en" runat="server" ClientIDMode="Static" class="span3" placeholder="English Name"></asp:TextBox>
                                            <asp:TextBox ID="txtname_ar" runat="server" ClientIDMode="Static" class="span3" placeholder="Arabic Name"></asp:TextBox>
                                        </div>
                                        
                                        <div class="control-group">
                                            <asp:TextBox ID="txtCreateBy" ClientIDMode="Static" runat="server" ReadOnly="true" class="span3" placeholder="Create By"></asp:TextBox>
                                            <asp:TextBox ID="txtCreateDate" ClientIDMode="Static" runat="server" ReadOnly="true" class="span3 " placeholder="Create Date"></asp:TextBox>
                                        
                                         </div>

                                        
                                        

                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                        
                                            <asp:HyperLink ToolTip="23" ID="HyperLink1" runat="server" NavigateUrl="~/Admin/OffersIns.aspx">
                                                       <input class="btn btn-danger medium" value="Offers" style="width: 50px;" />  
                                            </asp:HyperLink>

                                            <asp:Button ToolTip="3" ID="BtnNew" runat="server" type="reset" class="btn medium btn-danger" Text="New" OnClick="BtnNew_Click"></asp:Button>
                                            <asp:Button ToolTip="4" ID="SaveInsuranceCompany" ClientIDMode="Static" runat="server" Text=" Save" class="btn medium btn-primary" OnClick="SaveInsuranceCompany_Click" />
                                            <asp:HyperLink ToolTip="23" ID="HyperLink38" runat="server" NavigateUrl="~/Admin/AdminModel.aspx">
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
                                        CssClass="table table-bordered table-striped responsive dtable">
                                        <Columns>
                                            <asp:BoundField DataField="ID" ItemStyle-CssClass="Proceduer" HeaderText="ID" />
                                            <asp:BoundField DataField="name_ar" HeaderText="Arabic Name " />
                                            <asp:BoundField DataField="name_en" HeaderText="English Name " />
                                            <asp:BoundField DataField="CREATEDBY" HeaderText="CREATED BY " />
                                            <asp:BoundField DataField="CREATEDDATE" HeaderText="CREATED DATE" />

                                            <asp:TemplateField HeaderText="Edit">
                                                <ItemTemplate>
                                                    <div style="text-align: center">
                                                        <asp:LinkButton ToolTip="4" CommandArgument='<%# Bind("ID") %>' ClientIDMode="Static" ID="LinkButtonEdit" runat="server"
                                                            OnClick="LinkButtonEdit_Click" CssClass="cus-page-white-edit">
                                                        </asp:LinkButton>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Delete">
                                                <ItemTemplate>
                                                    <div style="text-align: center">
                                                        <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonDelete" runat="server"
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

