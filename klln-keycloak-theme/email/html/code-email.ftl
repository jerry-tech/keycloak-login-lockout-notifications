<#--<html>-->
<#--<body>-->
<#--Hello World!, your code is-->
<#--${kcSanitize(msg("emailCodeBody", code))?no_esc}-->
<#--</body>-->
<#--</html>-->


<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<meta http-equiv="X-UA-Compatible" content="IE=edge"/>
	<style type="text/css">
		/* CLIENT-SPECIFIC STYLES */
		body, table, td, a {
			-webkit-text-size-adjust: 100%;
			-ms-text-size-adjust: 100%;
		}

		/* Prevent WebKit and Windows mobile changing default text sizes */
		table, td {
			mso-table-lspace: 0pt;
			mso-table-rspace: 0pt;
		}

		/* Remove spacing between tables in Outlook 2007 and up */
		img {
			-ms-interpolation-mode: bicubic;
		}

		/* Allow smoother rendering of resized image in Internet Explorer */

		/* RESET STYLES */
		img {
			border: 0;
			height: auto;
			line-height: 100%;
			outline: none;
			text-decoration: none;
		}

		table {
			border-collapse: collapse !important;
		}

		body {
			height: 100% !important;
			margin: 0 !important;
			padding: 0 !important;
			width: 100% !important;
		}

		a {
			color: #01AF48;
			text-decoration: none;
		}

		/* iOS BLUE LINKS */
		a[x-apple-data-detectors] {
			color: inherit !important;
			text-decoration: none !important;
			font-size: inherit !important;
			font-family: inherit !important;
			font-weight: inherit !important;
			line-height: inherit !important;
		}

		/* MOBILE STYLES */
		@media screen and (max-width: 525px) {

			/* ALLOWS FOR FLUID TABLES */
			.wrapper {
				width: 100% !important;
				max-width: 100% !important;
			}

			/* ADJUSTS LAYOUT OF LOGO IMAGE */
			.logo img {
				margin: 0 auto !important;
			}

			/* USE THESE CLASSES TO HIDE CONTENT ON MOBILE */
			.mobile-hide {
				display: none !important;
			}

			.img-max {
				max-width: 100% !important;
				width: 100% !important;
				height: auto !important;
			}

			/* FULL-WIDTH TABLES */
			.responsive-table {
				width: 100% !important;
			}

			/* UTILITY CLASSES FOR ADJUSTING PADDING ON MOBILE */
			.padding {
				padding: 10px 5% 15px 5% !important;
			}

			.padding-meta {
				padding: 30px 5% 0px 5% !important;
				text-align: center;
			}

			.no-padding {
				padding: 0 !important;
			}

			.section-padding {
				padding: 50px 15px 50px 15px !important;
			}

			/* ADJUST BUTTONS ON MOBILE */
			.mobile-button-container {
				margin: 0 auto;
				width: 100% !important;
			}

			.mobile-button {
				padding: 15px !important;
				border: 0 !important;
				font-size: 16px !important;
				display: block !important;
			}

		}

		/* ANDROID CENTER FIX */
		div[style*="margin: 16px 0;"] {
			margin: 0 !important;
		}
	</style>
</head>
<body style="margin: 0 !important; padding: 0 !important;">

<!-- HIDDEN PREHEADER TEXT --
<div style="display: none; font-size: 1px; color: #fefefe; line-height: 1px; font-family: Helvetica, Arial, sans-serif; max-height: 0px; max-width: 0px; opacity: 0; overflow: hidden;">
    Hidden Text
</div>-->

