<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="GroupsPage.aspx.cs" Inherits="NEWDMS.Admin.Security.GroupsPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- main content -->
    <div id="page-content" style="margin-top: -10px">
        <!-- page header -->

        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">

                            <!-- wrap div -->
                            <div class="inner-spacer widget-content-padding">
                                <div id="tabs">
                                    <ul id="myTab" class="nav nav-tabs default-tabs">
                                        <li class="active">

                                            <a href="#tabs-1" data-toggle="tab">
                                                <asp:Label ID="Label28" runat="server" Text="Groups"></asp:Label>
                                            </a>
                                        </li>
                                        <li>
                                            <a href="#tabs-2" data-toggle="tab">
                                                <asp:Label ID="Label29" runat="server" Text=" Users Groups"></asp:Label>
                                            </a>
                                        </li>
                                    </ul>


                                    <div id="myTabContent" class="tab-content">
                                        <div class="tab-pane fade in active" id="tabs-1">
                                            <div class="inner-spacer">
                                                <fieldset>
                                                    <div class="control-group">
                                                        <asp:Label ID="Label2" class="control-label" runat="server" Text="Group Name"></asp:Label>
                                                        <div class="controls">
                                                            <asp:TextBox ID="txtusername" ClientIDMode="Static" runat="server" class="span6"></asp:TextBox>
                                                        </div>
                                                    </div>

                                                    <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                                        <asp:Button ToolTip="3" ID="BtnNew" runat="server" type="reset" class="btn medium btn-danger" Text=" New " OnClick="BtnNew_Click"></asp:Button>
                                                        <asp:Button ToolTip="4" ID="SaveNationalities" runat="server" Text="Save" class="btn medium btn-primary" OnClick="SaveNationalities_Click" ValidationGroup="Save" />
                                                        <asp:HyperLink ToolTip="23" ID="HyperLink38" runat="server" NavigateUrl="~/Admin/AdminModel.aspx">
                                                        <input class="btn btn-inverse" value="Back" style="width: 50px;" />  
                                                        </asp:HyperLink>
                                                        <asp:HiddenField ID="HDDID" runat="server" />
                                                    </asp:Panel>
                                                </fieldset>

                                                <br />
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
                                                                            <asp:BoundField DataField="name_en" HeaderText="English Name" />


                                                                            <asp:TemplateField HeaderText="Group Permissions">
                                                                                <ItemTemplate>
                                                                                    <div style="text-align: center">
                                                                                        <asp:LinkButton ToolTip="4" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonView" runat="server"
                                                                                            OnClick="LinkButtonView_Click" CssClass="cus-lock-unlock">
                                                                                        </asp:LinkButton>
                                                                                    </div>
                                                                                </ItemTemplate>
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField HeaderText="Edit">
                                                                                <ItemTemplate>
                                                                                    <div style="text-align: center">
                                                                                        <asp:LinkButton ToolTip="4" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonEdit" runat="server"
                                                                                            OnClick="LinkButtonEdit_Click" CssClass="cus-page-white-edit">
                                                                                        </asp:LinkButton>
                                                                                    </div>
                                                                                </ItemTemplate>
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField HeaderText="Delete">
                                                                                <ItemTemplate>
                                                                                    <div style="text-align: center">
                                                                                        <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonDelete" runat="server"
                                                                                            OnClick="LinkButtonDelete_Click" OnClientClick="confirm"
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

                                            </div>
                                        </div>


                                        <div id="tabs-2" class="tab-pane fade in">
                                            <div class="inner-spacer">
                                                <fieldset>
                                                    <div class="control-group">
                                                        <asp:Label ID="Label1" class="control-label" runat="server" Text="Groups"></asp:Label>
                                                        <div class="controls">
                                                            <asp:DropDownList ID="ddlGroups" runat="server" CssClass="span6"></asp:DropDownList>
                                                        </div>
                                                    </div>

                                                    <div class="control-group">
                                                        <asp:Label ID="Label3" class="control-label" runat="server" Text="DESIG"></asp:Label>
                                                        <div class="controls">
                                                            <asp:DropDownList ID="DropDESIG" ClientIDMode="Static" runat="server" CssClass="span6" AutoPostBack="True" OnSelectedIndexChanged="dropChangeEmpDis_SelectedIndexChanged"></asp:DropDownList>

                                                        </div>
                                                    </div>
                                                    <div class="control-group">
                                                        <asp:Label ID="Label5" class="control-label" runat="server" Text="Users"></asp:Label>
                                                        <div class="controls">
                                                            <asp:DropDownList ID="DropEmp" runat="server" CssClass="span6"></asp:DropDownList>
                                                            <asp:Button ID="Save_Click_userGroup" runat="server" Text="Add" class="btn medium btn-primary" Style="margin-top: -10px"
                                                                OnClick="Save_Click_userGroup_Click" ValidationGroup="Save2" />

                                                        </div>
                                                    </div>
                                                </fieldset>
                                                <br />
                                                <div class="row-fluid">
                                                    <article class="span12 sortable-grid ui-sortable">
                                                        <div class="jarviswidget jarviswidget-sortable">
                                                            <header role="heading">
                                                            </header>
                                                            <!-- wrap div -->


                                                            <div class="inner-spacer">
                                                                <div id="dtable_wrapper2" class="dataTables_wrapper form-inline" role="grid">
                                                                    <!-- content goes here -->
                                                                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" GridLines="None"
                                                                        CssClass="table table-bordered table-striped responsive dtable">
                                                                        <Columns>
                                                                            <asp:BoundField DataField="username" HeaderText="user ID" />
                                                                            <asp:BoundField DataField="User" HeaderText="user name" />
                                                                            <asp:BoundField DataField="groupName" HeaderText="Groups" />
                                                                            <asp:TemplateField HeaderText="Delete">
                                                                                <ItemTemplate>
                                                                                    <div style="text-align: center">
                                                                                        <asp:LinkButton CommandArgument='<%# Bind("ID") %>' ID="LinkDelete_Click_userGroup" runat="server"
                                                                                            OnClick="LinkDelete_Click_userGroup_Click" OnClientClick="confirm "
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
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </article>
                </div>





                <!--Select all-->

            </section>
        </div>
    </div>
</asp:Content>
