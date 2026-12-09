Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818175;
	b=d2WIR+Kt4MRffZUjqu4wsbOYFGQLfV7csOQ0+LNryvOLq3hNsbXDHCzKZ5yeN/TV18nL
	 si8wm1tLKUP3wJId8piKd8v3ajeCFY4XX5cQM5StV1gcxfSZALQYyDQT6VuUF6W656zu3
	 lH5BCpGiBhioZLOxcWJUDImUMEeyJ5/xhTuzfddSbKn5gZqqucxw/va4oVGro28JyROO4
	 SAhvXai1f3wWwYkAItFzkzb3wYXZIT8EClYFEdb7s09iaJHo51nAocAjCMbUA5z30/v+F
	 EsJoPS+xYeQGDHZjk5GvVsF5FyFKmZNpq4R91yr2Ip0rikC0/sDDgS+HVVZvk7iYchQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=qAAV/+DYl7zyeazQVOJPzpzv+gRpTXY/S2mUiUIABpg=;
	b=06g86gx0uCuMSWvfVoR/wBmoZ/d55c6zKD3UGbOPl7FMQ9MGhosBKHZ6eDkAVY/wBmKZ
	 D0mokmo7ebWVENqxA2PnyCuAXOuCIr82zRn2aiuDMCHzGW9v3RvNGhwLCUE1aYK49N8PU
	 c81Dg2og5SuCPqxKb+YH/cZUNN1zUOfZ3MSJLcWFYVAjMzkkp/7PzWMtf5RXiUK4mDrOB
	 YTEKwP0MAzU1Pbv8Y44Elv2KPO4K0hj6lxq/rFDT3RTofsd7IWZQOsgatoazyjFucpSpx
	 8AxbW81b4i1+SXbY6DKIXsiNtN92b+xjQEyieZQxGb5PPIpwZ2wG8xCWbIMuTsyg06Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtZDMtvU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA0B606A336
	for <linux-acpi@vger.kernel.org>; Wed,  9 Dec 2026 12:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA0B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtZDMtvU
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5545be0390so109910266b.2
        for <linux-acpi@vger.kernel.org>; Wed, 09 Dec 2026 04:09:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818173; cv=none;
        d=google.com; s=arc-20260327;
        b=D2XGOTes04M8gBfZ2Z5/0UJebyQFLlq9SZMe0sln7sSQS/gXFVSHymL5W35Op2g/d8
         OwBvCLdQV8AQB7AcQa/2AH4HKXE3fA9qLQAFfpSXSbHSTl8xfwMlWvpHAFJPVFOimJPt
         JEsBNbKvWDwBR9djnWrLGzopUiw1xxBWuPV+IVwnFTVJ2vzJJfmKkI0Qj09DkpRWrgLX
         gfc8F4H1g/dPFCeWZLwXoxrGoVk2tau/B01pcKsOVRrFvToqeIZRIorzhcNBnYXaiQ5u
         dOwFFMdna3jxUP3AZdIdlyngqf+awFZfZ/LD8kTijnwNEFY2JAQOGzw164z5wF0Ygbw3
         1Okg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qAAV/+DYl7zyeazQVOJPzpzv+gRpTXY/S2mUiUIABpg=;
        fh=GmFy5nA39On4RWbrn/GETH8dUHq8oY5XORs93v5i3qg=;
        b=X4O21nyja6hRzlRI9gUuVgy/1YVOBZesEVErWQCoBghXZ8uP4nO3xSjbSE72VpHbkh
         bmXkP2ves6gqcA7UTNgsDjK2jswmlWqlxqayqVhA2bEjohP4cAYHD3XF2n4l2N9Vb+42
         Q5a9Wv2qdnkORJ+lqljflGSriSkrKhYA/jz2xZ3UwQHtaMOmso46gIJs13t92TNsFV0E
         4WAW14DkenAAJjoP1muZM9rF/ybOJa6HSdpJN3+s1cxiIbioCZPuE0klDhrEKuey1Elz
         XAPkOdbafd4or4QyCGDbkxjNmLj8/TI+v8RZFuDLSurQmP5E4rgVh5TPXwEGZujApbNH
         D1Cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818173; x=1797422973; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qAAV/+DYl7zyeazQVOJPzpzv+gRpTXY/S2mUiUIABpg=;
        b=OtZDMtvUuMXllqKlA3ezk+mv1CNbWGf37jnYzaZxXZYh6RZ0ZMgGnee1ITXKp7P7Ne
         MlO+dF2kyFkl3aZrvWYi4/wtcPps7GpSR9RPIdTsd0B0UI+wjy0asKMiZCzhkPXXzXoq
         vPzfkRoHuI5xl8LNIJcxuqyB8ELpzDwC5Cigs0XNP2cpb1XuJoiGdQ2dqrMIurFGFdmF
         bPtMi9+uX+UzCGoigUMO5m8Xa/cKH87r+cMhSPntrmju8XxXU+EvQA0LnZROSIv//2ol
         es/aTMnTNMzmh1w4hYxRo/nThZyZO5v3sEoVDw7cXojfiWkp4CO2wIsmfMqFruw2YHgH
         fFxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818173; x=1797422973;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAAV/+DYl7zyeazQVOJPzpzv+gRpTXY/S2mUiUIABpg=;
        b=t94MKyE9f17tfEuSEdqLhjvvmX0InW/aRFg77nam2sKp24bwZTjI/oVbi708F5N7Xa
         Gxpj9ftQ0GiTK3bSLnb7e3lIaZ0ArxQvqSuhDEjIkdvGyGSBDOLvQosTTN//BfsG9Yic
         eLUN/zsji2ZHEVLJNn/JfNzdl1izA0nhQMBvBcXF97U8YzpLmqssNT6IocUGga2lbOQh
         xYbcFbnjy0XdGCnu6Zmv+clj0/uV+g7/WhsElXqdM9edFnIQ7FHGVhDrYFwuI2m+4zb4
         fpxbfxjOztQ3NNyi3/cIApPOceTjA5aBDmhOU6ZSE9IC4GzeCQUgSYtNmRVpLr4golSK
         eZFA==
