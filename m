Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938983;
	b=n2H3CvvW7LXCDhoDyRVchXg+MgFLZIwKtkdXDeyixduNNVh6D5vvjk+5VR1z/LbA9nBN
	 kSZqvVNmJe4K9dzRWZfjnP7REk7bWcihDMJ0UYRnlUeKy2/ULtBfdnNyEmVn4MkCUP6p2
	 YVEj0qZQVQR84hJlTvqF5TVWnkYhC/cOtXUOJk32frUGFoOg3ENAByuyrjsu7a0VcWBkT
	 zWWCMrxhEANHKYA3cE7x/8JwnCJGj6AMc3GOQzRWM6SbE6OIcNG3mYj44gdyVG3PwX4Uh
	 Ad1GZ40khMFQRDWOxjYWeKvm/dyAwFL+XSaNaDAKSKmJRjN58bOCU4Nq/6Q6RkFqegA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=RsvSysB1k3GFG1pw7HD0ed7WSMRhcgvqvuLkeRB1tcs=;
	b=iY00eq1RpahKkSzp+P1ZFftV1xI1jBOe6GAExm+tJF80cf+OkKDQ66mEaKto050MF6dV
	 +SyqguZzcuDtTK0BAxuiz9Btc/PWcIJl2DELKDsc7pJHo3cbbukjoFNo3v/bbUGHa1X6O
	 iePxHDh3nAunEW5ClXAChiEJysMZQdquzMO7qZ0D8pc4QTu/W88z0RY8O1VryU2Gkat7f
	 s04LTyFFyfCs/ZPHdoXAG3PYWeC2ULfNk5CSQDpJMou2DVItvnWg4Jb4IeNz8bLy7jr7J
	 yp+i8v8OZUJg/ru5Qqcw88bZLWnbHD1I9TXiSXHC7Q+b8gZ/I+om77VEwxCIVmcOaFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E1w76nir;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA72606A31D
	for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 21:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E1w76nir
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0414c1062so927385ad.2
        for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 13:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938982; x=1797543782; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RsvSysB1k3GFG1pw7HD0ed7WSMRhcgvqvuLkeRB1tcs=;
        b=E1w76niraIHn77jwoHHEnIxGhbq0I2eE1nzLCGGKgU8nP2XQI9UscJuuYVwk1IYeUr
         BhbJJXnMQXptoznhjR2avfMLQTD756EykvPXQF5dPLvBIk2tki1cUDEHzSjr37lRM/BA
         LdL9sMtg/qVSosV1rjRBogErazHpKuzYkWOrcGhYKI/UwLrE+xJ40DXbzNeUqwHB+sW7
         /kvwvJOS5Ixa5Ggc2c5whSSTZhQMIhL6f4HGRtnAm7kKa9sji7sWtdume18qYrgZoTst
         QCSNOdlricaGSciAwTw5RHeWpbsVLDGPQn88uY1P6FqT+8JYV5T9vZpsyO4zwU890R8s
         WZkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938982; x=1797543782;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RsvSysB1k3GFG1pw7HD0ed7WSMRhcgvqvuLkeRB1tcs=;
        b=2ieGN8WBoVC9MbgyS212oeIZMu4J2rA8TUTquKtZKqPO5ohoxpK7GzT1Hq3wFiVIf9
         Po3hZRVZzTFEpLd4IpeELOX+biK4ySbbXwR8ghCv/E6+H0oUGHSiLFQjbUVeY9kTntMU
         vpmq4waG/D+ecgjfvTeOaLWNNSj4y11Fp40Tt+XetskNA/jppKjcxcfJJlpjntOtOVWz
         Iw5sP6MGFKdwTM3qS25AKcqa2NF0ieHIQ62/wZF1VjyBo5jwnFVk487Y/vM20XEleCrw
         AOQ4hhyKiEiB50GQe8cS5D+LHDJlOCpV8Dz1xCn1S7X4KW7ukeQYO6/UQIFll1Jb8RDZ
         kHSQ==
