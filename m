Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043898;
	b=0mawnE+6wUcCFCLUA6DrCtN55arukSNdph4hBqGPLH5rtqZtv5GHtSKjwyi7Cl48iXvE
	 wIIxpmA3EA20zgq8j/AdS/Rb0ufk3aeQIpwg8DDUoAo9AYaYxDzsTYPT7WPD/bX9Gpu7y
	 d2UhjqAqz87Cj8T1UkyNojgfu9Q3JWi53IEtENzmukVvz1w1LDwSSlrJPMbKmLh2RBzHm
	 vPD1nE36lLnMSOY0fohDaaB56fdfaAwbT2cMynh20MiA0wt1+8jMgP6T1zqprCjzM3U2n
	 DlFAswyszt0V2JzWZHqCzGoCxsw6wvvW4BezkNkywphZ4Swn3mtXcQs4SYhOpmmaTvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043898;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ExduJRljSSOlru9uRYXqMSAdM72deGDHyQ75BpFiO2U=;
	b=TFwP+MT+lLld12LkNwSeUjvQfhDE6ic0uVxTKlq338MmCzfRkseGR4NlNVUFbE0Kdcd1
	 LwR9wBOhFBgMlAJQ8eU/7lS63jTF01Ju39QR8zg2S4bJoUdeK8mzpQnT17VbrSVCfhWtn
	 g4o1Oc6dmLwoeR90x6JEt2geJ2j0DTZaCj2071jQ6k24LKf/Wq5IRDoxNHnVunvhcHoSg
	 1qgzm7UHl3H/ry8fI+nlViAhhG3qZzVnKYYR+f45lQUJD6DK6B0ydkjbjOoCHJ11n8R5O
	 Qmurr2OSRwOpfj+4+z5kmMVMWFkNoNUtMphUJmoE8AUrmfJuKNCoTtf6pRXmnUpPN5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ft5S7+KO;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D30606A325
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 13:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D30606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ft5S7+KO
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ExduJRljSSOlru9uRYXqMSAdM72deGDHyQ75BpFiO2U=;
	b=ft5S7+KOT7uaGKosUxA0UnOm/Tn9sbZ0KeVmcBqAJddQTlTwyMl80JLep+O/xqANERU8y7PMi
	agXYqzezmFP5TS9ViFmOipw7sSb80IScVGC6L4VK8UaR7x4k6PX7otDz0wDpRZc89407FXy4nL+
	rfi+l3BQfAHmwO9d0AB6hJ8=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jdPPC5KJyz1prKn;
	Mon, 30 Nov 2026 21:04:31 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id C8D604058E;
	Mon, 30 Nov 2026 21:04:51 +0800 (CST)
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 21:04:50 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-acpi@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <lpieralisi@kernel.org>, <guohanjun@huawei.com>,
	<sudeep.holla@kernel.org>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<rafael@kernel.org>, <lenb@kernel.org>, <wangzhigang17@huawei.com>, Zenghui
 Yu <yuzenghui@huawei.com>
Subject: [PATCH] ACPI/IORT: Use the correct ITS node in iort_pmsi_get_msi_info()
Date: Mon, 30 Nov 2026 21:04:45 +0800
Message-ID: <20261130130445.1033-1-yuzenghui@huawei.com>
X-Mailer: git-send-email 2.23.0.windows.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemo200006.china.huawei.com (7.152.185.252)

The helper reads the ITS identifier from @node->node_data (the device's own
IORT node) instead of the ITS node. The value contains random bits, so
platform MSI setup can fail or program a wrong translate frame.

Use @parent->node_data, as iort_msi_xlate() already does.

Fixes: a97efa5ba594 ("irqchip/gic-v5: Add ACPI ITS probing")
Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
---
 drivers/acpi/arm64/iort.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/acpi/arm64/iort.c b/drivers/acpi/arm64/iort.c
index 1020ac953e42..a0bc420ef48e 100644
--- a/drivers/acpi/arm64/iort.c
+++ b/drivers/acpi/arm64/iort.c
@@ -721,7 +721,7 @@ int iort_pmsi_get_msi_info(struct device *dev, u32 *dev_id, phys_addr_t *pa)
 	if (pa) {
 		int ret;
 
-		its = (struct acpi_iort_its_group *)node->node_data;
+		its = (struct acpi_iort_its_group *)parent->node_data;
 		ret = iort_find_its_base(its->identifiers[0], pa);
 		if (ret)
 			return ret;
-- 
2.33.0

