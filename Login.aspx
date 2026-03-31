
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="HR_Attendance_web.Login" %>
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SmartLog Login</title>

    <link href="https://fonts.googleapis.com/css2?family=Tajawal:wght@400;500;700;800&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Tajawal', sans-serif;
        }

        html, body {
            height: 100%;
        }



   
body{
    margin:0;
    min-height:100vh;

    background-image:url('images/loginn.png');
    background-repeat:no-repeat;
    background-position:center;
    background-size:150vh;

    background-color:#eef4fb;

    display:flex;
    justify-content:center;
    align-items:center;
}

.glass-card{
    width:480px;   /* كان 420 */

    background:rgba(255,255,255,0.9);
    border-radius:30px;

    padding:50px 50px;

    box-shadow:0 25px 50px rgba(0,0,0,0.12);

    transform:translateX(40px);
    button{
    width:100%;
}



.main-title{
    font-size:48px;
    font-weight:900;
    margin-bottom:8px;
}

.sub-title{
    font-size:18px;
    margin-bottom:24px;
}

.login-form {
    display: flex;
    flex-direction: column;
    gap: 22px;
    max-width: 460px;
    margin: 0 auto;
}

.input-container label {
    display: block;
    text-align: right;
    font-size: 24px;
    font-weight: 800;
    color: #1f2937;
    margin-bottom: 10px;
}

.input-wrapper {
    position: relative;
}

.form-control {
    width: 100%;
    height: 72px;
    padding: 16px 56px;
    font-size: 24px;
    border-radius: 22px;
    border: 2px solid #cad8ec;
    background: linear-gradient(135deg, #eef5ff 0%, #e7f0fa 100%);
    color: #111827;
    box-sizing: border-box;
}

.form-control:focus {
    outline: none;
    border-color: #3b82f6;
    box-shadow: 0 0 0 4px rgba(59,130,246,0.12);
}

.input-icon {
    position: absolute;
    top: 50%;
    right: 18px;
    transform: translateY(-50%);
    font-size: 24px;
    color: #607089;
}

.toggle-password {
    position: absolute;
    top: 50%;
    left: 18px;
    transform: translateY(-50%);
    font-size: 24px;
    color: #607089;
    cursor: pointer;
}

.submit-btn {
    width: 100%;
    height: 68px;
    border: none;
    border-radius: 22px;
    background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
    color: white;
    font-size: 24px;
    font-weight: 900;
    cursor: pointer;
    box-shadow: 0 12px 24px rgba(37,99,235,0.22);
    margin-top: 4px;
}

.submit-btn:hover {
    transform: translateY(-1px);
    box-shadow: 0 14px 28px rgba(37,99,235,0.28);
}

.geofence-alert {
    max-width: 460px;
    margin: 0 auto 20px auto;
    padding: 15px 18px;
    border-radius: 18px;
    background: rgba(255, 241, 241, 0.96);
    border: 1px solid #efb3b3;
    color: #b42318;
    font-size: 20px;
    font-weight: 800;
    line-height: 1.8;
}

.footer-section {
    margin-top: 30px;
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 16px;
    font-size: 20px;
    color: #667085;
}

.footer-link-btn {
    background: none;
    border: none;
    color: #667085;
    font-size: 20px;
    font-weight: 700;
    cursor: pointer;
}

.footer-link-btn:hover {
    color: #2563eb;
}

.separator {
    color: #c4ccd8;
}

.message-label {
    display: block;
    margin-top: 10px;
    text-align: center;
    font-size: 18px;
    font-weight: 700;
}

        @media (max-width: 600px) {
            .glass-card {
                padding: 28px 18px;
                border-radius: 22px;
            }

            .main-title {
                font-size: 42px;
            }

            .sub-title {
                font-size: 14px;
            }

            .logo-section img {
                width: 120px;
            }

            .form-control {
                font-size: 16px;
            }

            .submit-btn {
                font-size: 16px;
            }
        }
        .lang-switch{
    margin-top: 18px;
    margin-bottom: 8px;
    text-align: center;
}

.lang-btn{
    background: #eef4ff;
    color: #2f5bff;
    border: 1px solid #cddcff;
    border-radius: 12px;
    padding: 10px 18px;
    font-size: 14px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s ease;
}

.lang-btn:hover{
    background: #dfeaff;
}
.footer-link-btn{
    background:none;
    border:none;
    color:#5d6b82;
    font-size:20px;
    font-weight:700;
    cursor:pointer;
    font-family:'Segoe UI', sans-serif;
}

.footer-link-btn:hover{
    color:#2563eb;
}
.login-container{
    display:flex;
    align-items:center;
    gap:60px;
}

.login-image img{
    width:420px;
}

.glass-card{
    width:380px;
}.main-container{
    display:flex;
    align-items:center;
    justify-content:center;
    gap:120px;
}
    </style>

    <script>
        const allowedLat = 24.6899;
        const allowedLng = 46.6833;
        const allowedRadius = 2000;

        function getDistance(lat1, lon1, lat2, lon2) {
            const R = 6371000;
            const dLat = (lat2 - lat1) * Math.PI / 180;
            const dLon = (lon2 - lon1) * Math.PI / 180;

            const a =
                Math.sin(dLat / 2) * Math.sin(dLat / 2) +
                Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) *
                Math.sin(dLon / 2) * Math.sin(dLon / 2);

            const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
            return R * c;
        }

        function validateLocation() {
            const btn = document.getElementById('<%= btnLogin.ClientID %>');
            const hiddenBtn = document.getElementById('<%= btnLoginHidden.ClientID %>');
            const alertBox = document.getElementById('geoAlert');

            btn.value = 'جاري التحقق...';

            if (alertBox) {
                alertBox.style.display = 'none';
            }

            if (!navigator.geolocation) {
                alert('المتصفح لا يدعم تحديد الموقع');
                btn.value = 'تأكيد الحضور / الانصراف';
                return false;
            }

            navigator.geolocation.getCurrentPosition(
                function (position) {
                    const userLat = position.coords.latitude;
                    const userLng = position.coords.longitude;
                    const distance = getDistance(userLat, userLng, allowedLat, allowedLng);

                    if (distance <= allowedRadius) {
                        hiddenBtn.click();
                    } else {
                        if (alertBox) {
                            alertBox.style.display = 'block';
                        }
                        btn.value = 'تأكيد الحضور / الانصراف';
                    }
                },
                function () {
                    alert('تعذر الحصول على الموقع GPS، تأكدي من تفعيله');
                    btn.value = 'تأكيد الحضور / الانصراف';
                },
                {
                    enableHighAccuracy: true,
                    timeout: 10000,
                    maximumAge: 0
                }
            );

            return false;
        }

        function togglePassword() {
            const txt = document.getElementById('<%= txtPassword.ClientID %>');
            const eye = document.getElementById('toggleEye');

            if (txt.type === 'password') {
                txt.type = 'text';
                eye.
                    className = 'far fa-eye toggle-password';
            } else {
                txt.type = 'password';
                eye.className = 'far fa-eye-slash toggle-password';
            }
        } let isArabic = true;

        function toggleLanguage() {
            const lblFileNumber = document.getElementById("lblFileNumber");
            const lblPassword = document.getElementById("lblPassword");
            const mainTitle = document.getElementById("mainTitle");
            const subTitle = document.getElementById("subTitle");
            const txtSecurity = document.getElementById("txtSecurity");
            const txtBilingual = document.getElementById("txtBilingual");
            

            const txtFileNumber = document.getElementById('<%= txtFileNumber.ClientID %>');
    const txtPassword = document.getElementById('<%= txtPassword.ClientID %>');
    const btnLogin = document.getElementById('<%= btnLogin.ClientID %>');

    isArabic = !isArabic;

    if (isArabic) {
        document.documentElement.lang = "ar";
        document.body.style.direction = "rtl";

        lblFileNumber.innerText = "رقم الملف";
        lblPassword.innerText = "كلمة المرور";
        mainTitle.innerText = "SmartLog";
        subTitle.innerText = "نظام ذكي للحضور والانصراف";
        txtFileNumber.placeholder = "رقم الملف";
        txtPassword.placeholder = "كلمة المرور";
        btnLogin.value = "تأكيد الحضور / الانصراف";
        txtSecurity.innerHTML = '<i class="fas fa-lock"></i> الأمان';
        txtBilingual.innerHTML = '<i class="fas fa-language"></i> ثنائي اللغة';
 
    } else {
        document.documentElement.lang = "en";
        document.body.style.direction = "ltr";

        lblFileNumber.innerText = "File Number";
        lblPassword.innerText = "Password";
        mainTitle.innerText = "SmartLog";
        subTitle.innerText = "Smart Attendance & Departure System";
        txtFileNumber.placeholder = "File Number";
        txtPassword.placeholder = "Password";
        btnLogin.value = "Confirm Attendance / Departure";
        txtSecurity.innerHTML = '<i class="fas fa-lock"></i> Security';
        txtBilingual.innerHTML = '<i class="fas fa-language"></i> Bilingual';

    }
}
    </script>
</head>

<body>
    <form id="form1" runat="server">
 <div class="main-container">
    <div class="glass-card">




        <div class="title-section">
            <h1 class="main-title" id="mainTitle">SmartLog</h1>
            <p class="sub-title" id="subTitle">Smart Attendance &amp; Departure System</p>
        </div>

        <div class="geofence-alert" id="geoAlert" style="display:none;">
يجب أن تكون داخل النطاق المسموح لتأكيد الحضور  
        </div>

        <div class="login-form">

            <div class="input-container">
                <label id="lblFileNumber">رقم الملف</label>
                <div class="input-wrapper">
                    <i class="far fa-user input-icon"></i>
                    <asp:TextBox ID="txtFileNumber" runat="server" CssClass="form-control" placeholder="رقم الملف"></asp:TextBox>
                </div>
            </div>

            <div class="input-container">
                <label id="lblPassword">كلمة المرور</label>
                <div class="input-wrapper">
                    <i class="fas fa-lock input-icon"></i>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="كلمة المرور"></asp:TextBox>
                    <i id="toggleEye" class="far fa-eye-slash toggle-password" onclick="togglePassword()"></i>
                </div>
            </div>

            <asp:Button ID="btnLogin" runat="server" CssClass="submit-btn" Text="تأكيد الحضور / الانصراف" UseSubmitBehavior="false" OnClientClick="return validateLocation();" OnClick="btnLogin_Click1" />
            <asp:Button ID="btnLoginHidden" runat="server" Style="display:none;" OnClick="btnLoginSubmit_Click" />
            <asp:Label ID="lblMsg" runat="server" CssClass="message-label" Font-Bold="true"></asp:Label>
        </div>

        <div class="footer-section">
            <span id="txtSecurity"><i class="fas fa-lock"></i> Security</span>
            <span class="separator">•</span>
            <button type="button" class="footer-link-btn" onclick="toggleLanguage()" id="langBtn">
                <i class="fas fa-language"></i> Bilingual
            </button>
        </div>

    </div>

    </form>
</body>
</html>