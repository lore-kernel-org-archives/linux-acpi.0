Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975795;
	b=YPF12uzD4LFj7cetoZAmCICBWfsn6f+mmMUFI5waqSbtuXmCOi2kJHcCIgDqrgzpQSaR
	 sceH08uvM5gCjtXahF/+fhGTyPE5DbeDuVjErJd0cp2v60Bx21M93lZKd9VHgySx9ENd7
	 Iuas8hpHp3LlRLIV5kXl4lsgAv21DqdlhyLJTcl6NhpQkK0repIodl1hEnNB8a3cw2xUs
	 t8Xvc3opL3fA2tc+GQ/dtZgvbQ+gcgIAl45pGWtEUTTh1sI6PDlFRYzrsgmXFrnhH6Bhw
	 Y7ghPaCmrOCCNNR8ZPm3BnKRNh6JbbyDr0ODZWv7iTduvp3StdFAkRDIkeid+ImY7Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=qF2CkRKEMxrgEY8n4/c9u3p67Rp7+ZV+hXqeHUjQ2uo=;
	b=FcnD3zkx5G9dLk0QjuzkaobluejCKDbXk2W8xippxkbL0s5Y97mCeaVqWfXVWYTvDcju
	 EYwmYJq6jsZkce3XebjF0VQR8WdlgnRiabwUTlZAZjmB196Q3/ZZMDMce9mTBdpcphrtm
	 73eOeGBVIAHq99udj32uaks+RqKxPtDV5jXW0QhqB5sTsW9oDqwod0SDsGwPoYMpeVv5q
	 x3fDX++G68u7LFXPxv+iu6Dzu4qEhA1iLwHH36pl4SwXI5oLhThLPqiDF5e9059/KtXSf
	 VPeijtI9UAAtOZhFNOrLHiiwpfaXiefAj3OrADjlLmInd1hdsmw9zUq2kv40L2Z8Tlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WkevFLbw;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD2F606A330
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 07:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD2F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WkevFLbw
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so34395ad.1
        for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 23:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796975795; x=1797580595; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qF2CkRKEMxrgEY8n4/c9u3p67Rp7+ZV+hXqeHUjQ2uo=;
        b=WkevFLbwB7XaX2FS2WX04uxdaE39IjVYWi57KJstZ8nkaou/GLatYg0Y72DFBLYeTo
         C4Hu1ZhpHAq6Fw4omsDtVCEMHJAA37JamAv6gZrZmLOFfV2nsd4URobqj8FI/RQYIOjM
         ZqGuo0dY/noyJZZx+DUsQM2oxN5fg23Qz1P761aRDRF1QLQ9RxlPL4L/oQ9GoBwd+q7Z
         enf9tgxxeblSdXz2uteTkzM0XcKSC+QMA5NQWkFeyfMDKyUGF+DbrrVzevl52EBC8+sR
         ozlF11960HY5GWzz2mzjHxBrZuIntFB8GjdjyUkYMOoFggApiiy7BzSVvMxiPpuUJioY
         NDqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975795; x=1797580595;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qF2CkRKEMxrgEY8n4/c9u3p67Rp7+ZV+hXqeHUjQ2uo=;
        b=Mgd/aBdir4aS18XC05w02bT0FSflYzKkPt1yRQvvgKHYh15nLmEp26GYNXZ3vfBlEN
         +WKiJzhBzJJ26HDUz3LxjQ1o/OC0p06dM7cT29olnTWjzIBjnjOBd9ydUWilgatwcCA8
         pWoZzGs258U/lEX0QZTIj4rJfU3IVYFA8vCu0jo3uMjpLZKmnpNIUnn12sYX3jO6zfSE
         Ynapako7R8MOqJq8s79+fDZXZy7bY9FaDSzxY2BmT2ueHx73lxn3CQ1MU6ejiiKEx7fN
         FhDYdT1NmvnZnmExRz9onk+Oneblqqpuo4ieX69fm5Mj4KBg+uWg4ClsZ1ot2qUhHGMK
         nBfQ==
X-Forwarded-Encrypted: i=1; AL+hErFyblSkHylBmC85eadvtTDE053GI40FgmO6CdcXWUfheYOl2xr4qGZ6m0dHBMAntQs7d+LjmTp/Zr9r@vger.kernel.org
X-Gm-Message-State: AB4q+uENbCWQWWPANLbP41wRT4CMMIIktBD02Oc1/k9fhDFm3MC/je0S
	Fl0OBcowMAp/F83DpdbRwLu3dQOyjsQEQGwM5XOUwcYqHxIw/zbqnRPzj64iJkCiRA==
