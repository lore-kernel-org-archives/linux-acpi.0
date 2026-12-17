Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549764;
	b=xLi8HObhAqSKe2XohIhsquCnknt+Zrpl/vSsb96BYwr8PdT9Ce13XnkQrzfKpxt4ULyw
	 G0Y6i52yWR3Ca+Y/lW5CclMx66I1REdW1BwL+4kVvLhp3Anr0IJfTtuZ5Yqi31QApYhe1
	 Y+P3t67r9Gvs5Ac1sG6UG/BEUIKg1xwEgDkxK9ov8EyJhzaRRyW1yVT7ahhl7mCYUFmvZ
	 Rk1I4y/lAYudXeKi6MojkW+Ey8KhC12Rh1XLzk0o196xcrteNIcXWvg5bhHdZAVUYdrQW
	 xl7q+qce0FH3Sz7sB8YvhsBWg+kzcHOwjN1nQMpszSwwrCYghMFFRL2w/IhcDxDi/Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=j+3urEVdIUE3X+LtNAkrhL06pjn/vvttUNT3NZMeyVY=;
	b=ymlHBngfxWYk9nLNhqOStc3fMcukCYyfIksTB/usZHBBtfr+WQGqHQYbKGnzOYUG8Cmb
	 eS0UoOAA3MEA1z+JQOeaYsmiYSyjeyQz2QK7XJPHSpSL35GYZMqGEGpn+gZE30G9Fp6jV
	 raq5w8ofuz9RobTzxyVkhGRfbbiftzWU2DWth9KGaWv5UUgIXzJPb04g4OKVUamCyL6Q9
	 ZBslUk0xjxM3aA0S/gSG1ym6grp7CVW7k3nxK0yf5eTwvZwXB06dgjW7yFgeEV/AUrwFk
	 MR0vy/6NToff0hrrq+UesSYBT9M9RummxRRF2505/kNIhCXLKABMDWqNMg/WHMiDG6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebScaj+H;
	arc=none smtp.remote-ip=209.85.210.66
