Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796332490;
	b=USbwWkpokj6Q08vWAAjkpKCFYM2sBVoCHkR6RDSECtN5ohMeKJUKH8yIVByXattoiUAC
	 u8L1kQtHQLtZr9e9uMJotHfhTMbPkk92vYJOLbLTlgs+7zkrgQhrBdb/XZCsnwIwVp3T4
	 At+tpOofAVJHKpwZUL/K1/o4xbfuabh1blIx3gf4gLXA++IfEeyam93rsi0IuLXRFRj65
	 b6yl77DgyfqplRQ4W+8giAblo++H0YBTzxXINNwMPMhH4X8jHkn5G3/KHOZo/Mf7E/4Om
	 Ub38vqWNmn6gj5hPY6QjuLC+ujsstyg7YGA8wBMkUDqqYf1i/05RipGS6AaJuvBq+1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pKtc+JxIr7ZyqFHqENXYHKMpinXU2qgme83+EohG3F0=;
	b=V+5tlFmK/cbY0Q5BKbbryHeka1X7/q2Fxv/NM5iiph9RphmmUbi+IL1zwb9DTJ1Q7pHt
	 C7bjG8fCdHAeNI7GvD34B1+8tC79u/VISv/dex8KppCI7mrkDJRX6f531hvObRW8ij/YJ
	 B55cYx4zfYZsLg5FySEoPEwgA+k8B2hoCJjRxi2dK16KN1oMpV+L9n57gqqXeafuGOZDl
	 +JELoh0Zc4ZlEWolRpnuf9kuec2woA4EzaWtG5YQqrrjQyhhzYnbJBMSTLLQPu46SuLFO
	 tH0f9OYZzYQI93rvt3W0bqR/hk5VJT+uKE10pdK8WUgpszbtqVeyLeO3vmk8O4UMqPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QsJzFVtl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A35606A32F
	for <linux-acpi@vger.kernel.org>; Thu,  3 Dec 2026 21:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A35606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QsJzFVtl
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55c7445cf85so11121cf.1
        for <linux-acpi@vger.kernel.org>; Thu, 03 Dec 2026 13:14:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796332488; cv=none;
        d=google.com; s=arc-20260327;
        b=VSTBRCO/ol2fnrJbxuaYxQsVyWNBblFxIymAkebtvicvJCjGC6YdbRD70fq2tn0ZaQ
         8iDKZHB4Oq3Y5s3+GNcjiNhWRfbQ17cCthwq+/yaKIQVMmW25C8xYkkOvqwi054TpomD
         E2+mOumaB2qdHLjHePsy+YlavRWYR6oCQpLeOvkHVbmBMj4Wd92N2xiM1dWqTX+2l9FU
         ScYCtyRJ2AZiRuMUalE676v2Ta/OgWv9fgSO3ShBtFZQlQvO3WKWaTGnbpIxMu5AQ1WE
         QIE0QKYhW9nuWa7eYD+NA7U7RRNAvaYTRCRmg4QzJxPg9FGZcAHo5hL/esXF1Nd3Gdy3
         tTmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pKtc+JxIr7ZyqFHqENXYHKMpinXU2qgme83+EohG3F0=;
        fh=Hk1KwJhjirbyM49abN/uAnH3tCtprl3BtWrTAZ5v0AU=;
        b=kLgRIKpeMhkBD58n6CUjAoNoXUTz5kjn/DlmqXGgooEzmVhh7WwnN6hDnIcMjR4hnP
         /DbTobySIpgRqLl6z+GQ7TUXd5WCeNsHMQ/BkuGvXs/xrXf/bfxk5c+yMwKHwXo3G99b
         ff5d3kRu/HX9tsWRlQ/PHliC6ENSreO4kJTqBnLBKZSIfrfnDXgyiCne1CkMG3lqe7gg
         RuR3oak2QXWBMtREBaWn0Kp4MbNOEUoDNTE7FGY7kBE/D1f/EF6kZeedY8TjNtnJJhmi
         o93XajaGIAN3rZgb6YETHyPRCHKbh3F8wmpgDJX23Bj8OfRaoNbN4EtytYw5gWEUIqgk
         /hrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332488; x=1796937288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pKtc+JxIr7ZyqFHqENXYHKMpinXU2qgme83+EohG3F0=;
        b=QsJzFVtlOuBuGBDWTHg/BN/8XRyQh2YCcbznXGn+FDBDUceb5Iy8JitlSUN+Kk2ULP
         nVdinxhms4r666IHuJGCUVu30aDM3+r9BQppXnRJZ4Yvs36CQeFSLQUl+rg000noaPs4
         KCthvDmPf4c/alBPK2PCu4ZlzJpSXsYL3WgWk72hU4L3P5WGR9qS4BRWBGdQILWJYJse
         qr8eOLkyafHiqszuF2koSFlNSQOIP6xdNurybNienDKVDtUu/j2ql0PG5d1y6q8NeKut
         PwrgZbQX3ZIArq+UwbqLtgTim8QtbDFKWjCv197wlqSVYm4scp9DviTKzDsUPHqbvarM
         WWWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332488; x=1796937288;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pKtc+JxIr7ZyqFHqENXYHKMpinXU2qgme83+EohG3F0=;
        b=hvXO7unjkpNN+FmH+cq75fAwdleNLTkOTgECUsIMQnSjf7lrwJUBidQyHv4GrUcmbL
         M5GsMKF759O5uplxaM9mygo9tAkjdPUZPmKrW/ivkDRDSoqipIKrv8ef9j4YdyM72hs5
         tL4HHQJ0YGzzWizu80aL0Z80pEfvMmoGW0g++JXKUS7xAr0+1YKOEBNHwhGVSsb2QDEc
         2J/hWUwQ93V7Gb/tA2TiGzVd1P0TlOF6ZM1fXv2qS7EbD54Yzvr3lKS13lVloWFKglJ+
         aF4Tk/A6T6GuHFR4oNxJRlFODUWCgSXhWjuXoDp/gAQ67H8DSMGhhH1ot/7n+KxALm4d
         EfbA==
