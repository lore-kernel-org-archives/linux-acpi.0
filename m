Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577628;
	b=aZJ2oSeT7pmKUvPdD5vgIZ7VOjzjJERo1T0hpSEGYeKFIItIo1rmz79Uws59tsyT0WEh
	 TxAs+WQhC2WzLmYKMNGpSaY/Ig11lO5b7diFr8RlEWXRq9gcOkmGPgBgbmDtyw51rvNT2
	 YQCcoEutuN0O5ExODtyMjRCciOB/aXB4u60mqjlp5LpsAW8QshQ8Diet/ORwO2bjAysoU
	 rvujiOPcGKoBa5MnZl3uMmvx48BCGPTeGZsc8jj7iO6VL5XB8EwjObcPNeMxidxiKoF80
	 7XeFnekOhz485ZgyLXDo705xPQDzV3SLpnVvotPcGcBXPgazN11fx84fNe5sdTVwrfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577628;
	h=DMARC-Filter:DKIM-Signature:To:X-Mailer:Cc:Content-Transfer-Encoding:
	 X-Lms-Return-Path:Content-Type:From:Subject:Message-Id:
	 X-Original-From:Date:Mime-Version;
	bh=Tni67DACMPxn0XCOMu/dCpmWqyrqWDx/GGEbAMCd5Pk=;
	b=ZDE9sPeKzCQUUPwJ9W3fsD/QsiV0SrTOfVVoLYgK27AexVFAF45xhqZ1IWD7Z7J5smlp
	 v+f1juien5GkBX4aPTcNaPpYvQez8LrRMyaIxawQ+3fqZk4Ay1rzhfjReZurSMGGXkLEv
	 omx5puLgRxJcxPyfToVNC14ddxrsJX4wTuR+tGsa7qF0HocGkbtccgVng9XUhtMPbqgAu
	 Eygf5y9Kz1f+gbsO+vO3755SHxJy6T0rnXliF3heLJMx9os9KhygKqBuizvz02N7S1ufR
	 pKIyykf5LO4KfFyEuEgqrqIUcqY7pPfSb9HHIn0Ia6cHHGy/CbRo4oh5SvrZOgSRqVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MFBsSSu+;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328CF606A32E
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 07:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328CF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MFBsSSu+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797577622; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Tni67DACMPxn0XCOMu/dCpmWqyrqWDx/GGEbAMCd5Pk=;
 b=MFBsSSu+WcAVPgvwB9iyhFROfJQR2knzFjF2jOVxI+N/rVWar0H2jwV1uECz4lbq7FcxJc
 y4bO0aeuwS2vZIBs5JrGi2RbOruwgA4wsgMr0sFU5mn1C/NA73x586EelMJQBHxYUACYnM
 p6PhvCKS5fNg+o7vk3PHRnFeS5GG9yyGBlDv6S5zJmU0EkBWxFUfZN9Rswk5NP2S+8QDlL
 Z7LSO8k3WCGDy0HRakHW+rxCUyN8AlKb4m/j10v88oRUMZ0kqoq9yE8TK8S8ArVxmxwggi
 tYVOjCyy07Nk95fvAmR20PeEUuCo3JdHHLG/koHJ2dcWQlddFoLxGEm9yydTAA==
To: <rafael@kernel.org>
X-Mailer: git-send-email 2.20.1
Cc: <rathodpriyank@google.com>, <catalin.marinas@arm.com>, <will@kernel.org>, 
	<mark.rutland@arm.com>, <tglx@kernel.org>, <mingo@redhat.com>, 
	<bp@alien8.de>, <dave.hansen@linux.intel.com>, <x86@kernel.org>, 
	<hpa@zytor.com>, <tony.luck@intel.com>, <guohanjun@huawei.com>, 
	<mchehab@kernel.org>, <xueshuai@linux.alibaba.com>, <lenb@kernel.org>, 
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>, 
	<linux-acpi@vger.kernel.org>, "Rui Qi" <qirui.001@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b24db94+ffc7df+vger.kernel.org+qirui.001@bytedance.com>
Content-Type: text/plain; charset=UTF-8
From: "Rui Qi" <qirui.001@bytedance.com>
Subject: [PATCH v2] ACPI: APEI: GHES: Cache EFI memory attributes
Message-Id: <20261218070619.2954249-1-qirui.001@bytedance.com>
X-Original-From: Rui Qi <qirui.001@bytedance.com>
Date: Fri, 18 Dec 2026 15:06:19 +0800
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

