Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525467;
	b=HJwtR8ZI6d95MaLE8cCDO2YSHbQpObodw+1VSXfnT9q5OnKmigKmlzgLPOdOFxu0va1Y
	 MB7GxjgokmDxoy2Aj5mIhYLYXw6yezJ49CquuDrlRXKqrQYsDhfKqy9u8KLZ5r8b2Ekdr
	 RE+7c0XvpC802FNTq6kg+j9ulTg5dKyWRtBRL9Fn4NoodD7yec5IbPLixH4b8xp4KId6e
	 RY5Z3C2lqhIyoWI1k9vPHWA89SzueHXW00gzvn4kiRCxKdRdVMtVxPOWSE6PRan2y0KJJ
	 +EfL6lilMenzS+QWiu7b6FHQnIDGpw+c86nuEfTRLyarUCjoVuspzM3YwO1dem3Ci2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525467;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E/3SB6Pnz97Hir2Z78t+afad7HhX8WvJDzc2BPya33U=;
	b=1Qd2naozJTBLmJmIMxJ7X6WNZV3GcJniY/8ngkpFpRpfSR6DoOaA12YRF0sJwFUZGzAq
	 ChmBdUoXE93dU4QK/0bimaO69kZwvrPmkUqCwQmEMIhdzX7BAWIPhbJ0qD5O/HPLA8vfb
	 AVutQWeuQwF02rDO/ocAo8GgyeNI2yatpxSGzfSISeepDxCEf88Cuhhk94S4bYI2cbUOJ
	 vB4L73fvGQAPOKwrCl4sKNczx1bROdnso3+t6LSjKT2YOL5HSOHuTFmTUmQpNekmxFI6/
	 ynRozb2bOO7LVTkiE1IvNRyCvdhqs0NVQpoccV/MY/Y25D7nVjQJ5lvfWC24HKjmMwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=mElYwwqA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FNX3j8Tp;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD30606A31F
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 06:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=mElYwwqA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FNX3j8Tp
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id DC674EC03E2
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 01:24:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 29 Dec 2026 01:24:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798525464; x=
	1798611864; bh=E/3SB6Pnz97Hir2Z78t+afad7HhX8WvJDzc2BPya33U=; b=m
	ElYwwqAGF9ECmgc/0PwGCAnMIBrjurt+1GVMjBMc6qjS/w8weYxFdeY6KGQ1suQG
	HouHP+92qnaxMMnxc0aUh2z3s7U5hz1+vhQ3MmdjpRESQH4QzJzcZYIht8uKMIXn
	CXUNhCCtJATOnFDhjC8+yxGbGWFeG4cQcWyogsvkGqwOr5orbIuHPrTnWKUihJT4
	MXazTx6XTcmwVLQZBgyRfxGxvFIFxObAJNIP+vMW0iY0trKKCbZK6K609B5qGih1
	T90WPaGTHqKlWSolqEwR/lgQrFFrh18qpLAZLXYMC9HMtkYERRjKdulMw7WbFOeG
	w+X86ZRgKXFx7jhdcJwSg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798525464; x=1798611864; bh=E/3SB6Pnz97Hir2Z78t+afad7HhX8WvJDzc
	2BPya33U=; b=FNX3j8TpTSWYNwkjuLDJbBeW2lhfPJ/Rz/nnbOBEQlQviiScnrT
	mvFLqIP7epuA1omtknskR3Ke+saW4y7jy1SRodNSrmFQgm8A/LrRIaZaHFnWUc0s
	b1svl8vxQrltNBjDlXACXmoD2aPtVZpI64Wds4OfGhDnRQkHRErhuhCvbEU4vxw2
	ArKhKhLxDbJ/tLhn/Mo+b9K83qKfvqQHfBbo0E/GZ+AK8bCqazNR3SGeMOCvZyNk
	Ade+myVb3fBseUHjUnPR6HR51Q/50cOTkLCkfJdXO5klyTSB7ITJM1JHLhFW9npl
	+imat+Ue9rGOXCX0w6khmqFeds3uIpm4fkQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798525464; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:dEl9dqLwjuSIhWpFI8FRlrOWUXuH44W7JkQnWjUabK8ex0s
	1DUzrOcjWXZl+fkmuXvgRerFedcGBoh36kcVQHAniOAuRrqd6ouzrtD10FHpDHyu
	Raeo6ZJSbS1vn4Qe2t10x0N6gd7n2zBVrdjJEkGbPvSQaza4lW4jb+e9aZXUzzOX
	0j+oWsZktS6YBXcsQPUws4eTtNlPGvANfMIucLMZmIzPuAGuszWV8nZh0qDX2Bgw
	SY+4HIB71c5R/70RpokadLAlOan7CjOrKtldNxR35RtcW/TtpgbsWAUmmTvMT8F5
	NhnlXvNImlnUlR2DynBmoMqO6uBNBn3Oa7rCZlQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:etnnBGrLewnwSBTwPE98it1GMNXYlO/UxJbr0X2zsCQ=:Z4bjoxnu6YbB7hDoLx8GW2oLBBgkOTy1b5i2SCxb54c=;
