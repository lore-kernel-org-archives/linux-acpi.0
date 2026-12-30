Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655845;
	b=NMcT6PhUWRcUJPwycrdnjX5gtFaXOiVvNtB+jXLIx+PIhCOoCYF9G4eaDB9jTYMCbcc0
	 3a5xz9IKLOzlVYriFyBD5n9HrFNHQD0+c8wrcr/NYrtz6YpTNgslu3kQjXDlxtsBVu1XO
	 YYp3IekZKAObKSfygiJM6dHwHXibGCGJFZBCdOyRpSbsOz2tnrhXYUdkXnotkS41ktODu
	 AERFp/xp7ta2u2lg3I8MQVuQu9BflIEt1xfRKT8wFUU1Q5CzniSzoZ5l3sgXl0yL+iwl+
	 1d5LxNX8RSUEMU/RA5wGvrS1GcesI7lGdFq9NXL2pozeJ0prIeMSKY5Q9DiRPg5GhTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mJNR+EBacuZAGlk9MngOsdhgPpv4EyaAmbvVrUtl5lM=;
	b=AqxjHXd36Kv5HljWiReIlILhEklGTI3EUOAZqScynytpkIY3BdDmMF0lYJUJpsFWrk2O
	 crxf+bskRCzS9EpwL3SNdMrVywit6hGQw3koHMZJfbkoCg6LkRZx/aiXMXXkoRKtPtOAP
	 Ti5X5zibeu4SmsUBkw6f7ehNhdOWuo9mBHSFgD9N9vlGlAWslOBMOlbXsyMVmyFOTnYWf
	 SxsQYDn/qte/+o2odazBScNg4VmlVlGn8/RZEHzocUwr16DMLZXfu/jL5FTJdwmCYQBWg
	 mp0zxx8ibmzfCiLzA39SGjUiZVVtBvUpCcMc99e9mv/hff3uGMXkSZtSK+0Gz8RUvmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvzz65c5;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DEF606A6A7
	for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 18:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96DEF606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvzz65c5
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef23c94113so4531916f8f.1
        for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 10:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655843; x=1799260643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJNR+EBacuZAGlk9MngOsdhgPpv4EyaAmbvVrUtl5lM=;
        b=tvzz65c5B7szPOzCjsrPc/XYfqHDMj1QYfnBezGuaexO+qOYmuHQIgJD3JCqSm1z/S
         HkepuAY823KiUwJOqfNGrpONLxuAETu3nn3T0Sl6ivzCjRRxM1Vi2zdAGYV9OV2b7zH4
         GFLPBAoH5q9tWavqDwJCTOrLrsAuSwJ39SI4fnmLf1PCIZbBt3oy7T0m9DspAOkXlhdl
         l+DZXQK9ITAsOww28IV2OZfiBUPvBKAr4tkoTQFhe1Wh4j1X4NI7E5kD7E2LXplCUnuI
         6kVaGvkrncR/N6G5xH0bpKpmB1iyfjSfTkWEhnCP7Y2o0k4+TaIQb0ucX4LSOy8drs7O
         4zdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655843; x=1799260643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mJNR+EBacuZAGlk9MngOsdhgPpv4EyaAmbvVrUtl5lM=;
        b=g0L86E5y33Izpmh0Uh6tbXNHAFIpIxeKRQO1cp0I/B6CfLc4GdVOu2fGGuTOMjUxmZ
         SNb96YuiGF29CP0fcF5/3x1enBF84E9vKMCHb50DGz54ZMCfjWG/h7OyqQf0JOHa0Wjf
         sgkw2dT38YVx0kxr7M/tZNxT6o6l2TvpUnkzFe69EbUpRAfUWAtq60cqrezdRpv19/C4
         esOh/qU1bqDzpEZ8ezPalUY5w0ocSsNCGXYuN0+HD5xyckka1CeA7+r3uqyRiV6NrTAo
         On81vXJuSt91tBo02oepQoXE8JPIVKt2xYntnPNiOK/AtBJKSfUe6X5iDkN6AUdpnxOy
         +ZPQ==
X-Forwarded-Encrypted: i=1; AL+hErGvlFpU3cRWOCYS8NSPBX+vu1XBWlb8zpU4unWyD0++LCvw4hX+rEJhREp1TAyhc/9jvTJKkkvi2OTW@vger.kernel.org
X-Gm-Message-State: AB4q+uFQeyy76JU3fv3zUalDiMKrr3Q7zzsnPaJpqXhebMs3u+TbU8c0
	ft9Jvm5fTrfmqfYdb4rDlZeMkpcfxWmVQVR7+73aB9vj7owMdpSO4T1U
X-Gm-Gg: AZFdTZeqR2QPAA9r/WQl+rfs73/mi30kuRo4GsqP38itY6a3A/J80EuOOehiv0hMrzo
	O7osHgtaOf5wIuRNqVEepbGHXJ5NZvo2mDwcDo5Pqp+g5CHa+EeJlfaeqpbu/FTVght+H4BCzG1
	IGeoqlWZNjjvldF2y6YS2cCCUPYlHSVTSP12KnbTIet69gOmeLRTtnzkjGbBzGLyY64sgVWkbrR
	1MYl8PneRuuFL+du6bHzL+rJjbjHXfz4Gvk7nEYct3s7WwPl0pTNSPFdY+grtcyGMxsGKsvMoy/
	yyOTt0rdMIxRTcfVcMdq99RctHKcPkz9NQsqzr1bxL8elBUaqmg4c5/b9gEkZI2FFl/THUVtwOF
	04orISsC/X+kXD89Zwcw+8wxpjTa2u9I+8foeKrTHR0uFV0Jg7586H8/DgyqABTaNbnjErt8UCG
	v4nQDZtimFnuvLHWnrixzNP8pMEcmoeZfPKREfkLEMo5A/87sRmm4XGN8cdwBBRDCG+cCInlxAw
	oQ5stk3ICbdAk9I4XFOd8OotQuinthdkSS0EpUTkSyAqsghj/XZNHVrUEEcZnlCgxLotbVI6Ew/
	cYMmqg3xztkJ9txWPXIJKO3cB2ZlcZPrOTjbg/inE3nhgpmcmLCWKZFVpGK6mhO3oqBXx059UnH
	09ZFYDZkAov0CoMSB5PaDWSy+uNwS3JU4zCAFTXj6s214HiY73sg7reWdD8CQ0Zds+RMgYBpOXS
	U0NGTLBzRXSKU63yt8bNdwSntbRGoonZKYxZM=
