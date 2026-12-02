Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796169994;
	b=kZV48aosM41z2pQkV4SsfkPhSClivLV2UOHFn3XQqMEzlv0G+QR3K0swIK0xHnmBmvqA
	 ++1d9DoyP+A9aQNnHkhSjAGr9zBvxB8TFE8BCbuTqFp0aV7mvkaTrw1kC/LTu+2KYixg7
	 yP9qFpwoRC7URw9Kvd9wUeSbgld8Z22QKckRFui7qMvVDzXFnOF86b5SkoffG6JkjdzHe
	 1MtGYZFD9O2NxKWgo2nKU/zsm7cJExy27Im1AYFuMlUKPBcbJNo3kdNJakEouMy9B82A3
	 eS8Tq1Si/aRo8XSlny/3Qiep7DUzG5M/6xUBMLC5JdgWOxo09WGsfelqXhGQrafI7iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
	b=RfjvXGEM7D2piW6YWbAC/Jj7RewAKseW1E8p3ScEE36eL6Ty/MJCnHqTskvQFJvC2Sgx
	 Z0ZnDv/+y0S9rjMUm/59qBD60wRKlV1+Dgibie5BTMpOrw5UpXSKjY42GV8C9dQsx5dWZ
	 vNQ3DisffP9pK96DgEcPra+w3PF4UNt1YVkhZnmiNixdbF74QjZsMI94Y3oiYaVf1K5/s
	 oh6qtsreUIVyvQluA1nuMDhKYQJuKhgcq39QkhUrxcy+RXUD0KcSWuusAWTuxm7sqAPNB
	 5KFXw8doV441ziLlHovMjipFJqfg92xaYOTYN4gziwUeXYanBGaYLGOqzw9Gf/KOETA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qTH+FI65;
	arc=fail smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978F3606A320
	for <linux-acpi@vger.kernel.org>; Wed,  2 Dec 2026 00:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qTH+FI65
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1683174366b.2
        for <linux-acpi@vger.kernel.org>; Tue, 01 Dec 2026 16:06:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796169992; cv=none;
        d=google.com; s=arc-20260327;
        b=YDlKW06wOhj1Ze1yG8PtR9sYt0ygTkbzTXalLGWu1JgkbGX5EOof7W6S/S5c1J6WRZ
         EEzjBuSgSgxdl59Fn4HhztcN8UZtomnCnAFrZURkDYaM1OeCDZlJeT19JHHic+lXmIJp
         PRhxWDKczrVG4tARTfBJquLH++7DOLMzQHKvqZqOy8G3EPYe+NlnzsLDaD80DrrhVzM2
         JPf5AyPxhO9saX6LEtbCWvs5OF/Qg83sYNEyzBuD+52zuSXQsRouoNZYeWTFdhLantrf
         3J0qlL3cl8TuY2w3KoxHvSdoUmtnjP3rKnIFqoR8dA9xlnxdvxvp+6lgaLz+QhdMf+h4
         0xRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
        fh=Y344eJXH32MWthUVQl3mDrDw0tZrhM8nNN5J22FEf/w=;
        b=KzxfHfSTFy9OO+afHhRnzuvqZeELXygjpK1g/acVr2E9c9u6caSyDHtgPRcu9gAu+x
         9WtQX/fUWv82DrlVXoI5A7vPkumOkdygoZUCHNtzY0wtRYcGNQQCFcHjKx7JAX2RdJKa
         V0r7Y/PH+FUCUz4m35dtPGnkxU1kUUqHqiC3crTldtFj3bpmlY79z8Ro0ehB5RvffwP3
         LgseJMLhnt6oAR0cTTU14sihTzmbR7COlGA1HyHR7IxzCAerU3V+QaQIZYpYqFs5XCKd
         JSInGN3WGK3pUw4b/EvEHz0IYKliJILX2Aqmb78nVwVrVEOM/TmB7+PP8HPrtnbvnqxo
         M0Nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796169992; x=1796774792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
        b=qTH+FI65d7gXWXG5o77kQGv563LtrJNIdlvTeAXabzyAawefdBvFWDaDX/q/7/nJDm
         tNlWzcOdMKaqfKq/mesX4l6fbs0uxh59FZHae88a+RiKfyoOqVAr5FAgxlUbBBExFLSD
         9ZWKdmRRkH/B9CQTCIopMsMrzWdmuWNTbd4z2eBGWluuKbu/DaT1gEYdZwb7tcotoH3Z
         AJ6namjx00MmnG6sw9VL765ehSfnGgJNVGTSg2c8ckyT8ou9ZyOHwoAsAvYrVeKJ1HaX
         qoVWohP+Ff+g7/vFHqasZeZGXcxNRuaCcssKLvkaM5MZitZS6cVxUkrtDml6nUDp+1/I
         UveA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169992; x=1796774792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
        b=XtOyiOPrlFaaDLydkFJqEQdhtXkbRba8JGC2VXBYupe4mxo2mPQaeCxpGI7jdRCCcA
         KYOL79tcT6ZHnNQX2W/hxODq2RiLiRPhOmhfWgil8tJXnpAZqD2REi6ofti3+BwD6nmE
         4rOiIrLKZW6Qt6vrLSpTPKqnyMVjLHxHaVp1W73qh3Ol/K8cap2qSiTd0WuFojnXUhWN
         KvulCJuR9Itd4CzREJmVhZuuTzCgsZCtHXGac+1GfJ1oS+I4OWi1vAn9Duzgnc4SU7z4
         JhEDImOrlJq7e3wF8a9FGi4mqYpGuvw1uI4PNgK8xiHdAhjmJ1Q/R6Oxukb9h4C0E6Hf
         Au8g==
