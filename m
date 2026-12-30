Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655839;
	b=DmRDUx4x0c9/hfbauHr1d4gZqmBzhLmo8dFnDQ1uuVHTqDDI6hfDGitQGiOVSzMu7+43
	 AfWxpvwlZ/FsOrPlQXRf3KhyZKju8P91G70+uLYVoc6JELRttL7tIZRDlb5dpfQ+8vREG
	 16Gzp0fKamQAo2v2iMj4RIC6ZFdZVkWqcnpsLpegK/ckwZY7go5c32QUbbGZa8ORM8I+5
	 3QcbOpNqo6iUUT+dO4xrKwBuFGDs0QulJpVR5CsRb1F51nMbtF2Espqhofw3UGSllCrVl
	 R3CS6+/djOPo/NL+j3HKdoic00VgmA6MLyI8IJ0jHIj903EGssA70H0HC0xC/tTs8fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x5D76UBrWqtJVmGXozcmJPl4f4yDHVYUfOBlzm1n1LU=;
	b=lHf36hmkyjfMZc+MW5Y6jtc6ERBF8LFey8GSNWVVom7l17cW8tH6IjIJtIiyDqkGDa0a
	 GBCyBYNFF5CB89jB1QOqNJoBjqnCF2MsZeDj3A0foJB5rBnG/a/bn2j10JXSFL+8CwR+W
	 +2Wgi/jnx5fMKWxr5mrtJJH53pHSTCXXYEvaPeu3uPiKr09VRUo43YYG43tVJVd1TfKuk
	 s570Hp5LRiXEuKuI72X6uvcIJlh6h5ETRVQlWeQG9fyRJEDrB8Wajx2g4+I3nM1GjBiiQ
	 kfQsNd6MBSeqRboVa1+rOFuah4FAAsOkMUt5wbWh6QSiTcaXQSOFCgVyRI+bjlKpnWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5k5MaVf;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F343606A684
	for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 18:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F343606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5k5MaVf
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so66970235e9.3
        for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 10:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655838; x=1799260638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5D76UBrWqtJVmGXozcmJPl4f4yDHVYUfOBlzm1n1LU=;
        b=b5k5MaVfnf93xaDwcWh58yyq1wKkbwY9iDzlKOU4Yl0uxg7VVFjzc3vBnjlW1FgW+J
         4NIuaRFNW/HynKKFKW9O1JxGy9+MwI0yMJefficCRsf8JefEoJ16rjV/uWIw8ZxbENTW
         bHPtTTcf4MmdZLv50bMvIo4oHzTYZ3LTt6/5REzzCUyhYOy2O4raT37hAa2OS91ppY7E
         yf23z6ER9mRNOnT8vL3+u5/BDWAbKoYlXQu8AOzrBK3WNUTsowGNHq5kHNUx1jgcQ658
         cH0XMbg3mFXeY4BKw6C1qoOUtC0vU09xy2vr0kNj4OjQeseuqImxGsI6I/4/+rIXRO2Z
         r1bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655838; x=1799260638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x5D76UBrWqtJVmGXozcmJPl4f4yDHVYUfOBlzm1n1LU=;
        b=jZtaOHwzhNxYtKGboQQ7XvGlXAzn9D0tnRF2sDqfJRPA7ZhN2Bb69kMg61qQV3VB+X
         OKGVGHWunxXnWm3ACSAxuYuNx0NeYb7GeoCWPoMmL4gBsS8BU0EqrHi9E5dYofaiLRkm
         +46ulR9scHMiuY97f9suUeecRvp5wHhsFbPF5vn0fnI+YrYIw7yoM/Kl1ajvWTPrrSBv
         OUEPeG7q6dj3qka5xY0YFbSg1zBx3rfFkLLIB6qM/eBLQkai6a9xkRSXpu6+Ru5z7Lt8
         jbxB5zi1hyDlWjxg2cVBtNf3X8kRYjxMmFIyAQHoA9qddpmoq8M90P9H1iMgPFEwsQx+
         qTLA==
X-Forwarded-Encrypted: i=1; AL+hErFJt0cmE5gHIymYkrBmEb/M1q2LqGl++HZi9tXi15N19q/iiY6sG/NToeDsTXb2eKERIdVFo6B5CYjE@vger.kernel.org
X-Gm-Message-State: AB4q+uETtsi9ppdf8CBMgdaKskRnnx15Dzw4r4H+i5Cs20Yp6FK27Bk9
	MA8NVXMT5IOYGQZXy5XDUK7Lckrk679p8LrodI82fJe4KbY6FIL9bBOM
