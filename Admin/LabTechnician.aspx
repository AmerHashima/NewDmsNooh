<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="LabTechnician.aspx.cs" Inherits="NEWDMS.Admin.LabTechnician" %>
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
                            <header role="heading">
                                <asp:Label ID="Label8" runat="server" Text="Branches"></asp:Label>
                            </header>
                            <!-- wrap div -->

                            <div>
                                <div class="inner-spacer">
                                    <fieldset>



                                       


                                        <div class="control-group">
                                            <asp:TextBox ID="txtTechnicianName"  required="required" ClientIDMode="Static" runat="server" class="span3" placeholder="Technician Name"></asp:TextBox>
                                            <asp:FileUpload ID="txtTechnician_img" ClientIDMode="Static" runat="server" />
                                        </div>

                                       

                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <asp:Button ToolTip="3" ID="BtnNew" runat="server" type="reset" class="btn medium btn-danger" Text="New" OnClick="BtnNew_Click"></asp:Button>
                                            <asp:Button ToolTip="4" ID="SaveTechnician" ClientIDMode="Static" runat="server" Text=" Save " class="btn medium btn-primary"
                                                OnClick="SaveTechnician_Click" />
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

                                           
                                            <asp:BoundField DataField="name_en" HeaderText="Technician Name" />
                                             <asp:TemplateField HeaderText="Photo" ItemStyle-BackColor="white">
                                                    <ItemTemplate>
                                                        <asp:Image ID="Photo" runat="server" ImageUrl='<%# Eval("Photo") %>' Height="80px" Width="100px" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            
                                           
                                            <asp:TemplateField HeaderText=" Edit ">
                                                <ItemTemplate>
                                                    <asp:LinkButton ToolTip="4" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonEdit" runat="server"
                                                        OnClick="LinkButtonEdit_Click" CssClass="cus-page-white-edit">
                                                    </asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText=" Delete ">
                                                <ItemTemplate>
                                                    <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonDelete" runat="server"
                                                        OnClick="LinkButtonDelete_Click" OnClientClick="ConfirmDelete(this);return false;"
                                                        CssClass="cus-cross"></asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>
                        </div>
                    </article>
                </div>

            </section>
        </div>
    </div>
</asp:Content>
