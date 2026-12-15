Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300538;
	b=dF349XlGsWE17txIZYxtNn2q5MY/97EsdkRxeRBzks0G/HDppeLfdyn7COnZGaVKZbOh
	 yBbude0Fd/6qllbxboAeXa/4IGlX+9ivNcY2mltP94BXbNpKfg4u6lMcSE6+ggqpZFvaU
	 uBkDZ6t6g2Tf3ys8VH1hyeMYb4SR8mrD4+S9SYP5gMBN0cwsOIfYfCQa6weBxzjEQFGQ9
	 3NrWmkhB9FoBnGeNhFZS6h/HvI4SBbGEUyRePwCAaYd+IzKDg4BTsLvgrZbx+NmMBLoxC
	 fPwVXSHwSNNh2JIdJmUHGwYtYMxqvw6G0uiHto2C3ibdFB6/T+YYz7aaGrrsrGcEHTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300538;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=TB07uJEmdxbx+gvj1CR6aQ3d/9WpZ6e6akLg3cNoUuE=;
	b=4cgW8hc/3addDAQ8RuopbXwuxl8H99pv37kBqqTRzC60XsVnfaFjzmjtd1uEQA5nPrPp
	 WI9mB12OHZ063x51SqQRbRFaYbXBR/sFWiWtbBDshx3BLj21Gc+VmZ/2nsEVDtYlYkZzu
	 5PgTFQN5LdOdtriquC1iHYABw3S0hQHztooUI714s3niZRfPt/PmYqYLIHrhlGOX1Dhxh
	 h9RxGEtO5d8zEW/ZPVZJjo1pKrN4KTKhSMiQCfssID9djyrmeRnFRc8ifhWz9SL2WPqVC
	 MBB3BweGR3bnvsnjS03LcLqmiLZ6kZc3dOAT1XcFYcPXdAxb6W1itt6ntz6BNnjs0PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Hs4e4f9O;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C268606A31D
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 02:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C268606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Hs4e4f9O
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=TB07uJEmdxbx+gvj1CR6aQ3d/9WpZ6e6akLg3cNoUuE=;
	b=Hs4e4f9O1ZP7YWVaTUTdKxMlKmKpC2lvsbIyf59QvlCE4dOraA4ptP23aP0n2KiysXhMUMH1a
	Q9g+RwSnWHYqj1O6HC6TQ9zmXU3y3VbEYva3UxMN97khBcsmmllzrHd5MDwEd8+CZZl6TElNAhB
	bsE+zPU7rvac0Cx9+gsxYjo=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jpL5w0kxvzpTPp;
	Tue, 15 Dec 2026 10:07:16 +0800 (CST)
Received: from kwepemr200004.china.huawei.com (unknown [7.202.195.241])
	by mail.maildlp.com (Postfix) with ESMTPS id 8921A4056E;
	Tue, 15 Dec 2026 10:08:53 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr200004.china.huawei.com
 (7.202.195.241) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:08:52 +0800
From: Pengjie Zhang <zhangpengjie2@huawei.com>
To: <rafael@kernel.org>, <lenb@kernel.org>,
	<jonathan.cameron@oss.qualcomm.com>
CC: <guohanjun@huawei.com>, <gshan@redhat.com>, <miguel.luis@oracle.com>,
	<catalin.marinas@arm.com>, <linux-acpi@vger.kernel.org>,
	<linuxarm@huawei.com>, <zhanjie9@hisilicon.com>, <prime.zeng@hisilicon.com>,
	<wanghuiqiang@huawei.com>, <xuwei5@huawei.com>, <zhenglifeng1@huawei.com>,
	<yubowen8@huawei.com>, <linhongye@h-partners.com>,
	<zhangpengjie2@huawei.com>, <wangzhi12@huawei.com>, <mojunjun4@huawei.com>,
	<cuilei14@huawei.com>
Subject: [PATCH v2] ACPI: processor: Fix overlapping CPUFreq policies with maxcpus=1
Date: Tue, 15 Dec 2026 10:08:52 +0800
Message-ID: <20261215020852.4151838-1-zhangpengjie2@huawei.com>
X-Mailer: git-send-email 2.33.0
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
 kwepemr200004.china.huawei.com (7.202.195.241)

From: Lifeng Zheng <zhenglifeng1@huawei.com>

