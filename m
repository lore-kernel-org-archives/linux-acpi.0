Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798492496;
	b=4xUOaMfVXQZJRNz5P/1g8tP35etJcUDIaDzD+brMKm9AEy4OUYXELbtrks67thKvYlzc
	 LLORBl4uD5r615KGx236f3R4I7xuCvkU/mRClWumnN6dvKOHe6eg+SDxGlsPMpdRGjeeA
	 rEvvrIDM31Gdc8LTFK4BKrNjuWOEY1rSxKjhfN3BsWjUtX842yzF8ljWyQdrUrdmuHUEt
	 METKRY1jyFKUzK+VTjYAgBqU14LRKnZHlTrJ8JS4K7CilgeZgKsgpvk9aK4wE1I5QFUJe
	 /ozwIwuulUk/0YTErMPeYwinyYw+dP5jOg2ZEDBa4NW5fEAtvLUVMm78TkfDixR7ovA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
	b=0TVWVAOwCT67wFzBB2OAXvUsNl+AzhRfhNTZ3hWuP1B7cejF1ayg5T8rFGXqsRxP1oKI
	 GswHeBetapcc3g6inWAsRqBsAvsVMg9qQ+zGBf/cuUQWwIHtJTxurhqgT5Knvz0aXxeiF
	 IfU8MXsTNgEFbKLbhMPxXy7iLhoHx1yejaMF5ZOdKUH5n7JaB6yUjYE+6xdVmBNRw3AM2
	 sFZStyM52mDvGoosQHqM3/IOlZeiVxvKYomRp9c01CWZrf4Vdhkx7QWo4PKUgyIiXxZ84
	 dv4FBxkeHZ2Znk8hRB1Lpb9IT6w+u1LoY69M9tSP3jw7R2PDXnXMb/y1gNHcOSKV9Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndMfEqah;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7890C606A685
	for <linux-acpi@vger.kernel.org>; Mon, 28 Dec 2026 21:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7890C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndMfEqah
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so3420735c88.0
        for <linux-acpi@vger.kernel.org>; Mon, 28 Dec 2026 13:14:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798492495; cv=none;
        d=google.com; s=arc-20260327;
        b=BFAxs70+fDSeg4j0n7gPVP76NjkgCyqe7V5VuVfrzOc2DhkYux+/vz1Ifb3RqkXLNE
         IK0sfOtwCORlIRFndjKCSoDmHvNJ1PDVJnEFZhHdcyKxaI3NqnH4jAs92ckSg24/D7QA
         TZuMljzQ6RFnOcZGqwmuNtpJuoNd1gz/0wNrAkvVk7XLxc8P3kIjibX+AxNSlGoKOPQL
         dJYYXzaAQuPGRAZFGBeCFR56OtD1nkm2pmLqd3ndpMWtLBqJIYnZrt00SqO6KrVUY6Zz
         vpj22xwGjdljte5mV9/lqiPO1hsWOfts34/gV7/UPA/RGuyWwPleaf+8TGUudcQLcfqZ
         R9cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
        fh=Q5o6iru2AJqFBRQ9IF457ZxyujrRI4LRzs4SXarsOkQ=;
        b=oxgRquSjSUO8oQ/NGWwG2RQsRRJSqIBFnY2gL7/Zz465CCopoA7EKJsWckfzAiPmfF
         TqG9lHbAnubcT32hKWH0BXwlBHU+Z117wiSjI52S+KfcD429qYChaUeasiGZsGW/ypJL
         K/FCewFn3XNNoNnkTB28CA60ACxkNyGekSL8qmUmwyKEEIVYXXHVVRjU8llWkC33O/S/
         YwAzj2GsJM62rB/U5u5/Ra7Cu/YNch327ibgksmCZRlVCHWGAActU7abDSZSJ9H6bGwu
         p4knqGxfpvK7CjhsCWyxZU+WxGH1E3l6jHOVijgUdXY2UTTq2v69FBPSsI4NjS2kG4uU
         LeRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492495; x=1799097295; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
        b=ndMfEqahkKIkE0ISOgMwpgdneJYkDv1BxPyKwpD2pmymabLZ2DPjH+ZE59NVXzvNea
         t9JhHT2dbBXIgwXlyvpl5JuSy3fBA086PAdHgOOAyiPNFokv2TMAV4MrglX7S3MmpKXi
         2o9gcDBOs/cThD/WWr3NB9no69mTvLa++t0ffcgDhUeiD88lJsMb/pVUeXYtRk5VB702
         DqhROnsPlcArcZ05fTfWSjy/3UqNAv/iGyNmFhBlvFa3zS6Hm/rjz4z2toGr3yjdJe2C
         aW2a4dWGLyG0wcuYIzPIX3XM+8oUGXxLkcMFS7oaM+xIJwuu5NV1K/oQk3ixCiAbNOFS
         D+Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492495; x=1799097295;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
        b=MheIkqM9dnlBCSn0aIxBgShhfs93HNBySFh1CZHV+g4GfvXwafUbePCzcd9Uax7gon
         BoPjdt+loVF8wFgCXyEpod8lJmATSAx4mEjJJeXsKdgfqN25Ba2TFQrpbh3oVbaol492
         GX9TlUXBN+/xGuCsN5ftdkGWsB7zaeynkty8j1A4Vnzt3umEEeGx9RwC5PNi+lSOgH80
         KVdckl7WOUG1bS4PF2bdyoSzNKLOifqEMF1M8O2+DGl0V/ny/ncGGZ9Wr/G82pxI9xxO
         YoW/2S+T58tkfWAW07i9I3SQ+oZP0xbzNH7VFu01xOuSL7vee25C7v8d6EOWv83y7597
         oHZg==
