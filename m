Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797095001;
	b=jOjum72BQZqG9E7pRndlHQ67ltNm2AEcCfhZc8sg6sq0XdQ0K+x10fjaK+V+a7TNKk6I
	 rjNtv1wO/j8du6iI2amkts5fvBsf8agb3ZOjIpwhMuQ7MLi+5jNGviIX6l0wo7D6Oyn6b
	 peGSeNDIDqaHiyspIQColzzb5p17OXlh2ZFHJ8EE89+WNskKVuszZIxXDAT1XH5XBN/c0
	 1MOLSW8pwDxaG+5NWBkk/dvvUNmkGwZfaHdOvGZ4k+RmUpd0UNKBT8xYw+0uK5rsq9b/2
	 5Y87eHSfVkwW0vweKRKRGfyrk97xbCjY2052kDqz1cECRNBNr0IRvXebDhQT8eUPbFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=mmZNWhVkmoChovxe7z+AvNXjXY/epuPxyOQI/ZiMetU=;
	b=JaERpZRam1YeeZCC5CvQBnQrUvwrTrrnlh7ar5x6pgf0P8246a1cuMrKACnXtecQ/7M6
	 ywcg23dGm9jUhXyKoatt0g9pUMihO7cA5JqL9r2FlXD1g7T6TIqR3vKkgop8jb7xHEl3O
	 27DlsnnhOymV1EnIucdmx9EwRXW4t0Zxosd89/gOV3uNivtbKxrI6zIlXhKqSQO0ZJb+B
	 M+ZD2+M/XhSt2QCS0mOE3Vq9/LMQiLm0s6612RXJe7QvIi4ChAVu71mcHq/g8mbu+MNqp
	 OSkqC9KD94MQ3K+vBRs//GZ+RLaK7i6BE1KXJ9zZbJv3FyCr/zijjRbDyMFAzvHbmOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nyh89BrS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0DA606A31D
	for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 17:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E0DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nyh89BrS
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso948699f8f.1
        for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 09:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797094999; cv=none;
        d=google.com; s=arc-20260327;
        b=R208y83BSeHSHcouHSg7AYYCGdnw0cOHL6t0btdapMGTxnEXWwin919gEWJxrstcSs
         MDdp6LQVpRq6jm/VYPaYNW39/EZWqzpmZWeVnFZlo1END4LM2eUThcBpxJCW7BD7IxqP
         lDXBK301BNJ1xjQB8yc+23XaY+0zydmXURO9w91Ulvj0d4IVg/sEO//NzTcRBKU1WClC
         vLsjU0N8Rmyj+JOoPR9DiV3rh9ScEDJY82xqT/CDvYsGurtAypvquf7Gybeo2rWL69Sv
         EO1W+4NHUOhcJhVJYfRavFEcCLM8MZQskxdCGvGpGwHtV4Jg8MMkuFnMYMYQvdrioYfv
         jslQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mmZNWhVkmoChovxe7z+AvNXjXY/epuPxyOQI/ZiMetU=;
        fh=K1Vd+ECMxK7u8I4zTsFBnuo1kr3Tgat9JATYTxG9GdU=;
        b=V3fQAwWam9XsCxYGbV/JWh3u/i0YJ0q3etP1esps/oFPskcU/AfNt/yfNLMxDT38rj
         S2cXEX+vl96k/5pkzR1nAG57sfpdIfLYc/xxsi2nvbkNq+t0WhADNsGPqHVY6uRnSU/h
         1TdmU9gfyTu+Vbkg+VXpV97IB9Y/Gl919B3jL9F1AsDo0HI0wzS8mjvlP5j492HlFNHQ
         //W/+vMzeD3PVyERIrvDRn5bkseHXgFr6zXvywSVszUlSM58dlJsrQRy62ktP30xZu6e
         Og577aTzJhqCY6Ys19RlGYPrxAFdGdJbNsxMV0Fv5Ei7Fw8ILV6qF5snKpLNbeI/UKvF
         2htw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797094999; x=1797699799; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mmZNWhVkmoChovxe7z+AvNXjXY/epuPxyOQI/ZiMetU=;
        b=Nyh89BrSBURXzPX1r06VKYHCeNHDPY9FMvT/dTnOXcEk2VvLFzML26HYxUwhSR9RVY
         SzVbZkn7PAzonKFRhriJZGd9tc/+wqMuOcXtu2fMlhobTDm3YANkXjoPHPhr65YVeQ2B
         LeCX8xP/jOEpol71doh8v34MKqUU2ZbPvnVJDAMEB7NL7OaSx98ehWzvO0AadvTP6mFj
         YqiCXR1JwiuxVSY17MtgOzMrw1WEeSwtkffjDXqL1DZdy1rN74DwZ2vji6vkFhf5/imf
         Ijv4jc1XYxPtjbw7mwJUiswKjbuRdRBelXDHoMKMMapRvP6Z/Qo3ZfAYcSiDxiX7YE4e
         J2Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094999; x=1797699799;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mmZNWhVkmoChovxe7z+AvNXjXY/epuPxyOQI/ZiMetU=;
        b=A99V74VM1BLsa/PR0DR3kOicvlWV4J8YwGLe17HrMZUgO7J4xRLfdYej8uUbV9S9iM
         lXcTSifn/hj8/tQN3SuKhIU8HjkqSJyzJ9MlM0zT7g1jIJpnh6rRD6zTKUR1VFp2msu1
         2iP8zXmQvx9AwZYffvGx1EqVGooZJ/z5dQTRUc6K/m8VYYzVfQ4FpYVSwZgWbhYhDSzj
         B6DEq5fhgvYJ08X5gbMfLd7eldDUanrNmGXx1sCoTOtQFJl+NUJu1+dBUyrM7kHBZqov
         oAQS16IxgbceMLqXLjObnv+VK2VJxe+pO08mb/EBJLLyHhCF7MrCI3zPiGfkaQ+C2rYL
         yPtA==
