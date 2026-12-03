Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796292139;
	b=koBn7iX/xYRkbMFvxa0VXGKj56P3EyiqgEHWewC2HntIjdJAZh5yEFiA4dXPJ43MJkhD
	 N+mHNhtow5oEEqVz/HaLc6gaO2TZgzNdhHUO6QAdiX66pgajaDYSigGQwNRntv+eq/UBg
	 bN5Q63SQsXjMQOyvGojgsf2eND9rB+W1HLSMcO9JPIqiy5xZHjy7kJmo95vSz/cXwErTM
	 tLK8R2PPJtCZQ2utcMmuvGr08uSw+gsQu6Hek3N0I889Enq3DmBQHXa1VKNnfWqcW/LHV
	 pvKSnHhmf4KJLdaI5nmlyqaePhot+OYs+sO4O4XW4/yFuFud/RFA6B9IvS9hd40x/dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
	b=iTEXBud2/NDriEwnJ9h9wlxagbc/cN+OzTh/xTNmrNkzd3EIjWdiV/ye0yeSxbHev+F2
	 dxnrU75CDTlwWEL+zTBCHBRl5vOMkODtw4aE34Ev0xdyytsvWWONv+N2mKyolWt53wEY/
	 kbwuQJw+XajYVQ1cIaYW6LfIS5qiQLIepkdXSPgq70We1VG6um9qEMG1bsaPfeAPQhjXx
	 NlsbfMV3/lUaTc6YwKSL+b223LImona+bAHVpbbA2PzX9Kvg7rf4YvqbiOplCV+gIjR9R
	 CRNO9o8H3jM52F6xbPMU+ajtzspkuYCmJjK5aoIjAD1gNUL264UP68IPlReJqLVzstQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYmXFTCx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1442C606A322
	for <linux-acpi@vger.kernel.org>; Thu,  3 Dec 2026 10:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1442C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYmXFTCx
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ad047710aso8899491eaf.3
        for <linux-acpi@vger.kernel.org>; Thu, 03 Dec 2026 02:02:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796292138; cv=none;
        d=google.com; s=arc-20260327;
        b=Vt+EIvpoYBW/0Rk95BoQBUGsQ97606pZFIcKPNVGF19oUhIoIaBSj9yEhIg0qCpML6
         KuCYCvJ8kZyjsl6+8pi+3NZYX6FukhGJXmeUrJS1PYP92dizufvus7KOcSNNmh4sS9Rp
         FGTONq6A84wwHq67Y8Vj6zebPlaHLpqVYO7Zb+E6Ws+lr0OOjPB1wnG0Hz9w4qjk3ZcT
         sWgDAO8wbCPk1M0DywuTdyVrcfRxxggNffhbxmVW2tKBO5g2/cp0wpO1homJIaPYdI9J
         sHGyHRpB1Fk36lcxsZXCjL/M/zg1K+zbFOAyTH8f2VxMEXFVuW8dIZFw1zEFeWK/wq2X
         ntuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
        fh=GJsgjBHPiT0gHEnpTWlJeXDDhmHs4Kgf9pS3oy4o+Hg=;
        b=KPADgdYXu1nw1oAbdqLiKoVvbWLqjfoYsGBzLV5S9lD5RWykvJlQLSc3482HIxqECz
         tfkfaJsDp30KTfqNirRw3FNsa+2Xe1OwQ59tqdELK52ZiM6arPUJRLGyIctWydRXRytx
         pIaCST4CmNVS9Jr0G4GnuE2ph8J6UdTLelweGMpHKqVWUxncU00xxvn8RFUMs1w+n+9Q
         lKlXBSNfbcCVNhlkbIROpvCGFLf7S7x3wBwGHDTQ0w+lUegQqJmZNv9JitI+eqcLIlWu
         NDTVwDQaeMnpn3FSgv+XVaPJhGW3W2JfDJQbnhNJ/WRD/WBP2QcWqtjaOehoHUNFXeSF
         FmFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796292138; x=1796896938; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
        b=NYmXFTCx8pax2HXRN/nqhB6cvDIFjUouJs2hsKcbhPSm3xFv4avhM+yqZ9BB8ds+xa
         GtBFynjoawgU8rNydvyCGhby6/Nxr5wXdvHe9DZs31cVU93vo+FuIfsXxVDssgQR5po6
         x3PUCMQwSQwPcN8aPrpkFzdlabFD235c2FQWNUAMFQMmvshVAHorEih9GEMlda+chGR5
         Mu63WvGr/FVlTUVqxt+Ps1edewOvCxLB6Nk84iHoN2hnVbEZs6292+98JRy5EslDqWPV
         L8uZIMHdNKta4PjM4QayLtXnwKKah/Fu/T6D3/d6OWjgBegjOevJKBoNwO0xrv9rPM9j
         ZLkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292138; x=1796896938;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
        b=Gj7nV8BdV+MZruT21inocUj7R7yv2GpJLQzOQj06sjvygSXFk56J/2Npv4BZDy3ZL8
         Yzw9e4lJlcBoHLCFR9FKGZlqpUD2VF/xPRgftTxMyJ8z7v8Why//Zlkbp7qSpVQn76Ds
         NXL3hI2efRGYmcmNlPd0OaIA7rxlju8EjFy1w6DEOLGHMWDc0pSCgjMrlfDjT3Jummzh
         U1JBn6CVMbhl8y4xPnvfMlpImh+q8kJaicvQeVGCFNF27s1k3vei1sGPjy4D2UMd0cHC
         n+Z2pEhZasNkCJA8REqbXOf3HFGzS8d4T3Wmots+zah21D7ms5N/V7HSlwpgN3/zeLdC
         Kmbg==
