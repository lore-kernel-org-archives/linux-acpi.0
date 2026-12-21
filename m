Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797820549;
	b=3fDdRmx7sWulR+nburTV0InHdEJbkGE+0Y4ChbECV11DxJakCDGGHsFInZY2HVi1wWxq
	 lHqhLYPjDKk7Xc0ocmuuuFTLZbMx25N/LJtGHHYAL22VnrK5LGPl/FFwyOLm5egkcgfrx
	 OdffE4+kn+YtglDiP0xmsw/uZtESAT6g5W7Qkk+SitTRfYfWkkFMmWf00ozH+AMYnfsBS
	 +vKmWjBYg2XrnO8S3Hx+ILn3zr/8dzBv/jlSy/ba0reFHi0CRYsrKnlPqb4DJt5b9qhgL
	 tCsDqOQUK3nZtHadb+Fd9c4ZE/1aSij6s5H9qg/f0M3ksSEIKFB8DyL7aL94k82HMDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rc1JbGkHotFo1QYLVmTvf/6B9qJBCsQ0eQfuccjkfpk=;
	b=qFvkH2ffTkY4zdWpy/DEHYM39i5xoJnFHW6HjhXH/cF6y7toOKkkw35D3cFp/2MiGuT9
	 RCoflHKJoX5HH7pcAzQ058gZud39+7T4PX5U8N9q0gugXG6MShCIEa1VBput0l1MqhMZ5
	 CbZWGWlYHtNaVSc6ZawXl9r6FMF/CMQXYiMvVVwshZznl2u/qjftRM/M7eT29VuyZPTsL
	 /IVG16ejpZJJcPUNl5TqyODL9b6R5Y5MfPhL5Rs+gNhIk0ba3UdqbuVsHSkl2OQlWy+/i
	 92wDCDbNANv37xyIF7r1i4e21HDVOYVMo3D9TeyBna3AIcy3z1uzVYbsYrxzvm8jW0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bRDjCwEs;
	arc=fail smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDA6606A332
	for <linux-acpi@vger.kernel.org>; Mon, 21 Dec 2026 02:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDA6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bRDjCwEs
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-866154e7ca4so1652055a34.0
        for <linux-acpi@vger.kernel.org>; Sun, 20 Dec 2026 18:35:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797820548; cv=none;
        d=google.com; s=arc-20260327;
        b=SNu16hrCdaPDGtsborsf1t+bFTpHcAm6oba+u7GbUzVeSr0PV+qGA8nvpKRaTSETEA
         0mrOMHxxwkqyaRFeraiI4N9M4ofGg78SqoO+f9mfLxJ8QLTCMIEiMpoo6SM2wAUBMzBk
         LRp3cnr2gErZ/INUsrJ69uuLRmisGNKjYhn1J/gk9DythHtGC/lTzo3/tjeJgIJhndQ8
         lama/F6OihbrsCdXeGjHNHwkRMp/2h9ocDFjiW8AF7+CceZtCo+ikWLY9p/Wh7wW9LhD
         6rCOUVHjTtulDHDDxsyKOMEC219pXaiXG3RsVA77+SWrrQHkb+I6cc0MUApUNzEpwFtB
         popg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rc1JbGkHotFo1QYLVmTvf/6B9qJBCsQ0eQfuccjkfpk=;
        fh=stiMG7GPiNdzzmelI0GsG9yK1NzyIhpRbafF6N73nnk=;
        b=P1KRifPdZfHKgqyrk6WccswvwY0GIAfMEsYgahruh5rwVMF/sDO+rv2Sd9jtx0UsIO
         k+sDgfOxBfjQBPI6NavrSEW01a8OlEKtONEoXjlxUpwmerpT/yhlbVQJM1tQoPU2wTo/
         q5Ay2RMxBVkP9p0XUJ10sNTtwSjczKAGcQOO6+Agk05p3qcFie0pFas6HjbPVVHPbDWE
         x8sz8AMv2jR/aCyiw+jXJgFdsBUEWdQoOumvjYav8bO4JHz9TzCon9aMCpe8WwpL4QI4
         YKM8IadykVKmWAPFCFSn0LXzPEQWQyUWV1ohLggf8C78Wgr5qTHrK2swDo+kL68mw8V9
         bC+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797820548; x=1798425348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rc1JbGkHotFo1QYLVmTvf/6B9qJBCsQ0eQfuccjkfpk=;
        b=bRDjCwEsKXyN8XEStZyxwpL7LwS8r6CBEfW4obTWX4077VEzL0c6NUF3FAEaBPf7VO
         fs52j7VgEfEjq83uOeIuoNbsc4R62UL8oq4sa1fAgiKbb23DCDfjv5m9d75s2b8IKSBT
         /d4GUhn42Y8RH2nEOZUXyiBEvNvOtnqBQ7yA+koztf+LWI8tGLnDRIdNuFfEcnkOAzEh
         VP07BN95bki85D49nLYNUNfLHsCwFkitnv7ha9RemoTjum2kxOPCIh3EBbNeTg1M/nEL
         oR/X9OTb7sn2tbpfuw+sQqmdGeGxiNUg866jPdhgRwV6e0l3AV/ew8xNAqF2lAp37pVH
         Z/1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797820548; x=1798425348;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rc1JbGkHotFo1QYLVmTvf/6B9qJBCsQ0eQfuccjkfpk=;
        b=f8lZogQGQvRSuT0WjDStsJjOVsn/FSuoDCnDxLzU++VlKMqVv7h8QZOjpRBjKhVtYC
         ZuZ2Jp63cGi1zIDdE9VvV/+xKiRsHiaC4s4G7UobP7s0XK5ORgvHispgrC2oxyKAk/R6
         oU3vHXv6CAzLBxyT4dgeNcsPUiFv/a2BR/Qy62LUdsgiR0wPWSXUGo1KGwBXjlVvVug8
         5ZeoYCg91fmu/sAAo89NtQr4qwhjPUpGEKEkzt83VZcVzzNX9/xyZmCtd76mO/F1TwSg
         sTJBwXM49ybHrI54A4ZHaxlN8WaffOWxLhkrIhmcdb0iRvlzN+VXpBLTx3LF5xwfo+Gd
         t2MQ==
