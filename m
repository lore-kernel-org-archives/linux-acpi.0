Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655843;
	b=wQJz+rNj6SJZ4/aserlYOEV77O1wofA2nMXj0SmQer2igD444K5zQk/pyRTgsj+6oWk3
	 GpDF5YFsaUDeCeQnTGU3ql9GgZ0Vw1sp7jX2I6X1i06SsELxLKbNkI9Jb8OyVJ2CwKTkh
	 XDaGYISAJnMUEKoCJhB9PG7SuGnHnJPr4I/jXYPGPEOaMocflUaZ6AUdgyVPe4itonBer
	 t5gkW7+uVqHnGsWbTJMrDfX0QARXrwVJgFJz8IsChPDBRdjBTrnmS0l+iy8oXtiKJYsex
	 t2nbyJGdokh9AUhVmF9myAQBQjVgvtxS/3NABlUOJJn9oAIiZk4n5dhhLlL6219EmkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qCJz7+dsNhY0hAV3AL/U0XHS1ui/fms/kbfDKGwmGpg=;
	b=f4CF59LpLF7yW3//Eb9mvS1Y166dV+9gemTl9GfZN2PZ0TYVIJEyMox0N/PDO1j7HrTt
	 gFUSfGLOBwQiC4YohXeBTHHm6TrGdJ0NDGYnSmTH/tiEgPsCBeA39nn6yr8ULKh+eC2Lt
	 cwaX+nchbtmv7AoIXS+J3sqBdbBzuXSOxaof541xnWg/+VQwuoiIeZAtXqnuwOQI3RCHH
	 fiwImyLL0QwFwOZ7D8G/G7N2b2GtTRg42MB5gpR6Al5ws1QMkkIKH4M8Dd2Jhy3IEeZt1
	 XLE2z10tSGdQOoNnxbv90ss5LZFoIV+b476Wya/jO01gzLtOsQLhEzF4ihMgfDoBWRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqJx7RR2;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19FB606A68B
	for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 18:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19FB606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqJx7RR2
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso48808295e9.3
        for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 10:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655841; x=1799260641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCJz7+dsNhY0hAV3AL/U0XHS1ui/fms/kbfDKGwmGpg=;
        b=lqJx7RR23gi+h2Xe+3Av9JO9tcoyPoim+g3wiPpbfKZGb3MQNCqR0foG7MsfXBH5q+
         QeioHpFtcgZ6KkbeFpsq5QsIQyQ0p3glBVnG2/yFGaTdS5q2HfJNVq8ltV2+xNVP1TGo
         E+4ZmMiQ/vFMmktoXAilfpxQcSsVRWqpH5cHaWIgro37k3CVB/fdLay8d6WeWxmiOuBm
         EvWs7rX0JfqMFSRjMy/yM6QST/J4YyOpgKDczCR+UfA0DsvJRWyAzRS/Yad4oc2FaTG/
         iwo8m+rvn4QxFwsWoLrH/zBmgAQz5xJ1bi6HZqxqbImpaORCsudXNLB0vKS26caEQSfj
         Japg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655841; x=1799260641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCJz7+dsNhY0hAV3AL/U0XHS1ui/fms/kbfDKGwmGpg=;
        b=E21LuN46/kvXtOLOCkhKa8i5vlHsh2FIs21qCVWlfMapvBeeRTRwAwDSi6Zzn/q93y
         RxEn1VRu9RiftpmY5FgSBoE+AkalHK9dlmW7LaonKCqEBy2MVPJfhuMZpBZRTE0xQX1a
         ccrwRmgmbjdfMCOqncg+GMIVQdXE3+Zze3M+oq53L3pg4ByIrQPnxE9Kx0Ko/8wFvC20
         NoiA4JIOceJFHz4ibpJVgVc47vIwBD4Ged4hvK2EaZBlawFq85fS3Pddk/jxp5rWVKUK
         cGRzZJls6NOZJTykagGSrvSgnlufz/2j3ddj2f1wjN9mr16gxzhc9eHGPD1v8oA0edfQ
         VlLg==
X-Forwarded-Encrypted: i=1; AL+hErGVOFadldZt5wszEZjB1WgzXS9BkGB7ZpoTXSqYiT6xM5jJXIb+ZaJJWfn+2aORBZ2BQVRB+w+5/Nke@vger.kernel.org
X-Gm-Message-State: AB4q+uH9NlXh6N54Y2ZlTMSa44u+I5XKIgUdhkjdrcFCnlSqMw79nqbv
	wHbOw34pfYM4QNn7J2BSbSNQQyV9RfSmPn94C16PUkRm8dXQ5clmJLX3
