Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798630904;
	b=VKZNBzWQH7PiD+VmS9WmtZh/XqYXEo4b7d/dWPWEyDsQQW98qu5i4tutYtcDxC+rj1xU
	 gCIQjfIqrFG0pblmwlQ7qJ5q0/3oCh5slgMNK15unNXkM2nUB8nh6oPXM/O985izPEtKt
	 7rNqBnH5vNxMEs+87V91+h0y95KqFNOZ7r6dMMlBtNo7HXt2cXYyeLD9e4M39B0AOl+mi
	 HjCufShtGftj0Tzr9eA1+FvHgYMEYi7hcVBiI8+qTxCdj9K/KHtsfRKpebC1vrxR8QG1q
	 g88JZqNKQt55e390PdhLXWpd1A0U/4qhaBChWoo1O9cF7FvOQf+ql63iNdOvGoA8SOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7zyE0NT+cVr5WX+7HCXZsvoQoANDYVu2X/Dr8/94iTg=;
	b=e2d1e3yaX4+heuTpcSDk08/gohrhkkP6OHGGyOnoo2BwWRZJw/9jniz2b2kB8G9sT9zt
	 VaeDp8S2OpTuYeJVAojDz6l6zHp1cNGJT6M4rq/EZVPj0ZdRLJ8ol+Dl92oxWaHSiR3mb
	 F7MkfKp3uEtsbAPv94NJOTBOhSgh/YB9/HxyHWS3p8wZJUIA9gJoc349hb5eZiNVkBiwh
	 5LnG/JqvkCpTQ4NeJ/ZLajzDg7NRguodrpCX18sc11sZJ49cu9cTaYfz/F6pqfGXWtoIq
	 PeLEwSZYULCoJ1ofK6l07lBfUdbIkwce8h93vMeujJEyUYNpRX9PKUhuMtFfCsviGQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkRRCqgR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7B8606A682
	for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 11:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7B8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkRRCqgR
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9a35c189ec1so3952438241.0
        for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 03:41:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798630903; cv=none;
        d=google.com; s=arc-20260327;
        b=Dk9rzRZi+o58Vtcv/KgLPcTqnECHS/+/dGi+na+LnV5V9825EKkh9RTgorEAXh3p/f
         5Bnc4JnZO5o+k8WJrtG7EEdU9vD4XoydFhVg2+s/Piio5EDQgJwfQlkpUHUJoGf7wnDh
         d1ZElKPULscgI3axyu71oBk3Q7CTOlkBeR9n//Bz4QdUA71jVj4awo9jmCZaP/f816eS
         HQxPAqIQyNBp2o6NTz27Ii/tURXvoTWLT3dCzDWRSLfkgGbmI4Jvzgdxs3NXiPK5uZ0U
         4sNVg5wb3cpJRrPmb7Pt4BFv8WNbX7X2cOVFWl39A/580UQfbZp3tL/HtifcS0ApVx57
         3O+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=7zyE0NT+cVr5WX+7HCXZsvoQoANDYVu2X/Dr8/94iTg=;
        fh=uF1KFDYl68VRWcpfJjFleU2XLcG1Ua2xaiwh/d1hdig=;
        b=lLpOQvJQUgAs3J4/LQ1t0SyBCXi3YOSyGGR9U5zJLJzIJFaEra9PKS9MXluQKN06xw
         /jHc0lCY/e7yoSHosvP1Fb50oIFIgWrpXDeb8jk3Q7yL5HS1nYDk2TPKe2cP8oq9aogP
         726rcZ8ZaCq0UF2Nca7hfJiSaj2O/+Wr4Y2deOAelKVLddARuuZuHXuL4JQb47UscDWm
         qTUCD/470FnqslO6C1RbHQqiazRZtSyVmCl3AkmzdvAvRe3ZHPBsTllSGnTzpT/C8hY/
         x2UsfeSVIYzvTDlugl2URK3JBbm/5OXejJsC7i64Tfdi9rfeqA3LKlUBckewqLQE+3bT
         wLMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630903; x=1799235703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7zyE0NT+cVr5WX+7HCXZsvoQoANDYVu2X/Dr8/94iTg=;
        b=AkRRCqgRpVOyKA8tN5AOyjEvXh8XVQWSFvk9F08D1qED3zIF3ebkVgAu+utXKKXAlz
         EqiHZNrXV2hKWodJolyuj8nQgyiFnY31lBOgxTIgHQd2pQX2zsGwsigexSzQLeiDbixS
         p6109mk8uKlkUNjPWEt/1Ee+T6mkempXEGFhVYFHZSTH/MMLL4tPWp4Z6j1I7mbjVuCe
         0/VPefM6ykR1+j2tGuiqajh3ZmUFCI4XrhomRfFEDMesMRv8OEN2H/JeyPydLr2XSu7O
         +RCPlLV4/8LBXC6n+cB75q2JIitIXNGj5Xyg/zcMIeqr0LEtinS7J8KqHkDQuEoaNgU2
         4qsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630903; x=1799235703;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zyE0NT+cVr5WX+7HCXZsvoQoANDYVu2X/Dr8/94iTg=;
        b=jbY5t6FNgA5BGKy/AAhAxouEF6HbaGr0vaaYMGn+8hiEetNBXHumrCQF15S815xeUQ
         ODaQEcOXxAVAvhSnnGdfTnx+ZW0Y3WEfId6d69/Zg258DUPG9dZ4HRixV9hlb7oey/bv
         asmHwPNREgVoPPVIVqnWeh5am839TW70YUyjDiErJuNIt6T1Xex/qtLYGBXiVHfKvQOn
         g0zKljPLVCO5TH6cGUZKhmTfVvW7F3Ud+fdIZ4KItc+YvLLtdfw5VyqQ6CVUCbqDjlTM
         cJGiUFOSmKnMQ3rQnMWAfLqrFFTCqdU+ofWuqsHwJ8FfDqng1SIrdyly9vTvUDL5mx1y
         wcZQ==