X-Forwarded-Encrypted: i=1; AL+hErHRS65odFvmCvxJ54Rnhc+cTdNLWUKh0sIbDq9fNxyCbX1c6H0+stUk6wUbmLSXHhBVJDJ08wmtisiZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEsHNdZsgDvFgxM/nNhi16jXeCwMmpizohMmOIC3uOfi3TB7WAh
	K6Eqb/vRUUjoesWftywglld5X7e9ehX8ZKNDy00fdhETFB3B+t25ULsIgoWo3wh0xXJ+4XPUeNd
	9z3G7UpeOs8mYBjhCWHnJSAH0QnCkdEklqIUO95P6BA==
X-Gm-Gg: AZFdTZdyyspgg6TXyaDAYcW2E4k6t89Y3fFrai/jcpbFaGf7Y1j087Vkra7MNI7m8AR
	b49ocCHzCTCkfkrahmgCG14lccPg0i3tYs013zZ2qiqbCHNiLrEKwTfXSESsKyQBO81UQ0IDZL8
	QjELK6p2YxVKQRDGieiVcqmHZAzKpS5qE2xiqmwwiTS25HpZ9eLpiHGLKGiIsYDupzE9dE587sP
	9HYfgyIb/2tStxfQAEwEwJw9XXkmwLwG9juLd3UBJLem/vcRjD3swEpiYr6/WyrRr6SyNO0PwmY
	flfOURVjAMShYMzKXj1aec53FEyg7iqi95lOWUORorC2B2qbmuR4OpXlVLDQRffU8Mld9DWv8kd
	yADNf4OgWnTud+dp29AVprY3MHrJeQMP1FAPlX76ZbWojyjf+dGsYhArb/NV3E1RO
X-Received: by 2002:a05:6830:310a:b0:866:723e:356a with SMTP id
 46e09a7af769-866723e408emr15403a34.24.1797820547546; Sun, 20 Dec 2026
 18:35:47 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-acpi-rqsc-v1-0-381ce645751e@kernel.org>
 <20261117-acpi-rqsc-v1-2-381ce645751e@kernel.org> <CAEEQ3w=C=kY4k+m5GTGDYFw6u6H5cLM7t_-E4R9aYhbytD2SJg@mail.gmail.com>
 <aybhoC6MfQpqwMP0@x1>
In-Reply-To: <aybhoC6MfQpqwMP0@x1>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 21 Dec 2026 10:35:35 +0800
X-Gm-Features: Aa3M54ogzHENENPbw35k-GWIKymJwDWmLcnAl8tRF7zBsRFSPzGBguFFCyepK1U
Message-ID: <CAEEQ3wnvyObfg6qSOkXAeD5YEz8L31phxngfuKz8Cju175nt3w@mail.gmail.com>
Subject: Re: [External] Re: [PATCH 2/3] ACPI: RISC-V: Enumerate CBQRI
 controllers from the RQSC table
