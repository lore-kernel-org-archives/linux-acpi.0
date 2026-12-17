Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529420;
	b=HAhokqi0CIJRFvuzEZquy5X6kTGIs9GgR4gEz/AK4TQeHtMz4PDZS24zDfL1hsiHMB3b
	 4/2sV6ub7RLBIFYpyrygqu4oeEvsRCdmKL5+/hbPuT78ZEWbqpoOxtPJTPmICczBPsfrX
	 BMjhqEIqdE9r/VvlgqwXt3+Q5LVPuF+sIUMwyrpMt83o4NVTXWrJvSok4z1SDFVYLIg3S
	 Jy8Cg2+QjHOgAh72NeNrCvT/wANg25muA+pPT0efO1aAEvZ6ZadriO6PIWFXozHwD/3iv
	 mxyUkXiBNJ63oR8AL4WVHDzizVuCvlfSUokqN3LQdI/tJPFEtyjhBPs/B1q00P/yrPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZkvI7um+/V3Xu768i679/VXfjNv5gRpt60Wl2Xo4peA=;
	b=kgncuhYcOZAN2qW9D/I+g9l4cJHVG6PRi/lQXJwPbWe/MRae4G/f08EHIyF5hMi+d3nV
	 uY2PQND9jYxCwxYpdDrvqNsj+LV4W1M0jcUKarYg/4TaNJnriHaGYebnKnROG0g8MDGc3
	 lEOEhhY5A3Om5s/ZejbbxF3rGznEWOC1M8HLoJ6Q6H8MnoUhkUYBTY+fVcQkzU0qaQNOG
	 p4b+dYA6j+A8HYfy4fTMRaf+IrfCHd71kXNTz55jD8Z8zdA4A+3dRSIJA9DHPvnlkVuuG
	 gcKEErRxlNKOPOfk82WNKC9cE40whkYgDmeRn3nWmujQZA+5frfXQGgLMPap9n+YgNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YUoGxbqH;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCE2606A683
	for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 17:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCE2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YUoGxbqH
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cddf142187aso797471a12.2
        for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 09:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529419; x=1798134219; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZkvI7um+/V3Xu768i679/VXfjNv5gRpt60Wl2Xo4peA=;
        b=YUoGxbqHxJFrTj5+hdKy3G02qJ1xo+fUiyj9uxMhROeJZHO7U9+0atf7oXavq3pVWQ
         gPcME53LTBTv6MwVn2pQjOaMTLFdreaGLEt7tZx5i2ml8P2wnZbLhlnr9+azvpxpiP7J
         /9UaXU8ah/Oc+0e/0YbjYtZpajZxTq+xm7khWfwjsNP/paCZqgrB3QMXSolFudGKyquC
         qsqpA8PMt9jsL2k345ltQdqgqT1l763EZTFoO69oNZymiC28HMCNxI0VHxXl43ak7UEN
         TBvcWQK4fTPs2pIzr5QvRI9SZSV3iZVRBKrMDqkBlzsPz3SgoiHZ6d2NFP2HOeEXNdT2
         dbcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529419; x=1798134219;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZkvI7um+/V3Xu768i679/VXfjNv5gRpt60Wl2Xo4peA=;
        b=y39c2A5YnabOfGYzDslquzGqE8nqVeR3uDC1cfP8yWiKhKctzhaZ7Rm25sElP6KQcp
         i9Qa8/wCuTHRlgi5yhp8CQhPXF83bg1sgtEWW04pII6/PeA0AFnu1JQLD6Qyiews2rW6
         0A/siPtvsbazgZY2JiY1sR4VaB5aj2tCsRc4gyFy+0A3/71wLVl/TAXDLpjv+VfaJ3j1
         jUja4MCuKQymYf/+HuQFipzm9aAdv81xu/32XT1XdZGyu44ZZs9f7PBj98wG8oAG1ghO
         FLnsPgT53nSjaEQLBaT1tSwGSqTO/Y42ae7EsFgJ5OhJmzF1lzbNtBWOK/5x7cnAjFMA
         UR3w==