X-Gm-Gg: AZFdTZeEDJnYI3UMlU6S26XhWXNp3oBTqHKqQyVWGm/p5Wm+QmSSYLuwxN9tbaveEq0
	6H4i3/XQjrRzLZqMUXRbyrD4QMdwwX1ZVGoAwXznlMcKXTbwXpgxEfsXkUfVJV3tPlmV1eD8RmT
	fCgmBBLv/tutSuxBn3u9FXM/8byKLAT6VESET9QKw/6Sz/NKLr8jNAbLJHuhcTl5RSjyux4azwY
	88j/dK7+VEJl+ntt6HUGvIf4Pby8yvryhrPUc9mIbko2zzZlO3m9CJCeWjbq7RZnqt3SDyIGtDl
	/btqMKL8uu8HPldAysq6DtGgrMDxRb3HHz7KUnMu20beIzaYainkeYg2jZ9JD7FMLkHziMi/iZq
	QtsDhWVFbQ7NfPnhxlVFEGin5P0UivspOULkJKfEf465qz/iTsM9wrLWA1Dz+ybaTDRxwx2Zn1o
	8r21EfEOTYe8lP9wGSlOMTCGqAIF9O1M10rBCWSXwu6zVSrt49L61H3mjqsouIu+WjyFJNgmVG8
	Lh2YgOvBrowuB6fG6yMUE7d5eJE3ZWJd1hzxrTrJbtuPHOUOI02Sjh0Lu3OO8r9mv3jDOVzQQx9
	e0Q9paiLS7Vu6YF9GxTAW49KZOJ63BoumuyQRmeU2Ve0QPVevjSvEFOoCa+ecuT+T6sVbzZuWQJ
	1/u7L8B4tA+sR5rrhcIhbDdhrFv6TQF3jNzqA30oZIgfAq3cMfduJgi1xT/cMat+rXKGEBJYtyu
	uXzsVcieDdCiF0ow4=
X-Received: by 2002:a05:600c:4f88:b0:4bf:3c2f:a18c with SMTP id 5b1f17b1804b1-4bf3c2fab1fmr140527535e9.14.1798655837551;
        Wed, 30 Dec 2026 10:37:17 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:17 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>
Subject: [PATCH v2 0/4] PCI: acpiphp: Fix bridge window assignment on rescan
Date: Wed, 30 Dec 2026 19:37:00 +0100
Message-ID: <20261230183704.20702-1-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222111803.35010-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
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

This series fixes Thunderbolt 3 dock hotplug on a Dell XPS 15 9570
with an Alpine Ridge controller: the NHI behind the non-hotplug
bridge 03:00.0 was assigned a BAR inside system RAM
([mem 0x00100000-0x0013ffff]) and the thunderbolt driver failed to
probe, because acpiphp_native_scan_bridge() only assigned resources
below the bridge and never allocated or programmed the bridge's own
windows after they had been disabled as unused while the bridge was
empty.

Patch 1 is a prerequisite in PCI core resource assignment: do not
release bridge windows outside the hierarchy that the next
assignment round will reassign, so a failure to fit a bridge's own
window cannot tear down sibling subtrees.

Patch 2 switches acpiphp_native_scan_bridge() to
pci_assign_unassigned_bridge_resources(dev) and recurses
acpiphp_sanitize_bus() into dev->subordinate so children below the
bridge with failed assignment are removed before being added.

Patch 3 gates the assignment to bridges that actually need it
(window unassigned, new child discovered, or unassigned required
child resource), leaving already-active unchanged bridges alone.

Patch 4 holds the bridge resumed across the survey and assignment
to close a runtime-suspend race with bridge_d3.

Tested on Dell XPS 15 9570 with a ThinkPad Thunderbolt 3 Dock
(hotplug works, NHI probes, boltctl lists the dock).

Known limitation, pre-existing and not addressed here: bridges are
still assigned immediately in bus-list order inside the rescan loop
rather than two-phase by descending alignment; with two previously
empty bridges gaining children in a tight parent window this could
fragment alignment for a later sibling. I kept this out of this 
patch series to keep the change focused.

v2:
- Rebased on pci/next (resolves conflict with
  pci_bus_size_and_assign_resources()).
- Add prerequisite setup-bus guard (finding: parent-window release).
- Squash acpiphp_sanitize_bus() recursion into patch 2 (finding:
  reset child BARs below bridges).
- Gate assignment to bridges that need it (findings: disruption of
  active bridges, failed child BAR teardown).
- Hold bridge resumed across survey+assignment (finding: runtime
  suspend race).

Christoph Loy (4):
  PCI: Don't release windows outside the reassigned hierarchy
  PCI: hotplug: Assign bridge windows when rescanning non-hotplug
    bridges
  PCI: acpiphp: Only assign bridge resources when needed
  PCI: acpiphp: Hold bridge resumed during resource assignment

 drivers/pci/hotplug/acpiphp_glue.c | 118 ++++++++++++++++++++++++++++-
 drivers/pci/setup-bus.c            |  27 ++++++-
 2 files changed, 141 insertions(+), 4 deletions(-)

-- 
2.56.1
