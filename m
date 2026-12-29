Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544395;
	b=gMO4Pa/YBjMPfX4r2v3iAfEXNC6o9jAngX7AXP+I4bQnmDn55ebdJD9Uo5hjFqBDYm9Z
	 BdgjTsaXDlKi2MCA/uRBGNa9VIM5V9qt3/jVxssm3YQNY3We94jkNE9YcLckNzfGlrEAq
	 bWcso05z9t/OzDGsoWpYLSZr9j3jZAz7W6V49bKZ+W0Q+yo/YJ9u8WtvcpFSeRN0G/DfT
	 FLCjr6sSGxCV8D6Hz04TvqqZeCeBNNGwIustx+DG2GN69FWhFKethNtJBM9hrGI2gvfN/
	 w5Po2NNITUklHebwvg8cIOblutjLPiIo6sX2nmxuNyfQThsHPIK3KK6YJMorIQK01OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544395;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ZVFFPNak/6C8yvBcFdDhkGfJqyzmvqBHfqAzP3BKnK0=;
	b=yoNKPEjY9LLLcWw+CJMaFXNbItMiiEzUALBJhUVBRYVJkSO2hXDfNIcrOHh/C/ZAC2I1
	 CAviNvN/nKAsgMMUH+C/Nw6gDJKzZd0MwkmvNuRRboKEJsPfHNDMGc3XQmC0o8S7Vuqz2
	 h4C4eCFDe5w7qj9wersY2K4XsE4bSB/2O15pBfFgZW8F106nsq9vvxT3HKjPOQWljUEuI
	 BHEnReEpzZis1T8uraBwiPPxijdtQEyKL/dvas/ESSj5j1iemmj2JjKpPxLpmt8V8pzmv
	 g7B8ijrhualpPbecf45U3AETZG1gj4W7XYQmMZpTvmRBXy85xJOXPH/hiXtXtrheDww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CLZLKcfk;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4225C606A335
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 11:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4225C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CLZLKcfk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ZV
	FFPNak/6C8yvBcFdDhkGfJqyzmvqBHfqAzP3BKnK0=; b=CLZLKcfkSC2fSBdSIT
	I96V+5wUupDK6LyBdxD3+5hptLOreuFMZ8sTheBDp2V4du4m1SD6jUUTO1vjUswc
	arfmSyjRCMxLxXd2eEQYaVyfg9KDsx2XzEoDj+m+AYCwaikmSupFHOxV+uNSmjDn
	bO9VwTeMqAX4KEbEy1CoiBWZM=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnT9jomzNrnKA0TQ--.54268S2;
	Tue, 29 Dec 2026 19:39:21 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: rafael@kernel.org
Cc: lenb@kernel.org,
	u.kleine-koenig@baylibre.com,
	linux-acpi@vger.kernel.org,
	Shawn Shao <shawnq1@163.com>
Subject: [PATCH] ACPI / DPTF: set drvdata before publishing attributes
Date: Tue, 29 Dec 2026 11:39:20 +0000
Message-Id: <20261229113920.943499-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDnT9jomzNrnKA0TQ--.54268S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr18KrW8WF48GFWrAw4ruFg_yoW8GFyDpF
	WDKa4xA3s7GayDtF1UZa1jvFy5uw4xZ34UGF1v9as7Zw15urn0vry8AFyayF1UGF4kWw4a
	vr1DJa18ZFy5urDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piID7cUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QnI1mszm+nvYQAA3C

The DPTF power attribute group becomes visible before the platform
device driver data is set. A sysfs read in that interval passes NULL to a
show callback, which dereferences the ACPI device pointer.

Set driver data before creating the group and clear it if group creation
fails.

Fixes: 6256ebd5daf9 ("ACPI / DPTF: Add DPTF power participant driver")
---

Tested: With a synthetic INT3407 SSDT on x86_64 KASAN, the baseline read produced a null-pointer Oops in max_platform_power_mw_show(). The patched driver returned 100 from the same attribute.
Reproduction: https://gist.github.com/shaos26/6d1468fbb8132752446509554ea7d684

 drivers/acpi/dptf/dptf_power.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/dptf/dptf_power.c b/drivers/acpi/dptf/dptf_power.c
index 065831bce8c0..fbdd16a520ee 100644
--- a/drivers/acpi/dptf/dptf_power.c
+++ b/drivers/acpi/dptf/dptf_power.c
@@ -195,17 +195,18 @@ static int dptf_power_add(struct platform_device *pdev)
 	if (result)
 		return result;
 
+	platform_set_drvdata(pdev, acpi_dev);
+
 	result = sysfs_create_group(&pdev->dev.kobj,
 				    attr_group);
 	if (result) {
+		platform_set_drvdata(pdev, NULL);
 		acpi_remove_notify_handler(acpi_dev->handle,
 					   ACPI_DEVICE_NOTIFY,
 					   dptf_power_notify);
 		return result;
 	}
 
-	platform_set_drvdata(pdev, acpi_dev);
-
 	return 0;
 }
 

