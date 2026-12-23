Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994564;
	b=IC8K6fMmfIYK5Vu4VKEG7WZx0dbVbyz/8NrVQTVE4MxZAo2w3ZS6b1sK7pIgVeyBnBoh
	 tPL4DHcl4tjeo7EnG47kif4kmdJ5gBnrbrd8XqseJG9NmiC9tRTxfcWiC6cUMChERTVnx
	 m5Hla4ps4e4+B1JyVCD5jYr1bTAHJJM9Uot6o0HMCRpujBDQV32FdQVXBxBYMKOPerSC5
	 nTQ1nQE6l/srRBALD1Nr4E5YBF+SInk+qvKiA+GL/iUHLS7pm2mqZdz1h5lfCIjRAzYo4
	 4h/uRY6zDjpdl8lQhvl2bvhC2xoQg27xwAqOv+zu3ZuQmSjbogkCnf1MgRSMnEcIA7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994564;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Su1iK70/UoGvm0HxQY6yzxOXNvmqkywu3A1qc1sdXfo=;
	b=0sYz9/sCaumoA/U8dFfUmrKRZl3FfDiAC2skC94WRdFhOHxdUHpaVLglrEp6WCBdMey0
	 LQdrzUnfJO52DC+jEOwoD5NFlInQO71kaXhonazcxs+Q22quuE5//iFLh9rVuZBL7OXph
	 Cu1Jh0VYxdXYXA13W5ZoP92NkDCBkdIMjlyvJ4FSv9Q3/pOL7ON5dhD2zFFajuRpf+37n
	 fQTCztMMD/3l0bVphM6hrbVCOEIbcCHzrVEukEam7I7261w+IeaCWRLQZpMKP68nc4qKC
	 0q+B9Alc2IWDdIs9vLWQX0IXSWCp7s7UyGtRsRWXYPzNBnmKFN/EmTlCjMdKJbVzVYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Q3Npdr1x;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E57DE606A31A;
	Wed, 23 Dec 2026 02:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Q3Npdr1x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=Su1iK70/UoGvm0HxQY6yz
	xOXNvmqkywu3A1qc1sdXfo=; b=Q3Npdr1xRaEJhgS+el2izV7PByy753E+av5hi
	iAGEM4YIyjjtTNIaauEh+/MHJwyhdbJouDBTBNTtFsBepGyERkE84rGgBYi5M99P
	dKyZvDjMv6oB5Idx5YFxJg6ub4GmMZy4rt0gRt59S0fYfIq3GNr+5QM3MNUc3Zkb
	NulRvg=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgA3KCA8OCtradTBAA--.2434S2;
	Wed, 23 Dec 2026 10:55:56 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.95])
	by mtasvr (Coremail) with SMTP id _____wB3f18yOCtrTcIfAQ--.3910S3;
	Wed, 23 Dec 2026 10:55:56 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Ira Weiny <iweiny@kernel.org>, Len Brown <lenb@kernel.org>,
 nvdimm@lists.linux.dev, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] acpi/nfit: register shutdown_dimm_notify per DIMM with
 devm_add_action()
Date: Wed, 23 Dec 2026 10:55:41 +0800
Message-ID: <179799454116.30141.9111426677119857050@whu.edu.cn>
In-Reply-To: <179792580793.243262.7865154376873012493@whu.edu.cn>
References: <179792580793.243262.7865154376873012493@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgA3KCA8OCtradTBAA--.2434S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWr45Jw48tw18KF4fJr4fZrb_yoWrZw13pF
	W0kas3Krs7Gr4aqa1fWw45GFW5A3s7C3WIvr48u347Zwsruw1DtFn7KFyUGFy5t39Iyayj
	vF1rJa4fCayUArUanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPmb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Av7VCY1x0262k0Y48FwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkF7I0En4kS14v26r1q6r43MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74
	AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1Y6r17MI8I
	3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxV
	WUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8I
	cVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aV
	AFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZE
	Xa7IUjfgA5UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYKCGsql+UVtgABsU

acpi_nfit_init() acquires acpi_desc->init_mutex and calls
acpi_nfit_register_dimms(), which registers shutdown_dimm_notify() via
devm_add_action_or_reset().  If devm_add_action_or_reset() fails to
allocate the devres action node, it synchronously invokes
shutdown_dimm_notify(), which calls mutex_lock(&acpi_desc->init_mutex)
and self-deadlocks (and would also call acpi_remove_notify_handler() ->
acpi_os_wait_events_complete() while holding acpi_notify_lock, or even
from kacpi_notify_wq during _FIT notifications).

