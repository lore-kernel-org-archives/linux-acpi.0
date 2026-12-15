Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376590;
	b=VOGK5RErEPDe0CIbWmtUTiLb1aeWIkhy99qUBv614bKRwIboaZE6HXB43m2lHxQqT7fY
	 3/wCk+SK3JJcX3cPem15MSYM4N5yD71TYRgrbHvQdDhwWEqCaah1+tn52Acu9tFpioZqT
	 q7aXhW/ciZbUfm5F8x6UItGbMv5GH0Jcrmfb8yOGugpy5WJMhKyF1VhFwub1WVQMyKtte
	 xXyqretY48XFLNp1LCpipNIJ7ALVcLEOTiH3sg2EfDcfMrNBmp4L3DY9Vv/a9wkBzbHvP
	 77LbUNFEsGs7pYdm3vn2eufdhh108X5+6wokJjethv1EtGT/do1J9COqPyEjTD8NnpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oAKnyQeiBUbPTo4V5yTANSd8NeoGycoLq08tKeyJ59s=;
	b=1aIFQWxPLc3Q2DB7DtrrPzbmE2px0JsQusrDSd0nU5dB/w3wi0zHFubvroz/MlqCARax
	 /+f9haZTYlFrvHyaT8Gl65mYwpqdrpSZYhgByeyWpN2QBBFGQN77jAeboaW6EKcSa3Zvr
	 0zoux/79OBFaIenGyCJPK3ewFcatDMzv/aAuVwvHJM5Ry00HClvGnhJKqv/UoNOHmjDy2
	 YNMVfziFd3Mp9qLa0ke1Zc3NGrXveSr85oVDUqSlxclbY8YAYEDc+XvlLhLCbafgbwJFI
	 RXZ3zV/Xk2/t/lgYrOpU9PwR560kwN1l533EN6jmMlU2K7rsnMu9BxcY3bl7PDISqaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GuUT7zSN;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6AC606A33C
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 23:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E6AC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GuUT7zSN
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-7170f8d912aso1543413eaf.3
        for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 15:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376589; x=1797981389; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAKnyQeiBUbPTo4V5yTANSd8NeoGycoLq08tKeyJ59s=;
        b=GuUT7zSNhrGr3dW04foYtTRm2ybGGiQYr8TtF+/Isgs1IbChzWy79b91ilexOBNGlW
         L8FYctTJBgWbEChKAF1hku04fy+KF53SwJ3p38d35pncqfBXY4skE0agSOij1d7m+N8f
         sI56YFiG5aEgTaWUk+30xn4osmaPZ7RxB4e2+Ve7YA36MEXjYHnXKc0gEqmcTPSDcPjS
         OF7NjqKKdG6qzMEQOmQ6w3ScWGrIf1y6TsCFLi6IZg7usmA1bnO+KV1uy7wrmRkzCByp
         EB85IduskkhzxVYfgXceWFld8ObVBYfx1qvN/BC1zlmn1uSh4I4oqlEBOqC8GxcLdDr4
         XiHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376589; x=1797981389;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oAKnyQeiBUbPTo4V5yTANSd8NeoGycoLq08tKeyJ59s=;
        b=pH6CbnCGWqQAglhcaXEU1mBf3XmcxNVdfaPCxOhsyRqyVBvqbOEBIxBxlJ51fXJT3z
         j2KEOsqpzcOWvh4+9QRApbxd8gm8rQjKirNVdNKo7ZIjv0aoNETz3sougBHREV20rmg2
         Fzy3m0WceJx5YpV/RrqBkezjfwiZlXv8Cguqv8OoOJVqCEttDOPB4lmOSnrVzQYVxvJC
         nA3qbFK5VGCYRSnw3lue/2iQn6S86wFPUmcuejcCeMfplRVkSAK3KHXxEjZWjhR5j/Fa
         4yXrOx+xDtY6o7ErLPxgdON6Jr5MMrj5Mp+JGw9o127dX9aM1BQuVihu/hdT7838M832
         FHbw==
