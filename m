Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027593;
	b=z9iXy2KTz/k2i4P8z7Q/yECQ4HazX/3L8nIr4UO43noQg6dKfm2VKcjzfDDtR8AM7JB2
	 IO1vPjJTD7UymPyErOEixcyHs9MlhwAbZZzE/u5ECNAuqmZzip6CDGJcmr1z33UKlY2a8
	 aoKMR3uyWHHC47dD8svRf+44KzLuKBIO3py5LFZ59xkwmC2fIU/VcckrSsF+fEZEjcm5Q
	 bMWym+0vhuwTOUKFka0ylMuFKCNVRrzvwWuFB+URnFwqpjX5vHBxYpp52pC2aRhnfUdqO
	 3ww95VXrBu2wj0Q2271e13iHQPko7JUftSR4jgj4/kvEaO65Px5OleRYsvuQGa7LpLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ImBPkR1KCk1PF37673a3dZF9VGCc9fTuORqObuF6JOY=;
	b=swSyLDVkI6AwDF9o/IaLI8UXkN+N+BTcsa7iwT+cs8SFxLEDmGdFP4fTlWesvjAZVRzg
	 x/H3LBaruYN1nr+gsimcvSh7slPvzGbiBgBJ2+S6hY94n5wIGZq7ubpVkJDxV1ZUMzHZM
	 O1nKys18HzzfiMna85GKmkTXwX5KcnkNeDfk9pC1/EiM+CPO0OLmB0c/KjK/Vjg1PR3dV
	 qh4KcPUn1/gWFdeakC1Ay4qs5a0tua4FWS7YCp7FCrGLTfu7sLi2nugHSdMeuSXlIQe1c
	 mmGvB1qsVzYgmh/u3uRXOAPPA7GXxzsqPkX8jsFKZsUfkyYEO/Z4R9eF4qntSPd7bxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j9j+bgd3;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E05606A325
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 22:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E05606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j9j+bgd3
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so846770b3a.3
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 14:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797027593; x=1797632393; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImBPkR1KCk1PF37673a3dZF9VGCc9fTuORqObuF6JOY=;
        b=j9j+bgd3QO13jFh0l7fOf0d22Wu7a0nLydy8AuEIsRVAQVUHhbMt79H314iS0s7Kwf
         pmXxpuWFXMkK0UNbcI93gu2tU6Vj7pzma1UGiZBw1r250LTw9z7XY4Vg29ze7TBrwcTc
         UBWXNVZsJaHrqcsvYR8kR0j3eQ3AFDy252kuJaN/sqzD819J7t9nVwntpzOKCY8LWHtW
         ygKoLG4rwLycEStTa1ZpX6yG0x4wKrUeKZsBASQIAvxJb6ami4TRMtn0SBBNQC9rwrJb
         TuiiSmmqsY3QFAaZFqDFiVQ7Gj3+TaSbrZVJICmMz1rlPFXC6LSW3P38HNhml0bK2RyK
         zLFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027593; x=1797632393;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImBPkR1KCk1PF37673a3dZF9VGCc9fTuORqObuF6JOY=;
        b=zoetZsG8wAWUtxu0vWbakC9AOIPCojFwCSY7Ib9Lft41LgxUxGcwI4EfvP/Xzq841M
         eSop0B/bhzgWRpkvgU4kTtOVO3dWoavCzzFvv3EDCghh+A6OQt2HwF9Hp9oo4JedmKMe
         GXVtU5D/ldjAc9hPkO6ZJdtlZ99IE2S5v3uF1Pgmf8lwpAKGFrWATdfEvyb8tQ5AQVBK
         onkGIUBZB+2WUmS9SW6o4jhm6uVb/TqFEs3tiksZ/aGjb7MsjZXL7urDgF2iSw+V5iBv
         U0t0fLIUaV63QI7WuUcX7sxUBhW3a5GefBvpfRwCIb9gypfXOL7csopfZaZEolH7RYTY
         IAOA==
X-Forwarded-Encrypted: i=1; AL+hErE0f4kpBBcsuueMX6xlNwR1q/SDDarLX2j9/Ioo+6YrnCCOGaYnBDwPYDDAbt0QX89m0yqr+/9jlygv@vger.kernel.org
X-Gm-Message-State: AB4q+uH3Ri1gYz1Q2Yg8PDYdaMEiyB9m4R9RbY8WZe/r0zs6j70aL5m8
	NiH4geYXBR7cL4axLR7+Opr3OQx/rABMhHDGCibhJB08mf/cn6w9kTbarRlAvy4bQ8ZWlHtfUGw
	YcUtzBVo+mMUHoITIoIpLf4i4SGYp1QO1Qw==
X-Received: from pfbhh12.prod.google.com ([2002:a05:6a00:868c:b0:8e0:d2ac:6ed6])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4307:b0:8e1:8f12:314f with SMTP id d2e1a72fcca58-8e7c69f5c43mr3943155b3a.19.1797027592518;
 Fri, 11 Dec 2026 14:19:52 -0800 (PST)
Date: Fri, 11 Dec 2026 22:19:51 +0000
In-Reply-To: <20261209064657.2127-1-lirongqing@baidu.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209064657.2127-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211221951.435834-1-rathodpriyank@google.com>
Subject: Re: [PATCH v4] PCI/ACPI: Initialize the handle in acpi_get_rc_resources()
From: Priyank Rathod <rathodpriyank@google.com>
To: Li RongQing <lirongqing@baidu.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-acpi@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Wed, 9 Dec 2026 14:46:57 +0800, Li RongQing wrote:
> Initialize handle to NULL so a missing match is rejected by
> acpi_get_data_full() and cleanly turns into -ENODEV.
>
> Found by inspection; a zero handle is rejected by acpi_get_data_full(),
> so builds with CONFIG_INIT_STACK_ALL_ZERO never hit this.  With the
> default CONFIG_INIT_STACK_NONE the slot keeps its old value, and with
> CONFIG_INIT_STACK_ALL_PATTERN the oops is deterministic on affected
> machines.
>
> Fixes: 169de969c018 ("PCI/ACPI: Provide acpi_get_rc_resources() for ARM64 platform")

Hi RongQing,

Nice catch.  I walked through acpi_ns_walk_namespace() and
acpi_get_data_full() to double-check both sides: acpi_get_devices()
leaves *return_value untouched when no matching _HID/_UID is found, and
acpi_fetch_acpi_dev(NULL) returns NULL right away on AE_BAD_PARAMETER
before acpi_ns_validate_handle(), so all callers cleanly see -ENODEV
without any reference imbalance.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Best regards,
Priyank
