Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508978;
	b=k7LAQlZil++sIcgM7aKtvZIpgc9l9p0fHz0nIWSTPObEm7VaZrIWeTnt7lQZFlavVDlY
	 zr5l5WTsQBHs4gfWe06M7IXFSTbn2cdCCzQXSPHxZVK+mBHRuIjqVGt3J9eytngVV7Gue
	 rARvdaGOEySYhUt858mCvWNSlZN2wF2ez623ZwsmCSvaBiul9uOU50hH/W3iRfqsL2EnN
	 3M0RsvK2iqZqQBh9XzLEdxmOnhm/AANf8vdolpkqj3NnMR9DF/DNVP0dDrY/X0/ev40fh
	 X34trFG8iY9YVgfPmueuxRQ7NZ+Ydr8CY3mzm6gGoECkSzR8LnpalhLZsxDrCQAjWcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wh77qTzCdHD14g4bLMEBNvbB5N/8BUYtdNQeiZy4GTk=;
	b=3tFLGyG/3/I3qJXsznGwxB/Xx+mEunHi5dIELT9leC+2FntaG1rR50qQaFT7oDFnP05A
	 PhIoou8WMwPYztCbfq+BFzdk90JDWhxi49+WU6UahgpvBp1JjQmSh9V7Nr0e84gc/Yrx6
	 3DDDBpv7lNmne7FmK61kdc12M8/ttVCQUsw43xTYKKZ7uf2Pg+uCqs8KWkNt+Sd3I6poH
	 TzWr1pXG77cONS+v+z+qTrU7aDz2bUsewesieQwxQpCozTlw486PxkPgK6UbPGBQrXVBi
	 w4hx1DB3XsuF/kGqaJvD8DY+KKvi6FJgRgxkAcCtHlFpqV+x4NAWWmMlUQkKXIrwssA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b9IgqLK6;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A56F606A683
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 01:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A56F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b9IgqLK6
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17334f36fso48208855ad.3
        for <linux-acpi@vger.kernel.org>; Mon, 28 Dec 2026 17:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798508977; x=1799113777; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wh77qTzCdHD14g4bLMEBNvbB5N/8BUYtdNQeiZy4GTk=;
        b=b9IgqLK6o1Z/78kqNHSP39DbV4xAmFsbvP2wtWtohN97BG3jvKPEVMDlljgDXSXMMj
         qod3wQQriXb+3Ogytn3BYbxFcVU+lfkg3OKQLP5z2y1sRBdGHt3YlV5cKjh8FmuGs+fj
         ZJEVz5eSMbInZrCd23R5Fl+pB0jeW4wYYQ1XIVdtUDCdfExZ0gCAF44XtFwpvOf7KtTY
         LgWvi8ercOW2+0k94AsSRm7xEj8Bv1KKu9Gk+9XfAOQSweElEmBr/qgJqwpj5wxXqzLz
         mrPxTyRjOMF8YoC/Ug2mzpJ6+Hz2zeq1F2rtZu+bR6olIKo6MdIFjFdRKaCEqGnMcpfs
         NypQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508977; x=1799113777;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wh77qTzCdHD14g4bLMEBNvbB5N/8BUYtdNQeiZy4GTk=;
        b=vXZ1d8rmZZV6JpQOPG/4O2ieOk7RNwK0MAQCqU5Uj0SnfTP8oJADpWswrMWsgF4aDi
         fPcl6bM27DHNbX5aP1nOD3WVc/J9CWpeF0hjJpwCL+qXoEH2+iQh7a2x4WYkKLAPP3m+
         7EYXLZzsjzuK8zVd5T9ji/6RdbJqk4eRQ0ppbDmORsugeeR5BPAaVsr5FMqQV4DfHuZV
         reiEcCQJhXG7NVbt3r057LabG8lTs1ci1FObfaT3u8eLaOQdzg4f830vkcXsrP2UCQQJ
         kqT3+1Post+0GuUiOD2SZHkTu8Jm6DDmJNCzKl2yMKB3GLh/6bIpKqNdJo1LwJ+Wctpz
         oFow==
X-Forwarded-Encrypted: i=1; AL+hErGILRhlnAIc6HcmrxICZOo4muAS7IoaKh52nONw/jzPCv3lN/NGQkG8GXSqsTKAFVKJYBckDf094vPi@vger.kernel.org
X-Gm-Message-State: AB4q+uFYiEzANNk7RzrZXBzsrAm3VuE0c0rg0awkTQH94royykppV+qR
	nMXaDy22jOKu3xZBRJAjYSsYYTd6tXgigjLSuFQApyd4dwCGFZawrjKNfEV2CH2apRJdCXyv2jI
	fbz7mWzgDXHviGWkeuoEMTg/F3nKFJ3lKbg==
X-Received: from plbmj3.prod.google.com ([2002:a17:903:2b83:b0:2f5:6773:cdb3])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:c40a:b0:2f8:c96:17f7 with SMTP id d9443c01a7336-2f80c961b41mr48010515ad.27.1798508976578;
 Mon, 28 Dec 2026 17:49:36 -0800 (PST)
Date: Tue, 29 Dec 2026 01:49:34 +0000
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
Message-ID: <20261229014932.353734-6-rathodpriyank@google.com>
Subject: [PATCH 1/3] PCI: Fix host bridge double put when bus registration fails
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>, linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

If device_register() fails for the root bus in pci_register_host_bridge(),
the error path drops the bus->bridge reference on the host bridge twice:
once explicitly at the "unregister" label and again in
release_pcibus_dev() when put_device(&bus->dev) releases the bus.

The host bridge is then freed before pci_register_host_bridge() returns,
and the put_device() or pci_free_host_bridge() of the caller, e.g.
pci_create_root_bus() or the devm action of devm_pci_alloc_host_bridge(),
is a use-after-free.

The explicit put balanced get_device() while the bus was freed with
kfree(), but commit 804443c1f278 ("PCI: Fix reference leak in
pci_register_host_bridge()") releases an initialized bus with put_device(),
which already drops the reference.  Remove the explicit put.

Fixes: 804443c1f278 ("PCI: Fix reference leak in pci_register_host_bridge()")
Cc: stable@vger.kernel.org
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/probe.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 8b42857b6b14..234fc91716a6 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -1148,7 +1148,6 @@ static int pci_register_host_bridge(struct pci_host_bridge *bridge)
 	return 0;
 
 unregister:
-	put_device(&bridge->dev);
 	device_del(&bridge->dev);
 free:
 #ifdef CONFIG_PCI_DOMAINS_GENERIC
-- 
2.98.0.rc2.307.g244b56dba8-goog

