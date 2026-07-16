<html>
<body style="margin:0;padding:0;background-color:#F9FAFF;font-family:Helvetica,Arial,sans-serif;">

<div style="background-color:#F9FAFF;padding:30px 0;">

    <!-- Main Content -->
    <table width="660"
           align="center"
           cellpadding="0"
           cellspacing="0"
           border="0"
           style="background:#FFFFFF;border:1px solid #D7DBDF;">

        <tr>
            <td style="padding:32px;">

                <h2 style="margin:0 0 20px;color:#1e1e1e;font-size:24px;font-weight:600;">
                    Reset Your Password
                </h2>

                <p style="font-size:16px;color:#5f5c5c;line-height:1.6;margin:0 0 18px;">
                    Hello ${(user.firstName)!""},
                </p>

                <p style="font-size:16px;color:#5f5c5c;line-height:1.7;margin:0 0 24px;">
                    We received a request to reset the password for your account on
                    <strong>${clientName}</strong>. Click the button below to choose a new password.
                </p>

                <!-- CTA Button -->
                <table cellpadding="0" cellspacing="0" border="0" style="margin:0 0 28px;">
                    <tr>
                        <td style="background-color:#0052CC;border-radius:4px;">
                            <a href="${link}"
                               style="display:inline-block;padding:14px 28px;font-size:16px;font-weight:600;color:#ffffff;text-decoration:none;border-radius:4px;">
                                Reset Password
                            </a>
                        </td>
                    </tr>
                </table>

                <!-- Info Box -->
                <table width="100%"
                       cellpadding="0"
                       cellspacing="0"
                       border="0"
                       style="background:#ECF1FC;border-left:4px solid #0052CC;margin-bottom:28px;">
                    <tr>
                        <td style="padding:18px;">
                            <table cellpadding="6" cellspacing="0" border="0">

                                <tr>
                                    <td style="color:#5f5c5c;font-weight:bold;padding-right:20px;">
                                        Time
                                    </td>
                                    <td style="color:#1e1e1e;">
                                        ${timestamp!""}
                                    </td>
                                </tr>

                                <tr>
                                    <td style="color:#5f5c5c;font-weight:bold;padding-right:20px;">
                                        IP Address
                                    </td>
                                    <td style="color:#1e1e1e;">
                                        ${ipAddress!"Unknown"}
                                    </td>
                                </tr>

                                <tr>
                                    <td style="color:#5f5c5c;font-weight:bold;padding-right:20px;">
                                        System
                                    </td>
                                    <td style="color:#1e1e1e;">
                                        ${clientName!""}
                                    </td>
                                </tr>

                            </table>
                        </td>
                    </tr>
                </table>

                <p style="font-size:16px;color:#5f5c5c;line-height:1.7;margin:0 0 18px;">
                    This link will expire in
                    <strong>${linkExpirationFormatter(linkExpiration)}</strong>.
                </p>

                <p style="font-size:16px;color:#5f5c5c;line-height:1.7;margin:0;">
                    If you did not request a password reset, please ignore this email and your
                    password will remain unchanged. If you're concerned about your account's
                    security, please contact your administrator immediately.
                </p>

            </td>
        </tr>

        <!-- Footer -->
        <tr>
            <td style="border-top:1px solid #D7DBDF;padding:26px;font-size:16px;color:#1e1e1e;">

                Regards,<br><br>

                The klln Team<br>

                <a href="${properties.baseUrl}"
                   style="color:#1551aa;text-decoration:none;">
                    ${properties.baseUrl}
                </a>

            </td>
        </tr>

    </table>

    <!-- Bottom Footer -->
    <table width="660" align="center" cellpadding="0" cellspacing="0" border="0" style="background-color:#f2f5fd;">
        <tr>
            <td style="padding:20px 0;text-align:center;font-size:14px;color:#959595;">
                Copyright ${.now?string('yyyy')}. All rights reserved.

            </td>
        </tr>
    </table>

</div>

</body>
</html>
