Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655845;
	b=H2ec4aPmfq2n8Sdsdu50KMnvIjIwA/yyHL5vIrsg6zMGaW1MnefIo6tNwtbDZem4qjkj
	 f/EJqWGFMFSAsCeqd4X59Y6Z+49fULJcsftfKp2v6/UkyzWvCNsE6+fZErInaeFEh6E/b
	 u+tJJOC9QM1E0qkNn2AhHvga/xNxWJV9s0oe3OnF227eta7sp/TDdBxyhOd2bSKH8ORp3
	 jaaPaUbzkZZ2njVW6X7OEqiFS5U5EGVBQzUDkEF0egImEcL4HCGqjdSkAd1d6K5bP7Nni
	 3ifl1NWQbUuv8Z3j6P8umqSOwaMk9vsFpCQCQu0Irz97iyG0o+AsDahWFMxsGCO1idA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vsDDLd91zsQ0Fv17mpLVrxhQUh5UrMs8D920NPHeP+c=;
	b=qKzBCC9xJ+RzeHoBDzkWzwaSQgyGiE9XP1pbH6YKfO32UuHkYcT1TSt7NBCXZwymLI7D
	 JeTDGOi0KMRtftX/zn5Vx4XcV3yemt+VUlXkY/8QwPxhKja52OHsGghyfgemrQLCmgM0T
	 B9g+3dPIYr3xf0YauLWoFvHdaHJ2YxkuSgW0SE81as8HF3Gf9acuiRgpq2tEsDK2DkwGb
	 aAousj1f+EuEKut6IJZE64g+lSuOC+UFkvMSOsD2Hy+fj+ziQMunshgtkMM3ADCrUyx3x
	 yo2T7Ld86E1norfrv+asSXB+AM5N76A2nbvamRBogZi0hkLXPjjHBtvpBZvq+3RlcOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlOXtWlX;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561D0606A6AF
	for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 18:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 561D0606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlOXtWlX
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so22921245e9.1
        for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 10:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655844; x=1799260644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vsDDLd91zsQ0Fv17mpLVrxhQUh5UrMs8D920NPHeP+c=;
        b=rlOXtWlXTI6zppd3/v0z0VLGd8CqGz199ek+clacLcXMc9hJaRcFjbSw6z3yp98l5R
         zxrHX6sfln9FdGtcrJwtViR3DmwUsqtJ2l77XT7DK6MP5NEXkNqgoUiFUf5OyZEyO1EX
         Dj/5C5kiIl0YvPZCpNPHzbQqBhqCtz+Z8Z4KrrP/gHJSvu1Jo56+Ym6Ja6JaRhUNPsqc
         EAUoYkeuSsTqWr2/aAN+gjjXp5qvnWiohqHClYgGO85A0KYnXTka66DemJFMH6UgmHmE
         nru0uemOO9ViKtoPM2ttN1Y67qOgV2+NTT+mAeRBbfmXYv9b+xCNuMotUzihDWcE/Wkr
         DihQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655844; x=1799260644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vsDDLd91zsQ0Fv17mpLVrxhQUh5UrMs8D920NPHeP+c=;
        b=Omh0CEl10rWF5/2tTcgaXf/pb33ZypGE9Tm4oT7uECI8+4DSvpAkHJIpEicxJjX4+W
         mu3oJ4gpiONeWw3iJO1waCe8FPWTvH55Jga+AYyy7FhoNx2yqKFioiJ98CiZFSgik8d7
         9MbEIKokodwXd1Hn5r0ce0OIaimA00oCeHD+BDPvGpQy6ftLp2+dO49lHYzZrvcmDfIL
         gHR4ZVcvdBM91AklSpiy/znQomI7NdpRvdd1RY9IEqkdnZ4oOjpuSzkHOGBp7VZcgTTB
         MHR+rBnskg/CAbCjL4usnR/SRoyvcHvvn0TPtCIjkvshBGh/WLhUUUELygDhxxXUG9d5
         Kg7A==
X-Forwarded-Encrypted: i=1; AL+hErFykC9ByC6QCAGRYAtgcatu4egHSdhhG/8whKnsmb5RSIhzcIAdG+swZLiHUv2/t+ERSpUqZcszESSp@vger.kernel.org
X-Gm-Message-State: AB4q+uHdC6jtGYlBz8zFGknK+R5YmlILP+0wKmrw0W66WUr9ESDQ4fpm
	vypI3ucV8oyL8qtmxdOsRWpeElWQwgo+A2QqAMZM0A0+3aD4L5A17jGE
