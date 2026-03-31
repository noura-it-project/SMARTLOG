<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageEmployees.aspx.cs" Inherits="HR_Attendance_web.ManageEmployees" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">


<style>
    .manage-wrap{
        max-width:1100px;
        margin:25px auto;
        background:#eef6fb;
        border:1px solid #d7e7f3;
        border-radius:22px;
        padding:28px;
        box-shadow:0 8px 24px rgba(0,0,0,0.08);
    }
    .manage-title{
        font-size:32px;
        font-weight:800;
        color:#0d5ea8;
        margin-bottom:22px;
    }
    .section-title{
        font-size:20px;
        font-weight:700;
        color:#184b74;
        margin:20px 0 12px 0;
        border-left:5px solid #0d5ea8;
        padding-left:10px;
    }
    .grid-form{
        display:grid;
        grid-template-columns:repeat(2,1fr);
        gap:16px 18px;
    }
    .form-group label{
        display:block;
        font-weight:700;
        color:#35556f;
        margin-bottom:6px;
    }
    .form-control{
        width:100%;
        padding:10px 12px;
        border:1px solid #c8dcea;
        border-radius:10px;
        font-size:14px;
        background:#fff;
    }
    .action-row{
        margin-top:18px;
        display:flex;
        gap:10px;
        flex-wrap:wrap;
    }
    .btn-main,.btn-secondary,.btn-danger{
        border:none;
        color:#fff;
        padding:10px 18px;
        border-radius:10px;
        font-size:14px;
        cursor:pointer;
    }
    .btn-main{ background:#0d5ea8; }
    .btn-secondary{ background:#6c7a89; }
    .btn-danger{ background:#d9534f; }
    .msg-label{
        display:block;
        margin-bottom:15px;
        font-weight:700;
        font-size:15px;
    }
.employees-table th,
.employees-table td {
    white-space: nowrap;
    vertical-align: middle;
    padding: 10px 8px;
    text-align: center;
}

.employees-table {
    width: 100%;
    border-collapse: collapse;
}

.employees-table td {
    font-size: 14px;
}
.employees-table td:nth-child(6) {
    white-space: nowrap;
}
.employees-table tr {
    height: 50px;
}
    
    .employees-table tr:nth-child(even) td{
        background:#f7fbfe;
    }
    .btn-grid{
        border:none;
        color:#fff;
        padding:6px 12px;
        border-radius:8px;
        cursor:pointer;
        font-size:13px;
    }
    .btn-edit{ background:#f0ad4e; }
    .btn-del{ background:#d9534f; }
    .status-active{ color:green; font-weight:700; }
    .status-inactive{ color:#c0392b; font-weight:700; }

    @media(max-width:800px){
        .grid-form{ grid-template-columns:1fr; }
    }
</style>

<div class="manage-wrap">

    <div class="manage-title">إدارة الموظفين</div>

    <asp:Label ID="lblOutput" runat="server" CssClass="msg-label" />
    <asp:HiddenField ID="hfEmployeeID" runat="server" Value="0" />
    <asp:HiddenField ID="hfUserID" runat="server" Value="0" />

    <div class="section-title">بيانات الموظف</div>

    <div class="grid-form">
        <div class="form-group">
            <label>الاسم الأول</label>
            <asp:TextBox ID="txtFName" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>الاسم الأخير</label>
            <asp:TextBox ID="txtLName" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>رقم الملف</label>
            <asp:TextBox ID="txtEmployeeCode" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>المسمى الوظيفي</label>
            <asp:TextBox ID="txtJobTitle" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>القسم</label>
            <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>البريد الإلكتروني</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" />
        </div>

        <div class="form-group">
            <label>كلمة المرور</label>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" />
        </div>

        <div class="form-group">
            <label>الدور</label>
            <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control">
                <asp:ListItem Value="Employee">Employee</asp:ListItem>
                <asp:ListItem Value="Admin">Admin</asp:ListItem>
            </asp:DropDownList>
        </div>

        <div class="form-group">
            <label>الحالة</label>
            <asp:DropDownList ID="ddlIsActive" runat="server" CssClass="form-control">
                <asp:ListItem Value="1">نشط</asp:ListItem>
                <asp:ListItem Value="0">غير نشط</asp:ListItem>
            </asp:DropDownList>
        </div>
    </div>

    <div class="action-row">
        <asp:Button ID="btnSave" runat="server" Text="حفظ" CssClass="btn-main" OnClick="btnSave_Click" />
        <asp:Button ID="btnCancel" runat="server" Text="إلغاء" CssClass="btn-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
    </div>

    <div class="section-title">قائمة الموظفين</div>
    <div class="action-row" style="align-items:end; margin-bottom:15px;">

    <div class="form-group" style="min-width:260px;">
        <label>بحث</label>
        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
            placeholder="ابحث بالاسم أو رقم الملف..." />
    </div>

    <div class="form-group" style="min-width:220px;">
        <label>فلترة بالقسم</label>
        <asp:DropDownList ID="ddlFilterDepartment" runat="server" CssClass="form-control" />
    </div>

    <div class="form-group" style="min-width:180px;">
        <label>فلترة بالدور</label>
        <asp:DropDownList ID="ddlFilterRole" runat="server" CssClass="form-control">
            <asp:ListItem Value="">All Roles</asp:ListItem>
            <asp:ListItem Value="Admin">Admin</asp:ListItem>
            <asp:ListItem Value="Employee">Employee</asp:ListItem>
        </asp:DropDownList>
    </div>

    <div class="form-group">
        <asp:Button ID="btnSearch" runat="server" Text="بحث" CssClass="btn-main" OnClick="btnSearch_Click" />
    </div>

    <div class="form-group">
        <asp:Button ID="btnResetSearch" runat="server" Text="إعادة تعيين" CssClass="btn-secondary"
            OnClick="btnResetSearch_Click" CausesValidation="false" />
    </div>
</div>

<asp:Label ID="lblResultsCount" runat="server" CssClass="msg-label" />

    <asp:GridView ID="gvEmployees" runat="server"
        AutoGenerateColumns="False"
        CssClass="employees-table"
        GridLines="None"
        EmptyDataText="لا يوجد موظفون"
        OnRowCommand="gvEmployees_RowCommand">

        <Columns>
            <asp:BoundField DataField="EmployeeID" HeaderText="ID" />
            <asp:BoundField DataField="FullName" HeaderText="الاسم" />
            <asp:BoundField DataField="EmployeeCode" HeaderText="رقم الملف" />
            <asp:BoundField DataField="DepartmentName" HeaderText="القسم" />
            <asp:BoundField DataField="JobTitle" HeaderText="المسمى الوظيفي" />
            <asp:BoundField DataField="Email" HeaderText="البريد" />
            <asp:BoundField DataField="UserRole" HeaderText="الدور" />

            <asp:TemplateField HeaderText="الحالة">
                <ItemTemplate>
                    <asp:Label runat="server"
                        CssClass='<%# Convert.ToBoolean(Eval("IsActive")) ? "status-active" : "status-inactive" %>'
                        Text='<%# Convert.ToBoolean(Eval("IsActive")) ? "نشط" : "غير نشط" %>' />
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="إجراءات">
                <ItemTemplate>
                    <asp:Button runat="server"
                        Text="تعديل"
                        CommandName="EditEmp"
                        CommandArgument='<%# Eval("EmployeeID") %>'
                        CssClass="btn-grid btn-edit"
                        CausesValidation="false" />
                    &nbsp;
                    <asp:Button runat="server"
                        Text="حذف"
                        CommandName="DeleteEmp"
                        CommandArgument='<%# Eval("EmployeeID") %>'
                        CssClass="btn-grid btn-del"
                        CausesValidation="false"
                        OnClientClick="return confirm('هل أنت متأكد من الحذف؟');" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

</div>

</asp:Content>