X-Forwarded-Encrypted: i=1; AL+hErGBWH03pgQqP15rSmAhrVfR66CrOybbbbUSX++MVfOS1HsBrSgzKt4rVuUw9rjQTwAxh9c0YojHRcGN@vger.kernel.org
X-Gm-Message-State: AB4q+uEPsnXCqWd9853SJByXcb7koz5D9bdshof2/oY1KiAuJRXh0Zz+
	8Y1aBrGWNG6zownp7HQMCFySf2jBqHlJXoUS0X2yLLrOVhf9O/L0GAwntkeg23hdD4z8LZfV17S
	gpQ+7xvAIoFt6Lsl8EhYE+P6hw6Wkluk=
X-Gm-Gg: AZFdTZfI3anKuKguEwkjz4bQrbYuj9KyVkCqR8fdLST2xNBjaJscqzl9WadBfRcoToZ
	0jrQj2sOfWYgdDHAfK5yhByjoZYYiPVYFdTDzhgJzIfB3268XTIQO9Ljv3fptzraEYLaXVpd5k0
	ENLvCd9ndmGMtPeXYGVCFg0k19IcZ9QmJtRuO1yMNVwsJsnMbFvoCEnso0iRiIeKpsJ4P/28QWk
	ZMrgWlVJDX8jTKEI1sfjzT2L9jl9miND/npIslKxA13GHqA+MjNlwOKxl9xTGQyn+0XGLVAQDvl
	jtqT/KiiAnUVkrXFkxCxpjw6dU7ySiNzBWeM0be4+Wd51t69kn16YGO5zidkHQGoVDNTv5jCw2X
	vOBuwlWrRbn1po+EyZ/iTw5dWXJLkcfaFjprmxltZl+iTu+ewFf7a0SB4feaVEA1EX4AoGmic3Z
	muPi/hZUkxLT9HIaG/
X-Received: by 2002:a05:701b:4507:10b0:1d3:2ab2:25c with SMTP id
 a92af1059eb24-1d32ab2060fmr11297850c88.32.1798492495287; Mon, 28 Dec 2026
 13:14:55 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221235545.25251-1-piotr.beska.dev@gmail.com> <bc42878a-204c-40b7-a191-7e8169ae185c@gmx.de>