<!-- HEADER -->
<table border="0" cellpadding="0" cellspacing="0" width="100%">
	<tr>
		<td bgcolor="#fff" align="center">
			<!--[if (gte mso 9)|(IE)]>
			<table align="center" border="0" cellspacing="0" cellpadding="0" width="500">
				<tr>
					<td align="center" valign="top" width="500">
			<![endif]-->
			<table border="0" cellpadding="0" cellspacing="0" width="100%" style="max-width: 500px;" class="wrapper">
				<tr>
					<td align="left" valign="top" style="padding: 15px 0;" class="logo">
						<a href="https://klln.xxxx.com" title="Go to klln website" target="_blank">
							<img alt="Logo" src="https://klln.xxxx.com/assets/img/email/logo.png" width="350"
								 style="display: block; font-family: Helvetica, Arial, sans-serif; color: #ffffff; font-size: 16px;"
								 border="0">
						</a>
					</td>
				</tr>
			</table>


			<table border="0" cellpadding="0" cellspacing="0" width="100%" class="wrapper">
				<tr>
					<td align="left" valign="top" style="padding: 1px 0;" class="logo">
						<hr style="border:1px solid #ddd">
					</td>
				</tr>
			</table>


			<!--[if (gte mso 9)|(IE)]>
			</td>
			</tr>
			</table>
			<![endif]-->
		</td>
	</tr>


	<tr>
		<td bgcolor="#ffffff" align="center" style="padding: 20px 15px 20px 15px;" class="section-padding">
			<!--[if (gte mso 9)|(IE)]>
			<table align="center" border="0" cellspacing="0" cellpadding="0" width="500">
				<tr>
					<td align="center" valign="top" width="500">
			<![endif]-->
			<table border="0" cellpadding="0" cellspacing="0" width="100%" style="max-width: 500px;"
				   class="responsive-table">
				<tr>
					<td>


						<!-- Email Body -->
						<table width="100%" border="0" cellspacing="0" cellpadding="0">

							<tr>
								<td>
									<!-- Message Body -->
									<table width="100%" border="0" cellspacing="0" cellpadding="0"
										   style="font-size: 16px; line-height: 25px; font-family: Helvetica, Arial, sans-serif; color: #666666;">
										<tr>
											<td align="left"
												style="font-size: 25px; font-family: Helvetica, Arial, sans-serif; color: #295B2A; padding-top: 30px;"
												class="padding">
                                                ${title}
											</td>
										</tr>
										<tr>
											<td align="left"
												style="padding: 20px 0 0 0; font-size: 16px; line-height: 25px; font-family: Helvetica, Arial, sans-serif; color: #666666;"
												class="padding">
												Hello ${name?capitalize},
												<br><br>
                                                ${message}<br><br></td>
										</tr>
									</table>
									<br><br>
								</td>
							</tr>

						</table>
					</td>
				</tr>
			</table>
			<!--[if (gte mso 9)|(IE)]>
			</td>
			</tr>
			</table>
			<![endif]-->
		</td>
	</tr>
	<tr>
		<td bgcolor="#F5F7FA" align="center" style="padding: 10px 15px 8px 15px;" class="section-padding">
			<!--[if (gte mso 9)|(IE)]>
			<table align="center" border="0" cellspacing="0" cellpadding="0" width="500">
				<tr>
					<td align="center" valign="top" width="500">
			<![endif]-->
			<table border="0" cellpadding="0" cellspacing="0" width="100%" style="max-width: 500px;"
				   class="responsive-table">
				<tr>
					<td>
						<!-- FOOTER SECTION -->
						<table width="100%" border="0" cellspacing="0" cellpadding="0">

							<tr>
								<td align="left"
									style="padding: 6px 0 6px 0; font-size: 12px; line-height: 20px; font-family: Helvetica, Arial, sans-serif; color: #666666;"
									class="padding">If you believe you have received this email in error, kindly ignore
									or email: <a style="color:#666666"
												 href="mailto:customercare@nimc.gov.ng">customercare@nimc.gov.ng</a>
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
			<!--[if (gte mso 9)|(IE)]>
			</td>
			</tr>
			</table>
			<![endif]-->
		</td>
	</tr>
	<tr>


	</tr>
	<tr>
		<td bgcolor="#ffffff" align="center" style="border-top:2px solid #469948; padding: 20px 20px;">
			<!--[if (gte mso 9)|(IE)]>
			<table align="center" border="0" cellspacing="0" cellpadding="0" width="500">
				<tr>
					<td align="center" valign="top" width="500">
			<![endif]-->
			<!-- UNSUBSCRIBE COPY -->
			<table width="100%" border="0" cellspacing="0" cellpadding="0" align="center" style="max-width: 500px;"
				   class="responsive-table">
				<tr>
					<td align="left"
						style="font-size: 11px; line-height: 18px; font-family: Helvetica, Arial, sans-serif; color:#666666;">
						info@nimc.gov.ng <span style="color:#FFCD05; font-weight:bold">|</span> 08185828248, 0818868117
						<br>
						Copyright 2022c. National Identity Management Commission.
					</td>
                    <#--                    <td align="right">-->
                    <#--                        <img src="https://ncbs.ng/assets/images/email/nimc-logo-footer.png" alt="logo" width="38"-->
                    <#--                             height="38"-->
                    <#--                             style="display: block; font-family: Helvetica, Arial, sans-serif; color: #ffffff; font-size: 16px;"-->
                    <#--                             border="0">-->
                    <#--                    </td>-->


				</tr>
			</table>
			<!--[if (gte mso 9)|(IE)]>
			</td>
			</tr>
			</table>
			<![endif]-->
		</td>
	</tr>
</table>
</body>
</html>