X-Forwarded-Encrypted: i=1; AL+hErGZVk9WGK/antH6zjIPWni7GwO6JVY7uDrTHAEFqAUNpyWdKcUNmlEk0rpZo5TegFTE9jZv/951+F2k@vger.kernel.org
X-Gm-Message-State: AB4q+uH5ezKwS8dM96RYrJWxYOFJsRy9qc+4JUtHvuM+xnUGTFrHMU+O
	Saszdf7lnIAkTUaWFPKhcS7xsXbwzL/QZJ/g0e8+zAMxMJzZXt4KAyFOH8DcwKvVesfEwvAzjxb
	p8XxPvcd2LAMTd4Ok4xzkF6743jFpGnU=
X-Gm-Gg: AZFdTZfjZr7ibAU03vFEB1LNsNEXOOYWwO+qhJRuP6qzHMxmm9bNAYwOuiPYPnkA68U
	wznsaTAWk5hegwsU104aRcpBQ5WQM10doTasc+KnuHmb4xUIc91f4YYEwwJjxhBw97JBzC7b+Q6
	JyJFNTE2/149Mdmc8/fwpDWxUZbZDuqmWUaCjlfrhnaMp32Zw4yNaFz4s3bc1cKxRfbS6M2znvi
	hbvbGslpgUicwZlWGXuWCBY1366Dh27h2M3dnHJJxFO5N+Gu1bTazqHyqeWuMR/IT29sXIcjEzO
	T8NwdrVvBWsf07NO6ZBcQBeVPzMjYEyJ53Y9gztpeRjpdezZ6Mgrai00rST2LCiKmtSgKRjqGgK
	/L5WLfw8scKxKlJNRgxl3SVEb5U7WYJucNQ+9IlSc0BZtMfD55kEeWVHsHg==
X-Received: by 2002:a05:6000:4704:b0:4d4:24e9:68de with SMTP id
 ffacd0b85a97d-4e4e6d76272mr3920338f8f.57.1797094999385; Sat, 12 Dec 2026
 09:03:19 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Stanislav Kobolev <anonaboba@gmail.com>
Date: Sat, 12 Dec 2026 19:03:08 +0200
X-Gm-Features: Aa3M54qszi7emLjioXz5bVl-TUprQQDIjboo-yPlABrWueiv61qE1aEqp65QQXs
Message-ID: <CAB96pQVmKOcvyhbCn7YHKh1-hGGcAJCg5BnpmNo5HpWoCVdgDw@mail.gmail.com>
Subject: [BUG] ASUS FX608JPR: UCSI notification timeout after s2idle
To: linux-usb@vger.kernel.org, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On two separate resumes from s2idle in the same boot, ucsi_acpi timed
out while re-enabling notifications. The rest of the system resumed
far enough to log "PM: suspend exit" on both occasions.

System:
- ASUS TUF Gaming F16 FX608JPR, firmware FX608JPR.312
- Kernel: 7.3.5-2-cachyos-eac
- UCSI ACPI device: USBC000:00, namespace path \_SB_.UBTC

Kernel journal excerpt (local time, UTC+02:00; wrapped for mail):

2026-12-03 21:36:46 PM: suspend exit
2026-12-03 21:36:55 ucsi_acpi USBC000:00:
    failed to re-enable notifications (-110)
2026-12-04 18:17:06 PM: suspend exit
2026-12-04 18:17:14 ucsi_acpi USBC000:00:
    failed to re-enable notifications (-110)

In the shipped ACPI tables, \_SB.UBTC._DSM function 1 writes the UCSI
command to the LPCB mailbox and calls LPCB.SEC1(0x18). LGPA case 0x09
copies the response and CCI back and calls Notify (UBTC, 0x80). This
identifies the firmware interface, but I don't know whether the timeout
was due to command completion or notification delivery.

I haven't confirmed that USB-C attachment, charging, or display output
failed after these wakes, and I haven't reproduced it on a stock kernel.
Which UCSI and ACPI debug logs would help distinguish a missing command
completion from a missed notification if it happens again?

Thanks,
V9EQ
