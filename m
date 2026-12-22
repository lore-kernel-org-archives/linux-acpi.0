Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938329;
	b=pSjT5yBkZTdb1W/00A05I8O/+SwdtgRQUyAJKaYf7as+PNDVHsdXEtF6yrGv8Lx1iY6b
	 oEVNGW1aBPSVa3v2UuKOHlxBBhcRweFehjE9n8vF1SJ7npPgNTM/CG3a9pbuxT8bdeOzq
	 0QJzICy33ZJr//W8IWYjibMTFQ1aqv0Zh0LWqCQEpX9BtOjVTyQnKSroZPchVdV2oNqIS
	 1KJmMZoJd09G1owUcaWrfPAtlKwl3B2xRkoSWYf6+M9TKbgljP5/fxGnNu74cYrO5iWl/
	 Lca3JgQuaYLxM+U247qH+QAwD/eEvoOa1CqTYSANdpPKk4BmWsKy6bBx9H/tkVVRvTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UJfGOmsoN4M09pZUVbPraI9BzmIE0KKXpnx3ntzy/R8=;
	b=R5AP5BHQ+UGNfn7lRjFxjytmbAA22WXvzuLqelIABxbhp4HONEd3EWr4EB1GKzMK7qBq
	 UzDlOCQIhCpYnnnHuuevGseT60GlirbVQBkLDPdnGS38rXdUULDECVZG2es18llWfraxG
	 K7XKzaAruM9Ld8dwrzaRSctaS0sSkEUX1725bIM/DKu5nbWc8qk3x/QGZ9lxB+EVGN2Iq
	 k4wdPhKkhIv0iywwDyp7K2Lk2fH/LIHpOXmXexPFItu2L7rQp8KpCK9rxFfTjcWEJYEww
	 DHSSieID+eF1iVVdrO0HCOQsPaJT7i/fOpCnQa47cBP3Tq4kiBz039AAPTZJXuVTyVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzNPRNXf;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B92606A336
	for <linux-acpi@vger.kernel.org>; Tue, 22 Dec 2026 11:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B92606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzNPRNXf
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso491403f8f.3
        for <linux-acpi@vger.kernel.org>; Tue, 22 Dec 2026 03:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938327; x=1798543127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UJfGOmsoN4M09pZUVbPraI9BzmIE0KKXpnx3ntzy/R8=;
        b=qzNPRNXf2BM7YgeP1tSaYhRhCUoVpU7d0RkFFU5EbLEgKM+EiJsZpBvah8aBr+pBlQ
         5O5+SvkgTGjlB0JLADhAnJ0oVSVamem/mWGzXS+Mho/DPIq8Ktkpryab8zpe6x7dBG49
         SHjedfawh9VEkmtr+DEAUUqb1WzQl2ikIsJ7emPxHusJSOdtwwXjBMVKObIeCej4MGgI
         1kEpaQ5Dpx4e8NsJChoWS7vp232lcHeuF1rCncgoA+zXkqDOslTs7lrzgcratD07YTU5
         ou5fIWOwpdk8nUzls+2lmslNyBLrEmRb9OkKH8BnHDQGMcjUB9bhbU58IFOJTrLsOQHo
         IF6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938327; x=1798543127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJfGOmsoN4M09pZUVbPraI9BzmIE0KKXpnx3ntzy/R8=;
        b=xpbdowuRGsLNsdJXPdl6d1qnHW1iDBlgXRwGOSm5LdmknEz0fhnkHJYIOR4e9cZe8X
         N3tueOBvqHT34QT9mGMbmOOfz0MowEPDvrIwukIskxfLrwqR6Y2wvvVZcAX9pBvviNLV
         CXYVbHQUs6a3lzyTafu5k4Q0HcJubr1E3HZ9ZvVyHysmuhi2qFthFP5FkSeoLeuzVuof
         QZRanKUx9qNrzQFyKgQ1iVFKYwhAprbueURr1JcYxa1ue4JFxyJoGEsBn7KdIGLzE1lN
         obZ6wyDEO2TA7zNhB2VCH8QPCv7I1yen2A6ZSBGD+Bydquz39NSFju3MC/PuuddHsQg7
         F+qQ==
X-Forwarded-Encrypted: i=1; AL+hErG9SwN2rIwzNaDxj2nGU7ZUnDV0+o7edk+PTLcgWvqAuC99jd5WLs/JJjThzh3eVVBBM3cP7s2pXRCA@vger.kernel.org
X-Gm-Message-State: AB4q+uGoHXIpFDlkmBe/dih1vMU/Iu6vQ6YDvP4lCk1kB82ptwwnRxg7
	AYVQxpabqf01g6IWT95V/DjDlYmD53pqz4WmJIPDFVxTWjaJykQ7uEUY