Since commit c1385c1f0ba3 ("ACPI: processor: Simplify initial onlining
to use same path for cold and hotplug"), the ACPI processor driver
probes CPPC only when a CPU first comes online.  As a result, CPUs
left offline at boot have no CPC descriptor when cppc_cpufreq builds
its policies.

For example, boot with maxcpus=1 on a system where CPU0 and CPU1
share a _PSD domain with SW_ANY coordination.  When cppc_cpufreq
initializes CPU0's policy, acpi_get_psd_map() skips CPU1, so CPUFreq
leaves it out of policy->related_cpus.  When CPU1 comes online,
CPUFreq allocates a second policy that covers both CPUs and tries
to create the cpu0/cpufreq symlink again.

Move acpi_cppc_processor_probe() to the ACPI processor driver's
.probe() callback so that the _PSD data for CPUs left offline at
boot is available when cppc_cpufreq builds the first policy.  Leave
the rest of the processor initialization in the CPU online callback.

Fixes: c1385c1f0ba3 ("ACPI: processor: Simplify initial onlining to use same path for cold and hotplug")
Link: https://lore.kernel.org/r/e83096fc-d6f8-46bf-91e6-2922ac35b751@huawei.com
Signed-off-by: Lifeng Zheng <zhenglifeng1@huawei.com>
Tested-by: Pengjie Zhang <zhangpengjie2@huawei.com>
Reviewed-by: Pengjie Zhang <zhangpengjie2@huawei.com>
Signed-off-by: Pengjie Zhang <zhangpengjie2@huawei.com>
---
I'm resubmitting this patch at Rafael's request with Lifeng's permission.

Changes in v2:
- Rebase and test on the ACPI processor changes queued for 7.5.
  No functional changes from v1.
- Update the changelog to describe the overlapping policies seen since
  commit 75141a770f4f.  acpi_get_psd_map() now skips CPUs without a CPC
  descriptor.

v1: https://lore.kernel.org/r/20260120113242.3843463-1-zhenglifeng1@huawei.com
Rafael's request:
https://lore.kernel.org/r/CAJZ5v0iNX3+dU6ovgJOdMZeUxqCenKsNxOk7YLRC=tX7-J+9Zg@mail.gmail.com

---
 drivers/acpi/processor_driver.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/acpi/processor_driver.c b/drivers/acpi/processor_driver.c
index fe4512e7869c..9f4ec19e47c9 100644
--- a/drivers/acpi/processor_driver.c
+++ b/drivers/acpi/processor_driver.c
@@ -33,6 +33,7 @@ MODULE_AUTHOR("Paul Diefenbaugh");
 MODULE_DESCRIPTION("ACPI Processor Driver");
 MODULE_LICENSE("GPL");
 
+static int acpi_processor_start(struct device *dev);
 static int acpi_processor_stop(struct device *dev);
 
 static const struct acpi_device_id processor_device_ids[] = {
@@ -47,6 +48,7 @@ static struct device_driver acpi_processor_driver = {
 	.bus = &cpu_subsys,
 	.suppress_bind_attrs = true,
 	.acpi_match_table = processor_device_ids,
+	.probe = acpi_processor_start,
 	.remove = acpi_processor_stop,
 };
 
@@ -157,10 +159,6 @@ static int __acpi_processor_start(struct acpi_device *device)
 	if (!pr)
 		return -ENODEV;
 
-	result = acpi_cppc_processor_probe(pr);
-	if (result && !IS_ENABLED(CONFIG_ACPI_CPU_FREQ_PSS))
-		dev_dbg(&device->dev, "CPPC data invalid or not present\n");
-
 	acpi_processor_power_init(pr);
 
 	acpi_pss_perf_init(pr);
@@ -186,6 +184,30 @@ static int __acpi_processor_start(struct acpi_device *device)
 	return result;
 }
 
+static int acpi_processor_start(struct device *dev)
+{
+	struct acpi_device *device = ACPI_COMPANION(dev);
+	struct acpi_processor *pr;
+	int result;
+
+	if (!device)
+		return -ENODEV;
+
+	pr = acpi_driver_data(device);
+	if (!pr)
+		return -ENODEV;
+
+	/* Protect against concurrent CPU hotplug operations */
+	cpu_hotplug_disable();
+	result = acpi_cppc_processor_probe(pr);
+	cpu_hotplug_enable();
+
+	if (result && !IS_ENABLED(CONFIG_ACPI_CPU_FREQ_PSS))
+		dev_dbg(&device->dev, "CPPC data invalid or not present\n");
+
+	return 0;
+}
+
 static int acpi_processor_stop(struct device *dev)
 {
 	struct acpi_device *device = ACPI_COMPANION(dev);
-- 
2.33.0