X-Forwarded-Encrypted: i=1; AL+hErFJEQM9Yc2DC9R+u74GAohszdCx0NNI8x5aTohMG9sx5S4IugyfZEKGSLE1lB4M8qC/LyCjnRXhZ4v+@vger.kernel.org
X-Gm-Message-State: APuU4Z8IRgw7cO1XWnEioQ4Wu+mFAMRVTRCSCXwAKaP7I10UlQUrkRNk
	k4qSODXonRMoUU7cOyZa6IatsPPDDNoVAhLUfe7eq/lk88k0atm4WsCemqckfFTOadKj+FkJHFk
	efa7GrbGmsIFU62+Lsv5R8VpGsYzA27M=
X-Gm-Gg: AZFdTZdEovj3LFkYmT93k18coaXjP3TFmT6/CjKqn/wYav2Mk1swk39T621MtBnqbl+
	M+d8P8Pj19cP8Ep1RTXQZw40Fbuh0fX2iK3gE1GCF/3QEiS3lfKxB/mFEdx+m8WXOyIROdeCyRE
	m1cteOiJ9yEn/lyfs5xzIPdAMOE0GDPUeKIzNrTAgurY1+/dRQjbTDQ84gzWlwrZCBuoJeQ2mPt
	02JEdwTfS8iWKRdp9kXTIhE00d1WSI0uluubSGS84FYIho8HfHjIc7sw8gPfG5w/q4k0Pm92MsR
	+ypOh6W2XOpoBpfhvAydBxmBtU2kdZOc9UUcwwrDx9Z8XjH01LA/BkE/FYCJeA16qU8uJpn3jg4
	wpgQXesJZNd6iqgjVKVBcjerNbYhc3NKmqQOs
X-Received: by 2002:a05:6820:6fd0:b0:71a:f390:ae61 with SMTP id
 006d021491bc7-71b39605c7amr28425794eaf.86.1796292137990; Thu, 03 Dec 2026
 02:02:17 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com> <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