In-Reply-To: <bc42878a-204c-40b7-a191-7e8169ae185c@gmx.de>
From: =?UTF-8?B?UGlvdHIgQmXFm2th?= <piotr.beska.dev@gmail.com>
Date: Mon, 28 Dec 2026 22:14:42 +0100
X-Gm-Features: Aa3M54pWpxeQGt58FNXAkRIhnPs4cglIwjtJIUnbGGev8VEiSf2RprrNQYcbkI8
Message-ID: <CACcsy5xg4NwmOmasQTwyD_iBe-WGMmvHct0KJfDhgqr0rCZ2-w@mail.gmail.com>
Subject: Re: [PATCH 0/1] i2c: piix4: Fix SMBus race with ACPI firmware on AMD X870/X870E
To: Armin Wolf <W_Armin@gmx.de>
Cc: andi.shyti@kernel.org, jdelvare@suse.com, linux-i2c@vger.kernel.org, 
	linux@roeck-us.net, matthew.bettencourt@gmail.com, rafael@kernel.org, 
	Shyam-sundar.S-k@amd.com, linux-hwmon@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Armin,

thanks for looking at this.

> IMHO the whole ACPI mutex idea is _very_ fragile, as the scope and name of
> those mutexes should be considered implementation-specific, as they might
> change even between BIOS versions.

Agreed, nothing guarantees those names. But:

- They have been stable so far. \M408 plus \M409/\M410 with the same
  argument counts are in all 134 public dumps that carry this CPM
  library (several vendors, AM4 to AM5, several years), and unchanged
  between the two ASUS X870E Extreme BIOS versions I compared (1605,
  1715).
- If a future BIOS renames them, the check fails and piix4 behaves
  exactly as it does today. Nothing gets worse; that board just doesn't
  get the protection.

For v2 I'm also going to narrow it down to the boards that actually
have the problem. The DISCUSB4 code only shows up with an ASMedia
ASM4242 USB4 controller:

- loaded on X870/X870E, ASUS ROG Strix B850-E, Gigabyte B650E AORUS PRO
  X USB4 and ASUS Pro WS WRX90E-SAGE SE (boot logs);
- absent on boards without USB4;
- absent on X670E boards with Intel JHL8540 USB4, which use a different
  CPM table (CPMTBASL) whose power methods don't touch the SMBus at all
  (decompiled from the ASUS Crosshair X670E Hero BIOS).

So v2 only takes the mutex when \_SB.M625 (CpmSendDUSB4Command, part
of the DISCUSB4 code) is present as well. Every other AMD system stays
untouched.

> AFAIK this issue should also exist on Windows when 3rd party system monitoring
> tools are being used. Can you contact the manufacturer of your device and ask
> if they can try to fix this with a BIOS update?

On Windows the same race should be possible, but much less likely:
monitoring tools poll at runtime and usually pause around suspend,
while on Linux spd5118 touches MR11 in exactly the suspend window in
which _PS0 runs (8 of 12 cycles here). That may be why it went
unnoticed.

I'll report it to ASRock and AMD. The same CPM library already has an
SMBus routine that waits for the bus to be free (M47A,
CpmSmbusExecutor); the GPIO expander path just doesn't use it. Still,
boards in the field will keep running current BIOSes for years.

> That being said, i suspect that the vendor has a secondary firmware interface
> for performing SMBus transactions. Can you share the output of acpidump?

Here it is (BIOS 4.70, xz-compressed acpidump output):

  https://drive.google.com/file/d/1oFgTVE28QhprWTVuVTY1jywp4vQLvBw5/view?usp=sharing

I went through it again. The only WMI device is \AOD (PNP0C14, from
AMD's "AOD" SSDT, method GUID 95F20B61-3D44-41F8-87E1-03CBF94C4E8F).
Its methods mostly return buffers prepared by the firmware; one of them
(AM05) is a generic SMI mailbox that writes to port 0xB2, and the
tables don't show what SMM does with it. No WMI method or _DSM reaches
the CPM SMBus helpers (M409/M410/M47A) or \M408, and there are no
static SMBus or GenericSerialBus regions.

So the only AML touching the SMBus is CPM's CpmRead/WriteSmbusByte,
reached from power management: GPP8 _PS0/_PS3 (DISCUSB4) and, as a
code path, PWRS._ON/_OFF of the chipset (GPP7) downstream devices via
M4F1. In my traces (30 suspend cycles) every firmware access came from
GPP8.

Thanks,
Piotr
