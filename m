Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643456;
	b=nfYs+c4uENfES7Qer39YZN+4OxbvJA0p6Bdg8eURdQakwqWPcZWUUwBMajVoEVbc8fUi
	 eSvF9uJJdvdvNmJ0shSsDsslS6PZih+2W0aUzXvLBmzMy5yZkAEMP/V46mj8XDwXdsDtp
	 6NUIJso8dUkr+y9ILwhy4dSEKmHX4M+aclVfi2Zxff799xrluPf+pDHzQaMA984+ZBWWy
	 zCJexIIiNG7nWK/124rtnaNKLQEEoBsx2BKLgBgnXexERMHXbudXvAIFFAwFO4H9T/DTF
	 M6MXua2TN4OVJOFwkk1r0Z/UoQNwfzPFXPhJJ9MNAp7XDs+UfnirreSSpJChJyT+dfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643456;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=p8ywVTTcO6XxrwRnXCLLPiN/wvzBHjiRMNsIclA9HhA=;
	b=WKMx3YPgwTgeLRo28wIMogJ9fd0WChXyjt8xciwi8i/EhUocnvB2YP1wwpVoYKu9XBlM
	 W/PWHKqy6vTEfoMmOiXdY50yfeATIMD5rnAG6mI7+aoidx6QBHRfRUsU7azlwC6WvJtSz
	 AdEu7Y2KnaCdgQMBLyRatDAPDazUmBkfHbZyCCPuWtE3pCG259mvLa9V75Ft29hAIc7V9
	 f1lvVm4dLjzrSV6CeenaLZXf5h2uQEq1pjSPyrb+0dRukn5cq5bFCVXYFIWhIkwXY02UR
	 Km/8XT7pMzIfZt3rIczUt/oBLWrimj4j+TfsJdbe9d2dheWSfkQA86eYR16GnXmYYXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=RD+4hSZI;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017D7606A31F;
	Wed, 30 Dec 2026 15:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=RD+4hSZI
Received: from abreu (ip-095-090-245-133.vkd79.pools.vodafone-ip.de [95.90.245.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 5CB004C1511A21;
	Wed, 30 Dec 2026 15:31:29 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	stable@vger.kernel.org,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-acpi@vger.kernel.org
Subject: [PATCH] ACPI: scan: Do not reserve resources that overlap a part of a PCI BAR
Date: Wed, 30 Dec 2026 15:31:23 +0100
Message-ID: <20261230143124.550481-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798641089; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=p8ywVTTcO6XxrwRnXCLLPiN/wvzBHjiRMNsIclA9HhA=; 
	b=RD+4hSZI4t1lZih+WHhYlbTaaEiSLpnsldxTPGwzCYAbyoGA98C0hlW54twETMMERCxo2k2dhjwo
	BIIDvk7wRhzfWXO5kEIygVYMy3pEyrBbPLJg8JdyMe2RfZHz6z3KTYSa94c8JxPX0VzHojULhDSL6y
	VtG0FAYHcu5t5jiK7HrsnyMWSoJ4a+T1jbGOZfGEU/3lNPopjtWHh+pI67iRabphw8jFK2bPOd/rkh
	45Ddy1sFU8Fzi36E8vHFJIbkDraupCrSnCwabqZhtXj2DFkWMd5ER5rbtRldgVBFwnWYrFjICagInv
	todTBaygC4guxCVMa3fC7QQUcTJaWcyA==

The Lenovo ThinkPad SL300 (27388YG, BIOS 6AET50WW) has a PNP0C02 device with
a memory resource inside of BAR 0 of the integrated graphics device. Since
Linux 7.0 it is reserved, and mapping the GTT, which is the upper half of
that BAR, triggers a warning, here with Linux 7.2.7:

    pci 0000:00:02.0: BAR 0 [mem 0xfdc00000-0xfdffffff 64bit]
    acpi PNP0C02:04: Reserved [mem 0xfdefac00-0xfdf3abff]
    resource: resource sanity check: requesting [mem 0x00000000fde00000-0x00000000fdffffff], which spans more than PNP0C02:04 [mem 0xfdefac00-0xfdf3abff]
    caller intel_gmch_probe.cold+0x4b/0x49d mapping multiple BARs

The PNP core has quirk_system_pci_resources() to disable such resources of
PNP0C01 and PNP0C02 devices, as claiming them can also prevent the PCI
driver from requesting its BAR. Commit 3ad5df239104 ("ACPI: PNP: Drop
PNP0C01 and PNP0C02 from acpi_pnp_device_ids[]") moved the reservation to
the ACPI core, so no PNP device is created for these IDs anymore, and the
quirk does not run.

Skip these resources in acpi_scan_claim_resources() using the conditions of
the PNP quirk.

The error can be simulated in QEMU without the affected hardware. The
standard VGA device has its 16 MiB framebuffer in BAR 0, and bochs-drm
requests and maps all of it. So, add a PNP0C02 device with an extra SSDT,
which has one range inside of that BAR, like on the SL300, one across its
start, and one outside of all BARs, which has to stay reserved:

    $ cat ssdt.dsl
    DefinitionBlock ("", "SSDT", 2, "TEST", "BAROVLP", 1)
    {
        Device (\_SB.MBRD)
        {
            Name (_HID, EisaId ("PNP0C02"))
            Name (_UID, 0x77)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0xFD1FAC00, 0x00040000) // inside
                Memory32Fixed (ReadWrite, 0xFCFFF000, 0x00002000) // across
                Memory32Fixed (ReadWrite, 0xF9EFC000, 0x00003000) // outside
            })
        }
    }
    $ iasl ssdt.dsl
    $ make defconfig
    $ scripts/config -e DRM_BOCHS
    $ make olddefconfig
    $ make -j$(nproc) bzImage
    $ qemu-system-x86_64 -M pc -enable-kvm -cpu host -m 2G -vga std \
          -display none -serial stdio -no-reboot \
          -acpitable file=ssdt.aml -kernel arch/x86/boot/bzImage \
          -append "console=ttyS0 panic=-1"