X-Gm-Gg: AZFdTZd0REDz/zKqZ6cBZHg1gvLomHUaEh0u6w69KMLUryviPWPpaRMzQTj0yooZnO+
	QvIcmBHwVOurh8WIIHhcfAZLdlzj/r65vJOoedgfrRbDeAYeoUk1O/5DAWq6E6b87XRUJjcWrXZ
	p+cJXSFaOF1RMLf7m1x9vxfrT7ybl0/REHAcaSDo/iN4o122lIb6BzQPVhK/4jbK39hbiAJUxYH
	BRMmFBoqrJqy2O5R+sHVz7I6V4iMwqcWA59BizRVuBmM0UPbQZDhfhJE6mCMuTnTdeaU/Kzhq1E
	24HU0h8CUqzlM6+mIMLggVjHFEbDuiTdv6iWVQriI47kWpMdlnn/arEDUg+MNgy0k7NYl3Xrk7Z
	TluXFmF6AMfpFUEIFnDSqJoJShNQSsUg7qDQJ/znkTuT/CyNwz6FZWCAhpAarOG4EUXMOSHjeko
	P9OBxWLFiurwj/+dxJ3AeDTdBU4Xf6mmbpb2WhxVB2E2HIWzvHPGJnkl1Jk83lTmwIMl38DJTcw
	MewfZGqPXkfbW9vDeo+1QUPKkLMCqVhJ/gVLBJLS6c1nzwxmfvbR3QVNYAPgnS9Lr7ffECgZQO4
	24KcbBi8jcOntkpQSD0GBbg6c/GLJAPpHyX3kkhHtQU26H6ROK+6q6H/QAs95HnMWeStmQS/hCn
	4pE7PHN8+Eup9QnPRdYAfmDb7RgxyOOhaN6Hub2qxVn1BQDYkfxpThSYnRfS8kEoYQK6Z9s3lZQ
	Jmyi7FJRaUpxNFAA==
X-Received: by 2002:a05:600c:3b0e:b0:4bf:4458:fe80 with SMTP id 5b1f17b1804b1-4bf445902c7mr41416055e9.26.1798655843800;
        Wed, 30 Dec 2026 10:37:23 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:23 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>
Subject: [PATCH 4/4] PCI: acpiphp: Hold bridge resumed during resource assignment
Date: Wed, 30 Dec 2026 19:37:04 +0100
Message-ID: <20261230183704.20702-5-loy.christoph@gmail.com>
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

pci_assign_unassigned_bridge_resources(dev) writes the bridge's
window registers via pci_setup_bridge().  Nothing held dev resumed
across that call: acpiphp_check_bridge() only holds a runtime PM
reference on the enclosing bridge, and pci_scan_bridge_extend()
drops its pm_runtime_put(&dev->dev) without marking the device busy.

For a pcieport bridge with bridge_d3 enabled and no added children
yet below it (e.g. a Thunderbolt switch downstream port enumerated
before the NHI behind it appeared), the runtime PM workqueue could
run pci_pm_runtime_suspend() concurrently: snapshot a torn window
into saved_config_space[], or complete while the config writes are
dropped in D3cold, leaving pci_reenable_device() to power the
device to D0 while it is still RPM_SUSPENDED.

Hold dev resumed with pm_runtime_get_sync(&dev->dev) from right
after pci_scan_bridge() returns until the assignment finishes,
covering pcibios_resource_survey_bus() and the assignment itself,
mirroring pciehp_enable_slot().  All callers already hold
pci_lock_rescan_remove(), and runtime resume does not need that
lock, so this cannot deadlock.

Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
 drivers/pci/hotplug/acpiphp_glue.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index 92da652add1..36e00b211d2 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -526,10 +526,18 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
+			/*
+			 * Keep dev resumed across the survey and assignment
+			 * below: pci_scan_bridge() dropped its PM reference
+			 * without marking dev busy, and bridge_d3 runtime
+			 * suspend must not race the window programming.
+			 */
+			pm_runtime_get_sync(&dev->dev);
 			pcibios_resource_survey_bus(dev->subordinate);
 			/* Assign the bridge itself, not just devices below it. */
 			if (acpiphp_bridge_needs_assignment(dev))
 				pci_assign_unassigned_bridge_resources(dev);
+			pm_runtime_put(&dev->dev);
 		}
 	}
 }
-- 
2.56.1

