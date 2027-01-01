Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835442;
	b=dI/ElhwanThb2ZNMBN2JIxuy6/AbAUsAvOs/3yQazjs5HCPMZl/jw5f9l+TpqZHhd15d
	 jTl+4fwi7oK5WL1VEj1oI70mp7nGqSFmGcKt5PnHVQAdPP+nqi3v2NeXfvbqaf+gHEESN
	 vcbaxu8TohZhHTkLpkwcxpMDWTYxj++W8nJbgIgl0hgJXBqYi8VnNRxzmLYvUczGiYls9
	 01GH/Z9ry87sz6oBOZn5FIwZ9FpiEEuzD0DbOgXnu4LBIMzYN1QrYaTN7nt3RufCjMS43
	 rhYSwn0AwHqALiokqIKVjmDzGb2M5id1LTY4bngWPSnCvZoVkF7by5cHvtMm9zb1SDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Yay1QOWBsD3UrjnO2k+AnloDVEgE8QHlPqqE/sjH6P4=;
	b=k+uWC+8HDZBxLF1hir5gqF33U8FPE6Vj/Q09OI3KuYEv/mr39NQMVNftyVV5cRTpOfwL
	 PyYWgafHHdj75+XoDBy2UpUHUY5hfER/cXizCJ0fFHEUs1VO/K9usTFNWn7bYTtea+qqo
	 gNHN+jzl3tgW3qOtHbof2v8pB2zdsMcuKN+9OYlpuGWZKIiJgZm/T57hUy6DwbNKKmZhn
	 fSnW259fBrbjG7J6QorXvZtkZ3PKBP0Az0akXqSWEjaEpBOWXAlbOB7wbdZTrNerkceFE
	 sEL12gtEPyWqPm9+6wJDOw6jVf3DjPvYZcH2ieB3LLICncvxz0nypQnof/9Le9DF82A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYNpw8zD;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80235606A683
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 20:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80235606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYNpw8zD
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c59f8a10782so1032344066b.2
        for <linux-acpi@vger.kernel.org>; Fri, 01 Jan 2027 12:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798835441; x=1799440241; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yay1QOWBsD3UrjnO2k+AnloDVEgE8QHlPqqE/sjH6P4=;
        b=jYNpw8zD0lZqwCrpWkN4Y2USCOcGSsB9ykKXVle5GqoWh1hiEtN4HY+AtUGXK7EcwQ
         s5TsQbQyphQDIvCRgN2EYSpzBIBTL1f2pX+zK5f9coNDl1Q34Rz0n5acD/h2tMpDM5qc
         SnsPw3ZSvILA/6ZkXoIHSTaDtCQE3iW2tp2OFyaerXcvb/jDuyAD9hhCcSQRq3MdF7co
         MZGTSwSqALZpbFsJdP7zlGC4EPlZ7EOimTkLDmn3aNVVRaXcxB4GnadsvOEUajnTd+Al
         mC5d4B2AfO5SAwGSu3SEgaBfBnxUQdRdtc2C8nTbViKKs8RPQWKrJCbZIBuj3/uNZLEE
         QPkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798835441; x=1799440241;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yay1QOWBsD3UrjnO2k+AnloDVEgE8QHlPqqE/sjH6P4=;
        b=BNevTFzp+H/UTI4aSBKg+XwS+rqR6NbFbWSlsGyYUIW68NXV7iiSSZ0wr5Bw4nrlmQ
         SbBhDrnOqCUKYzBXFrSlh96tNAKWK4Pk4Iu3H1SWYjz/h3AMo3FZCLE8sK0K8dYrDdmT
         QJXMXTm5WN5SEeQORap/xBUre5a4+V79WdwqpBC4mZGuCffIjFzzu9iQ1+P/HZ5xkfQQ
         ZPSca1e6S/0KAtsF6yBrgrGwx1chE3rqzCOzDJH2M4sLvv2GQvS/Vrlghyzn/L9XRSmy
         zt/Xmt2SwvunywszmM0wX1NEU/sOQsShIak5uoL8h2dhMtFiOKtn97Kw9p86VZ8LwyIU
         YUMA==
X-Forwarded-Encrypted: i=1; AL+hErHjUYukuiUZCsHpKosGn3mmPYDEHwXix/H6uHM26agRCHgsDvyKlJvtA1T3vqg/R2qEpeU43W0WIimM@vger.kernel.org
X-Gm-Message-State: AB4q+uGTdMeAmR67P2ThWhz0WHi7hhC48iadp4RKIxh68OmruokFPPAz
	fxukczx0O0fojgPXrLHZ49bZY/JsoOAYGo8RudP1tc7CtqT4g9EqYj8E
