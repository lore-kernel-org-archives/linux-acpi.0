Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.65.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290879;
	b=mMBZZfbBRJ2rA6wPuxrIMlmJm9LN9atR9VXW2Vfqvz9yaJUWe5rk1tLq8WZHiGTfEFDO
	 U+eR2RDHa2RwHumh1jwqzmpLpD14l37kxqneBSASHVWSEZKhIpaBzluDzparvA12ly91D
	 Oixtb2PXrrzQuZCfJvnLTdAbMr5cwNpRjsHDAll6PwIGLNsTsKtHKF1W6Dhb5g3bEGzwC
	 lY15sg7TPTBC8tUUGOqfLHLKXDEjykPLvqgPZbgjYWYFotHdaTA7TuZUrhjHj7wcWTgMP
	 lWwaceSyHE7GoibVJsS4ppiM1LiN85c1gCCmiqRCNUw+xAOVwqSQCX8iSHP60TzVm0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290879;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-JNJ;
	bh=EXmb6rw1l3X+vrIQktZeBkY+3cTadWfaizngSYUYftg=;
	b=GwSHlf15ynDqpmVMTnqHV+5/EV9pV76YD33TCMfTP/rQg8is1MhH7XEQXD57/5tfXxfn
	 e72dsnIENUQgfIq9rvYK2I32S99NZaMVKEK7iCVOIqdOuHMw41Kciq20M1wi6Wjrlo73I
	 2GguKPtK/on+HMghjrYdEzzmYBmcmezApAtEERtUiyjfMVfhsRYO0n7NdW2uU9GdrtYjM
	 qxWyr+Qne9F504z6MZ8fUYJhmXMudE6VLt0te+rsqHXAEd/ZjTeBkbchfJDUCukpMuGgF
	 lF6Yha0y1J0I5Eyj1uuIOqp26V7NCrMQGb9hH3KRGztJj/Fkx4SnH1HdfLJ8rDWydxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=macfixer.at;
	spf=pass smtp.mailfrom=macfixer.at;
	dkim=pass header.d=macfixer.at header.i=@macfixer.at header.a=rsa-sha256 header.s=sig1 header.b=jFTn1If+;
	arc=none smtp.remote-ip=57.103.65.150