To: Drew Fustini <fustini@kernel.org>
Cc: Sunil V L <sunilvl@oss.qualcomm.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Atish Patra <atish.patra@linux.dev>, Anup Patel <anup.patel@oss.qualcomm.com>, 
	Chen Pei <cp0613@linux.alibaba.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	=?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>, 
	Zeng Heng <zengheng@picoheart.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>, 
	Tony Luck <tony.luck@intel.com>, Adrien Ricciardi <aricciardi@baylibre.com>, 
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, 
	Gong Shuai <gong.shuai@sanechips.com.cn>, Gong Shuai <gsh517@gmail.com>, 
	Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
	=?UTF-8?Q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>, 
	Samuel Holland <samuel.holland@sifive.com>, guo.wenjia23@zte.com.cn, 
	liu.qingtao2@zte.com.cn, Dave Martin <Dave.Martin@arm.com>, 
	Babu Moger <babu.moger@amd.com>, Fenghua Yu <fenghuay@nvidia.com>, 
	Peter Newman <peternewman@google.com>, Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, 
	Jonathan Cameron <jic23@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, linux-acpi@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Drew,

On Sun, Dec 20, 2026 at 3:57=E2=80=AFAM Drew Fustini <fustini@kernel.org> w=
rote:
>
> On Thu, Dec 03, 2026 at 11:51:12AM +0800, yunhui cui wrote:
> > Hi Drew,
> >
> > On Wed, Nov 18, 2026 at 6:11=E2=80=AFAM Drew Fustini (Tenstorrent)
> > <fustini@kernel.org> wrote:
> > >
> > > Walk the RQSC table at ACPI init and create a platform device for eac=
h
> > > CBQRI controller, so one platform driver can serve device tree and AC=
PI
> > > systems. Nothing selects ACPI_RQSC until the CBQRI driver can bind to
> > > these devices.
> [..]
> > > +static struct platform_device * __init
> > > +rqsc_add_device(unsigned int idx, const struct acpi_rqsc_controller =
*ctrl,
> > > +               const struct acpi_rqsc_resource *res)
> > > +{
> > > +       bool is_cc =3D ctrl->type =3D=3D ACPI_RQSC_CONTROLLER_TYPE_CA=
PACITY;
> > > +       struct platform_device *pdev __free(platform_device_put) =3D
> > > +               platform_device_alloc(is_cc ? "cbqri-capacity" : "cbq=
ri-bandwidth",
> > > +                                     idx);
> > > +       phys_addr_t addr =3D ctrl->address.address;
> > > +       /* The GAS carries no length, so claim up to the end of the p=
age. */
> > > +       struct resource mem =3D DEFINE_RES_MEM(addr, PAGE_SIZE - offs=
et_in_page(addr));
> >
> > In the QEMU test shown in the cover letter, the controller base
> > addresses are page-aligned and lie in separate pages, so the resources
> > do not overlap. However, if two non-overlapping 48-byte register blocks
> > are located at 0x4820000 and 0x4820040, their resources would both exte=
nd
> > to 0x4820fff, causing one controller's probe to fail with -EBUSY when
> > requesting the MMIO region.
>
> Thanks for reviewing and sorry for the delay in my reply. You make a
> good point that it is wrong to claim the remainder of the page.
>
> > Since RQSC provides the base address but does not define the MMIO size,
> > could we first request and map the fixed 8-byte cc_capabilities registe=
r
> > to read NCBLKS, then release the temporary mapping and reservation,
> > update the platform resource, and request/map the calculated register
> > span?
> >
> > For a capacity controller, cc_block_mask starts at offset 0x20 and its
> > size is roundup(NCBLKS, 64) / 8 bytes. With cc_cunits following it, the
> > span can be calculated as:
> >
> > span =3D 0x20 + roundup(NCBLKS, 64) / 8 + 8;
> >
> > This would make the MMIO resource follow the CBQRI register layout
> > without depending on the kernel page boundary.
>
> Your calculation looks correct but I think a fixed size is enough for
> now.
>
> cbqri_probe_cc() rejects a capacity controller with NCBLKS > 32 because
> resctrl uses a u32 for the cache bitmask. I think changing that would
> need a separate effort and probably real silicon to justify the changes.
>
> With NCBLKS <=3D 32, cc_block_mask is 8 bytes, and your formula gives 48.
> I will change rqsc_add_device() to size the resource to 48 bytes for a
> capacity controller and 40 bytes for a bandwidth controller.

Sounds good. Fixed 48/40 bytes is fine given NCBLKS <=3D 32.

Thanks,
Yunhui

>
> Thanks,
> Drew
>