X-Gm-Gg: AZFdTZcFOhpA7bmNyni1AVx0fIrPzIW/P3LwTHqUfimJfsCN99tYIV1nGb2L+Zathvw
	9DIhYzJMHJIKFfqN1wuq5x6AEpD8LOo0+ZX0h2THijjHU3joWTQQY0Me+bReGT0Bj2lseYNJQfa
	gGS7N6Qx3WkD0bD+TGSaO7RDZCO2FIsr1rLc4J6nziXOchLCttYp8wLul/5R0n6yrOgzRkCmov3
	Xc8D05NLKOtEnjPYxlXEWLvRrJUq/u3F4joPlGf7T8RvFzWhvFB/LxC8Y2qV/dRsC42x+R96DnR
	3dOQ5q3Ux8kHrJT0zs1KVJN2Xyb0NYY0Omcx8b9N0YR4Dxhmp6pqqFczjDaGl9V0YRqx+wXakmE
	vCDs/lwuSyuBp+FvZ4CXlCSscJioCkx9s38SLskJJ3QcJBrdxmqnIO5dhJYGgTzVH1NDSnagj11
	wuUwUgQH/2dQp7pUrMU0xI2qkDtNSz6ipnWGYCypo2nhrAL4OfzWYK055eQeK6O+rLhQW5252Y9
	llZPGtN/tzXfclGyUyuAIoDhLDeuFOZhbSWhTCkA5MFRghX3bG1worWBTCyaoYERHTkFiGTTX17
	GlQ2DfCV+giF1grKlmiteL6wEn1VvroKE61xFW/niMVC/fN1VkM5IhGp5MRE0D2r7JE2X0/uqb0
	=
X-Received: by 2002:a17:907:d310:b0:c55:8c17:379c with SMTP id a640c23a62f3a-c59ea5d56f7mr1866093666b.2.1798835440553;
        Fri, 01 Jan 2027 12:30:40 -0800 (PST)
Received: from jekhomev ([46.251.53.180])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f789sm1214330966b.12.2027.01.01.12.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:30:40 -0800 (PST)
Date: Fri, 1 Jan 2027 22:30:39 +0200
From: Yauhen Kharuzhy <jekhor@gmail.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	lenb@kernel.org, Rong Zhang <i@rong.moe>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	dakr@kernel.org
Subject: Re: [PATCH v9 3/3] platform/x86: x86-android-tablets: Add Yoga Book
 haptics
Message-ID: <azgM75jtW_9kK1gq@jekhomev>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-8-mauriziocasciano7@gmail.com>
 <7535d3ca-39c7-45a3-9d86-a91298a0edca@kernel.org>
 <CAO7O_xgmx1QuC5KOShJL9YdXa_86UfvAz8-T_sjCUB4AO-ON2w@mail.gmail.com>
 <CAKWEGV5at7YfBzJUC5SbFRxj5ju2buF=SPNkUXpVydGE2tY8pw@mail.gmail.com>
 <CAO7O_xjkC=EOPLedp0B42GOXUOSnqvfLBw7pJr6y6KCE7jzPtQ@mail.gmail.com>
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
In-Reply-To: <CAO7O_xjkC=EOPLedp0B42GOXUOSnqvfLBw7pJr6y6KCE7jzPtQ@mail.gmail.com>

On Fri, Jan 01, 2027 at 03:07:39PM +0100, Maurizio Casciano wrote:
> Hi Yauhen,
> 
> > but I also cannot understand why just registering drv2604l nodes and
> properties
> > like this was done in
> >
> https://lore.kernel.org/all/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/
> > is not enough... This approach simply worked for me and looks clear.
> 
> I agree that the board description can be that simple. I added the
> extra code in v9 to keep the fuel gauge working if I2C4 was missing.
> As Hans pointed out, that isn't a configuration we need to handle.
> 
> My concern with the X91 part of your v3 was probe ordering. It adds
> properties to the I2C clients after ACPI has created them. If drv260x
> probes first, it fails to read the mandatory "mode" property. Adding
> the properties later doesn't by itself trigger another probe.

Now I understand, thanks... Probe ordering is always painful thing.

> 
> In my local revision I've dropped the custom registration code.
> Hans' ACPI quirk skips enumeration of the two DRV2604 clients, so we
> can put both in the existing X91 I2C client array with the properties
> in place at probe time. I've used your wiring and device names.
> 
> With the GPIO supplier fix in 1/3, both motors and the fuel gauge
> worked on my X91L after suspend and resume.
> 
> Thanks for your original patch and for following up.
> 
> With Best Regards,
> Maurizio Casciano
> 
> Maurizio Casciano

-- 
Yauhen Kharuzhy