X-Forwarded-Encrypted: i=1; AL+hErH4Ry7LlNxTFl2xFeGudp6vQWb+gjA2X24qtqkcqL077Yfr2KEtu+rm+a4RgE6EUOZ0pbV7WSaLZVjz@vger.kernel.org
X-Gm-Message-State: APuU4Z/w0dCgMKmraqldQhFrFfyHvSYZQ4iRhJc6d4+hwPxR00ARlnXe
	iVjLYkRagb8Raf4pkx5ljZn5KqEU1zdfZ9pOC5IOD7+rdU92p26OPu8xvWgvFdQXy3LGjbpF3Zp
	mRS4o8a7ShOZZHF8dU5hTCbI93UdMDv5xRYdyOdzh
X-Gm-Gg: AZFdTZeltUPzpIF+kE/6Y5V0bG0GSITCvqAiXTd0JgnnRUkURqCgbL47gBapMSK4EVG
	sWujxbGKf4FCUy/Do+MgibmQqP9RMbN/9Mcenz1ZT29E/xRXg4+eyq5g88wbMkAlV0sRe7Lqn+s
	zAUnjCVkq0EPZZonVhXeOQ910R0isFP2IJajWdDkCpxOp5SFBGK/YjFmE4dzD9Uc6FByIDo+G5I
	CA60TuwsahOfPWcYNauPvpNOGiXUMN1sKXnTA04VlQW8EkI2/mODjT8fTDR3kTrwbV914E2Im4c
	bFojd1MoWVElOgTeEOY1atQPhCNx7V5AFz8k0nu9gwLlxnXvq35USYAWuNPobOZAUIAlvSTBMUA
	7UbOmkc4sZj5KFUBGRjDl+4cTVk+7xDF1aNBgs3wu+Ww7zt+C+OUqELG5mSF54a2EhVTYc0fiab
	cPr8MIOnA3IyaAH8GMYY3g3maXHhLE3m9g+w==