X-Forwarded-Encrypted: i=1; AL+hErEJKe+2P5UWrym/R2haJzqkAuScD6jgOQSZhHschNUS29IMWtlHLknnr5UkrmD1BrQJkAXm+mqjOg1n@vger.kernel.org
X-Gm-Message-State: AB4q+uEhfyqv+0iiuWLaVL7RoOVxXYn9dk2scxMxG6Nwe/1HvFxjIwjn
	yOKmQRn5eCjCsu35pzs9B89lCHO1i0bCqCFuwFzIQe/piHtutyR2i4knqfpcz5wQwPzl4rC+GDl
	MM807gThViplH1Z4SUxdeJJjiV1A5qKKFpA==
X-Received: from pgij29.prod.google.com ([2002:a05:6a02:841d:b0:ce1:4340:4549])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:32a0:b0:426:a12c:c3b9 with SMTP id adf61e73a8af0-429e5bef571mr2691549637.9.1797529419318;
 Thu, 17 Dec 2026 09:43:39 -0800 (PST)
Date: Thu, 17 Dec 2026 17:43:38 +0000
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217174338.1012986-1-rathodpriyank@google.com>
Subject: [PATCH] PCI: Disconnect SR-IOV VFs on virtual buses
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Keith Busch <kbusch@kernel.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Callers that mark a disconnected subtree via pci_dev_set_disconnected()
(pciehp_resume_noirq(), pciehp_unconfigure_device(),
trim_stale_devices(), and pci_pm_bridge_power_up_actions()) walk the
hierarchy with pci_walk_bus(), which only descends through
dev->subordinate.  SR-IOV VFs whose bus number differs from their PF's
reside on bridgeless virtual buses created by virtfn_add_bus(); these
have a NULL bus->self and are only linked on the parent bus's ->children
list.

As a result, surprise hot-unplug, device replacement across system
sleep, ACPI stale-device trimming, and failed downstream link resume
leave virtual-bus VFs in pci_channel_io_normal with active DOE tasks.
Driver unbind, removal, and concurrent callers then continue issuing
config accesses and waiting on DOE mailboxes for VFs that are already
gone.

- Add pci_walk_bus_vfs(), which behaves like pci_walk_bus() but also
  walks bridgeless virtual child buses after all devices on their parent
  bus, visiting each PF before its VFs while reaching real bridges only
  through dev->subordinate so no device is visited twice.
- Add pci_walk_pf_vfs(), which walks only the VFs belonging to a given
  PF on its bus and direct bridgeless virtual child buses without
  descending into unrelated sibling subordinate bridges.
- Use pci_walk_bus_vfs() (and pci_walk_pf_vfs() for non-bridge PFs in
  trim_stale_devices()) in all pci_dev_set_disconnected() walkers so
  virtual-bus VFs are marked disconnected alongside their PF.

Fixes: 89ee9f768003 ("PCI: Add device disconnected state")
Fixes: 8f004f4a34fd ("ACPI / hotplug / PCI: Mark stale PCI devices disconnected")
Fixes: c82458101d54 ("PCI/PM: Mark devices disconnected if upstream PCIe link is down on resume")
Fixes: 9d573d19547b ("PCI: pciehp: Detect device replacement during system sleep")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Notes:
I originally hit this issue on real hardware with a high-VF-count SR-IOV
endpoint whose VFs spanned bridgeless virtual buses (bus->self == NULL),
and I verified this exact commit on QEMU q35 with CONFIG_PROVE_LOCKING=y,
CONFIG_DEBUG_LIST=y, CONFIG_DEBUG_ATOMIC_SLEEP=y, and CONFIG_PCI_DOE=y
using an emulated igb PF with 2 igbvf VFs placed on a virtual bus behind
both a direct Root Port and a nested PCIe switch:
- Without this patch, surprise hot-unplug skipped the virtual bus (1/3
  direct, 3/5 switch marked disconnected) and igbvf_remove() still issued
  6 config reads and 6 config writes to the removed VFs.