X-ME-Sender: <xms:FVIza-kRb_XtHTroK5n9MtUuBnicz9ndYZsr2Hv2Nyur711UZ3x4yw>
    <xme:FVIza2S9mvadRAyR-ZN9xqPImv6-ST6ZJ6OA8pdIsuUXo0AuuL7oTeFhmD-SLTPMR
    OMwGb1fg5ulpBNoQ5VnEChQnGTb8ROPhYeFVuXen14SRwnvsqR4y-o>
X-ME-Received: <xmr:FVIzayG_-Crr97ovTfrRAH0_8VgoBxVSwqW16jFUxwuR_BexcekpeEdASsLR8Vo-bAiigWvHYHWjNDl63YkqS7duJk0>
X-ME-Proxy-Cause: dmFkZTEwT9EJziyviyGVtsMI2MOuJ1W4D705spup97BwQuJWzrv3MszC49XzvLq2jmaaWu
    uob9RDkayMcpbfxJ8g3v7vkKgc0UAHjyGgxqK8yIkZhXKFFFyTHgwCVaO/sTKnXF6deYOB
    NZoFZM+fL2GGIX90khsbMDLxlZ0rCjaLRRRPeFadoShtHuMe0yYA6+AiqnsgIsI8U8hvOd
    darvBrSlpd6rYz7b4uejd3GvCUxocG2K6e+vyjg0n2L4/hhnLleU4NrRGasx5wcwBmc4+k
    HF066d4pBfiWMKCjdVXpJvcJH/vmSF4uIZu7KwBx2v95NeqOHOyJNYIWja+DFUx8izT6gs
    hNQoaKWruWtaf1RroXFPk7i4wiFTB2jRUPkTfCOsv8cfJp7kzKmGnYKOqxHu4w+AXHVH17
    App24zuyPhB8kEuv1jZytiVKCf7K0XWGMqRjQV7+bkQWlWPkbUrE7YozkkyXeGZGgsY3DH
    ugWfTpoXT9P7ZDO5rFHiGDj79cBTl18Bq2A5y27M/olTGXJZovLpkdcN0+58TeFobpjNhr
    Nl5TuPQG3aaDlrcyOIjZhgan1S5d4Wc44ECVRi5vk2Ffk2SmOdc1nla0cMc7izuPhhqCrA
    r7P8wLNmubuSnsXJjryicDUEjhrFAu+cZMiIYTzjAB8gln54MtFJUYYWK1lg
X-ME-Proxy: <xmx:FVIzawheRa4qc9CSUx636hDNw7AW9taCT2fYC6pGblWDmf1YIo-kNQ>
    <xmx:FVIzawqyGx2YTHnX1skGt5Xhkmn6pUFCpisWUwCVuDnw3oMrhw66Fg>
    <xmx:FVIza4TRwClfLN6ZOLf7ZxurTYTsqtvtO1E-kyJkbIOQoy0P2GZfWQ>
    <xmx:FVIza5Syxwc_69o92jKxWMd7ZfBGnMKW9prCvrtEX5KSCXvKWUeeXA>
    <xmx:GFIzaz6cDWRhzmb5NAFG5uZG4sOUsrNBaIuqkbNfODfLsWouHbCOg5_r>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 29 Dec 2026 01:24:17 -0500 (EST)