Received: from mail-ot1-f66.google.com (mail-ot1-f66.google.com [209.85.210.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06471606A329
	for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 23:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06471606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebScaj+H
Received: by mail-ot1-f66.google.com with SMTP id 46e09a7af769-866146dc791so21343a34.1
        for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 15:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797549763; x=1798154563; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j+3urEVdIUE3X+LtNAkrhL06pjn/vvttUNT3NZMeyVY=;
        b=ebScaj+HRAyeudu2HSPxUcp0Gif+PJpil0SrnIeNiK4m0eKtVDuCBN9mS0BFs9uvbz
         rDNpX7PXjEq9owWeH5gHRH2KOkJbywHVHns7roJpQgZWqOAm3iCkJfV4CMsm49B6LExq
         98zcv+H6SOPCWCkAkg+GgN8+Xvnbe6+b4To0PnODxiyJV+iagQdcnSgmTJwhUafAc7Pj
         6IqtB6GuovqcKdTC51XSU67tCNqquiZ3oxxX4webmrzRrv+Lu911UzhJ/CI3NBerjrSO
         UydI70Xh4Ozki1RvIRBQwYN++b5VxxcqggCXSoJbvtcDEMJu3WvnlkQ0h918P0rQbtNL
         KG8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549763; x=1798154563;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j+3urEVdIUE3X+LtNAkrhL06pjn/vvttUNT3NZMeyVY=;
        b=jIn2fqF88SPz8g20B9zn1n82Toi512I3L7tKQpkd5cTc5hqfwxfuqA1lqFjzdJLjYo
         BdwMDZPsK/nRNT032q1PeSAQ91vUJoruOpSOGxe8MejmS8mAD/NYToPrLBwleFYCmdZT
         CmhpMSguxz0OH5dnoaFdYsirm0EOMdZSJdfmmVFb4MbKP9VK6/d5JKY02XtuWj63++b2
         zqENVhvFeddsXZN2Nh7DMzojAKGwSHFP3zlbIw4wTjmzw69/+LN7203SwrXmbfkLDBFi
         6et+pavgq7bYvZiG7AZSfrs5IOAbaLERrA6QPxPqcQeBMT1miFJVKkIlPM9UT1XQjY44
         KVww==
X-Forwarded-Encrypted: i=1; AL+hErHBoJjiRXWbDKLEocDJxdESNOWJ/pszJ2VC2PaS8kpsKwnS54rw+FI4eB1OBGnqo0kpcWOhMC4PR3YH@vger.kernel.org
X-Gm-Message-State: AB4q+uEDZIlwsFMrDZib+Bd2N3whRIjYaB8UnkT98kWa/X3i1xaU3brT
	rF1eJlb3j0UnU7mhAluV4GpGYHs/khiCN7aybzYgpraf7L+HWy2fi5VA
X-Gm-Gg: AZFdTZfVDJ+6B7HN7dqdNaSsf1AXV3aZiizQZOpjj9+sLcpQ2ClaFsCMyahXORohR14
	V2otkwgSfhsPYhPjzVTocZ1ljfIuQBo5bCft0HajKePcg1AIooofGHXEVsFoRP1TzzyomW/Mdeg
	/rwMM3WMQYPaBnt68WvUyKkP7jkF5gYerlCxbojrzN69qIh4EUQx2dZVnPjJQENG10QFAkjKi30
	A0IizPvBYSXxdnIrLzbd4Kh8xPLRy4T6VSHMdlcRUXHFCw0hOUJEe4E9eG0quvMdqy4cuEuuB+e
	3X699f4qqiLG9y/FD/2LFEEaK3hw3tbOaW8pap4t2KG9K3JTqU+7g9xwwTdGkyZOIxCFuqzW2+N
	KDRmYtzQ5dO5Dq7kdLNCHiitomFqMIXN3cQ407lWyPNJve2Ayp/AYyRFeT+EBnQfLZLsXd/umc+
	yDkS58zsu081l/tXrKWzdZMP42zjpUJ6S5NsAOgfiM7Q/aeKopvUoBLmPLnClnuzdzQ+XqRMHAD
	AuDufZ40o5C3KCVy6VKMYQ9L4wU1DSyVc8UrDSgm3CY4+nkOI205kT0TjJdi9S/3nZn9tjHvLKA
	QF6fprnDO2yvHZYj6VeGL/nqb+w8pi22Jr4sarKaNPqnIJAymreVvNcNTF7Rr6v/wFM=
X-Received: by 2002:a05:6830:230d:b0:862:af88:e9bb with SMTP id 46e09a7af769-86627fdf5b8mr3213480a34.1.1797549762834;
        Thu, 17 Dec 2026 15:22:42 -0800 (PST)
Received: from [192.168.18.110] ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm9898463a34.24.2026.12.17.15.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:22:42 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 17 Dec 2026 17:22:36 -0600
Subject: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNQQqDMBBA0auEWTvFJGptVt6juNBx1AE1koi0i
 HcvFbrs9i/ePyByEI7g1AGBd4niF3DKJApobJaBUTpwCkxqCm10gTRxEzB4v+E6M3aW/NQh9eW
 jTSnnvLCQKFgD9/K63GedKBglbj68r82uv/Un3v+Iu0aNZPvSZG2Z2SythrmR6UZ+hvo8zw/Dd
 N/xugAAAA==
X-Change-ID: 20261216-clear-root-pme-d3cold-cf89b0c5e563
To: Bjorn Helgaas <bhelgaas@google.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Priyank Rathod <rathodpriyank@google.com>, 
 Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>, 
 Lyude Paul <lyude.paul@maintainer.cc>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>, 
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, stable@vger.kernel.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797549761; l=5838;
 i=ryanbrue.dev@gmail.com; s=20261217; h=from:subject:message-id;
 bh=xrOC7nOcJjKQJOeNOLxsD1NguoRqevGZTLFdvhcAo3s=;
 b=ncHbQiGT6P3H/W+jHccvm5KmlMoMEYnpPxkwI2j6UJDC9F/qx2+wiFsLmxer7Z8IBYazQUDC/
 M4QHNelBEieBYIEhX5Bc8QdBAYIKxDfm7SRQY7igPN5dCzX/szPZP+G
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=lHwLMCz2WUWpOw8xFJojfw46M6Y4vlnANWryXC4RZFw=

On some Lenovo Legion and LOQ laptops, powering up the Nvidia GPU's Root
Port from D3cold sets its PME Status, with the port itself as the
requester. No interrupt is raised, so nothing clears it. The next runtime
suspend then triggers a wakeup right away, and the GPU never stays in
D3cold again.

Clear it on runtime resume. Repeat this if the status is set again, since
another PME may be pending. The port may also have reported a PME on behalf
of a conventional PCI device below it, so check those devices afterwards,
as pcie_pme_handle_request() does.

Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
This replaces the broken-GPE quirk I sent as v4 [1]. The GPE isn't really
broken: it fires because the GPU's Root Port still has PME Status set from
when it was powered up. Clearing that fixes the problem without a list of
laptop models.

I don't know why powering up the port sets PME Status.

Tested on a Legion 16APH8 (RTX 4060 Mobile, Nvidia's open driver), on
v7.4-rc7:
- The GPU stays in D3cold after being woken, including after suspending
  (s2idle) three times while it was in D3cold.
- Plugging in an HDMI monitor while the GPU is in D3cold wakes it, and it
  goes back to D3cold after unplugging. One unplug wasn't detected until I
  replugged the monitor, but I've also seen that without this patch.
- Skipping the new callback on the same kernel brings the problem back, and
  enabling it again stops it.
- Clearing PME Status only once isn't enough if another PME is pending. The
  status is set again without an interrupt, and the port keeps waking up.

The other models from v4 haven't been tested with this patch yet. It needs
native PME, which I've only confirmed on the 16APH8.

Only PMEs that the port reports as its own are cleared. In case one was
sent on behalf of a conventional PCI device, the devices below the port are
then checked, as the work item would have done. That takes pci_bus_sem
inside a runtime resume, which resuming from D3cold already does in
pci_bridge_wait_for_secondary_bus() and pci_resume_bus(). It only happens
when a PME was cleared.

The investigation and patch were done with the help of an LLM.

I would appreciate testing from anyone with a Legion laptop experiencing
this issue as well. Send me Tested-bys if working, otherwise let me know.

[1] https://patch.msgid.link/20261110-broken-gpe-legion-v4-1-c672bb1c4d91@gmail.com
---
Changes in v2:
- Clear PME Status directly instead of queueing the work item, which also
  avoids the suspend and pme_poll issues found by Sashiko (Priyank)
- Check conventional PCI devices below the port after clearing (Priyank)
- Link to v1: https://patch.msgid.link/20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com
---
 drivers/pci/pcie/pme.c | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
index 4996cc4789f3..0ddcfae2ecc6 100644
--- a/drivers/pci/pcie/pme.c
+++ b/drivers/pci/pcie/pme.c
@@ -10,6 +10,7 @@
 #define dev_fmt(fmt) "PME: " fmt
 
 #include <linux/bitfield.h>
+#include <linux/delay.h>
 #include <linux/pci.h>
 #include <linux/kernel.h>
 #include <linux/errno.h>
@@ -439,6 +440,52 @@ static int pcie_pme_resume(struct pcie_device *srv)
 	return 0;
 }
 
+/**
+ * pcie_pme_runtime_resume - Runtime resume PCIe PME service device.
+ * @srv: PCIe service device to resume.
+ *
+ * Some root ports report a PME from themselves when powered up from D3cold,
+ * without raising an interrupt.  Clear it, or it wakes the port again on the
+ * next runtime suspend.
+ */
+static int pcie_pme_runtime_resume(struct pcie_device *srv)
+{
+	struct pcie_pme_service_data *data = get_service_data(srv);
+	struct pci_dev *port = srv->port;
+	bool cleared = false;
+	u32 rtsta;
+	int i;
+
+	/* The service is being removed. */
+	if (!data)
+		return 0;
+
+	spin_lock_irq(&data->lock);
+
+	/* If there are other pending PMEs, the status will be set again. */
+	for (i = 0; i < 10; i++) {
+		pcie_capability_read_dword(port, PCI_EXP_RTSTA, &rtsta);
+		if (PCI_POSSIBLE_ERROR(rtsta) || !(rtsta & PCI_EXP_RTSTA_PME) ||
+		    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) != pci_dev_id(port))
+			break;
+
+		pcie_clear_root_pme_status(port);
+		cleared = true;
+		udelay(1);
+	}
+
+	spin_unlock_irq(&data->lock);
+
+	/* It may have been on behalf of a conventional PCI device below. */
+	if (cleared && port->subordinate) {
+		down_read(&pci_bus_sem);
+		pcie_pme_walk_bus(port->subordinate);
+		up_read(&pci_bus_sem);
+	}
+
+	return 0;
+}
+
 /**
  * pcie_pme_remove - Prepare PCIe PME service device for removal.
  * @srv: PCIe service device to remove.
@@ -447,10 +494,16 @@ static void pcie_pme_remove(struct pcie_device *srv)
 {
 	struct pcie_pme_service_data *data = get_service_data(srv);
 
+	/* Keep pcie_pme_runtime_resume() from running until data is cleared. */
+	pm_runtime_get_sync(&srv->port->dev);
+
 	pcie_pme_disable_interrupt(srv->port, data);
 	free_irq(srv->irq, srv);
 	cancel_work_sync(&data->work);
+	set_service_data(srv, NULL);
 	kfree(data);
+
+	pm_runtime_put(&srv->port->dev);
 }
 
 static struct pcie_port_service_driver pcie_pme_driver = {
@@ -461,6 +514,7 @@ static struct pcie_port_service_driver pcie_pme_driver = {
 	.probe		= pcie_pme_probe,
 	.suspend	= pcie_pme_suspend,
 	.resume		= pcie_pme_resume,
+	.runtime_resume	= pcie_pme_runtime_resume,
 	.remove		= pcie_pme_remove,
 };
 

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261216-clear-root-pme-d3cold-cf89b0c5e563

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

