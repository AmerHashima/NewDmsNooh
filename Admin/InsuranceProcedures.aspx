<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="InsuranceProcedures.aspx.cs" Inherits="NEWDMS.Admin.InsuranceProcedures" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script type="text/javascript">
        var lang;
        $(document).ready(function () {
                $("#txtname_en").prop('required', true);
                $("#txtname_ar").prop('required', true);
           
        });
    </script>
    <script>
        $(document).ready(function () {
            $("#SaveInsuranceProcedures").click(function () {
                var num = $("#txtDefaultDiscount").val();
                var numericReg = /^\d+\.?\d*$/;


                if (num > 100 || num < 0) {
                       alert("Discount should be less 100% ");
                    return false;
                }
                if (num !== '') {
                    if (!numericReg.test(num)) {
                        alert("this is not Format");
                        return false;
                    }
                }
            });

       

            $("#SaveInsuranceProcedures").click(function () {
                var num = $("#txtCollectedRate").val();
                var numericReg = /^\d+\.?\d*$/;

                if (num > 100 || num < 0) {
                     alert("Discount should be less 100% ");
                    return false;
                }

                if (num !== '') {
                    if (!numericReg.test(num)) {
                        alert("this is not Format");
                        return false;
                    }
                }
            });

            


        });

        function PriceProcedure(item) {
            window.open("PriceProcedure.aspx?ID=" + $(item).attr("title"), "U", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=600, width=1100");
        }


    </script>

    <div id="page-content">
        <!-- page header -->
        
        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" >
                            <header role="heading">
                              <asp:Label ID="Label4" runat="server" Text="Insurance Procedures"></asp:Label>
                            </header>
                            <!-- wrap div -->


                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <div class="control-group">
                                            <%--<asp:TextBox ID="txtCategory" required="required" ClientIDMode="Static" runat="server" class="span3" placeholder="Category"></asp:TextBox>--%>
                                           
                                            <asp:DropDownList ID="selectCategory" ClientIDMode="Static" CssClass="span3" runat="server">
                                            </asp:DropDownList>
                                            <asp:TextBox ID="txtname_en" runat="server" ClientIDMode="Static" class="span3" placeholder="English Name"></asp:TextBox>
                                            <asp:TextBox ID="txtname_ar" runat="server" ClientIDMode="Static" class="span3" placeholder="Arabic Name"></asp:TextBox>
                                        </div>
                                        
                                        <div class="control-group">
                                            <asp:DropDownList ID="DropNeedApprove" ClientIDMode="Static" CssClass="span3" runat="server">
                                                    <asp:ListItem Value="-1" Text="Need Approve"></asp:ListItem>
                                                    <asp:ListItem Value="Yes" Text="Yes "></asp:ListItem>
                                                    <asp:ListItem Value="No" Text="No"></asp:ListItem>
                                                </asp:DropDownList>
                                            <asp:TextBox ID="txtDefaultDiscount" ClientIDMode="Static" runat="server" class="span3 OnlyNumber" placeholder="Default Discount %"></asp:TextBox>
                                            <asp:TextBox ID="txtCollectedRate" ClientIDMode="Static" runat="server" class="span3 OnlyNumber" placeholder="Collected Rate %"></asp:TextBox>
                                        
                                         </div>

                                        
                                        

                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <asp:HyperLink ToolTip="23" ID="HyperLink1" runat="server" NavigateUrl="~/Admin/InsurCategories.aspx">
                                                       <input class="btn btn-success medium" value="Add Cat." style="width: 50px;" />  
                                            </asp:HyperLink>

                                            <asp:Button ToolTip="3" ID="BtnNew" runat="server" type="reset" class="btn medium btn-danger" Text="New" OnClick="BtnNew_Click"></asp:Button>
                                            <asp:Button ToolTip="4" ID="SaveInsuranceProcedures" ClientIDMode="Static" runat="server" Text=" Save" class="btn medium btn-primary" OnClick="SaveInsuranceProcedures_Click" />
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
                                            <asp:BoundField DataField="Category" HeaderText="Category" />
                                            <asp:BoundField DataField="name_ar" HeaderText="Arabic Name " />
                                            <asp:BoundField DataField="name_en" HeaderText="English Name " />
                                            <asp:BoundField DataField="needApprove" HeaderText="Need Approve" />
                                            <asp:BoundField DataField="default_discount" HeaderText="Default Discount % " />
                                            <asp:BoundField DataField="collected_rate" HeaderText="Collected Rate % " />


                                             <asp:TemplateField HeaderText="price">
                                                <ItemTemplate>
                                                    <div style="text-align: center">
                                                        <asp:Button ID="Price" runat="server" CssClass="btn medium btn-danger btnsaves disButton"  ToolTip='<%# Bind("ID") %>' Text="price" OnClientClick="PriceProcedure(this); return false;" />
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>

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