- With this patch, every bridge, PF, and virtual-bus VF was marked
  disconnected once in PF-before-VF order (3/3 direct, 5/5 switch), with
  0 post-unplug config reads or writes to the VFs and no new warnings.

 drivers/pci/bus.c                  | 106 +++++++++++++++++++++++++++++
 drivers/pci/hotplug/acpiphp_glue.c |   6 +-
 drivers/pci/hotplug/pciehp_core.c  |   4 +-
 drivers/pci/hotplug/pciehp_pci.c   |   2 +-
 drivers/pci/pci-driver.c           |   4 +-
 drivers/pci/pci.h                  |   4 ++
 6 files changed, 119 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index 679afbc6d310..ad72aecd4d37 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -425,6 +425,74 @@ static int __pci_walk_bus(struct pci_bus *top, int (*cb)(struct pci_dev *, void
 	return ret;
 }
 
+/*
+ * Like __pci_walk_bus(), but also descend into the bridgeless virtual buses
+ * that virtfn_add_bus() creates for SR-IOV VFs whose bus number differs from
+ * their PF's.  These are linked only on the parent's ->children list and have
+ * a NULL ->self, so they are not reachable through dev->subordinate.  They are
+ * visited after all devices on @top, i.e. after the PFs they belong to.
+ */
+static int __pci_walk_bus_vfs(struct pci_bus *top,
+			      int (*cb)(struct pci_dev *, void *),
+			      void *userdata)
+{
+	struct pci_bus *child;
+	struct pci_dev *dev;
+	int ret;
+
+	list_for_each_entry(dev, &top->devices, bus_list) {
+		ret = cb(dev, userdata);
+		if (ret)
+			return ret;
+		if (dev->subordinate) {
+			ret = __pci_walk_bus_vfs(dev->subordinate, cb, userdata);
+			if (ret)
+				return ret;
+		}
+	}
+
+	list_for_each_entry(child, &top->children, node) {
+		if (child->self)
+			continue;
+		ret = __pci_walk_bus_vfs(child, cb, userdata);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int __pci_walk_pf_vfs(struct pci_dev *pf,
+			     int (*cb)(struct pci_dev *, void *),
+			     void *userdata)
+{
+	struct pci_bus *bus = pf->bus, *child;
+	struct pci_dev *dev;
+	int ret;
+
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (!dev->is_virtfn || pci_physfn(dev) != pf)
+			continue;
+		ret = cb(dev, userdata);
+		if (ret)
+			return ret;
+	}
+
+	list_for_each_entry(child, &bus->children, node) {
+		if (child->self)
+			continue;
+		list_for_each_entry(dev, &child->devices, bus_list) {
+			if (!dev->is_virtfn || pci_physfn(dev) != pf)
+				continue;
+			ret = cb(dev, userdata);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
 static int __pci_walk_bus_reverse(struct pci_bus *top,
 				  int (*cb)(struct pci_dev *, void *),
 				  void *userdata)
@@ -484,6 +552,44 @@ void pci_walk_bus_reverse(struct pci_bus *top,
 }
 EXPORT_SYMBOL_GPL(pci_walk_bus_reverse);
 
+/**
+ * pci_walk_bus_vfs - walk devices on/under bus, including VFs on virtual buses
+ * @top: bus whose devices should be walked
+ * @cb: callback to be called for each device found
+ * @userdata: arbitrary pointer to be passed to callback
+ *
+ * Same semantics as pci_walk_bus(), but also walk SR-IOV VFs which reside on
+ * virtual buses below @top.  VFs on a virtual bus are visited after all
+ * devices on the bus of their PF.
+ */
+void pci_walk_bus_vfs(struct pci_bus *top, int (*cb)(struct pci_dev *, void *),
+		      void *userdata)
+{
+	down_read(&pci_bus_sem);
+	__pci_walk_bus_vfs(top, cb, userdata);
+	up_read(&pci_bus_sem);
+}
+
+/**
+ * pci_walk_pf_vfs - walk VFs belonging to a PF on its bus and virtual buses
+ * @pf: Physical Function whose VFs should be walked
+ * @cb: callback to be called for each VF found
+ * @userdata: arbitrary pointer to be passed to callback
+ *
+ * Walk all SR-IOV VFs belonging to @pf, scanning only @pf->bus and its direct
+ * bridgeless virtual child buses without descending into sibling bridges.
+ */
+void pci_walk_pf_vfs(struct pci_dev *pf, int (*cb)(struct pci_dev *, void *),
+		     void *userdata)
+{
+	if (!pf->is_physfn)
+		return;
+
+	down_read(&pci_bus_sem);
+	__pci_walk_pf_vfs(pf, cb, userdata);
+	up_read(&pci_bus_sem);
+}
+
 void pci_walk_bus_locked(struct pci_bus *top, int (*cb)(struct pci_dev *, void *), void *userdata)
 {
 	lockdep_assert_held(&pci_bus_sem);
diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index fc95d5814ecb..614df8980307 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -665,8 +665,10 @@ static void trim_stale_devices(struct pci_dev *dev)
 	if (!alive) {
 		pci_dev_set_disconnected(dev, NULL);
 		if (pci_has_subordinate(dev))
-			pci_walk_bus(dev->subordinate, pci_dev_set_disconnected,
-				     NULL);
+			pci_walk_bus_vfs(dev->subordinate,
+					 pci_dev_set_disconnected, NULL);
+		else if (dev->is_physfn)
+			pci_walk_pf_vfs(dev, pci_dev_set_disconnected, NULL);
 
 		pci_stop_and_remove_bus_device(dev);
 		if (adev)
diff --git a/drivers/pci/hotplug/pciehp_core.c b/drivers/pci/hotplug/pciehp_core.c
index a25fbd995424..60972a5f8395 100644
--- a/drivers/pci/hotplug/pciehp_core.c
+++ b/drivers/pci/hotplug/pciehp_core.c
@@ -305,8 +305,8 @@ static int pciehp_resume_noirq(struct pcie_device *dev)
 		 */
 		if (pciehp_device_replaced(ctrl)) {
 			ctrl_dbg(ctrl, "device replaced during system sleep\n");
-			pci_walk_bus(ctrl->pcie->port->subordinate,
-				     pci_dev_set_disconnected, NULL);
+			pci_walk_bus_vfs(ctrl->pcie->port->subordinate,
+					 pci_dev_set_disconnected, NULL);
 			pciehp_request(ctrl, PCI_EXP_SLTSTA_PDC);
 		}
 	}
diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pciehp_pci.c
index 65e50bee1a8c..3bf6908abf7d 100644
--- a/drivers/pci/hotplug/pciehp_pci.c
+++ b/drivers/pci/hotplug/pciehp_pci.c
@@ -102,7 +102,7 @@ void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
 		 __func__, pci_domain_nr(parent), parent->number);
 
 	if (!presence)
-		pci_walk_bus(parent, pci_dev_set_disconnected, NULL);
+		pci_walk_bus_vfs(parent, pci_dev_set_disconnected, NULL);
 
 	pci_lock_rescan_remove();
 
diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
index 7efe808cdf0c..cd920034982b 100644
--- a/drivers/pci/pci-driver.c
+++ b/drivers/pci/pci-driver.c
@@ -627,8 +627,8 @@ static void pci_pm_bridge_power_up_actions(struct pci_dev *pci_dev)
 		 * devices below as disconnected to make sure we don't
 		 * attempt to resume them.
 		 */
-		pci_walk_bus(pci_dev->subordinate, pci_dev_set_disconnected,
-			     NULL);
+		pci_walk_bus_vfs(pci_dev->subordinate,
+				 pci_dev_set_disconnected, NULL);
 		return;
 	}
 
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 063fd30c93f4..c7090e358afe 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -569,6 +569,10 @@ bool pci_bus_clip_resource(struct pci_dev *dev, int idx);
 void pci_walk_bus_locked(struct pci_bus *top,
 			 int (*cb)(struct pci_dev *, void *),
 			 void *userdata);
+void pci_walk_bus_vfs(struct pci_bus *top, int (*cb)(struct pci_dev *, void *),
+		      void *userdata);
+void pci_walk_pf_vfs(struct pci_dev *pf, int (*cb)(struct pci_dev *, void *),
+		     void *userdata);
 
 const char *pci_resource_name(struct pci_dev *dev, unsigned int i);
 bool pci_resource_is_optional(const struct pci_dev *dev, int resno);

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