X-Received: by 2002:a05:622a:2487:b0:55e:36fa:2730 with SMTP id
 d75a77b69052e-55e36fa283bmr112611cf.31.1796332487908; Thu, 03 Dec 2026
 13:14:47 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120002311.394649-1-digonzal@google.com> <20261120002311.394649-3-digonzal@google.com>
 <aw2Gvmpwj90pM5Rm@google.com>
In-Reply-To: <aw2Gvmpwj90pM5Rm@google.com>
From: Danny Gonzalez <digonzal@google.com>
Date: Thu, 3 Dec 2026 13:14:37 -0800
X-Gm-Features: Aa3M54oYaoWIPf3ALja6ujm5RZNljFI3h-PeEJI-9M_b-pIkxl8iWh5ucc6627A
Message-ID: <CAH1CuA86jWbK+ZOX3TJHBc0jVew+Je4Pws2ZDtLofP9qQ9_=DA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] PCI/ATS: Disable ATS when ACS TB is set upstream
To: Pranjal Shrivastava <praan@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Jason Gunthorpe <jgg@nvidia.com>, Nicolin Chen <nicolinc@nvidia.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Kevin Tian <kevin.tian@intel.com>, decot@google.com, 
	sheenamo@google.com, linux-pci@vger.kernel.org, iommu@lists.linux.dev, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:23=E2=80=AFAM Pranjal Shrivastava <praan@google.c=