No root filesystem is needed, as the messages are logged before the
expected panic, which ends QEMU. The addresses in the SSDT have to match
BAR 0 of the VGA device, so adapt them, if the firmware assigns a different
one than below.

Without this patch, bochs-drm fails to request its BAR, and mapping it
triggers the warning:

    pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
    acpi PNP0C02:00: Reserved [mem 0xfd1fac00-0xfd23abff]
    acpi PNP0C02:00: Could not reserve [mem 0xfcfff000-0xfd000fff]
    acpi PNP0C02:00: Reserved [mem 0xf9efc000-0xf9efefff]
    [drm] Cannot request framebuffer, boot fb still active?
    caller devm_ioremap_wc+0x49/0x90 mapping multiple BARs

With it, both messages are gone, and only the range outside of the BARs is
reserved:

    acpi PNP0C02:00: Skipped [mem 0xfd1fac00-0xfd23abff] because it overlaps 0000:00:02.0 BAR 0 [mem 0xfd000000-0xfdffffff pref]
    acpi PNP0C02:00: Skipped [mem 0xfcfff000-0xfd000fff] because it overlaps 0000:00:02.0 BAR 0 [mem 0xfd000000-0xfdffffff pref]
    acpi PNP0C02:00: Reserved [mem 0xf9efc000-0xf9efefff]

Fixes: 3ad5df239104 ("ACPI: PNP: Drop PNP0C01 and PNP0C02 from acpi_pnp_device_ids[]")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Prepared with Claude Code (claude-opus-5-6), including the testing below.
    
    Tested on the ThinkPad SL300 with v7.4-rc7-387-g1e61db4fe7c3 plus this patch and Debian's configuration: The four ranges, which partially overlap a PCI resource, are skipped, and the warning is gone. i915 initializes and provides the console framebuffer.
    
    The QEMU test from the commit message was run with QEMU 11.1.2 on v7.4-rc7-387-g1e61db4fe7c3 with and without this patch, with the machine types pc and q35. Without the SSDT, the unpatched kernel logs neither of the two messages.
    
    The quirks quirk_amd_mmconfig_area() (PNP0C01) and quirk_intel_mch() (PNP0C02) are no longer run for ACPI devices for the same reason. This patch does not address them.

 drivers/acpi/scan.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index 9218264f8da1b..9eb0d897174b8 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -2698,6 +2698,41 @@ static void acpi_scan_postponed(void)
 	mutex_unlock(&acpi_dep_list_lock);
 }
 
+/*
+ * Some BIOSes have motherboard devices with resources that overlap a part of a
+ * PCI BAR.  Reserving them may prevent the PCI driver from requesting the BAR
+ * later.  A resource that encloses the entire PCI resource is fine: This
+ * happens when it describes a bridge with PCI behind it, for example.
+ */
+static bool acpi_scan_overlaps_pci_bar(struct acpi_device *adev,
+				       struct resource *res)
+{
+	struct pci_dev *pdev = NULL;
+	struct resource *r;
+	unsigned int i;
+
+	for_each_pci_dev(pdev) {
+		pci_dev_for_each_resource(pdev, r, i) {
+			if (resource_type(r) != resource_type(res) ||
+			    resource_size(r) == 0 ||
+			    (r->flags & IORESOURCE_UNSET))
+				continue;
+
+			if (!resource_overlaps(res, r) ||
+			    resource_contains(res, r))
+				continue;
+
+			dev_info(&adev->dev,
+				 "Skipped %pR because it overlaps %s BAR %u %pR\n",
+				 res, pci_name(pdev), i, r);
+			pci_dev_put(pdev);
+			return true;
+		}
+	}
+
+	return false;
+}
+
 static void acpi_scan_claim_resources(struct acpi_device *adev)
 {
 	struct resource_entry *rentry;
@@ -2720,6 +2755,9 @@ static void acpi_scan_claim_resources(struct acpi_device *adev)
 		if ((res->flags & IORESOURCE_DISABLED) || res->end < res->start)
 			continue;
 
+		if (acpi_scan_overlaps_pci_bar(adev, res))
+			continue;
+
 		if (resource_type(res) == IORESOURCE_IO) {
 			/*
 			 * Follow the PNP system driver and on x86 skip I/O
-- 
2.56.1

