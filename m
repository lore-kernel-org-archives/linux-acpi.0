Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965932;
	b=V+GyGy0XaVUx++qT5LWTXpc+O123H5isf0qduzBlWIEC7EgSNoE1iJ/pBuQsMTDkc6u0
	 BQcQ6Rztwl5pNeGqX0QHiyXWV/qdSFbY9nLu8R/XkPbh6xMA3VYdb/326FqhXkx+YLQH+
	 AWvDRgscQLQFSmktmU/L/0Ve/P72dozCexU0ZyRhovMJXQu0eshXjuLfCUE3i56fNKN1v
	 HkJRpnhwbAay8UxY1EGK9x5Off/ZL38JvbwMY0v3Wsj4m2FsqCi12WC2Uc4SV0LKgeHoH
	 4dOb55AcX59UWpj1oI3VWPoBjFVPAKTddl+HoUO4XnR866hwt/EzcBx+IeDNxQwc3jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ib1/7idG23RCYgVuWTIcJ8zkf/UpMVzFy50opsZPra8=;
	b=g4ex/TJHWQag82gDfFVTaCZRYlVdTnFL4D8nF5r5gEsCoXZXMi1lYtwtb6n0SGs6/Kpq
	 LIHc1+n2s1s9WNy8Nh2hNf61QJNaG9BRHFEcGnY6X9NBYjiiHpmaF17CKKYdMSJFcEuH7
	 diN90nUSsiPngRvVnwI/yAXR5wd/5cUULGS5pBM5tlBFR6RVY/wYjG7W8hhI5ux3tZHxT
	 cxKTjiRrtR3nze8Uk25Hakiu7gM2+4Mr9pByIbn+GC17MwGO0Y5JuL6XTui36qVz4ZD3m
	 qp3MiDo6AVybrnsPyVl60cO4KGxmBqY/ZFLSlpZWPQyvq256kQg/WmXam8rfJYAVDhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o1QTfFaA;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B5E606A334
	for <linux-acpi@vger.kernel.org>; Tue, 22 Dec 2026 18:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B5E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o1QTfFaA
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f51aeea895so15887295ad.3
        for <linux-acpi@vger.kernel.org>; Tue, 22 Dec 2026 10:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797965931; x=1798570731; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ib1/7idG23RCYgVuWTIcJ8zkf/UpMVzFy50opsZPra8=;
        b=o1QTfFaACUypejR5wT51C+ogxNGcY8IVSSWDje1+aXUh4OCrj7ea8OPGeUc26dFl8D
         QtUbcA5Igaj72dix+yspR5iT7GW2jamSFdnTuomGyhOO/h6P1/yMjepZYMQ2eF9SGlG4
         4lXqQ470/ec/3ZXeMvnouCjSgRJsve77V4UZ7g7slVBrTlY77hj8aKSr6pey/TL410FA
         na8N9tCWtYStXNAH2HJKxny9A9fDxBYdUNG2GOB4su5PwxyBYJziypbiyL5bHwPYc2KS
         JxIkpFAlc9acu+l0SrGtyTNtlnyn5XAZKMXDN63fdmNmg3nm9O/+xh/hui16txqSDwuH
         pvHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965931; x=1798570731;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ib1/7idG23RCYgVuWTIcJ8zkf/UpMVzFy50opsZPra8=;
        b=x2RXOXVcjNDKSVdVx6e8k6C90Lekfrr6IuC5xetEyHsnTO5H2z4MFnPGrtxW9vmaeJ
         1Ol2Ps+MOzLzQLL0L0L8lzS7LZWCWzRbdztvst6GCHskG2H3MujG+TWY4EgAJEYiO46A
         SLPUB9Fd67FACWVw1oV4jXFX8h29b3dIKSvRCQtS8wTM+6Lg8TIUUWnXK9ASdhtk+8Wf
         1AEBwGcw59ZClXthFWzy2dExUotpCjnHJXdQhY8HdU2g5vYkl9NDtEzScPIs4LV7qtDx
         tkKj1QYSA+rTMCUmOjH/Cy9HFZdyzwgI5HTetlBEuwdUu4bnrwuLZnxpfGGO8sgkfS2i
         CVgA==
X-Forwarded-Encrypted: i=1; AL+hErH2WboFIndfaY4s6+zhFPNDSVbczpXJsgyWrpwK3JJhG0IFG/L1izLjXmbJvarS1DDhCFY4nrwBfvIP@vger.kernel.org
X-Gm-Message-State: AB4q+uE85WRgQ6ZpRuAoCTh0qfSXVwh3PmC05Rpr4ghyzGNJZ9h95XZp
	dQborfsNv5y/K5VR8jsd6M2AcxviTnQC2j07CXk3Imkr15cTwX4knAheQ62jdq+jh0deVEi75+V
	0b4QOXeMkedA3buVoD1emNdVGrRTrsUiSfQ==
X-Received: from pfbkt22.prod.google.com ([2002:a05:6a00:4bb6:b0:896:c545:14b])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr2796248a91.46.1797965931350;
 Tue, 22 Dec 2026 10:58:51 -0800 (PST)
Date: Tue, 22 Dec 2026 18:58:47 +0000
In-Reply-To: <20261222111803.35010-1-loy.christoph@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222111803.35010-1-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222185847.321391-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: hotplug: Assign bridge windows when rescanning
 non-hotplug bridges
From: Priyank Rathod <rathodpriyank@google.com>
To: Christoph Loy <loy.christoph@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Christoph,

+1 on all of Sashiko's findings.

Note this also conflicts on pci/next after commit c72fca32f8d1 ("PCI:
Add pci_bus_size_and_assign_resources()") updated
acpiphp_native_scan_bridge(), and acpiphp_sanitize_bus(bus) in
enable_slot() only walks &bus->devices rather than dev->subordinate if
child BARs end up reset.

Thanks,
Priyank
