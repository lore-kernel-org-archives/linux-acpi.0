Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798840704;
	b=zU3uBUpllmNa3gw1IM4R9OqqSb0mj+JYIVHu6ctlXRNu/XuWdQ0Rd/ti7184IXOHBM1/
	 eGvwKIQNG5z55kvxvNaSVpkDs4Id54ipOOxBGoF4RjNiWurxJl58gF8i8FOVE/HKfWlB1
	 CoGDKwG4ym/NfOqWQhoK9blrx3zJeuN6wPNnlJ/2mmovVqmP/fD0Dz5OLnFalNIiWGDaX
	 te/+AYZxO+NkOpJSmX95/OhD0wSqBYvOl02bZRlemDWp5P7vKIAxPn1fQY47ZtDxqUfgK
	 qMbFU/B4Pjohr3lN0UtTFkFCF41uRGLw9VxVyp6MVlbhuaFHa+ldnJBzhmYLuB0bLhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840704;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3RybI44BMa2c8WjBaSdIPO1+6PmDng218YP9j8YjHoI=;
	b=X1y/GbBRwVDI0bbU+qRksU/+qBUQX4XhU9YAc0Qa1Dm6D6xu/D6D37+JM/Lb5fF1yrnm
	 huE+0eJ3MkEqQIVheAfvngF+wRQrQts450P7/dNOvJJcXb88LuHnRTPiTl2j9Bek9iN18
	 j/c6gZI5ZqSg48jkhtO8MvyLY80XgHJKl0E0l1iRS2L4Gty9016hVSgfeMm9OlIJqtEQG
	 wrPOpF/NEmKju20UIAu621AZnkAV1uduxXq+QJXAcaTjYce7YtryTdPI8paEy9JAYjah3
	 SGmVTXbaUFm+BLlv9VmvEVVprbAZIWT2/n5K69X1kDGKjOmzUkYEW3BKlswNIc4aEJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gf47vGaZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECDF606A686;
	Fri,  1 Jan 2027 21:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gf47vGaZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798840704;
	b=R05arVH7AU4GCcIYMrnlMzVcuCMIgXtQwny0gOajRy3a99VFC9BOxbwQ6e3ZbOy/95jZ
	 L/JUvKHsn8uz8ONMG0RH3j837F+kZM5XE1prf0Hrq19jKoZXsv2VSXTOqXh0AuxCxc7/Z
	 pqfv5CVVi3gUWWc3PMA2SqINwXSyM0OU+wdEZyLQMeGKH3ZOVD0Qy/2+PKE7ZuoZyjpyS
	 rsa+t2Q/3QMXcn9yL1I2iR402qxim2kgdvwDqhde2hzgyo5Z0SDIDVXLqPItnASkkjTiO
	 tv96leUafCDtl/zDJXwMFDnKy0baaxoWQNsMKuZFx94nBQaichfq8tK0klmSh0JyFGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798840704;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3RybI44BMa2c8WjBaSdIPO1+6PmDng218YP9j8YjHoI=;
	b=Yvx0lmjk3n/LbURJHMzRxg70G4hAbYUOuzGj/+8O2V1MBFCZKytN8yJVgAhaIxYbWx78
	 gopKnEGw8/0R0yQpVYOB0QN/d+muQV63VJb5ea464vcgI4UUEe5RsC3f4QpqiMQY0uMqA
	 BTeSFuE8p/hykVn/S26i+qHqcfhL478ha0v8DrkaGv9LsgZRoUf+jYaDePiTAGnMgipdE
	 4Rg74V9yttmZP6DrOPMvGfEOcKNwDyL8b3MIpBDoorLAKCuC253MdcDhVWqW0pGq1hrNn
	 WBK+ZJcl0wXpSNQJg1UnV17CSE48mQ/drvW5gE1wf/iCuTg4dUxEGHdvoekwL9YfINQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E6CE01F000C4;
	Fri,  1 Jan 2027 21:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798840704;
	bh=3RybI44BMa2c8WjBaSdIPO1+6PmDng218YP9j8YjHoI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gf47vGaZ7I4wvGZUWetYY057CJTLgi8RJZ2MD+C6gaGEJ8kberFZyUmhV9MV1sW8e
	 wUn5H7TWRXUfW74zbfvgUEi7RImQ3cSykoClkJNCZH74UAnltmoAkqFvcWkZ2QKL/N
	 OOvVwMOKde02RqAgOOtEniqDg2HqsJcGdI5zp2dc0BrMWFoiJKEUKuVsmqGJTyP9qo
	 AW7xGxTNKZa2wCd5glZ1Q74ACSh18iQ2kUsrqwy0j5GKqDDDsk5XeoaGya5jU+ds17
	 3NLrJ9OF3n/4P+sJn9aML27McsdNh6KZGMIRw2DEH2CyjdFSHAUt+Bho2Ksdq4r/hO
	 WGDFgC6pxbxHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 76DA5551EA;
	Fri,  1 Jan 2027 21:58:23 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Fri, 01 Jan 2027 22:58:23 +0100
