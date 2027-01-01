Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798812576;
	b=LJV0KrsYnGo6TxVMfOR7jip3CrWMQKIbRolHYCD/BAdU3BY0cZUHYLcn7OKYAykN6eRj
	 Twe+5guaYxCxsz090HVRF+IAwsXjIqehqtQlGDZeb2g78wrytnDQq+bQ0wENo98+a3fzm
	 iQlvetSvMPtRm7gaCSgVu1EuA4U+hfhctWskPeoa2y5LLUpmWn328SfYZZmRbDzFHY2K6
	 Eb0rLbzokLopFunCVKOIY+/hX0hT9Sh6rz6HZWG6CYeKoBd4pgUo4UggT5SbxYnLZt0If
	 G9MD2fdDayOTvuL5qi8JrlVyq96Oem4LGu9O2rRxF2ZMDwjvgT8uhd/sbhpOwXpz/fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:
	 Subject:To:Content-Type;
	bh=JOyAz8OCKhaEW0caeUpOvOKlZMJ1OnadOZKpu4QKjyc=;
	b=Pqs2tagaZfT09vCHVb1uaE4KlajdpUxShHz6z6ROT0sCCs39Vq9QkCtbqGnTaYbkCjCr
	 BRmmzXEcfq6xb7YehMRAQcJ2VDOSZ136Q4WY7K8dR7xJTZ1BibuRubXPgP3PwKt6iiTth
	 /En09TtVBB8bddGjO/tdHouD2yGE6dUS+O1+kGqlBD/DgtVp28/OU5UgUEcEQynRLst7w
	 61SNthWENPE3B9hegxnFVADs0X1JTeSMoSHq5R2mVnyha6ojKp6cDQwKIcxpaz18SelY0
	 1ea9pegCDWeJjP5B3zc7zRgtCFW5uJFPKPnTmx0S68OxiQB4ptRVruBq7YUkysQUPDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbXZt3Rx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146B6606A31F
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 14:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 146B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbXZt3Rx
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7dd7673d449so3967850137.2
        for <linux-acpi@vger.kernel.org>; Fri, 01 Jan 2027 06:09:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798812575; cv=none;
        d=google.com; s=arc-20260327;
        b=NxpHM8bvzIpP743Uk14QCt1L6RmzvvtsospozL4AEsTzzQEy/UA9k+0waexTrDqDu7
         C8nCLoY+4tXPwaqnRrQoyniAS+DxU8Z9bzTuw87IiYhiof9XcMx7JaY69HhZ+kUXTdYP
         LoPaa5TUo4E5TW1cz71mAEkPNl2AvEY8vD2kuprSSC1TtlfA0qPbQEtyoBXire+Kygud
         kZSOU2fo3W/bFrXoecWCmV+k7b51WM03hmA64L19lec/0INRaOaTJZCVEL8BVLtllmAA
         rtVXA6alMZ2eWnaXGJiG/nzP75KuL/sj1XlnxuLmsa0fDjuTgYUMvUeXei4xTyOwOpOI
         htIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:references:in-reply-to:from:mime-version
         :dkim-signature;
        bh=JOyAz8OCKhaEW0caeUpOvOKlZMJ1OnadOZKpu4QKjyc=;
        fh=waPa+1iLHrXeOa6Ki8OM6dqdN9zBSWMQMZ8+eXm3irQ=;
        b=UkLYtnYjLBlez7AfdTcXwEc2PfMJWRRNfAmza5iMr4gwrmQCggL9Ky6mMOZ/UuUlWI
         Z2OjFaWzmecj2PTW3SKA6mwuYZPt1S/wzW3qYf2ZWhXHON9MiBxC3EzBs/CIOXPjhBhO
         i86Dk7L7LRHjWSG2nKmwrjEWdGEeFQ8GH3PyWofSzlogXW3EtD6NWaVh/0a4YusaHOQ6
         oO3ExdAv+BLXb9Pr2bRRNRvyB+b5ujcFWsnAsA+Ex/2I63faZ8cYP47JuxiaBtA488YR
         w2fqIT8LYJ8cFI8GbJblFBEs+AvrUnPMdeEb3f9ut8rJO6o3+SHVotnGSLL97Gi62Ia8
         TJzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812575; x=1799417375; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JOyAz8OCKhaEW0caeUpOvOKlZMJ1OnadOZKpu4QKjyc=;
        b=XbXZt3RxHPhscW70ikSgCp4YEeaI/qVJi/Bv8AdfM9JfOoNlpmBQbfPGnG5mrFSvnA
         NUipr7wj0kQ1M4OVaFqnLfVZG5iV70XlwCAKUaMytcej5+eKmvJZ1AwwRwk6BjH9h0dS
         DSOCq6+MBTgmUG4498keoRoY1e9z6ZYLrN1RxnBnK8PEfshb05meiwiC7pBWpgEu9aGE
         5G+zEleZ+QPYgdHl79qyJiHRzfH1LaruuU/FQOUDdEYVFqVab208PA7h6USFnmCWIC9K
         ci6Jbhsfvzy6irp171qwDdkXCF1G0ACAhkkTY9DaMUXMB2nkZWLLpAv/oWszWLw0Cz0m
         WZOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812575; x=1799417375;
        h=content-type:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JOyAz8OCKhaEW0caeUpOvOKlZMJ1OnadOZKpu4QKjyc=;
        b=PfehGsAr9MXQbIgUdR0rCNovksQnEW5pDK492fefmbW96IXqO6v+20Y7EbixuPJGyr
         k525lGcG1CrEx8rZ8aXhCJHf4ScX5XiNAaLVjJkqPOOUh71WS8be49HtU7zJ18fnBZpi
         dkxa4ttYPrPP5+whHENJNVkVz6+Nbbz17lMH9ZuSBwuLVpn0l717Q5Uz4OaTXqgjUBro
         CRVHJLT+ePgRCk8rdF/UZf/T4IZlzk7qiEceSW5LYmsnltnuCAZMiHqo7gzzV/BDH7Ts
         3H93s27wFPU7v6OBH/LH5QurAuyRz0fUDmS7sENecMzOs6S7SQLORoLFR505Rf90djcJ
         l6nw==