GHES copies error status blocks through a fixmap because the physical
address of the firmware buffer may only be known from IRQ, timer or
other atomic notification contexts. On arm64, each fixmap update asks
the architecture code to derive the mapping attributes from the EFI
memory map.

efi_mem_desc_lookup() scans the EFI descriptor map. A multi-page CPER
record can therefore repeat the same descriptor search for adjacent
pages while ghes_notify_lock_irq is held and interrupts are disabled.
GHES records are bounded, so this is not normally a hot path, but
corrected error storms on systems with fragmented EFI memory maps can
amplify that latency.

Return the end of the matching EFI descriptor through the APEI memory
attribute hook and let GHES reuse the computed page protection while
copying pages covered by the same descriptor.

Signed-off-by: Rui Qi <qirui.001@bytedance.com>
---

Changes since v1 [1]:

  - Drop the RISC-V hunk. arch_apei_get_mem_attribute() is not yet
    upstream on RISC-V (it comes from a separate "RISC-V: Enable ACPI
    APEI support" series still in flight); the 2-arg definition will
    travel with that series instead. The core of this patch
    (arm64 + x86 + ghes.c) is self-contained on mainline.

  - Bound *end on the arm64 failed-EFI-lookup path at the current page
    end, (addr & PAGE_MASK) + PAGE_SIZE, instead of leaving it
    unwritten. The helper still returns a usable fallback prot and
    ghes_copy_tofrom_phys() consumes one kernel page per fixmap and
    re-queries at each page boundary, so this is the maximal value that
    never carries the cached prot into the next page. This is correct on
    all page sizes and lets the ghes.c fallback ("if (prot_end <= paddr)
    prot_end = paddr + PAGE_SIZE") be dropped entirely.  (Suggested by
    Priyank; the value 0 he proposed would contradict the prot the
    function returns.)

x86 and the RISC-V definition already write *end unconditionally, so
only arm64 and ghes.c change in this respect.

[1] https://lore.kernel.org/all/20261022115218.1937861-1-qirui.001@bytedance.com/

 arch/arm64/include/asm/acpi.h |  7 ++++---
 arch/arm64/kernel/acpi.c      | 14 +++++++++++---
 arch/x86/include/asm/acpi.h   |  5 ++++-
 drivers/acpi/apei/ghes.c      | 16 ++++++++++++----
 4 files changed, 31 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/include/asm/acpi.h b/arch/arm64/include/asm/acpi.h
index 8a54ca6ba602..055205f52f9f 100644
--- a/arch/arm64/include/asm/acpi.h
+++ b/arch/arm64/include/asm/acpi.h
@@ -66,7 +66,7 @@ static inline unsigned int arch_get_idle_state_flags(u32 arch_flags)
 
 /* Basic configuration for ACPI */
 #ifdef	CONFIG_ACPI
-pgprot_t __acpi_get_mem_attribute(phys_addr_t addr);
+pgprot_t __acpi_get_mem_attribute(phys_addr_t addr, phys_addr_t *end);
 
 /* ACPI table mapping after acpi_permanent_mmap is set */
 void __iomem *acpi_os_ioremap(acpi_physical_address phys, acpi_size size);
@@ -155,9 +155,10 @@ static __always_inline const char *acpi_get_enable_method(int cpu)
  * for compatibility.
  */
 #define acpi_disable_cmcff 1
-static inline pgprot_t arch_apei_get_mem_attribute(phys_addr_t addr)
+static inline pgprot_t arch_apei_get_mem_attribute(phys_addr_t addr,
+						   phys_addr_t *end)
 {
-	return __acpi_get_mem_attribute(addr);
+	return __acpi_get_mem_attribute(addr, end);
 }
 #endif /* CONFIG_ACPI_APEI */
 
diff --git a/arch/arm64/kernel/acpi.c b/arch/arm64/kernel/acpi.c
index 681aa2bbc399..04d4deee6bec 100644
--- a/arch/arm64/kernel/acpi.c
+++ b/arch/arm64/kernel/acpi.c
@@ -270,7 +270,7 @@ static pgprot_t __acpi_get_writethrough_mem_attribute(void)
 	return __pgprot(PROT_NORMAL_NC);
 }
 