X-Gm-Gg: AZFdTZej8PomNvoBazy+6U6bx+IDVmB78jz5qGQDBKmdnZ4x9zFzFXdyRz7WKiKL/wG
	DlTjpcUHSXRxhXfZBRTjBUDEL9IRYshsJL5d7z9+z1N3ccxMDTqvfuerkU/Iz+Arl8WgL65OjMa
	5ljgkFor7x37Girsy4cf6Du7nZTKhveoN2GFQM0Mf42Wg69Rv9y11+L2/flVp9Sh9hnO2Xcu35I
	xXRsHY8ypb8EbmqjcouJVaRZrlrWEJIsNqTFql/CoBPWk5rPD3wIuZbtPuX6QHa6ZoQmhQSqjie
	wRBqwiNg0q0pXVTpNT2jsGB3zVHB60n8PVvIoVdRkVn2VkUvL8pOVlltQBA5mSz8KISDuH+4Ahn
	3pSnRsAK3xWdHGLm/l66QAZCzzll8U7/nQ40U9P1hiJgTH9Kr64nykxhIvQzVSWGnVbwC8mnJ1D
	HLU0tT65WQxUXtya4ye9qFNqOV2iHeBuS38s0S0D+PfdASFHOnvnw7I2raiOExuTVUsBnsQZYDO
	RLNblNTZzMsluhTwR6oRyzp3tj9aVL/gacfntGr6GGFg9RdcO3FjOAReAMR/8bkR1oiqnIDfI0q
	5zDVos/fen9+d4ls+BkHpedkiRgX4T5Ajs7l3lSU6UeAGl6IPc5jP9UPZLQURFGHBRsWLJjcTxF
	m8XZDPbdJDn2D27zLA3mJBTq0W/tgiAlQsAhgmLqMmfcCVrOq+QW3laIC/UdW1NoDztqIQlHeHl
	9vkD2DzcwQV0TOvQg09hZwiPfVejQCfbQyA+4=
X-Received: by 2002:a05:600c:4049:b0:4bd:d10f:ff0b with SMTP id 5b1f17b1804b1-4bdd1100130mr19473005e9.32.1797938326654;
        Tue, 22 Dec 2026 03:18:46 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12744f50086a5c995564dea67.dip0.t-ipconnect.de. [2003:e1:2744:f500:86a5:c995:564d:ea67])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm263743545e9.15.2026.12.22.03.18.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:18:46 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christoph Loy <loy.christoph@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: hotplug: Assign bridge windows when rescanning non-hotplug bridges
Date: Tue, 22 Dec 2026 12:18:03 +0100
Message-ID: <20261222111803.35010-1-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On a Dell XPS 15 9570 with an Alpine Ridge Thunderbolt 3 controller,
hot-plugging a Thunderbolt dock after boot left the Thunderbolt host
controller (NHI, 8086:15d9) unusable: boltctl list did not show the dock
and the thunderbolt driver failed to probe the NHI.  Booting with the
dock already attached worked.

The root port is managed by pciehp.  The NHI sits behind 03:00.0, a
non-hotplug bridge that pciehp does not enumerate.  The Thunderbolt
firmware powers the NHI up a few seconds later and sends an ACPI Notify
event, which makes acpiphp_native_scan_bridge() rescan that bridge.
Because the bridge was empty during the initial scan, its memory window
had been disabled as unused:

  pci 0000:03:00.0: disabling bridge window ... (unused)

acpiphp_native_scan_bridge() then only sized and assigned resources for
the subordinate bus:

  pcibios_resource_survey_bus(dev->subordinate);
  pci_bus_size_bridges(dev->subordinate);
  pci_bus_assign_resources(dev->subordinate);

pci_bus_size_bridges() turns the bridge window into a request with a
size and alignment but no parent, and pci_bus_assign_resources()
allocates the NHI BAR inside that unallocated window.  The allocator
treats the sizing value as a real address and places the BAR at
0x00100000, inside system RAM, while the bridge hardware does not
forward that range at all:

  pci 0000:04:00.0: BAR 0 [mem 0x00100000-0x0013ffff]
  thunderbolt 0000:04:00.0: BAR 0: can't reserve [mem 0x00100000-...]
  thunderbolt 0000:04:00.0: error -EBUSY: cannot obtain PCI resources

Assign resources for the bridge itself as well, using the helper that
pciehp and shpchp already use.  pci_assign_unassigned_bridge_resources()
sizes the bus below the bridge, allocates the bridge window on its
parent bus, assigns the devices below the bridge inside that window,
and programs the bridge's base/limit registers.  The NHI then lands in
the free hole of the parent window:

  03:00.0 window -> [mem 0xca000000-0xca0fffff]
  04:00.0 BAR 0  -> [mem 0xca000000-0xca03ffff]

Calling the helper on the enclosing hotplug bridge is not an option:
commit 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly
under the non-hotplug bridge") moved away from that because resizing
all hotplug bridges could reserve extra I/O space over ACPI GPE
registers.  Assign resources only for the non-hotplug bridge that
gained a new child.

Fixes: 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly under the non-hotplug bridge")
Cc: stable@vger.kernel.org
Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
The fix and this changelog were drafted with an LLM assistant and then
reviewed, built, and tested on the affected hardware.

I do have to admit that my knowledge of PCI is rather limited, so I might struggle with
answering questions.

 drivers/pci/hotplug/acpiphp_glue.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index 78e3effbb..1f55690fa 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -465,8 +465,17 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
 			pcibios_resource_survey_bus(dev->subordinate);
-			pci_bus_size_bridges(dev->subordinate);
-			pci_bus_assign_resources(dev->subordinate);
+
+			/*
+			 * The non-hotplug bridge may have been empty during an
+			 * earlier scan, in which case its bridge windows are
+			 * not assigned yet (e.g. the Thunderbolt NHI appearing
+			 * after the root port was already hot-added).  Assign
+			 * resources for the bridge itself and everything below
+			 * it so the bridge windows are allocated and programmed
+			 * as well, not just the devices behind them.
+			 */
+			pci_assign_unassigned_bridge_resources(dev);
 		}
 	}
 }

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.56.1