X-Received: by 2002:a05:600c:1d04:b0:4bf:41d3:7491 with SMTP id 5b1f17b1804b1-4bf41d37500mr75822635e9.11.1798655842997;
        Wed, 30 Dec 2026 10:37:22 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:22 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>
Subject: [PATCH 3/4] PCI: acpiphp: Only assign bridge resources when needed
Date: Wed, 30 Dec 2026 19:37:03 +0100
Message-ID: <20261230183704.20702-4-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230183704.20702-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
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

acpiphp_native_scan_bridge() called
pci_assign_unassigned_bridge_resources(dev) for every non-hotplug
bridge on every ACPI Notify rescan.  Unlike pciehp and shpchp, which
only assign resources when an empty slot gains a new device, this
also ran for bridges that were already active and unchanged.

__pci_bridge_assign_resources() unconditionally calls
pci_setup_bridge(), which briefly closes live prefetchable MMIO and
I/O windows in hardware while rewriting them, and overwrites
PCI_BRIDGE_CONTROL with the scan-time bus->bridge_ctl.  Worse, if a
round 1 allocation below an active bridge fails,
pci_prepare_next_assign_round() releases the bridge window with
whole_subtree, detaching live resources below it before round 2
reassigns them possibly at different addresses or not at all.

Only call pci_assign_unassigned_bridge_resources() when assignment
is actually needed: when the bridge's own windows are not assigned
yet (e.g. the bridge was empty during an earlier scan, as with the
Thunderbolt NHI appearing after the root port was hot-added), when a
device below the bridge was just discovered by the rescan and has
not been added yet, or when a device below the bridge still has a
required resource that is not assigned.  Already-active, unchanged
bridges are left alone.

Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
 drivers/pci/hotplug/acpiphp_glue.c | 73 ++++++++++++++++++++++++++----
 1 file changed, 65 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index 3d9af2dc6a8..92da652add1 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -441,6 +441,68 @@ static int acpiphp_rescan_slot(struct acpiphp_slot *slot)
 	return pci_scan_slot(slot->bus, PCI_DEVFN(slot->device, 0));
 }
 
+static bool acpiphp_bridge_window_unassigned(struct pci_dev *dev)
+{
+	int i;
+
+	for (i = PCI_BRIDGE_IO_WINDOW; i <= PCI_BRIDGE_PREF_MEM_WINDOW; i++) {
+		struct resource *res = &dev->resource[i];
+
+		if ((res->flags & (IORESOURCE_IO | IORESOURCE_MEM)) &&
+		    resource_size(res) && !resource_assigned(res))
+			return true;
+	}
+
+	return false;
+}
+
+static int acpiphp_check_child_needs_assignment(struct pci_dev *dev,
+						  void *data)
+{
+	struct resource *res;
+	bool *need_assignment = data;
+	int i;
+
+	/* Newly discovered (not yet added) or still-unassigned required BARs. */
+	if (!pci_dev_is_added(dev)) {
+		*need_assignment = true;
+		return 1;
+	}
+
+	pci_dev_for_each_resource(dev, res, i) {
+		if ((res->flags & (IORESOURCE_IO | IORESOURCE_MEM)) &&
+		    resource_size(res) && !resource_assigned(res) &&
+		    !pci_resource_is_optional(dev, i)) {
+			*need_assignment = true;
+			return 1;
+		}
+	}
+
+	return 0;
+}
+
+/*
+ * Assignment rewrites live bridge windows in hardware and may release
+ * and reassign the hierarchy below the bridge on a failed round, so
+ * only run it when the bridge window is unassigned or devices below
+ * the bridge still need resources.
+ */
+static bool acpiphp_bridge_needs_assignment(struct pci_dev *dev)
+{
+	bool need_assignment = false;
+
+	if (!dev->subordinate)
+		return false;
+
+	if (acpiphp_bridge_window_unassigned(dev))
+		return true;
+
+	pci_walk_bus(dev->subordinate, acpiphp_check_child_needs_assignment,
+		     &need_assignment);
+
+	return need_assignment;
+}
+
 static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 {
 	struct pci_bus *bus = bridge->subordinate;
@@ -465,14 +527,9 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
 			pcibios_resource_survey_bus(dev->subordinate);
-			/*
-			 * The bridge may have been empty during an earlier
-			 * scan, leaving its windows unassigned (e.g. the
-			 * Thunderbolt NHI appearing after the root port was
-			 * hot-added).  Assign the bridge itself as well,
-			 * not just the devices below it.
-			 */
-			pci_assign_unassigned_bridge_resources(dev);
+			/* Assign the bridge itself, not just devices below it. */
+			if (acpiphp_bridge_needs_assignment(dev))
+				pci_assign_unassigned_bridge_resources(dev);
 		}
 	}
 }
-- 
2.56.1