-pgprot_t __acpi_get_mem_attribute(phys_addr_t addr)
+pgprot_t __acpi_get_mem_attribute(phys_addr_t addr, phys_addr_t *end)
 {
 	/*
 	 * According to "Table 8 Map: EFI memory types to AArch64 memory
@@ -280,9 +280,17 @@ pgprot_t __acpi_get_mem_attribute(phys_addr_t addr)
 	 * of a memory region.
 	 */
 
-	u64 attr;
+	efi_memory_desc_t md;
+	u64 attr = 0;
 
-	attr = efi_mem_attributes(addr);
+	if (!efi_mem_desc_lookup(addr, &md)) {
+		attr = md.attribute;
+		if (end)
+			*end = md.phys_addr + (md.num_pages << EFI_PAGE_SHIFT);
+	} else if (end) {
+		/* No matching descriptor: bound the fallback prot to this page. */
+		*end = (addr & PAGE_MASK) + PAGE_SIZE;
+	}
 	if (attr & EFI_MEMORY_WB)
 		return PAGE_KERNEL;
 	if (attr & EFI_MEMORY_WC)
diff --git a/arch/x86/include/asm/acpi.h b/arch/x86/include/asm/acpi.h
index c4e6459bd56b..a3f1f1b0a9f7 100644
--- a/arch/x86/include/asm/acpi.h
+++ b/arch/x86/include/asm/acpi.h
@@ -227,7 +227,8 @@ extern int x86_acpi_numa_init(void);
 struct cper_ia_proc_ctx;
 
 #ifdef CONFIG_ACPI_APEI
-static inline pgprot_t arch_apei_get_mem_attribute(phys_addr_t addr)
+static inline pgprot_t arch_apei_get_mem_attribute(phys_addr_t addr,
+						   phys_addr_t *end)
 {
 	/*
 	 * We currently have no way to look up the EFI memory map
@@ -242,6 +243,8 @@ static inline pgprot_t arch_apei_get_mem_attribute(phys_addr_t addr)
 	 * is active, the ACPI information will not be encrypted,
 	 * so return PAGE_KERNEL_NOENC until we know differently.
 	 */
+	if (end)
+		*end = (phys_addr_t)-1;
 	return PAGE_KERNEL_NOENC;
 }
 
diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 5d888c82efea..e6783ef62cfa 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -176,13 +176,12 @@ static struct gen_pool *ghes_estatus_pool;
 static struct ghes_estatus_cache __rcu *ghes_estatus_caches[GHES_ESTATUS_CACHES_SIZE];
 static atomic_t ghes_estatus_cache_alloced;
 
-static void __iomem *ghes_map(u64 pfn, enum fixed_addresses fixmap_idx)
+static void __iomem *ghes_map(u64 pfn, enum fixed_addresses fixmap_idx,
+			      pgprot_t prot)
 {
 	phys_addr_t paddr;
-	pgprot_t prot;
 
 	paddr = PFN_PHYS(pfn);
-	prot = arch_apei_get_mem_attribute(paddr);
 	__set_fixmap(fixmap_idx, paddr, prot);
 
 	return (void __iomem *) __fix_to_virt(fixmap_idx);
@@ -345,10 +344,19 @@ static void ghes_copy_tofrom_phys(void *buffer, u64 paddr, u32 len,
 	void __iomem *vaddr;
 	u64 offset;
 	u32 trunk;
+	phys_addr_t prot_end = 0;
+	pgprot_t prot = __pgprot(0);
 
 	while (len > 0) {
 		offset = paddr - (paddr & PAGE_MASK);
-		vaddr = ghes_map(PHYS_PFN(paddr), fixmap_idx);
+		/*
+		 * Cache the page protection to avoid an EFI descriptor
+		 * lookup on every page.  prot is valid for all addresses
+		 * below prot_end.
+		 */
+		if (paddr >= prot_end)
+			prot = arch_apei_get_mem_attribute(paddr, &prot_end);
+		vaddr = ghes_map(PHYS_PFN(paddr), fixmap_idx, prot);
 		trunk = PAGE_SIZE - offset;
 		trunk = min(trunk, len);
 		if (from_phys)
-- 
2.20.1