X-Gm-Message-State: APuU4Z9esiIs/RKnft9UQbFwloi+Q3d4yQQSJ6PepK/VOS17OSwzuz4o
	lP7HV6Hv2seM5BbqpT5TG9pPUo6Ithf3VwDiFzz3nUEtycUO028BAkVsMsd616FJacxoU6ArsL3
	M85MwoK5HNj7jgf37fv05fE3DqNmmoC4hJsaO2Es=
X-Gm-Gg: AZFdTZdhb7p/U1/FP+gUIr5dBHko8Wb9KUw6YnWAH60wU4kWv4xTuRLKClV2wxd0sOi
	gJFVz6W2m21my75TUhbRkg51S+dvsUV/O7use805NCkWMukXDZfIexras4DgN3ot1MtbhDtKJZr
	RJdSBnScp6Uo0oRQfEoDX3VD/OrCBSxWHVhqz8dx/+5w5f3ADWSnxXPVJdyHhNAlGmmN5L7VfF8
	vNX8KzeeQcGD3GAPzFvQGuS+8NY1kkQR/BB+gTJcgtvmERHbQFG0GTYBg+kRRAmHFH4qVrm5rMt
	x8fA7hLU8wQ4mZ2q2b900WBtWqZgIcHS/N5s/UTfShZvFJa9uCl9NhGs5V4M/BJ+taTmkScByo9
	+ElLHZVa2brE6skicrQ178uuFLoUEQwN95gmdh/voaxxVIYTV04KNmmiggZIkCi9C4MMY2A==
X-Received: by 2002:a17:907:2d2c:b0:c46:6a50:40c2 with SMTP id
 a640c23a62f3a-c55966c9a29mr203830266b.39.1796818172638; Wed, 09 Dec 2026
 04:09:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 13:09:31 +0100
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 13:08:51 +0100
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Huang Junkun <hjk31415926@gmail.com>
Date: Wed, 9 Dec 2026 13:09:31 +0100
X-Gm-Features: Aa3M54p74xWWjK3gzbhFBO8rSDr96hF6ZOvpIFd9k6nH6xv8lnvHS3pRJdDeBA8
Message-ID: <CAFvUAssMMewrAWq+bGdAJwd_soUTPNe7N=D4fzx+1dZRPC3MPw@mail.gmail.com>
Subject: [BUG] ACPI: VFAN._DSM fails on Lenovo Yoga Pro 7 14IMH9 (83E2)
To: linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Linux ACPI maintainers,

I can reproduce an ACPI AML type error at boot on a Lenovo Yoga Pro 7
14IMH9 (DMI product 83E2, board LNVNB161216). The system boots normally.

On the same machine with BIOS N9CN35WW (2026-06-25), the Arch Linux
7.3.7-arch1-1 kernel logs the following sequence twice at startup:

  ACPI Error: AE_AML_OPERAND_TYPE, While resolving operands for
[ToHexString] (20260408/dswexec-433)
  ACPI Error: Aborting method \_SB.VFAN._DSM due to previous error
(AE_AML_OPERAND_TYPE) (20260408/psparse-543)
  ACPI: \_SB_.VFAN: failed to evaluate _DSM
401861a7-fe99-ae41-a488-35c75926c8eb rev:0 func:2 (0x3003)

The preceding error says "Needed [Integer/String/Buffer], found
[Package]". To reproduce, boot the standard Arch kernel and inspect
the kernel journal with journalctl -b -k.

The VFAN error was also present with 7.3.7-arch1-1 on the previous BIOS
(N9CN34WW). It was absent from the captured boot log for Arch's
6.18.67-1-lts on N9CN35WW. A same-model Arch forum post records the
same VFAN error on 6.19.6:
https://bbs.archlinux.org/viewtopic.php?id=312592

The logs from both tested kernels contain a separate CHRG.PPSS /
DPTF.FCHG AE_NOT_FOUND error. The generic acpi_fan sensor has reported
0 RPM even with noticeable airflow. I have not established a link
between that reading and the VFAN error, or confirmed an effect on
fan control.

Could you advise whether the VFAN _DSM call needs a kernel workaround
for this model, and what additional diagnostics would help?

Thanks.