X-Gm-Message-State: AB4q+uEK2OSOqgynZHcfKpRnO7KY25jF6R5PkE161jtwlKRvoQ66I2Dr
	zRxxbez1seTJ0YS6Nco8Bxuolzjf/YZH0g63ckUPEVe4I2mROMY50U17Fxn2vjBe8TjdrTuWNbs
	AwO4yy9qpMwLCF/Z8ssmuLVcAPopjdYSUIQ==
X-Gm-Gg: AZFdTZdrLGgYKkezvHs89PO/bQzwxmijuZqMdkZ3m81XLlIj6ylQOObYe73oJEJG64f
	rIpZHEkp0qvIHG5dEW49wFnPI5EvSkFFEpFnWoTY8wRuauLRifnyoOPiPEF/Q01bVeRHw8iHDpV
	y9xc49M1SnMJD9xpXsAy+wwjjCiI+l1OttCuq6MqXziDGXGaGpi/FEH+MnMHEMthSchmqIgclr5
	bq99pZDmh3ec25E+LYYlFgvUTsvrcOGZo2r2kz98rW7eit8TB0zLsWukBECiZ2HiQmH8mNL6Y1J
	oBl/uhqS4CXrOrfe7q3IFDgeV9eGD/Imwt2tL0V1/5NJvme6HLa3/2Qa2TPTlqX/KGGEsRZrKr2
	bNGkhcmekPmDEgu41jsZGF3XkaS8Bnxz0T//HRBL9mKcOw1iH6Y2UnNbwZtJ/THnLNGL92PWyo1
	pTqYunIiEzaxSmRegsNFt9UQkiem0gC7n0p2lB
X-Received: by 2002:a05:6102:5049:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7ddc005af7bmr10352655137.21.1798812574933; Fri, 01 Jan 2027
 06:09:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 1 Jan 2027 06:09:34 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 1 Jan 2027 06:09:26 -0800
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 1 Jan 2027 06:09:24 -0800
From: mauriziocasciano7@gmail.com
In-Reply-To: <CAKWEGV5at7YfBzJUC5SbFRxj5ju2buF=SPNkUXpVydGE2tY8pw@mail.gmail.com>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-8-mauriziocasciano7@gmail.com> <7535d3ca-39c7-45a3-9d86-a91298a0edca@kernel.org>
 <CAO7O_xgmx1QuC5KOShJL9YdXa_86UfvAz8-T_sjCUB4AO-ON2w@mail.gmail.com> <CAKWEGV5at7YfBzJUC5SbFRxj5ju2buF=SPNkUXpVydGE2tY8pw@mail.gmail.com>
Date: Fri, 1 Jan 2027 06:09:34 -0800
X-Gm-Features: Aa3M54oBqHHcvlCD-yBhpp9KoMn19nnDMNjw_I4LMFtGyFuqHdUBatI9k8z2W9s
Message-ID: <CAO7O_xgxP_xUZmHKmTM7boyCGtekaEotzSZwU9nrM5YWozVuyQ@mail.gmail.com>
Subject: Re: [PATCH v9 3/3] platform/x86: x86-android-tablets: Add Yoga Book haptics
To: linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yauhen,

> but I also cannot understand why just registering drv2604l nodes and properties
> like this was done in
> https://lore.kernel.org/all/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/
> is not enough... This approach simply worked for me and looks clear.

I agree that the board description can be that simple. I added the
extra code in v9 to keep the fuel gauge working if I2C4 was missing.
As Hans pointed out, that isn't a configuration we need to handle.

My concern with the X91 part of your v3 was probe ordering. It adds
properties to the I2C clients after ACPI has created them. If drv260x
probes first, it fails to read the mandatory "mode" property. Adding
the properties later doesn't by itself trigger another probe.

In my local revision I've dropped the custom registration code.
Hans' ACPI quirk skips enumeration of the two DRV2604 clients, so we
can put both in the existing X91 I2C client array with the properties
in place at probe time. I've used your wiring and device names.

With the GPIO supplier fix in 1/3, both motors and the fuel gauge
worked on my X91L after suspend and resume.

Thanks for your original patch and for following up.

With Best Regards,
Maurizio Casciano