Subject: [PATCH] ACPI: TAD: Clear expired timer wake status on resume and
 shutdown
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-acpi-tad-clear-wake-status-v1-1-af0d583f4f80@how.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMAwA0F+RnBdoA+Lcr8gOWc1ctqHS1CmI/
 76qx3d5K5hEFYNbsUKUn5oOfYa/FBBe3HeC2mYDOaqcdx45jIqJWwxf4YgzfwQtcZoMSyKqKyp
 rd2XIwRjlqcuRN/fTNj3eEtI+wrb9ATDdnf5+AAAA
X-Change-ID: 20270101-acpi-tad-clear-wake-status-52229725908a
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798840703; l=4730;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=P62FcdzOrd0zM+F4w/jPV0aPg4Af5HCMpcW+eHkNWek=;
 b=YFwT7LPX31zlpPp+6YPEeHvRVSdnPydPJHDLl7XNZITVMKNS1M3tCFNut+ETMplKm3ZC8GNGB
 mmZFc9TiUW1AymMCphMIMKIt4gVZuGW/7vOl0ZgYGs8MEggm7HBwcJT
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

Per ACPI 6.6 Section 9.17.8-9.17.9, the platform sets wake status bits
in _GWS when an AC or DC TAD timer expires or wakes the system, and
OSPM is responsible for clearing them via _CWS.

Currently acpi-tad only calls _CWS during driver removal or explicit
sysfs writes. After an RTC wake from suspend-to-idle (where
DPM_FLAG_MAY_SKIP_RESUME may also skip .resume) or when an alarm
expires in S0, the uncleared _GWS wake latch can cause embedded
controllers (such as on the Lenovo Yoga Pro 9 15N1X11) to immediately
wake the system back up upon entering S5 for hibernation
(HIBERNATION_SHUTDOWN) or poweroff.

Clear non-zero _GWS status via _CWS in .complete and .shutdown
(leaving any unexpired future alarm with _GWS == 0 intact), and clear
stale _CWS status when programming or disabling alarms in
acpi_tad_rtc_set_alarm().

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
 drivers/acpi/acpi_tad.c | 59 ++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 54 insertions(+), 5 deletions(-)

diff --git a/drivers/acpi/acpi_tad.c b/drivers/acpi/acpi_tad.c
index 72ede7f59..16cc5e38c 100644
--- a/drivers/acpi/acpi_tad.c
+++ b/drivers/acpi/acpi_tad.c
@@ -403,7 +403,7 @@ static ssize_t acpi_tad_policy_read(struct device *dev, char *buf, u32 timer_id)
 	return acpi_tad_wake_read(dev, buf, "_TIP", timer_id, policy_specval);
 }
 