Received: from outbound.pv.icloud.com (pv-2004b-snip4-10.eps.apple.com [57.103.65.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C69F8606A320
	for <linux-acpi@vger.kernel.org>; Sat, 26 Dec 2026 13:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C69F8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=macfixer.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=macfixer.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=macfixer.at header.i=@macfixer.at header.a=rsa-sha256 header.s=sig1 header.b=jFTn1If+
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-7 (Postfix) with ESMTPS id AECA6180014E;
	Sat, 26 Dec 2026 13:14:25 +0000 (UTC)
X-ICL-RepId: 01a2b27d-00a7-7477-97dc-579f1b769832
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=macfixer.at; s=sig1; t=1798290878; x=1829826878; bh=EXmb6rw1l3X+vrIQktZeBkY+3cTadWfaizngSYUYftg=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=jFTn1If+NEiKB7bX4ZeKMQdnCtm6YzmGNi+4zPiciyrYaWdyzeN82pONdonVzBQAVtg9+5v87CAXXFMeVdn+sge1LRicYvCCWthFWW9IsdgXNCCL+Akozycu2xqnJcgY6fYlv2wZrW/KPlYYRzNzMCAstoDxWRoLc0l/SrQctUBW0KlErSnu6xHO45J6k3bDWKeK1isUZg1vayjf/U8cHPlL2VLMu0Fvv5G3+UwL13+8GdcW++/AjsDVZFaBUlZuEV/oGfvOE2+5Wi1Kfbk4mBDqbJGNDacmmieOZSm1R0r6tTIAvEdjxidtUOzcSt+I675O1Z3UgyJenxyj1CngqA==
mail-alias-created-date: 1649092896769
Received: from heidi-MacBook.telekom.ip (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-7 (Postfix) with ESMTPSA id F3B4A1801090;
	Sat, 26 Dec 2026 13:14:22 +0000 (UTC)
From: Michael Kobler <office@macfixer.at>
To: rafael@kernel.org,
	linux-acpi@vger.kernel.org
Cc: Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] ACPI: SBSHC: Do not block EC query workers in smbus_alarm()
Date: Sat, 26 Dec 2026 14:14:17 +0100
Message-ID: <20261226131418.12050-2-office@macfixer.at>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1MiBTYWx0ZWRfXyAhxObASGlY3
 ECTKzv9hdZktmVi1DcBJyX8P30A7GTI3qxdrOSwB3/1r6JUgNNynr79MDfQEpwepPpXqtiMR7IB
 OShDHXdNqjQOs/c/kXWHHiz8A4DI3gU=
X-Authority-Info-Out: v=2.4 cv=fvdJ914f c=1 sm=1 tr=0 ts=6b2fbdb4
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=wbbCu9YnSpm8ZdSLOl1R:22 a=_mclknXjrhVi08tC7Eh6:22 a=TUyi9QIpz63GpgradrwA:9
 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19
X-Proofpoint-ORIG-GUID: J3pn8HW3p613KdBjFeX4reolFW-J1eaQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1MiBTYWx0ZWRfX27QcfGyLcFPT
 Dg+YzCLKG9taYuG4I9soxX+MYTstCRNhM5QQloszn3lHRhamVvllP/6LjsHDNVRfjb3Cc7ST3yP
 q4vaUdoN/MhmnEex5sJGiPxFmU9QFxFbiKjryX4jbV2idp0BazFtoTCmJDez97qeat0Kn3rMsw0
 NGCYIy/mLRCBZW8UqsMf+wlVI65yJvnJkDNvZFRoEUsauBfhBJPfk+uqALGnkY2lCEzF0NwJtZK
 ngB1Hhq+JtC9k0jdBpNl5JiMy8paOrHdpgGBffvUhaUH9JIP1TMIC/aLrJuRex/haERcrwRpeHj
 diYeSUHCQt/DIPWUcssn5PijnqXQCJFtdsfeJoxljmz6EYFW6ItCaZnVkGEkNQ=
X-Proofpoint-GUID: J3pn8HW3p613KdBjFeX4reolFW-J1eaQ
X-JNJ: AAAAAAABVdIy5gT1/mhhkAIc/zdKQ3JNiuDW8nMc2jnZhbN86hYnuQqKB3IgrzqFoEhpVJ
 E+bErhRbz2IG5E6+S84QdLJXX1bq+BXV5jZOGZxPJiH60xnenNfRQOLDYYhbEwTQ88e/pL
 nI44Zw2Vp/3taT037qqmijEATNvdLMbxudwUWKTvepgx2kFNYBapQxCbqLib0YHEBv18y7
 LwolyBGT9n63PjtY/WIUmgJ23YmL6ZjAPKi0vviOQGFaJPkXaq78O65V/XIHd3BCV976ER
 /oPyVwkYzt6vq86ARTGgqywkD44q97KeaHyfwLZp4eFMjDnd7PDZpnOpLDoefT9vND2BrI
 C6caOcpFBU3LGtpFbf0HkaeW2BdAiuKQMweEG11wC8KYzu6lXpek1ejoUSnpZj35GQUPGM
 sMcAOGTIB5gRMPKyDCrADp0GQ4lidHpaLCSsmMGv5xB/e6ROjLTtKW4Mcx1JWE7fnhl39g
 GvKAZCljlWKQROO875aSHxIX49pBgA8hcJm1p4Yn9OZBh2U8/Ssi2zgblcnazzawO2A023
 NBgiyFXfNiT6bNpRcm7mbgkF27Dc0WkBitCVS+I0pIYThM1TLiK1QHUFwef2KExs233qhl
 cqyoUouQ8683heWFvP8A5uKTP9+c58W+VCFGYDJ4z7GqovTPOc1K6n+99FK9Z/pDbIxA3+
 2GkVAOYISUziFuaMMqqMub/Ep+LmHgxZLxpds347MMD/ktdg2xXHkUWVPcP/5/x4ir7JSU
 /+9oIaZUsHgw6qcFwLXBpC5nHMEmcofg==

smbus_alarm() is registered as an EC query handler and runs on the
kec_query workqueue, which allows at most ec_max_queries concurrent
work items. The same handler delivers two things: the completion
notify for an SMBus transaction (hc->done) and SMBus alarms. For an
alarm it takes hc->lock.

acpi_smbus_transaction() holds hc->lock while it waits for the
completion notify. If an alarm arrives during a transaction, the query
work item blocks on hc->lock. When alarms arrive faster than
transactions complete, blocked handlers occupy all kec_query slots, the
completion notify can no longer be processed, every transaction runs
into its 1 s timeout and the queue never drains.

This happens on a MacBook4,1 (early 2008, SBS battery behind the EC,
query bit 0x10), whose battery raises alarms continuously. With
ec_max_queries=16 we observed 31 kworkers in D state waiting on
hc->lock, charge_now and status in /sys/class/power_supply stayed
unchanged for many minutes and the load average kept growing.
Raising acpi.ec_max_queries to 128 only delayed it (about 250 blocked
workers and a load of 257 after 25 minutes).

Never sleep in the query handler: signal completion as before and
defer alarm handling to a work item that reads and clears the alarm
under hc->lock. Alarms that arrive while the work is pending are
coalesced, which is fine because the alarm status is re-read from the
hardware.

With this change the same machine shows 1-2 tasks in D state at most,
battery values update again and the load stays around 5.

Fixes: 91087dfa51a2 ("ACPI: SBS: Split host controller (ACPI0001) from SBS driver (ACPI0002)")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Michael Kobler <office@macfixer.at>
---
 drivers/acpi/sbshc.c | 49 ++++++++++++++++++++++++++++++++++----------
 1 file changed, 38 insertions(+), 11 deletions(-)

diff --git a/drivers/acpi/sbshc.c b/drivers/acpi/sbshc.c
index ac628212c0482..140e52671d8a7 100644
--- a/drivers/acpi/sbshc.c
+++ b/drivers/acpi/sbshc.c
@@ -14,6 +14,7 @@
 #include <linux/module.h>
 #include <linux/interrupt.h>
 #include <linux/platform_device.h>
+#include <linux/workqueue.h>
 
 #include "sbshc.h"
 #include "internal.h"
@@ -27,6 +28,7 @@ struct acpi_smb_hc {
 	smbus_alarm_callback callback;
 	void *context;
 	bool done;
+	struct work_struct alarm_work;
 };
 
 static int acpi_smbus_hc_probe(struct platform_device *pdev);
@@ -205,21 +207,17 @@ static inline void acpi_smbus_callback(void *context)
 		hc->callback(hc->context);
 }
 
-static int smbus_alarm(void *context)
+static void acpi_smbus_alarm_work(struct work_struct *work)
 {
-	struct acpi_smb_hc *hc = context;
+	struct acpi_smb_hc *hc = container_of(work, struct acpi_smb_hc,
+					      alarm_work);
 	union acpi_smb_status status;
 	u8 address;
-	if (smb_hc_read(hc, ACPI_SMB_STATUS, &status.raw))
-		return 0;
-	/* Check if it is only a completion notify */
-	if (status.fields.done && status.fields.status == SMBUS_OK) {
-		hc->done = true;
-		wake_up(&hc->wait);
-	}
-	if (!status.fields.alarm)
-		return 0;
+
 	mutex_lock(&hc->lock);
+	if (smb_hc_read(hc, ACPI_SMB_STATUS, &status.raw) ||
+	    !status.fields.alarm)
+		goto unlock;
 	smb_hc_read(hc, ACPI_SMB_ALARM_ADDRESS, &address);
 	status.fields.alarm = 0;
 	smb_hc_write(hc, ACPI_SMB_STATUS, status.raw);
@@ -231,7 +229,34 @@ static int smbus_alarm(void *context)
 			acpi_os_execute(OSL_NOTIFY_HANDLER,
 					acpi_smbus_callback, hc);
 	}
+unlock:
 	mutex_unlock(&hc->lock);
+}
+
+/*
+ * EC query handler, runs on the kec_query workqueue. It must not sleep on
+ * hc->lock: acpi_smbus_transaction() holds that lock while it waits for the
+ * completion notify, which is delivered by this very handler. If alarms come
+ * in faster than transactions complete, handlers blocked on hc->lock occupy
+ * all ec_max_queries slots, the completion can no longer be delivered, every
+ * transaction runs into its 1 s timeout and battery data stops updating.
+ *
+ * So only signal completion here and defer alarm handling to a work item.
+ */
+static int smbus_alarm(void *context)
+{
+	struct acpi_smb_hc *hc = context;
+	union acpi_smb_status status;
+
+	if (smb_hc_read(hc, ACPI_SMB_STATUS, &status.raw))
+		return 0;
+	/* Check if it is only a completion notify */
+	if (status.fields.done && status.fields.status == SMBUS_OK) {
+		hc->done = true;
+		wake_up(&hc->wait);
+	}
+	if (status.fields.alarm)
+		schedule_work(&hc->alarm_work);
 	return 0;
 }
 
@@ -256,6 +281,7 @@ static int acpi_smbus_hc_probe(struct platform_device *pdev)
 	if (!hc)
 		return -ENOMEM;
 	mutex_init(&hc->lock);
+	INIT_WORK(&hc->alarm_work, acpi_smbus_alarm_work);
 	init_waitqueue_head(&hc->wait);
 
 	platform_set_drvdata(pdev, hc);
@@ -276,6 +302,7 @@ static void acpi_smbus_hc_remove(struct platform_device *pdev)
 	struct acpi_smb_hc *hc = platform_get_drvdata(pdev);
 
 	acpi_ec_remove_query_handler(hc->ec, hc->query_bit);
+	cancel_work_sync(&hc->alarm_work);
 	acpi_os_wait_events_complete();
 	kfree(hc);
 }
-- 
2.43.0

