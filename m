Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925817;
	b=koyymt4yh5KXV0i0cITw9NalILWYQ32H9Ja8dOlgT1zUmba3WNzPzsogmAKs1gMGEmoC
	 NmSDxAHMK7T/R03aBilPW08is2TB4ei1Ft3ZZypUhjPJlgGyyVjvMViU0c5ywPfB/37hg
	 NmIuHfILn1DDuIkpcvQiNa/fxTl4T/ymB4fqybdzbcsitGIzY/Q/qOULkCyCNIE2yFnmP
	 PILLOTiVvgZN1Som0F5e0pG7MWTKHBkBkrraCEktp9XiDi5oBXX0ciGZ+Mdj9REsZBTy9
	 /4pB8YZr5ABXTQdc9kl4rDPTd6slnnseKSSb+TQGz9wZBwfDhEq6DkMzLpfYefC0Ksw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925817;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=iPnrtKiMn8GnFqnrEq46DlS+wSyPwFF59QwS1YkP7fE=;
	b=1lpObZJf/IF9p/pBVlItnse+5HJu2jV2nj+OUyly0r8mrbqL5BXx6tL1PpwAKzqj2fyf
	 9f9I0C6dHJOfMSS9CrCf0O+vtQWDh6lphGthm78OXpeym54LEBIfbtHcG1qZjqhal8cYR
	 34AouzarbUqVwQ0Tne2IPIfA40NDx6exyBKzMqqm28/lnIgaPl+VfZdL8ELln4qNQctPC
	 WO+gCdsIIcg8ce5mlYc9DRbXLE9U/TZQgIq49mBhVTEbICC6dOpN2EL43bEVsxIsBhNs7
	 DLibwsMvorW15Rzvuft3CTsGyv6unJfEPGSwQUf1Fl/SAoAwm/VyGWVMRO/Vj6iG4wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=flMricUQ;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81E08606A682;
	Tue, 22 Dec 2026 07:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E08606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=flMricUQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=iPnrtKiMn8GnFqnrEq46DlS+wSyPwFF59QwS1YkP7fE=;
	b=flMricUQ75W5vpjH/m3be5nhnWxm6Lx+IHWTsCX19c5qTryekuGBoB75JKbUlk
	xcgNAPz3WW6DIkJrGLaCjj1QgzQyu/W0a648qLwC9CoO5SO4RzH8RxXW7foryNO7
	gPuSGPAwGpZV+yHwcQ4PQ6EquF+TpohXED+3D6zMieHLU=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAnHhmzKyprXnuMAA--.50090S2;
	Tue, 22 Dec 2026 15:50:11 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wC35KSvKyprcaodAQ--.59750S2;
	Tue, 22 Dec 2026 15:50:08 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Ira Weiny <iweiny@kernel.org>, Len Brown <lenb@kernel.org>,
 nvdimm@lists.linux.dev, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH] acpi/nfit: register shutdown_dimm_notify before taking init_mutex
Date: Tue, 22 Dec 2026 15:50:07 +0800
Message-ID: <179792580793.243262.7865154376873012493@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgAnHhmzKyprXnuMAA--.50090S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7tF4kCF4fXrW7uw1kGw13CFg_yoW8Kr4xpa
	18K3sxCryIqr4xuw4qyw40yFyruas7CFW7Z34UX347ZF43u3s8tFnrtF17AFWUJrZxCayF
	vF18t3WruFWDAr7anT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUfYhFDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUJCGspRzUiGwABsO

acpi_nfit_init() acquires acpi_desc->init_mutex and calls
acpi_nfit_register_dimms(), which registers shutdown_dimm_notify() via
devm_add_action_or_reset().  If devm_add_action_or_reset() fails to
allocate the devres action node, it synchronously invokes
shutdown_dimm_notify(), which calls mutex_lock(&acpi_desc->init_mutex)
and self-deadlocks.

Register shutdown_dimm_notify() once during initial nvdimm_bus setup in
acpi_nfit_init() right after devm_add_action_or_reset(acpi_nfit_unregister)
and before acquiring acpi_desc->init_mutex.  Because acpi_desc->dimms
and init_mutex are already initialized by acpi_nfit_desc_init(),
synchronous fallback on allocation failure can safely acquire
init_mutex, LIFO teardown order before acpi_nfit_unregister() is
preserved, and repeated _FIT notifications no longer register duplicate
devm actions.

Fixes: ba9c8dd3c222 ("acpi, nfit: add dimm device notification support")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/acpi/nfit/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/nfit/core.c b/drivers/acpi/nfit/core.c
index 591d2608374f..c1adf9ff35e0 100644
--- a/drivers/acpi/nfit/core.c
+++ b/drivers/acpi/nfit/core.c
@@ -2111,8 +2111,7 @@ static int acpi_nfit_register_dimms(struct acpi_nfit_desc *acpi_desc)
 					nvdimm_name(nvdimm));
 	}
 
-	return devm_add_action_or_reset(acpi_desc->dev, shutdown_dimm_notify,
-			acpi_desc);
+	return 0;
 }
 
 /*
@@ -3097,6 +3096,11 @@ int acpi_nfit_init(struct acpi_nfit_desc *acpi_desc, void *data, acpi_size sz)
 		if (rc)
 			return rc;
 
+		rc = devm_add_action_or_reset(dev, shutdown_dimm_notify,
+				acpi_desc);
+		if (rc)
+			return rc;
+
 		rc = acpi_nfit_desc_init_scrub_attr(acpi_desc);
 		if (rc)
 			return rc;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