om> wrote:
>
> On Fri, Nov 20, 2026 at 12:23:11AM +0000, Danny Gonzalez wrote:
>
> Hi Danny,
>
> > Enabling ATS allows an endpoint to cache translations and initiate DMA
> > requests with Translated addresses, which an upstream bridge with ACS
> > Translation Blocking (PCI_ACS_TB) set will block as ACS Violations.
> > Because pci_enable_acs() preserves existing PCI_ACS_CTRL bits (e.g., fr=
om
> > firmware, a kexec kernel, or "pci=3Dconfig_acs=3D") without relaxing th=
em,
> > PCI_ACS_TB may remain set on upstream bridges.
> >
> > Update pci_ats_supported() to walk upstream bridges and return false if
> > any bridge has PCI_ACS_TB set, leaving the endpoint to use Untranslated
> > addresses. Ignore bridges whose config read fails or returns an error
> > response (PCI_POSSIBLE_ERROR()) so inaccessible bridges are not treated
> > as having PCI_ACS_TB set.
>
> As for this approach, could this be a one-time decision instead of a
> config read on every call? E.g. evaluate the upstream TB state once the
> endpoint is set up for DMA (after its bridges' ACS has been configured)
> and record it in a separate pci_dev flag, like the no_ats bit in David's
> quirk patch [1], rather than touching ats_cap, which is still needed to
> disable and save/restore ATS.
>
> I realize that's close to what v2 did from pci_dma_configure(), but
> callers already assume pci_ats_supported() doesn't change:
>
>  - arm-smmu-v3 sizes master->build_invs from it at probe but re-checks
>    it on every attach, so a false -> true flip (which ignoring read
>    errors now allows) makes arm_smmu_master_build_invs() hit
>    WARN_ON(num_invs >=3D max_invs) and the attach fails.
>
>  - vt-d, AMD and arm-smmu-v3 decide to use ATS before they enable it,
>    and WARN_ON(pci_enable_ats()) on the assumption that it can't fail.
>    pci_enable_ats() re-checks pci_ats_supported(), so a true -> false
>    flip in between trips those WARNs. My WARN_ON in pci_prepare_ats()
>    makes the same assumption [2]
>

Hello,

Yes, I think that would be similar to the v2 patch I sent out earlier.
I moved the check into pci_ats_supported() in v3 because of v2
feedback that adding a separate hook in pci_dma_configure() made the
control flow harder to understand for pci_ats_supported(). I do think
adding a separate pci_dev flag could help make the control flow easier
to understand instead of clearing ats_cap as I was doing before. I can
look at adding the flag as it does seem to simplify things overall.


> > Tested by booting a machine with an endpoint advertising the ATS Capabi=
lity
> > behind a Root Port with PCI_ACS_TB set; verified ATS is disabled and th=
e
> > system boots cleanly.
> >
> > Signed-off-by: Danny Gonzalez <digonzal@google.com>
> > ---
> >
> > v3:
> >  - Move the upstream ACS TB check back into pci_ats_supported(),
> >    dropping pci_ats_check_acs() and changes to pci-driver.c and pci.h
> >  - Read PCI_ACS_CTRL directly and check the return value and
> >    PCI_POSSIBLE_ERROR() so inaccessible bridges are not treated as
> >    having PCI_ACS_TB set
> >  - Remove the pci_warn_once() logging and separate helper function
> >
> > v2 (based on sashiko review):
> >  - Move the upstream ACS TB check from pci_ats_supported() into
> >    pci_ats_check_acs() called after pci_enable_acs()
> >  - Use pci_acs_enabled() instead of reading PCI_ACS_CTRL directly
> >
> >  drivers/pci/ats.c | 19 +++++++++++++++++++
> >  1 file changed, 19 insertions(+)
> >
> > diff --git a/drivers/pci/ats.c b/drivers/pci/ats.c
> > index 9cb23780093d..e3c78a575800 100644
> > --- a/drivers/pci/ats.c
> > +++ b/drivers/pci/ats.c
> > @@ -40,12 +40,31 @@ void pci_ats_init(struct pci_dev *dev)
> >   */
> >  bool pci_ats_supported(struct pci_dev *dev)
> >  {
> > +     struct pci_dev *bridge;
> > +
> >       if (!dev->ats_cap || dev->untrusted)
> >               return false;
> >
> >       if (dev->is_virtfn)
> >               return pci_ats_supported(pci_physfn(dev));
> >
> > +     /* Do not allow ATS if any upstream bridge blocks translation */
> > +     for (bridge =3D pci_upstream_bridge(dev); bridge;
> > +          bridge =3D pci_upstream_bridge(bridge)) {
>
> IIRC, Leon's patch [3] has a similar walk for P2P routes in p2pdma.c
> (see pci_p2pdma_path_blocks_translation()) which also handles the Intel
> SPT/UPT root ports' nonstandard ACS Control that a plain
> acs_cap + PCI_ACS_CTRL read misses. I think we could lift out the common
> logic and use it at both places?
>

Makes sense, I can work on adding a shared helper that also handles
the Intel SPT/UPT PCH root ports. I don't think the patch mentioned
has been merged into mainline yet so I don't think it is possible yet
for me to update the logic in pci_p2pdma_path_blocks_translation()
though.

Thanks,
Danny




> > +             u16 ctrl;
> > +             int ret;
> > +
> > +             if (!bridge->acs_cap)
> > +                     continue;
> > +             ret =3D pci_read_config_word(bridge,
> > +                                        bridge->acs_cap + PCI_ACS_CTRL=
,
> > +                                        &ctrl);
> > +             if (ret || PCI_POSSIBLE_ERROR(ctrl))
> > +                     continue;
> > +             if (ctrl & PCI_ACS_TB)
> > +                     return false;
> > +     }
> > +
> >       return true;
> >  }
> >  EXPORT_SYMBOL_GPL(pci_ats_supported);
> > --
> > 2.56.1.708.g77570a6a1d-goog
> >
>
> Thanks,
> Praan
>
> [1] https://lore.kernel.org/all/20261110003353.1824793-1-dmatlack@google.=
com/
> [2] https://lore.kernel.org/all/20261001233338.918408-2-praan@google.com/
> [3] https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=
=3Dnext&id=3D9469bccaa3526dc3896cd59d4f25093fa1ae9a65
