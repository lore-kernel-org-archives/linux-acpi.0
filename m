Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290869;
	b=JpTHUlmxZUD6HfqdwK0gXt7c8sFkEglaqYPHxKgGxQc0QNjhGwaM4vCcztcWKo3Oa3wu
	 zz7pcakr5pwjTtnqTK4qnzE1jtpcXVgQI88xLZilzaSrurJ9ix7oF0lheJULRduMF1Js/
	 MaTth8gD2mKYdgIO/RsGfsl16LF5rXgwGjCe4j0lix3OAFaGm1ePrUz+2NmI+iy3zxSiD
	 oPJS04s/TARxNH1rh/ax45i86OIIziuRtsnkkIgleEBuvMIoyfG4yLq3Cclf8fjGQS5TY
	 4S40Sllos5ZX8kPaX6A1sgAJ6OJpzJL3E0AOYJIGBlgLUBOT38AIcOjzrQZx60rWS5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290869;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=bqfyvfQ0jA2mtdxgeIS5uoLq8nxgExROaJy4Dhdyexg=;
	b=gai7Q4SSgmfnh0ZWWz+sCvyltN2vAld9V8fBElDOUKiPANZHlGs/PeJoDmdxv8w7Q1od
	 eqDPANF82EHRpkHqplKfyzA4C46yw2j2naj5p5TR3Gxay7iqtIxs0Seu60qlVhvxQ/vu8
	 GJJvg78zmAO8GVk4TE/1b8XXAUimv/NAzUP7lHn7K0MEVuDyvd9ZCjSdsL+EAf8hw84eL
	 en0pIrMGywPU0YKHM8KM3lDwcDdTtByzQiJ7soBbuDNrIBPF6oCZ3KUvCtQiR3XxqalHx
	 9JJu/+YfwGPcd8r9aKXzIvi/Avo7d79huNf7ZUI47F7cOwPa3iesdcbC3zeFBDcnosQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=macfixer.at;
	spf=pass smtp.mailfrom=macfixer.at;
	dkim=pass header.d=macfixer.at header.i=@macfixer.at header.a=rsa-sha256 header.s=sig1 header.b=lCy9B+41;
	arc=none smtp.remote-ip=57.103.64.134
