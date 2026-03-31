
<%@ Page Title="Suspicious Logs" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SuspiciousLogs.aspx.cs" Inherits="HR_Attendance_web.SuspiciousLogs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
<link href="https://fonts.googleapis.com/css2?family=Tajawal:wght@400;700&display=swap" rel="stylesheet" />

<style>
    body {
        background-color: #f8f9fa;
        font-family: 'Tajawal', sans-serif;
    }

    .dashboard-card {
        background: white;
        border-radius: 15px;
        border: none;
        box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        padding: 30px;
        margin-top: 50px;
    }

    .header-section {
        border-bottom: 2px solid #f1f1f1;
        padding-bottom: 20px;
        margin-bottom: 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 15px;
    }

    .status-badge {
        padding: 5px 12px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: bold;
        background-color: #ffebee;
        color: #c62828;
        border: 1px solid #ffcdd2;
    }

    .custom-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0 10px;
    }

    .custom-table th {
        background: #f8f9fa;
        color: #555;
        padding: 15px;
        font-weight: 700;
        border: none;
        text-align: right;
    }

    .custom-table td {
        background: white;
        padding: 15px;
        border-top: 1px solid #eee;
        border-bottom: 1px solid #eee;
        color: #444;
        vertical-align: middle;
    }

    .custom-table tr:hover td {
        background-color: #fcfcfc;
    }

    .device-info {
        font-size: 13px;
        color: #777;
        line-height: 1.8;
    }

    .icon-box {
        width: 40px;
        height: 40px;
        background: #fdf2f2;
        color: #d32f2f;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 10px;
        margin-left: 15px;
    }

    .input-box {
        width: 220px;
        padding: 10px 12px;
        border: 1px solid #ddd;
        border-radius: 10px;
        font-family: Tajawal, sans-serif;
        outline: none;
    }

    .input-box:focus {
        border-color: #c084fc;
        box-shadow: 0 0 0 2px rgba(192,132,252,0.15);
    }

    .btn {
        padding: 10px 16px;
        border: none;
        border-radius: 10px;
        cursor: pointer;
        font-family: Tajawal, sans-serif;
        font-weight: bold;
    }

    .btn-primary {
        background: #2563eb;
        color: white;
    }

    .btn-secondary {
        background: #6b7280;
        color: white;
    }
    .btn-success {
    background: #16a34a;
    color: white;
}

    .empty-message {
        text-align: center;
        color: #999;
        font-style: italic;
        padding: 20px;
    }
</style>

<div class="container">
    <div class="dashboard-card">

        <div class="header-section">
            <div style="display:flex; align-items:center;">
                <div class="icon-box">
                    <i class="fas fa-shield-alt fa-lg"></i>
                </div>
                <div>
                    <h3 style="margin:0; color:#2c3e50;">سجل الأجهزة المشبوهة</h3>
                    <small class="text-muted">نظام رصد محاولات الدخول غير المصرح بها</small>
                </div>
            </div>

            <asp:Label ID="lblCount" runat="server" CssClass="status-badge"></asp:Label>
        </div>

        <div style="display:flex; justify-content:space-between; align-items:end; gap:15px; flex-wrap:wrap; margin-bottom:20px;">
            <div style="display:flex; gap:10px; flex-wrap:wrap; align-items:end;">

                <div>
                    <label style="display:block; margin-bottom:6px; font-weight:bold;">بحث</label>





<asp:TextBox ID="txtSearch" runat="server" CssClass="input-box" placeholder="الاسم أو رقم الملف"></asp:TextBox>
                </div>

                <div>
                    <label style="display:block; margin-bottom:6px; font-weight:bold;">من تاريخ</label>
                    <asp:TextBox ID="txtDateFrom" runat="server" TextMode="Date" CssClass="input-box"></asp:TextBox>
                </div>

                <div>
                    <label style="display:block; margin-bottom:6px; font-weight:bold;">إلى تاريخ</label>
                    <asp:TextBox ID="txtDateTo" runat="server" TextMode="Date" CssClass="input-box"></asp:TextBox>
                </div>

                <div>
                    <asp:Button ID="btnSearch" runat="server" Text="بحث" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
                </div>

                <div>
                    <asp:Button ID="btnReset" runat="server" Text="إعادة تعيين" CssClass="btn btn-secondary" OnClick="btnReset_Click" />
                </div>
                <asp:Button ID="btnExport" runat="server" Text="تصدير Excel" OnClick="btnExport_Click" />
            </div>
        </div>

        <asp:GridView ID="gvSuspicious" runat="server" AutoGenerateColumns="False"
            CssClass="custom-table" GridLines="None" EmptyDataText="لا توجد محاولات مشبوهة حالياً.">
            <Columns>
                <asp:TemplateField HeaderText="الموظف المحاول">
                    <ItemTemplate>
                        <strong><%# Eval("AttemptedFullName") %></strong><br />
                        <span class="device-info">ID: <%# Eval("AttemptedFileNumber") %></span>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="الجهاز مرتبط بـ">
                    <ItemTemplate>
                        <span style="display:inline-block; background:#fff3cd; color:#856404; border:1px solid #ffeeba; border-radius:20px; padding:6px 12px; font-size:13px; font-weight:bold;">
                            <%# Eval("ExistingFullName") %> (ID: <%# Eval("ExistingUserID") %>)
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="تفاصيل التقنية">
                    <ItemTemplate>
                        <div class="device-info">
                            <i class="fas fa-globe"></i> <%# Eval("BrowserName") %><br />
                            <i class="fas fa-desktop"></i> <%# Eval("PlatformName") %><br />
                            <i class="fas fa-network-wired"></i> IP: <%# Eval("AttemptIP") %>
                        </div>

                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="التوقيت">
                    <ItemTemplate>
                        <i class="far fa-clock"></i>
                        <%# Eval("AttemptTime", "{0:yyyy-MM-dd HH:mm}") %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="ملاحظة">
                    <ItemTemplate>
                        <%# Eval("Note") %>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

    </div>
</div>

</asp:Content>