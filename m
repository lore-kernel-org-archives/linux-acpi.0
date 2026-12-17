Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530773;
	b=4cYd1mE6prWQAwFFq/rpXu1HSnnqNYYLpoagyQxS5Qa/NPw0FL7TgbMBK22eOFSkZ9id
	 948gVx7JBZzUZjZ9JL2axBeexV0m+582ewbRvgf6qJBDBWIOzm4r+uRIe45Q9v+9BLZv4
	 8iCx0cibNGV6aMpQPHc1+/7RRZzo53STxHRNKyCmphgQAs7AqYrdoosWQphDn0XsMQNQX
	 QM4mhYhvf1PZiFSJJOVE8qLjynVE2tG7w/XddV9ldmIcSV/i15rHi/3OlQp3yhT5ujcyZ
	 2ZFONp+jq6/VbTpv/pPxZs82MkDiL1oPEeaXUdk9YGob7sJzzoENFUIA+NC0oquFIsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
	b=u63lqZYYfvgMPmDSpdWfqQN1JjyxiBcRyVvYNrsEyneE0Vb9E0EfgOvmznM2cCQHR5uE
	 1Hb3v1GPShG10PK6FNZzYdmo7ESBp/fiNjkRhMCsR1rK6Z6ibv8+3ARhsmaFK32H2CCVL
	 iDt6JCMb3oD5z7Z2J9pJv0zIQvpyPaG2/SG9yWAbDgXV21DylUPyksj44ASgfk7vrKJjR
	 lbPqrmF6vp+SDHqeWWv/DamPYcakZaGfik8rcfa503BFyQUOY5LNp9VEgFT9zaREtloJi
	 pKC48AlPNGEVmWvcJdPFWtCQRrM/O8fewdvPfqzylMxSe2WZ80wU1JrvOs0brgDMkog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OOMaMBZO;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AE6606A32D
	for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 18:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01AE6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OOMaMBZO
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso1115150a12.1
        for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 10:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530772; x=1798135572; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
        b=OOMaMBZOPSxngmLPFHumfBSpSli+wfNwBv11AlRygJoCtfQMZyAARWeqK++72VrBwH
         mX5ysuyrHirD/2zOhWGo7UEJFKvd6UuvZClZRLedhZEt2aXANMo2KJOoGtN/q6IKwGpk
         NM7Vy39jHG9QPXwrYUd6S8QvYb2FEIjkNpklw+GqTrLWsRw0km2xxVhEI8meTmoKCcxg
         xTcVCHycAjC7fLLvCtPyfrLoHpxu0h2qXy0n0PTdAgDSJ44mov1H6oalBRqy/GnlYaaW
         CEy2duoYaGOjANejmzZ/sK5qYgZAHKkmIFG6f1klAbtcRkOExGse9YI6QszkI6FJsbDq
         gRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530772; x=1798135572;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
        b=e2UTly15vnG7+1sg+M3v1PwWCfzYe3w5+/5okpWZCZ/Ix3XJ3YvAXsPgzWZ56DbUf+
         sdfZSjLBqGYBqs9qNYntxWiFYS8/UVHw8au5aZUTcmHnKNR+tPOHzlJRj7FSlDRdt0pO
         9nOa8DVdBrkA+5xOWoTC/wjKg8jgKDwmVSc8SvPom4u6+GRazmlCHfLsQ45f+z9aRgek
         /u6Mw99hr36I8GBVltd7ZtfRQnx6ON3tlmKOzv9fV805cW5pnOrWIASN644zmkOH02C0
         o8WxtnDTY8qhMnm1vxj7V1qlLmRyQcoR1bzJI5UzB5jG7evefxOKR9WKAnDX4h68Xr+w
         3fPA==
X-Forwarded-Encrypted: i=1; AL+hErGLH5IQSO/wlbxvMtbG1EpGwXvFLkO+lNbXzF7G3rOxdFBvEAsvFb7bJ3akb0q6HPqDqt/Z3UyFT/Oz@vger.kernel.org
X-Gm-Message-State: AB4q+uFxrWSFJMXC/pzNUWrKhI/nWrRG51sleeYaIg1APJ/y99aY1JWx
	8BftO3VE4Tlj23ikCUWlxHqdW17yIf+7ZOXnSqGwaiCDVMGCU2YYj+QeULolZ3jSti+9PBlVQ7j
	BtN8qSpdV+UReRAq9jIStG3Ql68ZQp0RwGQ==
X-Received: from pgcle14-n1.prod.google.com ([2002:a05:6a02:8b8e:10b0:ce1:47f7:7b69])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10d1:b0:42a:1e17:e659 with SMTP id adf61e73a8af0-42a1e17e71amr2814917637.44.1797530772229;
 Thu, 17 Dec 2026 10:06:12 -0800 (PST)
Date: Thu, 17 Dec 2026 18:06:11 +0000
In-Reply-To: <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org> <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217180611.1137866-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime resume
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
Content-Transfer-Encoding: quoted-printable

Hey Ryan,

On Thu, 17 Dec 2026 09:01:55 -0600, Ryan Brue wrote:
> Both are valid, thanks. v2 will hold a runtime PM reference until the=20
> work item has run, flush it in pcie_pme_suspend(), and only clear=20
> port->pme_poll if the port=E2=80=99s own PME Status was set.

Instead of scheduling data->work and downgrading the spurious-interrupt
pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
be cleaner.

pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
pcie_pme_handle_request() ends up walking an active bus for nothing and
still shouldn't clear port->pme_poll when no IRQ fired. Clearing
RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
pme_poll intact, and lets hardware raise any PME Pending event via a
normal IRQ.

Thanks,
Priyank