Received: from outbound.pv.icloud.com (pv-2002i-snip4-3.eps.apple.com [57.103.64.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C352606A32E
	for <linux-acpi@vger.kernel.org>; Sat, 26 Dec 2026 13:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C352606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=macfixer.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=macfixer.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=macfixer.at header.i=@macfixer.at header.a=rsa-sha256 header.s=sig1 header.b=lCy9B+41
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-7 (Postfix) with ESMTPS id E5BAA180108D;
	Sat, 26 Dec 2026 13:14:26 +0000 (UTC)
X-ICL-RepId: 01a2b27d-02a0-76d8-ab8a-2948a36f12ad
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=macfixer.at; s=sig1; t=1798290868; x=1829826868; bh=bqfyvfQ0jA2mtdxgeIS5uoLq8nxgExROaJy4Dhdyexg=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=lCy9B+41rNyI6g1HDdLz/VhkxcNFUQktO2SiloOH6Ye+ygbXNXQDPec68kVlYLy1RKaLX36Rur3tHbZ4hTdr4hPNe9ipUU5vJStJw6EQn7DmQT7YOE4hRJcnMtFxqoiTrY6Tdc0uEt9Thvpf3xVgESDG4cKTBODtS/96QDFiooxkETV3ObBekQWMR20Et6SmDktzv2QDmvGkaFKlnOFlDvsA+aoASd5HLuRTbJZsGA07MIOzm9KNMFzFLBB4KU6+ptautIXQQMjJkJKkA/S/72RkrgUlRVPV6u+WXKjOMEKaWw6n/bBY88BjGT7ee+g27NIUyA94irlkduRz90QLsg==
mail-alias-created-date: 1649092896769
Received: from heidi-MacBook.telekom.ip (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-7 (Postfix) with ESMTPSA id F32711800813;
	Sat, 26 Dec 2026 13:14:24 +0000 (UTC)
From: Michael Kobler <office@macfixer.at>
To: rafael@kernel.org,
	linux-acpi@vger.kernel.org
Cc: Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] ACPI: SBSHC: Rate limit alarm callbacks
Date: Sat, 26 Dec 2026 14:14:18 +0100
Message-ID: <20261226131418.12050-3-office@macfixer.at>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226131418.12050-1-office@macfixer.at>
References: <20261226131418.12050-1-office@macfixer.at>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1MiBTYWx0ZWRfXzjI4qAvxhvOj
 By6LBLPJwP6OFIEnJg5tPLN8TyUq4HTfC/E0KoiZRHpxxHDEVgUWf/XGs3N/BdiDdySC682HBLI
 p+vXbzRgII1eUrYvv4JmMqFmgNT58hk=
X-Proofpoint-GUID: cklN7zzqNi6h48SThIOKU4aT6-VNI-Ef
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1MiBTYWx0ZWRfX7J5xCYayiwxI
 6nYvIFbHiV83QRtHE1S+Y+Kr89snnNV/kg9CmSAss2OG46Ef8W0q6tY1IlP9gceWIqxY/ZjNbJq
 Ia3pJ2MryAsU4AWUsDCsJE/HZEYMI1oNiErFQQ9jFUg3qGhVVZXAfX9Hw/mRb8M6bQCQEJxhugp
 WCz3E7Ra5hR3y9/IAxlHGcwHdtFE+6xM7xTHCQWG3rHsTLRyNIK12rTJcZngyh2p7SUrEOoLe1d
 YEm2RRZ4G/5IfYSYsbSHaUGlUbBDYzU8kOZJhhbeHZbn0VDoYxgiHQusYH7uSFC7oPcBNu7/Wie
 PtcMzxi4M8OuUbHBkaDzP9vWc4cMCMLGExx69D1VuVGifieFD1uj+7oR5K4efI=
X-Authority-Info-Out: v=2.4 cv=B84sQ+tM c=1 sm=1 tr=0 ts=6b2fbdb3
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=c8vfPlyRl1mTKFn8zNL0:22 a=yT6sIdzOf0r-iBnXWO0s:22 a=KBuDIyZ65oXLZZb54p4A:9
X-Proofpoint-ORIG-GUID: cklN7zzqNi6h48SThIOKU4aT6-VNI-Ef
X-JNJ: AAAAAAAB3VYbLgJ7cyTksd9RwIaqFs7vcNGbt87Bc9aJn4w6flFJEFC0mvQNpwFHI8V5c6
 NaXfUJNh6YO0s0GcRZYxNnZwU+71RN6fy31slPs43eRUwoxrE7O0rkHE/cMcLQ2K9Q+pS4
 DjVnB6928JqFyOKWwWXNXrogCLfPSZsdJNFw7Zrqp6PXgAZAjLwl9muNCFk8/oGZi2hQzy
 j/MIXlqFQkC8itwxZu/WLWpyDkYDzRV+nPZmEkM2t5NLcz3pIWGxEBvAo7QI+5Yfb4/JjL
 rjz81Idu9lWfsdmQuNTacI9VC0XhUtpAbkMnS/AYGQmIKb9oKZ6xDZWvcBlPpaQyeaxEAW
 /7XgZimQy4ATSGcMll1bBEit2DbZ5toWOutdRRK9gitNup4wud6MIT+l3nYLS2ZVNdZdvu
 VorAkBqyCtykQ/gMAh2hhpIfrSt5OilZhIfUE35uCYFpKnFK8hzPAeY+kpH+Z7O08aSpof
 iv93XumvmXrN2MPv0FiwuT8g2kgH2efntJje7wrkwZV3pGeEiubhi0Flv3/MQgUFQiI8pm
 wsmYOjc610xSV6cW3VsncOZw099T1lHUDQybJtGvfkBAGH0giiDk6+2G0AEl41rnh6Ov3a
 pE8VQHqWeCexnavI0prLg2TPG1pMfkiElZYuPvlXeu5qUr8tzgPLy6JMOBsoybhG2Ca+K+
 kqF2HzJABCDRcmYQPootlgUWgTmWlejZ7msjpeYifUmoTibYNxWPoVa7

On every SMBus alarm from the charger, the manager or a battery, the
SBS driver re-reads the charger and all batteries, which takes a dozen
or more SMBus transactions. Each of these transactions raises EC
queries of its own.

The battery in a MacBook4,1 raises alarms almost continuously. With
alarm handling no longer blocking the EC query workers, nothing slows
this loop down any more: we measured about 4600 GPE 0x17 interrupts
per second and irq/9-acpi using several percent of a CPU while the
machine was otherwise idle.

Coalesce alarms and call the SBS driver at most once every 2 seconds.
AC adapter plug and unplug are still reported within that time.

With this change the same machine is down to about 31 GPE 0x17
interrupts per second, battery values keep updating on battery power
and the charging state is shown again after the adapter is plugged in.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Michael Kobler <office@macfixer.at>
---
 drivers/acpi/sbshc.c | 37 +++++++++++++++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/sbshc.c b/drivers/acpi/sbshc.c
index 140e52671d8a7..2fc289a797f70 100644
--- a/drivers/acpi/sbshc.c
+++ b/drivers/acpi/sbshc.c
@@ -29,8 +29,13 @@ struct acpi_smb_hc {
 	void *context;
 	bool done;
 	struct work_struct alarm_work;
+	struct delayed_work callback_work;
+	unsigned long callback_last;
 };
 
+/* Minimum interval between two alarm callbacks to the SBS driver */
+#define ACPI_SMB_CALLBACK_INTERVAL	(2 * HZ)
+
 static int acpi_smbus_hc_probe(struct platform_device *pdev);
 static void acpi_smbus_hc_remove(struct platform_device *pdev);
 
@@ -207,6 +212,32 @@ static inline void acpi_smbus_callback(void *context)
 		hc->callback(hc->context);
 }
 
+static void acpi_smbus_callback_work(struct work_struct *work)
+{
+	struct acpi_smb_hc *hc = container_of(to_delayed_work(work),
+					      struct acpi_smb_hc, callback_work);
+
+	hc->callback_last = jiffies;
+	acpi_os_execute(OSL_NOTIFY_HANDLER, acpi_smbus_callback, hc);
+}
+
+/*
+ * The SBS driver re-reads the charger and all batteries on every alarm,
+ * which takes a dozen or more SMBus transactions. Some batteries (seen on
+ * MacBook4,1) raise alarms almost continuously, and each re-read triggers
+ * further alarms. Coalesce alarms and run the callback at most once per
+ * ACPI_SMB_CALLBACK_INTERVAL; AC plug/unplug is still reported within it.
+ */
+static void acpi_smbus_schedule_callback(struct acpi_smb_hc *hc)
+{
+	unsigned long next = hc->callback_last + ACPI_SMB_CALLBACK_INTERVAL;
+
+	if (delayed_work_pending(&hc->callback_work))
+		return;
+	schedule_delayed_work(&hc->callback_work,
+			      time_after(next, jiffies) ? next - jiffies : 0);
+}
+
 static void acpi_smbus_alarm_work(struct work_struct *work)
 {
 	struct acpi_smb_hc *hc = container_of(work, struct acpi_smb_hc,
@@ -226,8 +257,7 @@ static void acpi_smbus_alarm_work(struct work_struct *work)
 		case ACPI_SBS_CHARGER:
 		case ACPI_SBS_MANAGER:
 		case ACPI_SBS_BATTERY:
-			acpi_os_execute(OSL_NOTIFY_HANDLER,
-					acpi_smbus_callback, hc);
+			acpi_smbus_schedule_callback(hc);
 	}
 unlock:
 	mutex_unlock(&hc->lock);
@@ -282,6 +312,8 @@ static int acpi_smbus_hc_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	mutex_init(&hc->lock);
 	INIT_WORK(&hc->alarm_work, acpi_smbus_alarm_work);
+	INIT_DELAYED_WORK(&hc->callback_work, acpi_smbus_callback_work);
+	hc->callback_last = jiffies - ACPI_SMB_CALLBACK_INTERVAL;
 	init_waitqueue_head(&hc->wait);
 
 	platform_set_drvdata(pdev, hc);
@@ -303,6 +335,7 @@ static void acpi_smbus_hc_remove(struct platform_device *pdev)
 
 	acpi_ec_remove_query_handler(hc->ec, hc->query_bit);
 	cancel_work_sync(&hc->alarm_work);
+	cancel_delayed_work_sync(&hc->callback_work);
 	acpi_os_wait_events_complete();
 	kfree(hc);
 }
-- 
2.43.0