X-Gm-Gg: AZFdTZcrglNQTBW3XSEuDnW09SE6eIFuBwyXumVAzoVV06j8F0/QDhq3PAu4Wckm7mk
	P9K9gyl6VEqAy8Xfnt/CC4VDhMuU9j8sP17PTW4u9vzpaWIknLAIDPUcVXneLZj4pEryHifIAy6
	lrT29rsJdIC2akLxv9gJs1bo+9rAYlDnlxz85yHUTo3ABrZOPc8Cl1Y9R82GREuaKBfFKYMGo8K
	zilSRc+6sE4L5Cfud/DWHfqbCeyluG6++NkEWE2xSte2mO+6xIouiTB2wd88rzOK2WB2DakoMab
	ZSJZxhiz1/M5Zgxe5tevzcczWTjbdw+xbbHj0X6SeKtGQSsTv7MJY8GTWsrQ50+bDOJMQf7hOgJ
	IpcNBdCcUceVIbgwNYXc3LgxdCr5BfasnOIPCyd+xmcdxPzsNhKiMiYohe9NNX8VMyHEF2uin2x
	HkWLGodAa4ZPzJ7fCaD2MfOCM6/3IhEDb3W/jUiExn3pA60Sf9LWl/+874tdjBX67KagOndamK5
	B/K/Ct4iZeViSgpeawh7XKnFjYMUIwqnls87AyAXTFbt3ev6qVTFsOUWFmiiHXyI1LaxySI9QY1
	Y4AC5Qdg8HD6TBReIgND2gMRBGmExRiTQpiiPemh90RqVQ77bxSOXQlkWiC5V0GduwlBOAsU8Qx
	34VJ4X2F88g/2
X-Received: by 2002:a17:902:eb8a:b0:2ec:f228:764d with SMTP id d9443c01a7336-2f48754ba1dmr425945ad.18.1796975794288;
        Thu, 10 Dec 2026 23:56:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm1652693a91.0.2026.12.10.23.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:56:33 -0800 (PST)
Date: Fri, 11 Dec 2026 07:56:26 +0000
From: Pranjal Shrivastava <praan@google.com>
To: Danny Gonzalez <digonzal@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Kevin Tian <kevin.tian@intel.com>, decot@google.com,
	sheenamo@google.com, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] PCI/ATS: Disable ATS when ACS TB is set upstream
Message-ID: <axusqtwAIAqVE2gq@google.com>
References: <20261120002311.394649-1-digonzal@google.com>
 <20261120002311.394649-3-digonzal@google.com>
 <aw2Gvmpwj90pM5Rm@google.com>
 <CAH1CuA86jWbK+ZOX3TJHBc0jVew+Je4Pws2ZDtLofP9qQ9_=DA@mail.gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAH1CuA86jWbK+ZOX3TJHBc0jVew+Je4Pws2ZDtLofP9qQ9_=DA@mail.gmail.com>

On Thu, Dec 03, 2026 at 01:14:37PM -0800, Danny Gonzalez wrote:
> On Mon, Nov 30, 2026 at 6:23 AM Pranjal Shrivastava <praan@google.com> wrote:
> >
> > On Fri, Nov 20, 2026 at 12:23:11AM +0000, Danny Gonzalez wrote:
[...]
> >
> > IIRC, Leon's patch [3] has a similar walk for P2P routes in p2pdma.c
> > (see pci_p2pdma_path_blocks_translation()) which also handles the Intel
> > SPT/UPT root ports' nonstandard ACS Control that a plain
> > acs_cap + PCI_ACS_CTRL read misses. I think we could lift out the common
> > logic and use it at both places?
> >
> 
> Makes sense, I can work on adding a shared helper that also handles
> the Intel SPT/UPT PCH root ports. I don't think the patch mentioned
> has been merged into mainline yet so I don't think it is possible yet
> for me to update the logic in pci_p2pdma_path_blocks_translation()
> though.
> 
 
It's already queued in pci/next [3], thus we could base v+1 on that and
switch pci_p2pdma_path_blocks_translation() over to the shared helper
in the same series (just call out the dependency in the cover letter).

That said, I don't feel strongly about it. Keeping this patch
self-contained also makes it easier to backport, so adding the helper
here and converting p2pdma in a follow-up once both land works for me
too. Whatever you prefer.

Thanks,
Praan

[1] https://lore.kernel.org/all/20261110003353.1824793-1-dmatlack@google.com/
[2] https://lore.kernel.org/all/20261001233338.918408-2-praan@google.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=next&id=9469bccaa3526dc3896cd59d4f25093fa1ae9a65