X-Forwarded-Encrypted: i=1; AL+hErF80sy+Xdy9b/c3FU41n1jmTvZDsfImt3vqjhXgCuPtlOzhw7YWrPrcj1uXwNhrdP3LPT5roq8i/6/6@vger.kernel.org
X-Gm-Message-State: AB4q+uEx979J/OeWP+bpaLEU57vMkchH7IVAbRgpxjTgQk1xfvZ+VzN6
	EI+5vmyOeneX8+5g6PWBO9zQqNbBy+1oZXeHXgc+qcr3wNg7A6YbR6bch3cyrRIrlRZ6V9mtq78
	lfZ3PFdAGCzUbHp5VGzusS0Lzjahj4tmKLg==
X-Received: from ioo22-n1.prod.google.com ([2002:a05:6602:8656:10b0:9ca:dc6e:2262])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:160b:b0:719:1627:6c11 with SMTP id 006d021491bc7-71fe4ebb401mr345626eaf.11.1797376589003;
 Tue, 15 Dec 2026 15:16:29 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:27 +0000
In-Reply-To: <20261204181556.1418843-6-yazen.ghannam@amd.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com> <20261204181556.1418843-6-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231627.142946-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 5/6] PCI/FLIT: Signal Flit Error Counter events with ERR_COR
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

I spotted a few spec and lifecycle edge cases here:

1. RsvdP check in flit_err_cor_usable():
   PCI_ERR_ROOT_COMMAND bits 3 and 5 (ECS_LEGACY_SFW / ECS_SIG_OS_SFW) are
   RsvdP unless RC ECS Handling Capable (PCI_ERR_CAP bit 24) is set on the
   Root Port (PCIe r7.0 Table 7-155). The root_cmd check should be gated on
   that capability bit, with PCI_POSSIBLE_ERROR() checks on ctrl/root_cmd.

2. SIG_SFW_EN / RC ECS fallback on Ports:
   When flit_err_cor_usable() returns false because firmware claimed events
   via SIG_SFW_EN or RC ECS Handling, patch 6 bails out cleanly for
   Endpoints, but Ports fall through to IRQ mode (pci_flit_uses_irq() ==
   true). flit_probe() then toggles EN, programs INTR_EN, drains the FIFO,
   and leaves SIG_SFW_EN set -- hijacking firmware's counter and
   dual-signaling both OS IRQ and SFW.

   Separating "hardware lacks CAP_ERR_COR -> fall back to IRQ" from
   "firmware owns the counter -> leave it alone on both Ports and
   Endpoints" would avoid that.

3. Devices without dev->aer_cap in aer_process_err_devices():
   For !dev->aer_cap, aer_get_device_error_info() unconditionally returns 1
   with status=0. So a Flit-only ERR_COR from an AER-incapable device will
   also print a bogus "Correctable (no details available)" AER log,
   increment dev_total_cor_errs, emit trace_aer_event(status=0), and invoke
   cor_error_detected().

4. Missing teardown & rearm gaps for ERR_COR mode:
   - Because flitdriver never binds in ERR_COR mode, pci_flit_exit() frees
     flit_info without clearing EN / ERR_COR_EN. Safe hotplug / sysfs
     remove, aer_remove(), and kexec leave the hardware armed and emitting
     ERR_COR with no handler.
   - pci_flit_handle_err_cor() checks pci_flit_err_cor_pending() outside
     service_lock, so it can race with pci_flit_rearm() and pause/wipe a
     freshly rearmed counter.
   - Besides aer_root_reset() (which Sashiko noted), DPC/EDR resets and
     aer_fifo overflow also clear PCI_ERR_ROOT_STATUS without rearming.
   - Skipping config reads in pci_flit_err_cor_pending() / pci_flit_rearm()
     when a device is in D3 avoids unnecessary config accesses to low-power
     devices.

5. On Sashiko's is_error_source() / PCI_EXP_AER_FLAGS point: in PCIe r7.0
   sec 6.2.11.2/6.2.11.5, non-error ERR_COR is gated by DEVCTL.CERE unless
   SIG_SFW_EN=1, though once patch 6 includes Endpoints a VFIO guest can
   clear DEVCTL directly. Worth confirming against r7.1 sec 6.2.12.

Thanks,
Priyank