X-Forwarded-Encrypted: i=1; AL+hErGxnELwZAqYHjGcKk27GmroO6DPlsOLFIvmfbruaDjp03WrQ9vgEXjH6OQ6BbgZxCJVOZdSchJTU+cA@vger.kernel.org
X-Gm-Message-State: AB4q+uFZRlmBgo0+MmTwt+EBGHxrhK7n6SThRrpVqUr8bdSIM/hLlzbS
	LNNuzRO7DPAaoGcOTLE7qS5v2Kbfo7ZOambFT28S+u3Uesj39u9XlLrL/1y4uwDV+uWOouQbe1M
	rCFGooy+SFrjPsLIcutbiZDPgD7a9Pfg=
X-Gm-Gg: AZFdTZfW3h355qFePTrTMYRQofpLscGo0GmyDiuB8KdzV2TuMAV57OngEjSW9NKGk+W
	aLOOQ2PRqWnkqPFOcvIk71oQzaHKRmgYskfFTds3dn49SjpVj5x3g4I45bC3tGsWRw0e/EqDMzr
	d3T/b2oz3h8KPNSX+kb8U3CMWYh4KvNgLFP8oxEZxYl/EvZ7KYgWmDKLdf6Nk8HaAJ8FO5khtYx
	0Z61wjIX+ACihYjTAhjjP8Pl817I6jWh26hH6IKEkaOBqiDP4FcefdUt7IdL15KUVBHEQfGuPLF
	NOWe53GiDKui73gnr3p1Bt6LZzH/KxPZXQB7nLjGx1PeP0f5xHY7IErgOAmF/6H/TnTsTpSZHVZ
	rB3lKxhmoYERskvskMA1aQqQhcpue4fx5utgth1taNjb2LNFABaw9muxPir8qTbYWeyTvmCa4I4
	cWCoQqdtSlMhF2np9qzeH8G5g44NrujBo5mibGUSt4I+eb5grwU+Zjg57pZQ==