Convert shutdown_dimm_notify() to operate on a single nfit_mem and
register it via devm_add_action() per newly added DIMM right before
acpi_nfit_add_dimm() (removing the unused devres action via
devm_remove_action() if acpi_nfit_add_dimm() fails before installing a
notify handler).  Because registration happens before
acpi_install_notify_handler() and without a synchronous fallback,
allocation failure cannot deadlock on init_mutex, acpi_notify_lock, or
kacpi_notify_wq.  Registering per nfit_mem after nfit_mem_init() also
guarantees devres LIFO teardown runs each DIMM's shutdown_dimm_notify()
before that nfit_mem is freed, even across subsequent _FIT updates.

Compile-tested only (no ACPI NFIT hardware available).

Fixes: ba9c8dd3c222 ("acpi, nfit: add dimm device notification support")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Changes in v2:
- Convert shutdown_dimm_notify() to a per-DIMM devres action registered
  via devm_add_action() right before acpi_nfit_add_dimm() (and removed
  via devm_remove_action() if acpi_nfit_add_dimm() fails).
- This avoids the LIFO devres UAF against devm-allocated nfit_mem
  entries, avoids skipping registration on subsequent _FIT updates
  after an OOM, and avoids ever invoking acpi_remove_notify_handler()
  synchronously under acpi_notify_lock / kacpi_notify_wq.

 drivers/acpi/nfit/core.c | 40 +++++++++++++++++++++++-----------------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/drivers/acpi/nfit/core.c b/drivers/acpi/nfit/core.c
index 591d26083..7d3f6ec8a 100644
--- a/drivers/acpi/nfit/core.c
+++ b/drivers/acpi/nfit/core.c
@@ -1944,26 +1944,25 @@ static int acpi_nfit_add_dimm(struct acpi_nfit_desc *acpi_desc,
 
 static void shutdown_dimm_notify(void *data)
 {
-	struct acpi_nfit_desc *acpi_desc = data;
-	struct nfit_mem *nfit_mem;
+	struct nfit_mem *nfit_mem = data;
+	struct acpi_nfit_desc *acpi_desc = nfit_mem->acpi_desc;
+	struct acpi_device *adev_dimm;
 
 	mutex_lock(&acpi_desc->init_mutex);
 	/*
 	 * Clear out the nfit_mem->flags_attr and shut down dimm event
 	 * notifications.
 	 */
-	list_for_each_entry(nfit_mem, &acpi_desc->dimms, list) {
-		struct acpi_device *adev_dimm = nfit_mem->adev;
-
-		if (nfit_mem->flags_attr) {
-			sysfs_put(nfit_mem->flags_attr);
-			nfit_mem->flags_attr = NULL;
-		}
-		if (adev_dimm) {
-			acpi_remove_notify_handler(adev_dimm->handle,
-					ACPI_DEVICE_NOTIFY, acpi_nvdimm_notify);
-			dev_set_drvdata(&adev_dimm->dev, NULL);
-		}
+	if (nfit_mem->flags_attr) {
+		sysfs_put(nfit_mem->flags_attr);
+		nfit_mem->flags_attr = NULL;
+	}
+	adev_dimm = nfit_mem->adev;
+	if (adev_dimm) {
+		acpi_remove_notify_handler(adev_dimm->handle,
+					   ACPI_DEVICE_NOTIFY,
+					   acpi_nvdimm_notify);
+		dev_set_drvdata(&adev_dimm->dev, NULL);
 	}
 	mutex_unlock(&acpi_desc->init_mutex);
 }
@@ -2033,9 +2032,17 @@ static int acpi_nfit_register_dimms(struct acpi_nfit_desc *acpi_desc)
 		if (mem_flags & ACPI_NFIT_MEM_NOT_ARMED)
 			set_bit(NDD_UNARMED, &flags);
 
-		rc = acpi_nfit_add_dimm(acpi_desc, nfit_mem, device_handle);
+		rc = devm_add_action(acpi_desc->dev, shutdown_dimm_notify,
+				     nfit_mem);
 		if (rc)
+			return rc;
+
+		rc = acpi_nfit_add_dimm(acpi_desc, nfit_mem, device_handle);
+		if (rc) {
+			devm_remove_action(acpi_desc->dev,
+					   shutdown_dimm_notify, nfit_mem);
 			continue;
+		}
 
 		/*
 		 * TODO: provide translation for non-NVDIMM_FAMILY_INTEL
@@ -2111,8 +2118,7 @@ static int acpi_nfit_register_dimms(struct acpi_nfit_desc *acpi_desc)
 					nvdimm_name(nvdimm));
 	}
 
-	return devm_add_action_or_reset(acpi_desc->dev, shutdown_dimm_notify,
-			acpi_desc);
+	return 0;
 }
 
 /*

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