X-Gm-Gg: AZFdTZe21suze3TSz16M2QwYYzkcn1bhtSGiahuZCn25whfXJUxTf7nBZv8Ny3o+OcC
	ZokGOQxLogghuFy6MkPWVWEta041gQuC8B2I4H5GU1DbDR3kS+5sJPFmdxEovauOdzyyPYK77Xe
	13xVql4Ik7U1d1zsid24AKv4e5QNckTlD5r9wkxktO4eMBgMRcXT3qosfGGu55Y9VF/5HzGpu2f
	VmvnJ73NqzTc0fk5T4KtlmSbrNv5wF6hEqMbTidxSVNyR9zWnNYaqQ3goJFYPM6agYUZuQQdlpA
	9DqXig5QZ24patGob++7+W1Dm4JkQNmI0WCT8tI8638nHXkozwS7PvXndVo63siTq1aHFDCEao+
	tMYF2ck9eTzJBPss8XzdRlmcw58aN7Zhi39z3z2RxQ/dn3RC7KUJYgcWV5s50hm01seDA4HOSdm
	JZmtbxVmT5SHb3hECCJ2LxuGi/1Is3BCKYl9K9EbFB59jwQp14dvDwwlXKtnJgnt5kmU3IpV8AF
	c5hXbvfR6xHYJRS5Mcxv+y1Dmzpo9MdDPmohBvlBu9pzKemM6Yb78G8OGzFQgR39S4wy8V9hD+w
	2he0xiM+WFgMEKY98DEyDc2o7Feo5QD4BbrRDL1NUKWRYC4J8h2MkpxwWgofiFuV7mSpR8ZGD12
	rtKkFH3XW6yYkIm3WH2+tCQHWnDO4YEOrdy3dlPuCT0WIoDnAAPPkz0WvwXtmN3c4+hq/ILHRoi
	6/6SKUG3kw7n0fkQ==
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr419540895e9.26.1798655840906;
        Wed, 30 Dec 2026 10:37:20 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:20 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>
Subject: [PATCH 1/4] PCI: Don't release windows outside the reassigned hierarchy
Date: Wed, 30 Dec 2026 19:37:01 +0100
Message-ID: <20261230183704.20702-2-loy.christoph@gmail.com>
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

pci_prepare_next_assign_round() releases bridge windows so a failed
resource assignment can be retried with a larger window.  It selected
the window on fail_res->dev->bus unconditionally.

For pci_assign_unassigned_bridge_resources(), the next round only
reassigns resources below the bridge being assigned.  If the bridge's
own window fails to fit in its parent bus, fail_res->dev is the bridge
itself, so the current code releases the parent bridge's window with
whole_subtree.  That also disables unrelated sibling subtrees below
the parent bridge, which the next round never reassigns.

Pass the root bus of the hierarchy that will be reassigned (the bus
for pci_assign_unassigned_root_bus_resources(), and
bridge->subordinate for pci_assign_unassigned_bridge_resources()) to
pci_prepare_next_assign_round() and skip releasing bridge windows on
buses outside that hierarchy.

This is a prerequisite for assigning the bridge's own windows from
acpiphp_native_scan_bridge(); without it, a failure to fit a
non-hotplug bridge's window in its parent could tear down sibling
subtrees.

Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
 drivers/pci/setup-bus.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index e9b6fe8ee52..33cf2629a6b 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -2184,9 +2184,19 @@ pci_root_bus_distribute_available_resources(struct pci_bus *bus,
 	}
 }
 
+static bool pci_bus_is_within(struct pci_bus *bus, struct pci_bus *root)
+{
+	for (; bus; bus = bus->parent) {
+		if (bus == root)
+			return true;
+	}
+	return false;
+}
+
 static void pci_prepare_next_assign_round(struct list_head *fail_head,
 					  int tried_times,
-					  enum release_type rel_type)
+					  enum release_type rel_type,
+					  struct pci_bus *assign_root)
 {
 	struct pci_dev_resource *fail_res;
 
@@ -2200,6 +2210,16 @@ static void pci_prepare_next_assign_round(struct list_head *fail_head,
 		struct pci_bus *bus = fail_res->dev->bus;
 		struct resource *b_win;
 
+		/*
+		 * Do not release bridge windows outside the hierarchy that
+		 * the next round will reassign.  For example, if a bridge's
+		 * own window fails to fit in its parent bus, releasing the
+		 * parent bridge's window would also disable unrelated sibling
+		 * subtrees, and the next round would not restore them.
+		 */
+		if (!pci_bus_is_within(bus, assign_root))
+			continue;
+
 		b_win = pbus_select_window_for_type(bus, fail_res->flags);
 		if (!b_win)
 			continue;
@@ -2281,7 +2301,8 @@ void pci_assign_unassigned_root_bus_resources(struct pci_bus *bus)
 		if (tried_times + 1 > 2)
 			rel_type = whole_subtree;
 
-		pci_prepare_next_assign_round(&fail_head, tried_times, rel_type);
+		pci_prepare_next_assign_round(&fail_head, tried_times, rel_type,
+					      bus);
 	}
 
 	pci_bus_dump_resources(bus);
@@ -2334,7 +2355,7 @@ static void pci_bridge_size_and_assign_resources(struct pci_dev *bridge)
 		}
 
 		pci_prepare_next_assign_round(&fail_head, tried_times,
-					      whole_subtree);
+					      whole_subtree, parent);
 	}
 }
 
-- 
2.56.1