Date: Tue, 29 Dec 2026 15:24:15 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: Lin Wang <wanglin@open-hieco.net>
Cc: Borislav Petkov <bp@alien8.de>, Yazen Ghannam <yazen.ghannam@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Pu Wen <puwen@hygon.cn>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Tony Luck <tony.luck@intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Mouse Zhang <zhangzihao@hieco.com.cn>, x86@kernel.org,
	linux-acpi@vger.kernel.org, linux-bluetooth@vger.kernel.org,
	linux1394@lists.linux.dev, linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 05/11] firewire: ohci: Preserve the cycle-timer
 workaround on Hygon
Message-ID: <20261229062415.GA92166@sakamocchi.jp>
Mail-Followup-To: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Lin Wang <wanglin@open-hieco.net>, Borislav Petkov <bp@alien8.de>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Pu Wen <puwen@hygon.cn>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Tony Luck <tony.luck@intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Mouse Zhang <zhangzihao@hieco.com.cn>, x86@kernel.org,
	linux-acpi@vger.kernel.org, linux-bluetooth@vger.kernel.org,
	linux1394@lists.linux.dev, linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org
References: <20261223065800.470334-1-wanglin@open-hieco.net>
 <20261223065800.470334-6-wanglin@open-hieco.net>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223065800.470334-6-wanglin@open-hieco.net>

Hi,

I have a small nitpick in the change.

On Wed, Dec 23, 2026 at 02:57:54PM +0800, Lin Wang wrote:
> Reading the cycle timer on VIA VT630x controllers behind ASMedia
> ASM1083/1085 bridges can cause unexpected reboots on some AMD
> Ryzen systems. The Zen flag extends this workaround to Hygon.
> 
> Keep the workaround on Hygon when it stops setting the Zen flag.
> 
> Signed-off-by: Lin Wang <wanglin@open-hieco.net>
> ---
>  drivers/firewire/ohci.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
> index 2b4452b3ac70..c6f1649797ea 100644
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -311,12 +311,12 @@ static bool has_reboot_by_cycle_timer_read_quirk(const struct fw_ohci *ohci)
>  
>  #define PCI_DEVICE_ID_ASMEDIA_ASM108X	0x1080
>  
> -static bool detect_vt630x_with_asm1083_on_amd_ryzen_machine(const struct pci_dev *pdev)
> +static bool detect_vt630x_with_asm1083_quirk(const struct pci_dev *pdev)
>  {
>  	const struct pci_dev *pcie_to_pci_bridge;
>  
> -	// Detect any type of AMD Ryzen machine.
> -	if (!cpu_feature_enabled(X86_FEATURE_ZEN))
> +	if (!cpu_feature_enabled(X86_FEATURE_ZEN) &&
> +	    !cpu_feature_enabled(X86_FEATURE_HYGON))
>  		return false;
>  
>  	// Detect VIA VT6306/6307/6308.
> @@ -337,7 +337,10 @@ static bool detect_vt630x_with_asm1083_on_amd_ryzen_machine(const struct pci_dev
>  
>  #else
>  #define has_reboot_by_cycle_timer_read_quirk(ohci) false
> -#define detect_vt630x_with_asm1083_on_amd_ryzen_machine(pdev)	false
> +static inline bool detect_vt630x_with_asm1083_quirk(const struct pci_dev *pdev)

Within the same translation unit, the inline function specifier is
generally unnecessary, as the compiler may inline the function at call
sites as part of its optimization process.

> +{
> +	return false;
> +}
>  #endif
>  
>  /* In case of multiple matches in ohci_quirks[], only the first one is used. */
> @@ -3752,7 +3755,7 @@ static int pci_probe(struct pci_dev *dev,
>  	if (param_quirks)
>  		ohci->quirks = param_quirks;
>  
> -	if (detect_vt630x_with_asm1083_on_amd_ryzen_machine(dev))
> +	if (detect_vt630x_with_asm1083_quirk(dev))
>  		ohci->quirks |= QUIRK_REBOOT_BY_CYCLE_TIMER_READ;
>  
>  	/*
> -- 
> 2.43.0
> 

Thanks

Takashi Sakamoto
