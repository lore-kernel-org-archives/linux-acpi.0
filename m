Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091060;
	b=VffRmTO7EFBCvJLwZkiYvqEZJQhh919BHXVtHa86d86FEWtJdgupyIp0QszNoiEZ0703
	 0CZ0N6zbLOUEt7vnX+mYwbqoTLc9ENQn4cryd03NYw1L3tNyp7O+itKjG9kU0vvzBBECA
	 RVp5pp92zT/4pK+86t8Rht8vsqdLbLroY2fgRZSjqKOmFn/XkmcAwwzLIrChcZ/gVErTg
	 pSbwdXzyXvIBvMmPdHtUop8cMOCTOgDXBAdrABJ0UKaqQVJSG+LlLatLQ6xVhK82mT6Lf
	 0Kh1sKQQAKwQsmwZT0bSLlI8aHGVURCV5vh6kDD+Zjx2LKGSPkYXfNVnMnz8y6lJ+0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091060;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=S6RnP8lsBCrL9iXZ51hOBkxY6vwgDuaD5Nc0JISC3UU=;
	b=Mz1noProLxZMLsfuIaRHDX0sR2ldlVmsqS4sdlfKpY2LTdWGPAbVH3zT27jh00V7Wk95
	 WmXx/1pHsJVUBBLRcHHiggyxgOUYh3S/P+O+cokawMHipXsp1AAqYhQstqlkXrHeqv3ph
	 2FOVec+abor+vxZxjJLWxHE0jUbYt2VIfPCDLLFYjUWSEEWG33HUf6S91EDmliDEqh0Ja
	 xfQUSog1Q5+D4drTfZwH3zd9ZZ/12IHmbi2KOWY81vPL+FX2xgBDbBRqaUTIBU1OKj+7J
	 lzWJkqg8USwycjtCNvgUI1t+Pa1fZf1QkYL9DObMf1DBqNAR9ys81fQLbvkNQ6rV/3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4W3lSsVX;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24155606A31A
	for <linux-acpi@vger.kernel.org>; Tue,  1 Dec 2026 02:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24155606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4W3lSsVX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=S6RnP8lsBCrL9iXZ51hOBkxY6vwgDuaD5Nc0JISC3UU=;
	b=4W3lSsVXjmiDeDQVhdh0kou7N4y4aPK841G1Y206VJvYhpNuQy2N7FQInsw7mWyc8eLuBbSDM
	rMu3+a1e6FMiqhLPlHLEPbJ0pXVbJqXctZO5gGjoTJhsqGqYlI5LI2Qu7Y5GuI7DqoIzZFrDIz4
	JO3sgolaoIE8V5RIBZqqTrA=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jdkr55rNQz1K971;
	Tue,  1 Dec 2026 10:10:29 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id 4D3AB40578;
	Tue,  1 Dec 2026 10:10:51 +0800 (CST)
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:10:49 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-acpi@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <lpieralisi@kernel.org>, <guohanjun@huawei.com>,
	<sudeep.holla@kernel.org>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<rafael@kernel.org>, <lenb@kernel.org>, <wangzhigang17@huawei.com>
Subject: [PATCH v2] ACPI/IORT: Use the correct ITS node in iort_pmsi_get_msi_info()
Date: Tue, 1 Dec 2026 10:10:48 +0800
Message-ID: <20261201021048.568-1-yuzenghui@huawei.com>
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
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemo200006.china.huawei.com (7.152.185.252)

The helper reads the ITS identifier from @node->node_data (the device's own
IORT node) instead of the ITS node. The value contains random bits, so
platform MSI setup can fail or program a wrong translate frame.

Use @parent->node_data, as iort_msi_xlate() already does.

Fixes: a97efa5ba594 ("irqchip/gic-v5: Add ACPI ITS probing")
Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
---

* From v1 [1]:
  - collect Lorenzo's Acked-by (thanks!)
  - add Cc: stable@vger.kernel.org

[1] https://lore.kernel.org/20261130130445.1033-1-yuzenghui@huawei.com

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