X-Forwarded-Encrypted: i=1; AL+hErHrNkK+2p5dHFx/jBHklXcT+G23GUmCVGoS4CToARtA6pkOU7QSl6mfwGZHwUkIFBqNfkzw9GOXPVPh@vger.kernel.org
X-Gm-Message-State: APuU4Z8f2YWVQ+eOMXt9r2NrlZp65qnDnIcLfM8MxgjBeRjhPro3ALiD
	8Aw3cLdlkEogfQ15OkiKI6EHLEDf9emE2yWP10TrNwUkNkmALNKH7QAkr1JS/Ogoz7huqjT+r3N
	U4UeDoZxF0zONpfGRxgpKOGzSmkkdYTzrLH/6XO2e
X-Gm-Gg: AZFdTZcYoSIcQ8bfOpJDPmJr/jb3GJSWAWvGqJNwKzTEevqYPAXOUAku3+qFJg1yezl
	hLHks4TpJ+knr8vSgre58o6/PY4F3030gqDwVyFxWGIqb2azNnli7ymtcgiidPZ6iJYOnqouQs8
	5cWggxxYgagmpj1TA3zQSyVRbCbAUR3pBymxFsuqGcKJJA6S0sL3h/7t1pKFzxb3s9rI2mSRzTA
	CLXJXcPS0OkWwdKxPhvORhgwaUXoI2wu1KnRy054XHdPjrzneMWZcDfsqFoFjN5b0Tp2+fsL9Ro
	RJ3g7QBTOE+cF5oSeGNW2PenkBqyg9jboWX8igMK5ZwhRSxmpu+o/ZE0lq2My8eZNFPCav8QscE
	4qBRbOmbWQ/QkFiHkvoZDSjObGclz0capxluzqW4=
X-Received: by 2002:a17:907:9903:b0:c49:cdc8:10cf with SMTP id
 a640c23a62f3a-c513ac754cbmr2274476766b.40.1796169991523; Tue, 01 Dec 2026
 16:06:31 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120002311.394649-1-digonzal@google.com> <aw2I5deMbjmUbs2G@google.com>
 <20261130200022.GX114472@nvidia.com>
In-Reply-To: <20261130200022.GX114472@nvidia.com>
From: David Matlack <dmatlack@google.com>
Date: Tue, 1 Dec 2026 16:06:04 -0800
X-Gm-Features: Aa3M54oLDgGjSVsIHIumB7EkTnOSv0f9EaAhyIF8NFDns8fCdOyGMiCCq-TbpgU
Message-ID: <CALzav=fu3gb+rZvFR3vUxL2+OTS=U-AKMPytwUg9i9qh9WD5Hw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] PCI/ATS: Disable ATS when ACS TB is set upstream
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Pranjal Shrivastava <praan@google.com>, Danny Gonzalez <digonzal@google.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Nicolin Chen <nicolinc@nvidia.com>, Lu Baolu <baolu.lu@linux.intel.com>, 
	Kevin Tian <kevin.tian@intel.com>, decot@google.com, sheenamo@google.com, 
	linux-pci@vger.kernel.org, iommu@lists.linux.dev, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, skhawaja@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:00=E2=80=AFPM Jason Gunthorpe <jgg@nvidia.com> w=
rote:
>
> On Mon, Nov 30, 2026 at 02:32:05PM +0000, Pranjal Shrivastava wrote:
> > On Fri, Nov 20, 2026 at 12:23:09AM +0000, Danny Gonzalez wrote:
> >
> > Hi Danny,
> >
> > > This series disables ATS on endpoints when an upstream bridge has ACS
> > > Translation Blocking (PCI_ACS_TB) enabled, preventing ACS Violations =
on
> > > translated DMA requests.
> > >
> >
> > +David, Sami
> >
> > I'd like to discuss a tangential problem here.
> >
> > AFAIU, today nothing checks the upstream ports' TB before enabling ATS,
> > so once TB is set, every Translation Request and Translated TLP from th=
e
> > endpoint is blocked as an ACS Violation. TB can legitimately be set by
> > firmware or by "pci=3Dconfig_acs=3D" in the current kernel, hence ATS
> > enablement has to respect it regardless, and I agree with checking it.
> >
> > However, a case where we kexec (not Live Update) into a new kernel look=
s
> > like a separate problem though: the previous kernel set TB (e.g. it
> > booted with pci=3Dnoats, which makes pci_std_enable_acs() set it),
> > and since pci_enable_acs() keeps existing bits, the next kernel inherit=
s
> > it and can't tell it apart from a firmware setting. I don't think a
> > plain (non Live Update) kexec should hand its ACS policy to the next
> > kernel.
> >
> > I'm wondering it the outgoing kernel should restore the ACS control it
> > found at boot when shutting down for kexec? That might need
> > pci_enable_acs() to remember the value it found, but then the next
> > kernel would start from the firmware's settings, as on a cold boot.
>
> I think kexec without live update is fine to consider the predecessor
> kernel "firwmare" and inherent the ACS settings.. This seems so niche
> I wouldn't invest any code in trying to do anything about it at least.

I agree with Jason. I think it's ok inherit settings across a kexec
when there isn't a specific override like pci=3Dnoats.