X-Forwarded-Encrypted: i=1; AL+hErEOjckloZeUQIlJO0fYq6ef/wXvKjkTDkeu/66N0x9HbDOE00CfbdEGHIEo0r5oocmU7H0/DORvu0lX@vger.kernel.org
X-Gm-Message-State: AB4q+uFWSbLskkVsRfEEULk2d9e9rO94nDwaZ3UxkPgPuqujvDSsHe5E
	4Pqnsxi98IZO61+yNuDHY3MTKtJfm9WdypUqlseDLVKaGx9M7iQZv4H5JNIlVB4peQ==
X-Gm-Gg: AZFdTZcaEDqupjw4WNmSeLuRvOqUvAvQqsodg5T+djaM+/h2XhJ5rYfQb0Ijsapexnw
	8RAmAkgutrkSjhvsVdulgSfSR0PCcXqv01D2GXYQHg17KRFkSc/ZBIPcKy/UsN3lRwJDwvHAyYO
	u90sedoI/F0Xj/zXv7G/5UgjvSzdey+PqGEWTp4bNq/dwsk3CPBG78+klDqoLUH/xoDYrPOocm1
	/5bgiigWj9CLeWKIknvUnAEmwX3FuT+R30/Bg71Tfu76ZPC5EcKp990T5vCBXV+Q3WqNhjcYCjI
	lryJStH7cf4KRwuMQ3G1weO2QottLABBDj+z4vdHvU8WESYb/UiDZdKC/fIccJEsss8R610u4TH
	2C8bSNYqezx45aQ1kpl62b3ZJJ82HJBCiTZNvmZEdM3ZwyMttCle5t4vh/QMNMGw+jL4xoSylSh
	vxEEEU6z5QlRWnn2aEyzFuEgrMgML8NJlQuIScPhvCuqtkoY8K58AxuFR44DRClaMoloRyjklV5
	5ZBUfYA8INRwrlstfw1d1kag68LPQj5x44p65ZqOZEWHVlEIoQ+sDl+7nBLH7e/PeVDdWOKtYpU
	BaTbadWv4gQKVG5c/N135fdNoJx94WW0Dg/TB+BI8lUwpy58N24QzhWLdFa9ttNewc4Z2xFJPAe
	O+bs1DxQHBQ==
X-Received: by 2002:a17:90b:2f47:b0:3b8:5f5b:4cf6 with SMTP id 98e67ed59e1d1-3b8ba7f058fmr315365a91.19.1796938981590;
        Thu, 10 Dec 2026 13:43:01 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm180987a91.2.2026.12.10.13.43.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:43:00 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 13:42:59 -0800
Message-Id: <DNHDPF0LE3U4.LPD4QTS68T0T@google.com>
Cc: "Pranjal Shrivastava" <praan@google.com>, "Danny Gonzalez"
 <digonzal@google.com>, "Bjorn Helgaas" <bhelgaas@google.com>, "Joerg
 Roedel" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rafael J . Wysocki" <rafael@kernel.org>, "Len
 Brown" <lenb@kernel.org>, "Nicolin Chen" <nicolinc@nvidia.com>, "Lu Baolu"
 <baolu.lu@linux.intel.com>, "decot@google.com" <decot@google.com>,
 "sheenamo@google.com" <sheenamo@google.com>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "iommu@lists.linux.dev"
 <iommu@lists.linux.dev>, "linux-acpi@vger.kernel.org"
 <linux-acpi@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "skhawaja@google.com" <skhawaja@google.com>
Subject: Re: [PATCH v3 0/2] PCI/ATS: Disable ATS when ACS TB is set upstream
From: "David Matlack" <dmatlack@google.com>
To: "Tian, Kevin" <kevin.tian@intel.com>, "David Matlack"
 <dmatlack@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>
X-Mailer: aerc 0.21.0
References: <20261120002311.394649-1-digonzal@google.com>
 <aw2I5deMbjmUbs2G@google.com> <20261130200022.GX114472@nvidia.com>
 <CALzav=fu3gb+rZvFR3vUxL2+OTS=U-AKMPytwUg9i9qh9WD5Hw@mail.gmail.com>
 <CO1PR11MB483573877552E8BA44DAF9AE8C552@CO1PR11MB4835.namprd11.prod.outlook.com>