X-Received: by 2002:a05:6102:6444:b0:7db:1e51:2732 with SMTP id
 ada2fe7eead31-7ddc00a9852mr8066312137.27.1798630903181; Wed, 30 Dec 2026
 03:41:43 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 30 Dec 2026 03:41:42 -0800
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
In-Reply-To: <a1cefdbb-e569-8a53-59d6-033046a884f6@linux.intel.com>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-7-mauriziocasciano7@gmail.com> <a1cefdbb-e569-8a53-59d6-033046a884f6@linux.intel.com>
Date: Wed, 30 Dec 2026 03:41:42 -0800
X-Gm-Features: Aa3M54orNHBmDZwb3o4k55QVspKorn-pzY0iPqFmlp5cH9vkB33Tub6cJLGeLt0
Message-ID: <CAO7O_xiCNcSV_2xtG=SLiEp8a-wWjs=oMcX7=9_yDPruGdaiew@mail.gmail.com>
Subject: Re: [PATCH v9 2/3] ACPI: x86: Skip DRV2604 enumeration on Lenovo Yoga
 Book X91
To: ilpo.jarvinen@linux.intel.com
Cc: Hans de Goede <hansg@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, linux-acpi@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org, lenb@kernel.org, i@rong.moe, 
	dmitry.torokhov@gmail.com, jekhor@gmail.com, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, bartosz.golaszewski@oss.qualcomm.com, 
	dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ilpo,

> Hardcoding these into an if condition doesn't seem the greatest idea.

Agreed. I propose using a dedicated DMI table with exact matches for
the X91F and X91L, storing the HID to skip in driver_data.

That would keep the model names and HID out of the helper and skip
only DRV2604 on those two models, leaving all other ACPI I2C clients
alone.

Would that address your concern?

With Best Regards,
Maurizio Casciano

On Wed, 30 Dec 2026 13:24:37 +0200, Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
> On Wed, 30 Dec 2026, Maurizio Casciano wrote:
>
> > The two keyboard actuators on the Yoga Book YB1-X91F/L lack the
> > properties needed by drv260x. The driver fails to probe the ACPI
> > clients because the mode is missing.
> >
> > Leave the I2C addresses free for x86-android-tablets to register
> > clients with the board properties. Skip only DRV2604 I2C enumeration
> > on these two models when tablet support is enabled. The X91L firmware
> > has empty _PS0 and _PS3 methods and no actuator power resources.
> >
> > Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> > Link: https://lore.kernel.org/r/aae33d9b86ed44c6147cc178167e2459@gmail.=
com/
> > Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> > ---
> >
> > I asked OpenAI Codex to simplify the board changes following review,
> > verify firmware assumptions and test in KVM and on an X91L. It
> > helped write the code, tests and descriptions and analyze traces.
> >
> >  drivers/acpi/x86/utils.c | 6 ++++++
> >  1 file changed, 6 insertions(+)
> >
> > diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
> > index b6ef5dfb662a6..183028a657851 100644
> > --- a/drivers/acpi/x86/utils.c
> > +++ b/drivers/acpi/x86/utils.c
> > @@ -478,6 +478,12 @@ bool acpi_quirk_skip_i2c_client_enumeration(struct=
 acpi_device *adev)
> >  	const struct dmi_system_id *dmi_id;
> >  	long quirks;
> >
> > +	/* x86-android-tablets supplies the missing actuator properties. */
> > +	if (acpi_dev_hid_match(adev, "DRV2604") &&
> > +	    (dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91F") ||
> > +	     dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91L")))
> > +		return true;
> > +
>
> Hardcoding these into an if condition doesn't seem the greatest idea.
>
> >  	dmi_id =3D dmi_first_match(acpi_quirk_skip_dmi_ids);
> >  	if (!dmi_id)
> >  		return false;
> >
>
> --
>  i.