-static int acpi_tad_clear_status(struct device *dev, u32 timer_id)
+static int __acpi_tad_clear_status(struct device *dev, u32 timer_id)
 {
 	acpi_handle handle = ACPI_HANDLE(dev);
 	union acpi_object args[] = {
@@ -418,10 +418,6 @@ static int acpi_tad_clear_status(struct device *dev, u32 timer_id)
 
 	args[0].integer.value = timer_id;
 
-	PM_RUNTIME_ACQUIRE(dev, pm);
-	if (PM_RUNTIME_ACQUIRE_ERR(&pm))
-		return -ENXIO;
-
 	guard(mutex)(&acpi_tad_aml_lock);
 
 	status = acpi_evaluate_integer(handle, "_CWS", &arg_list, &retval);
@@ -431,6 +427,15 @@ static int acpi_tad_clear_status(struct device *dev, u32 timer_id)
 	return 0;
 }
 
+static int acpi_tad_clear_status(struct device *dev, u32 timer_id)
+{
+	PM_RUNTIME_ACQUIRE(dev, pm);
+	if (PM_RUNTIME_ACQUIRE_ERR(&pm))
+		return -ENXIO;
+
+	return __acpi_tad_clear_status(dev, timer_id);
+}
+
 static int acpi_tad_status_write(struct device *dev, const char *buf, u32 timer_id)
 {
 	int ret, value;
@@ -738,6 +743,7 @@ static int acpi_tad_rtc_set_alarm(struct device *dev, struct rtc_wkalrm *t)
 			return -EINVAL;
 	}
 
+	__acpi_tad_clear_status(dev, ACPI_TAD_AC_TIMER);
 	ret = __acpi_tad_wake_set(dev, "_STV", ACPI_TAD_AC_TIMER, value);
 	if (ret && t->enabled)
 		return ret;
@@ -747,6 +753,7 @@ static int acpi_tad_rtc_set_alarm(struct device *dev, struct rtc_wkalrm *t)
 	 * as the AC alarm timer.
 	 */
 	if (dd->capabilities & ACPI_TAD_DC_WAKE) {
+		__acpi_tad_clear_status(dev, ACPI_TAD_DC_TIMER);
 		ret = __acpi_tad_wake_set(dev, "_STV", ACPI_TAD_DC_TIMER, value);
 		if (ret && t->enabled) {
 			__acpi_tad_wake_set(dev, "_STV", ACPI_TAD_AC_TIMER,
@@ -938,13 +945,55 @@ static int acpi_tad_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static void acpi_tad_clear_timer_status(struct device *dev, u32 timer_id)
+{
+	unsigned long long retval;
+
+	if (!__acpi_tad_wake_read(dev, "_GWS", timer_id, &retval) && retval)
+		__acpi_tad_clear_status(dev, timer_id);
+}
+
+static void acpi_tad_clear_wakeup_status(struct device *dev)
+{
+	struct acpi_tad_driver_data *dd = dev_get_drvdata(dev);
+
+	if (!(dd->capabilities & (ACPI_TAD_AC_WAKE | ACPI_TAD_DC_WAKE)))
+		return;
+
+	PM_RUNTIME_ACQUIRE(dev, pm);
+	if (PM_RUNTIME_ACQUIRE_ERR(&pm))
+		return;
+
+	if (dd->capabilities & ACPI_TAD_AC_WAKE)
+		acpi_tad_clear_timer_status(dev, ACPI_TAD_AC_TIMER);
+
+	if (dd->capabilities & ACPI_TAD_DC_WAKE)
+		acpi_tad_clear_timer_status(dev, ACPI_TAD_DC_TIMER);
+}
+
+static void acpi_tad_shutdown(struct platform_device *pdev)
+{
+	acpi_tad_clear_wakeup_status(&pdev->dev);
+}
+
+static void __maybe_unused acpi_tad_complete(struct device *dev)
+{
+	acpi_tad_clear_wakeup_status(dev);
+}
+
+static const struct dev_pm_ops __maybe_unused acpi_tad_pm_ops = {
+	.complete = acpi_tad_complete,
+};
+
 static struct platform_driver acpi_tad_driver = {
 	.driver = {
 		.name = "acpi-tad",
 		.acpi_match_table = acpi_tad_ids,
 		.dev_groups = acpi_tad_groups,
+		.pm = pm_sleep_ptr(&acpi_tad_pm_ops),
 	},
 	.probe = acpi_tad_probe,
+	.shutdown = acpi_tad_shutdown,
 };
 MODULE_DEVICE_TABLE(acpi, acpi_tad_ids);
 

---
base-commit: 7161004595a766697526af856704f9cebad77ff6
change-id: 20270101-acpi-tad-clear-wake-status-52229725908a

Best regards,
--  
Peter Favrholdt <linux@how.dk>