In-Reply-To: <CO1PR11MB483573877552E8BA44DAF9AE8C552@CO1PR11MB4835.namprd11.prod.outlook.com>

On Tue Dec 8, 2026 at 11:07 PM PST, Kevin Tian wrote:
>> From: David Matlack <dmatlack@google.com>
>> Sent: Wednesday, December 2, 2026 8:06 AM
>>=20
>> On Mon, Nov 30, 2026 at 12:00=E2=80=AFPM Jason Gunthorpe <jgg@nvidia.com=
>
>> wrote:
>> >
>> > On Mon, Nov 30, 2026 at 02:32:05PM +0000, Pranjal Shrivastava wrote:
>> > > On Fri, Nov 20, 2026 at 12:23:09AM +0000, Danny Gonzalez wrote:
>> > >
>> > > Hi Danny,
>> > >
>> > > > This series disables ATS on endpoints when an upstream bridge has =
ACS
>> > > > Translation Blocking (PCI_ACS_TB) enabled, preventing ACS Violatio=
ns
>> on
>> > > > translated DMA requests.
>> > > >
>> > >
>> > > +David, Sami
>> > >
>> > > I'd like to discuss a tangential problem here.
>> > >
>> > > AFAIU, today nothing checks the upstream ports' TB before enabling A=
TS,
>> > > so once TB is set, every Translation Request and Translated TLP from=
 the
>> > > endpoint is blocked as an ACS Violation. TB can legitimately be set =
by
>> > > firmware or by "pci=3Dconfig_acs=3D" in the current kernel, hence AT=
S
>> > > enablement has to respect it regardless, and I agree with checking i=
t.
>> > >
>> > > However, a case where we kexec (not Live Update) into a new kernel
>> looks
>> > > like a separate problem though: the previous kernel set TB (e.g. it
>> > > booted with pci=3Dnoats, which makes pci_std_enable_acs() set it),
>> > > and since pci_enable_acs() keeps existing bits, the next kernel inhe=
rits
>> > > it and can't tell it apart from a firmware setting. I don't think a
>> > > plain (non Live Update) kexec should hand its ACS policy to the next
>> > > kernel.
>> > >
>> > > I'm wondering it the outgoing kernel should restore the ACS control =
it
>> > > found at boot when shutting down for kexec? That might need
>> > > pci_enable_acs() to remember the value it found, but then the next
>> > > kernel would start from the firmware's settings, as on a cold boot.
>> >
>> > I think kexec without live update is fine to consider the predecessor
>> > kernel "firwmare" and inherent the ACS settings.. This seems so niche
>> > I wouldn't invest any code in trying to do anything about it at least.
>>=20
>> I agree with Jason. I think it's ok inherit settings across a kexec
>> when there isn't a specific override like pci=3Dnoats.
>
> curious - how is ACS configured with live update?

Hi Kevin,

Devices that are preserved across a Live Update adopt the ACS controls
that the previous kernel programmed, instead of the new kernel
configuring ACS from scratch. This applies to preserved endpoints and to
every bridge between them and the root port.

Specifically: pci_enable_acs() returns early for preserved devices, so
the new kernel does not apply its default ACS policy, device-specific
ACS quirks, or command line overrides. A device keeps its adopted ACS
controls for the lifetime of its struct pci_dev, i.e. even after it
finishes participating in the Live Update.

To make that hold across device resets, the series also saves the ACS
Control register in pci_save_state() and writes it back in
pci_restore_state(), rather than recomputing ACS with pci_enable_acs()
after a reset. That change applies to all devices, not just preserved
ones.

Devices that rely on device-specific quirks to enable ACS cannot be
preserved across Live Update.

Devices that are not preserved are handled the same as on a regular
kexec.

The series is here:

  https://lore.kernel.org/linux-pci/20261118223704.3286085-1-dmatlack@googl=
e.com/

The patches that implement this are "PCI: Save and restore the ACS
Control register and Egress Control Vector" and "PCI: liveupdate: Adopt
ACS controls in incoming preserved devices".
