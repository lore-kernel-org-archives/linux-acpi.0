Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543953;
	b=Lfv57qI8r5XyvXi0YO0roYNQ4nFFvi/Uk3lMnnctNyvp+jyQ0k3bLvncj1rG053H+uOJ
	 NwW2vuuBs9JVfwnJDsPCOyJcjwlOFFc5jwW/5hwWQsQwCoxMo1Jh0RrW8hKEfBVNZRofm
	 wtSxuhNuR75c1XwlAhB/zTsmQDXec5jbnD3Sp+ra5tJeqRLgI5QB1LhXgjh6wkuaa31zs
	 Z+lxeXdUK5Z2YLBQY1Ol4cPFlHJgd35iqXLN6ec/QneC2V4M/6NPX0Y7KEpZvDuFSmjZL
	 Vr+zdJcoPVT6Fl9fUPXOaHy5yXp6ZijW4tBRLckArucVYLdd6bHgMpplRkLYkIGZrZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
	b=XRIz/Mx0tWvKjx80npjz5zZXKu5ubxl0RCpRYB0cAuvS3D5XXuQaMl10BKw6T5jpiHUj
	 aRfCReCpbKa4i3ySwGjSQN3Eic//amFkkjwh6DmoQj6D3KcWaVvk7ZbSRdjgzQjhGPA+U
	 yOKSXOfwMXlPYhP1U1fPnEfh1u3f2t2Ul4czTU/M3YmxNcbnpWDgfYWNo6VeTa2c8PmEB
	 2zOvpgDK25+sFNiXnJOnuABHNfLTat/wuxNi7P2bbg7XBUtwsA0m3a77NW+//WNqT/nwf
	 jx6C8mFB4SWNFacIO19eXvWw0H2h3GL6KuwjcyMsF1syy+RmNJhmsYnL+TDHitjhKew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOC6pjMN;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518E3606A338
	for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 21:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 518E3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOC6pjMN
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-72738a1be9aso1057097eaf.1
        for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 13:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797543952; x=1798148752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
        b=NOC6pjMNbdxSk7ZU/N+gjgvWJ9BT0sSZBjpzY0rfIggUjTGW4L22vhz4OAZ2mzvC0Q
         EzaxGcAkpIREHieWerN9aU4qA1frIKrJ3hbetZasL0+djqZqKmuYi6mrBBiplkeVdlhz
         +b9ysdLfZrL658+PE4r1TGw4YmRN6d1iKliG/M26GmizGug1bj8w0QYgXIbRNzOIYgc2
         h73DyHPe3lU/ku55asJ2t+86oap9ndbnmhENPakTp2kktXqjQv9jT0VgVJyGNUdg3ni3
         ridsIoo810b8NOdQWvYbZnNUDMdRFYM/OVI9QxeDzeFurnMgT+f1sztAZYFkA97jOSTn
         rOGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543952; x=1798148752;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
        b=e5pOP/k+Rsk2HqTlac7P4LG/q1IwK4i0hFj22X2uvK72xfUBTcnRGUxictRJyagG8d
         BU3UK4FEHN3mj9zNIlZrgz7I3L+6ujzrvjgyypRLcOJNw0K45Lm9KHwUNbWRMlsBITT1
         umj+qfBIT5LiRodxtoUy0Abkh6DEs/JaXpNExQmEuPEWQZ0GFzaWhxBN781OPjxaxE1+
         HQBID4q4wufCabakrG5HmoLlaGJ64vzLVKk59s801nMoDcKA6gtd37yn0lRUu1ygJX6I
         uhznGBlOmvz+TZaZfyNg5LLTM3rOZWdxOq7tK4NROfwBW6FsL6NODZ+hj8GhF94G6mxI
         /R0g==
X-Forwarded-Encrypted: i=1; AL+hErHZffzts4LsDD6GR7FtcmHU0IKcnGhsZq3DtrnhW0D8jS2jf9ORwB7vWy+s+q1tHzuXc3p+jwKckzAR@vger.kernel.org
X-Gm-Message-State: AB4q+uG/xvGEw54OPMuSRq9LNDsa2jm9Q+IOzjidbo2Lhvaa3Jkv1baK
	ZY2PsKVG3Sv2IlWoEnu/LlIekhIiYkF6uigRMLdh4IXzhW9bUFAJ6IfgU1tnGCN9p6v61vNIsnO
	ymM7H0vuKrCmtDMhavx20BzbPHdN2l4/BmA==
X-Received: from ilb21-n1.prod.google.com ([2002:a05:6e02:5315:10b0:555:2fa0:8426])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c1fa:b0:582:4f94:d9ce with SMTP id 5614622812f47-583c00d34a8mr105556b6e.35.1797543952146;
 Thu, 17 Dec 2026 13:45:52 -0800 (PST)
Date: Thu, 17 Dec 2026 21:45:51 +0000
In-Reply-To: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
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
 <20261217180611.1137866-1-rathodpriyank@google.com> <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217214551.2086490-1-rathodpriyank@google.com>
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

On Thu, 17 Dec 2026 13:57:49 -0600, Ryan Brue wrote:
> I did have to clear it in a small bounded loop, because the pending PME=
=20
> doesn't raise an interrupt here. If Root Status is 00030009 on resume,=20
> clearing it once gives 00010009, the port's interrupt count doesn't=20
> change, and the port keeps waking up. Clearing it again fixes that.
>
> One question though: pci_pm_bridge_power_up_actions() only runs when=20
> resuming from D3cold. From D3hot, could this lose a PME that the port=20
> reports on behalf of a conventional PCI device? If that matters, would=20
> you limit this to D3cold if it were you?

On 0x00030009: bit 17 is PME Pending (PCIe r7.0 7.5.3.14), so clearing
PME Status once lets hardware promote the queued PME into bit 16
immediately. Doing a small bounded loop under data->lock makes sense =E2=80=
=94
just re-check PCI_POSSIBLE_ERROR(rtsta) and
FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) =3D=3D pci_dev_id(port) on each
pass so a queued downstream PME isn't swallowed.

For D3hot vs D3cold: pci_pm_default_resume_early() already sets
port->current_state to PCI_D0 before pm->runtime_resume runs, so
pcie_pme_runtime_resume() can't see prev_state directly anyway. If you
want to preserve conventional PCI PMEs from D3hot too, you could call
pcie_pme_walk_bus(port->subordinate) under down_read(&pci_bus_sem) right
after dropping data->lock (guarded by `if (port->subordinate)` since
RCECs also bind pcie_pme). It only touches non-PCIe children with
PMCSR.PME_Status set, doesn't clear port->pme_poll, and avoids any
async workqueue races.

Thanks,
Priyank
