Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508980;
	b=YYVd5jtq2+/VkDwz/kaEJE+DWVkYA8fWzVQIBkbXrNmSdjAwRwFTiU+FTSq7X3IUbsqQ
	 rszkA3q71928s4/L524JDR1OrU5NjhKNulYbk/Rzd6UUjLiF8t9NGaPzm6OsYjpw3LlAq
	 SJIQ10DEVABRdKnow43eZ7WOFn+Q8CcR5V2eIeQbP+kNqKbKYOaEjG46RTIVCVEVd36sQ
	 1cjllPozTdrA9gNc7xwfIFsp5vzNmsRXdXZ8F+YJsRN/hUjr25GC7tO0UlmhCnDUSPYqr
	 kdVCJLHAUlXAZMkeMhVKf3rrZlDZC9znTjb5lAKyAvwQwYbHmyyN0UKYzj5DYxR8qGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=thoi+nhZMsYfgUSIaSehzZODjWI33OGVcgQp4oaKwoQ=;
	b=kM0uejSnRaojANk1iYHIKOGS/MoYdzgHmoZM9O27DGNZnmCeEWbY9TvqJOpKIFNFr7Ee
	 jMFxCDf7pUwBLnk/JyAPFb2JRr1DmTBXNTXTXAvz8OWyGqxvj6eDpVxm/tq3FDAF826Xw
	 kxNHTruQxfbKkeKXPHBm/erby3sxvvncr3A/xpvdRT0R2rwWQcOgPF+CfxS2pCqMTmrMe
	 97+zqP16MD0ZEJRbI6EmsJQumILEhBtT0aCu0lU5llpDpxG/21x2IDiVHpJN85hre8y3o
	 Ee8kvKrJyFiHW5RAE/WIgwJTdlrJJjrcmSCTi7Pq3QmXkZEIQUNZqGHgzIICwBzu/sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kpWXspWp;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A16606A6A8
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 01:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A16606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kpWXspWp
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bba79ca13cso5512007a91.1
        for <linux-acpi@vger.kernel.org>; Mon, 28 Dec 2026 17:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798508979; x=1799113779; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thoi+nhZMsYfgUSIaSehzZODjWI33OGVcgQp4oaKwoQ=;
        b=kpWXspWpH3X0Cxwf0HUo75uh51jtIogi4oebAp47VsN8LGNUS0JkhJOg3kr4KWGnJf
         Rjiq/4wEuakzZRGznMBmssL2M6jrndc5TDWPmOdf2PMwc9XgHZPB7uPViVChBlAUUo2L
         15ECs6Vhq7YeN41iSaFfzbPvF/KhlizZEoxNAfaoQpSxeNZtEyml2qtVDStto1wwlyuB
         qKanoAMWhX+sSnx0VfzBeXMZyV5FdgNmMNpCjnlNX7mp7NpJKY5pbMt6HRQq+JjraJ73
         tyBv41b039nggQ/BOTPuC5OU8XHvObfBi4JSpjJLkHcGDTfpqnlMmPkRmuNl362zpHRi
         e3xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508979; x=1799113779;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thoi+nhZMsYfgUSIaSehzZODjWI33OGVcgQp4oaKwoQ=;
        b=08KytWu0WER1TJX3TOo1LA6M7LQglEeQUT3pXP/c3B18T8d8lfWSevUjTFZRy734Ld
         gPJdNUClh/ZI66MyamRhOkFaOqJRmmMe59nW/jb2PF/UqgO30YEnWHoexg5FrnK++tyE
         ocVvK6ANhsuEFCA/8cfcwFVSFWpA+DFEAf2wRQtIM6JNHPmeS4mENQ94HMedtSPpOCSN
         44+3w0EG4Q+QiFoIV9lXFiPGm8iH8bJQ5ah9O4ZNDUj7dWD+YU7dbqpjiIInqkpIX35E
         9BXU4wLeHmY1FPaeQCiNWRfi/GBYxNiUk7BOMYge1HzQigcF6vIFd2GIEmLak4e+7O+Z
         IrHg==
X-Forwarded-Encrypted: i=1; AL+hErFAJars7OmliRvTToAC9bH85PEtZJTGCNrHmqAh6kk4yO0pfCxb4DdOWFj8LsWO9nJipOSkDX/9Ct2D@vger.kernel.org
X-Gm-Message-State: AB4q+uECSG6Erujx1+wOoxgZpcuM3UHP2jbZ1KrGS8a0Yi9PEvk4ctUC
	hZuUnA7X/H90Qvp9ZLjqWpFpXogcFc5yNfh543FWxb9V1QLWC7U/9Ed5thDE6rjxS/xcMuFTfHE
	7sxT9ssfNK4or72kNX3aMqReUdPUnXMpt2A==
X-Received: from pjbch17.prod.google.com ([2002:a17:90a:f411:b0:3bb:74fc:5527])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1c09:b0:3b9:744d:1f5a with SMTP id 98e67ed59e1d1-3bbbb8dde74mr16343395a91.50.1798508978431;
 Mon, 28 Dec 2026 17:49:38 -0800 (PST)
Date: Tue, 29 Dec 2026 01:49:36 +0000
In-Reply-To: <20261229014932.353734-5-rathodpriyank@google.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229014932.353734-5-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229014932.353734-8-rathodpriyank@google.com>
Subject: [PATCH 3/3] PCI: Restore bridge windows and clear bus on registration failure
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>, linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_register_host_bridge() moves bridge->windows onto a stack-local list
before calling device_add(&bridge->dev) and device_register(&bus->dev).
If either call fails, the error path never restores the entries back to
bridge->windows, leaking every resource_entry and preventing callers from
releasing or unmapping those windows.  It also leaves bridge->bus pointing
to the freed struct pci_bus.

Splice any entries remaining on the local list back to bridge->windows,
clear bridge->bus in the error path, and document this in the
pci_register_host_bridge() kernel-doc.  Because the preceding commit
updated ACPI to reclaim bridge->windows before freeing the host bridge,
no caller frees window entries that remain linked in iomem_resource or
ioport_resource.

Fixes: 37d6a0a6f470 ("PCI: Add pci_register_host_bridge() interface")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/probe.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 8d1bfc835a8b..1721a9481e9e 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -1013,8 +1013,9 @@ static bool pci_preserve_config(struct pci_host_bridge *host_bridge)
  *
  * Return: 0 on success, with @bridge->bus pointing to the root bus.  On
  * failure, a negative error code (e.g. -EEXIST if the bus number is already
- * in use in the domain); @bridge is not registered and can be released as
- * usual with pci_free_host_bridge().
+ * in use in the domain); @bridge is not registered, @bridge->bus is NULL,
+ * @bridge->windows is preserved, and @bridge can be released as usual with
+ * pci_free_host_bridge().
  */
 int pci_register_host_bridge(struct pci_host_bridge *bridge)
 {
@@ -1174,10 +1175,12 @@ int pci_register_host_bridge(struct pci_host_bridge *bridge)
 unregister:
 	device_del(&bridge->dev);
 free:
+	list_splice_init(&resources, &bridge->windows);
 #ifdef CONFIG_PCI_DOMAINS_GENERIC
 	if (bridge->domain_nr == PCI_DOMAIN_NR_NOT_SET)
 		pci_bus_release_domain_nr(parent, bus->domain_nr);
 #endif
+	bridge->bus = NULL;
 	if (bus_registered)
 		put_device(&bus->dev);
 	else
-- 
2.98.0.rc2.307.g244b56dba8-goog

