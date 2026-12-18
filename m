Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613237;
	b=ZQUDkPcA9MW0CBLpjVA27TpFVmcBqAc5lVf+4hNoh7fxS+hgRfPAyy0a5yKjqsDQZfK+
	 Py25F36fyiBUHshRiA/+lrfv6Xv2umqAmuTcHYMseWLf7KU7zh+l9g6cr1Tr1XSGL2vzJ
	 VlOZpT4itQq2RHRGxsrwOyJIpYeR3V9xIcYQn9Ajbfwa702o44Qb8vB6CKTe3oDl1UfaV
	 3eRKU5HZRjFTXFGUwHowJCAx95nszselFEY52G0P+kULyJNqYYMq/I5Hk1XV/BTrYV94O
	 BofdD+cywvI7INu8WzMUswHG711l5gusQTkQMgSeG7TQgCgNkXTTrehUUjnaKy0AkvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cvOUrzggAj8hHsfEf5xy2ISK7UQmc6G05R5FlI6vNjg=;
	b=KG3caHZslFUzR1zpa38I1samRT2L0fVfLGCIb7f06Wc+amCYNq7XGMldkcbtnm+rartI
	 7SSGHUvdUDuWqMUcu+D7ezb/0S9Sl2hkKBxtDWckRSRPp+vizEtOPi/1MF0+7uSOXgbu0
	 Rm1j0C9RQEbeuNEBnDzgeCimLpfo8VklYgbEtxE2GX4+3mh9iqV/M5CN7k+Q0vo1MZOYL
	 fGiivnGRHa76u0HbwxtS4GHzGbP9w5p7+zoIGGHP7iJK8M9WNqnU/i4p+vCcc8BxIPifi
	 iiN+gNCSbXevbGYHiJREmf8f8UTl8gaZpx2PRvI2e0ump5IJuKbO6IK8OJGg5i18lrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="L/6FVZBi";
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92788606A69B
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 17:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92788606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L/6FVZBi
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0717e54b0so18554445ad.0
        for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 09:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613237; x=1798218037; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvOUrzggAj8hHsfEf5xy2ISK7UQmc6G05R5FlI6vNjg=;
        b=L/6FVZBisbe68MGfBaJ1HKWB5ZYE299EqI9pM9DQHr/nYG6NqIcXXalkOi20B1fiRx
         wq3idRzRt4A7zCf+GDUGUR3FkkCit99VLLCRxYhy54RcWLKsK3ND3ISqZimwG0SbO+V6
         mZX+u1bmPR1lL8cFZeg5LDNAtwDMgZ+2zdGVoNNqgyAg8aiiU8feuKCokUnJz11eI+hk
         24fH9HIKNy7WX+1OFjt34VHsrkEPKB+vtGZcTjc5i/L09OWlK/ZDkbKuiIWuqGBXb25l
         JuZ7Db66QZzSaQESNceIt28wKah4BwyIXSyxUhwtpK9qS6so//uCbz8IpuyWDkvh6Jet
         NUGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613237; x=1798218037;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvOUrzggAj8hHsfEf5xy2ISK7UQmc6G05R5FlI6vNjg=;
        b=i0ciazSUdWY8ZSMGtfRiuBnygkaVpDqIGjkjs8hpXzXFy9C8PGvMTfzR6uN7UQ5pQY
         0AiWreLOYEMElWyuF4wATRIujjsRxDlm9MIBQwGQHgBsFHXZDzh2Mq0qHQo4sww3OoOO
         g+AaYopO1zKUMGR8LcOTyU6QLZ2W1lVTU0CXVJVTuXYEHPOpD2aPXP8up52iFjAhQy/Q
         4ogEUIttiu7IweQCgmJwxHMNiE0jMxgn6zzjxTJIJqq0sR8fYVv+TfTE2mIP0GQaoLjf
         21DxbVGbQn36qW+o05mU1JIOjPwFGZXZwAv19miKwZmSPWtFhtxJRX8z2qqhdqDDQgJA
         axBA==
X-Forwarded-Encrypted: i=1; AL+hErHekyyeVX3ZA879srfT/Ioli+RGIL2neCoYF7IiutyzY2Ed1T66zxmXvF0igJCByg09++gwANxOuyw1@vger.kernel.org
X-Gm-Message-State: AB4q+uG9+K2spfpc+vYwXBHnAhzBunCwCurNd/2D44bt+QD58I6t3LAu
	RlebcEx2b6xtOqqZU+TI7JDLGUoDLKZI14VDI3GfFuuZT14KlkZ7/btC5rxwLB/3iOWMqLyKV8J
	CoP1FJH+Eyyb+ELP9O2+pAvwldIg5ogDD8A==
X-Received: from plrx20.prod.google.com ([2002:a17:902:b414:b0:2f4:1500:9ada])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e88b:b0:2f5:6ea3:162b with SMTP id d9443c01a7336-2f56ea316dcmr25980745ad.10.1797613236749;
 Fri, 18 Dec 2026 09:00:36 -0800 (PST)
Date: Fri, 18 Dec 2026 17:00:36 +0000
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218170036.1261217-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>, 
	Lyude Paul <lyude.paul@maintainer.cc>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>, 
	John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Ryan,

Thanks for v2. I'm holding off on a Reviewed-by for now since Sashiko
flagged a few real issues in `pcie_pme_runtime_resume()` that need fixing:

- Taking `down_read(&pci_bus_sem)` inside `runtime_resume` can deadlock
  with `pcie_do_recovery()`, which already holds `pci_bus_sem` across
  `pci_walk_bridge(..., pci_pm_runtime_get_sync, ...)` (and unlike
  `pci_pm_bridge_power_up_actions()`, this runs on D3hot resumes too).
- During D3cold resume, downstream bridges haven't restored config space
  yet (and failed link-ups mark children disconnected), so
  `pcie_pme_walk_bus()` -> `pci_check_pme_status()` can read 0xffff and
  treat it as an active PME since `pci_check_pme_status()` doesn't check
  `PCI_POSSIBLE_ERROR()`.
- If clearing the stale PME promotes a queued downstream PCIe PME
  (non-port Requester ID), or if `PCI_EXP_RTSTA_PME` stays set after 10
  passes, the loop breaks out and leaves `PCI_EXP_RTSTA_PME` asserted.
  Checking `PCI_EXP_RTSTA_PENDING` instead of unconditionally doing
  `udelay(1)` under `spin_lock_irq()`, and queuing `data->work` (with
  PMEIE disabled) when a non-port PME / pending bit remains or a bus
  walk is needed, would cover both the spec timing and the `pci_bus_sem`
  / downstream PME gaps.

On Krishna's points: `pme_poll` only polls `PCI_PM_CTRL_PME_STATUS` on
suspended devices not in D3cold so it wouldn't clear `PCI_EXP_RTSTA_PME`
on the Root Port, and a `DECLARE_PCI_FIXUP_RESUME` quirk would affect all
systems using that Root Port VID/DID (or bring back a DMI list) without
synchronizing against `data->lock`.

Note also a small pre-existing edge case now exposed in
`pcie_pme_probe()`: if `request_irq()` fails, `data` is freed without
calling `set_service_data(srv, NULL)`.

Thanks,
Priyank