In-Reply-To: <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
From: Shiju Jose <shijujose2008@gmail.com>
Date: Thu, 3 Dec 2026 10:02:07 +0000
X-Gm-Features: Aa3M54rwuvp3Yux4sfjS4cn9kWSWuinTU9-N7lwYDDtX4Iv6R5gc_B2-Ak7Qwj4
Message-ID: <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
To: Borislav Petkov <bp@alien8.de>
Cc: rafael@kernel.org, akpm@linux-foundation.org, rppt@kernel.org, 
	dferguson@amperecomputing.com, linux-edac@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	tony.luck@intel.com, lenb@kernel.org, Yazen.Ghannam@amd.com, 
	mchehab@kernel.org, ashok.raj@oss.qualcomm.com, jic23@kernel.org, 
	linuxarm@huawei.com, rientjes@google.com, jiaqiyan@google.com, 
	Jon.Grimm@amd.com, dave.hansen@linux.intel.com, naoya.horiguchi@nec.com, 
	james.morse@arm.com, jthoughton@google.com, somasundaram.a@hpe.com, 
	erdemaktas@google.com, pgonda@google.com, duenwen@google.com, 
	gthelen@google.com, wschwartz@amperecomputing.com, wbs@os.amperecomputing.com, 
	nifan.cxl@gmail.com, tanxiaofei@huawei.com, prime.zeng@hisilicon.com, 
	roberto.sassu@huawei.com, kangkang.shen@futurewei.com, 
	wanghuiqiang@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:34=E2=80=AFAM Borislav Petkov <bp@alien8.de> wrote=
:
>
> On Sun, Jul 26, 2026 at 10:28:12PM +0100, shijujose2008@gmail.com wrote:
> > +static int ras2_scrub_monitor_thread(void *p)
> > +{
> > +     struct ras2_mem_ctx *ras2_ctx =3D (struct ras2_mem_ctx *)p;
> > +     bool running;
> > +     int ret;
> > +
> > +     while (!kthread_should_stop()) {
> > +             mutex_lock(ras2_ctx->pcc_lock);
> > +             if (!ras2_ctx->reenable_bg_scrub)
> > +                     goto exit;
> > +
> > +             /*
> > +              * If ras2_get_demand_scrub_running() fails here, re-enab=
ling background
> > +              * scrubbing immediately may not be possible or correct. =
In that case,
> > +              * the admin or firmware may need to re-enable background=
 scrubbing
> > +              * after demand scrubbing has finished.
> > +              */
> > +             ret =3D ras2_get_demand_scrub_running(ras2_ctx, &running)=
;
> > +             if (ret)
> > +                     goto exit;
> > +
> > +             if (!running) {
> > +                     ret =3D __ras2_hw_scrub_set_enabled_bg(ras2_ctx->=
dev, ras2_ctx, true);
> > +                     if (ret)
> > +                             dev_err(ras2_ctx->dev,
> > +                                     "Failed to enable background scru=
b ret=3D%d\n", ret);
> > +
> > +                     goto exit;
> > +             }
> > +
> > +             mutex_unlock(ras2_ctx->pcc_lock);
> > +             msleep(1000);
> > +     }
> > +
> > +     mutex_lock(ras2_ctx->pcc_lock);
> > +exit:
> > +     if (ras2_ctx->driver_active)
> > +             ras2_ctx->thread =3D NULL;
> > +     mutex_unlock(ras2_ctx->pcc_lock);
> > +
> > +     return 0;
> > +}
>
Hi Boris,
> Uuff, is that part of the functionality which is supposed to reenable
> background scrubbing once demand scrubbing is finished?
Yes.
>
> And it needs to be a kthread because you cannot know when on demand scrub=
bing
> will be over?
>
Yes.
> And that "logic" around kthread_run() is an unreadable mess for which goo=
d
> reason?
>
> What are we trying to achieve here with those gymnastics?
>
> Why is it so important to restart background scrub when demand scrub is o=
ver?
The restart background scrub was added log time ago based on the
feedback/requirement from the
Jonathan/community.
>
> If the reason is a good one, why don't you have a simple thread which che=
cks
> whether demand scrubbing is on and then doesn't do anything. If demand
> scrubbign is off, it would start background scrubbing again.
>
> What is that unnecessarily complicated synchronization even needed for he=
re?
These synchronizations were added in the kthread scrub monitor
function to fix the corner cases
reported by the AI based code review in the previous versions,
especially during/after simultaneous
cleanup in the ras2_mem_drv_remove().
>
> Thx.
>
> --
> Regards/Gruss,
>     Boris.
>
Thanks,
Shiju
> https://people.kernel.org/tglx/notes-about-netiquette
