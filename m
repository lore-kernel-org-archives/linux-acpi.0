Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699090;
	b=Z2WwsGDCP/uGfOh5jegA1raHjBLb4aK27XKQnbHUbTi6ayEsd969VFTkiZIJCNX2uxud
	 Cho0qpQ3W7wXOkBvLUJLuppnLp/66mcLB96ZnOuGbbKANkVzceApleDLVjcvN9y3eQf6G
	 8oKhnzicpdfrUk0aw1Sxfg9OUIFhMwgS/VEeTOfNOrTLi5gFgYR0FQ2f5GMeV0E1f1s3v
	 xM521g7MExo5xpDi9OK626tf23xJu1pjzhUvigrzQ+uG3vo4lu0hA6w0t6AqcwYJPDd95
	 /qfCYdGAp+Xi3RuDnHosQgiFOXP+soC+of+IMMZ2z0sfZQmzoEDt24dQdm2mxTGxc3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=pzGIGk6v+DAjSfNyOM96sMEo79aikhnLSYnTsghnJ1A=;
	b=OuP4sAveJJPYSGHS++GA4JZc0wy7sJOa0duxZPkaPSiKnLN5AUyAmt29aoZkStjZcOif
	 WCkU8il2oFRb5t2nQuT6geEsp74Yhwu6ImjCQ7XHniMcTywheRPmXks3NSnRGpWzoz+2o
	 ndkooT1TYNpquPpPKoEMEKzgpCqIC51jh3GCLTwwb7YcHIpcr46Tg6AvsdU6fHGtyEhP7
	 Exptq5rN67+qT7gLBbrvpd83zcFv9EjNCFnuwqy4iXBCv42BpvFrHU9DigqYOXytJgGdS
	 cV+509/GDlPJvHQGfPcKPA6UAx4ETFkKD9LL4vkzsTRuPPb/BnIhz06fgY1UzqBRO8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rp5dkRxg;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11460606A683
	for <linux-acpi@vger.kernel.org>; Thu, 31 Dec 2026 06:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11460606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rp5dkRxg
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce18f535d81so3413066a12.3
        for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 22:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798699088; x=1799303888; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pzGIGk6v+DAjSfNyOM96sMEo79aikhnLSYnTsghnJ1A=;
        b=Rp5dkRxgLsyb1rfRPyCvDDpbU3DPGY+Qdrb2mybprX4lqC1Y2iAz7B6VOvmZQKo4/F
         AbuCp9n8cyaGJnlIfIrEX14axp77lBbVaozxhbR2yyFeHhARTjHcSMaBG/bCKolggB/V
         4UxJzXjBDbVecqs4N7UtuXg5b/5FRgTqPZDHQhuH3Gn/cUgDSSoAz8joigDFtbEBQiOC
         w39inEzYYj30Rzf4zJnMPvENon2faJxYFZOQTmSvoVoNtRvWBmfupJ3dl77I54lcDb+t
         F6uk8Blklkm+IIzE3wjcOfukDH6P7n/R/EcAjlWtuSpduLg51M5mZB2qFH/oTc2TuOQq
         18ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798699088; x=1799303888;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzGIGk6v+DAjSfNyOM96sMEo79aikhnLSYnTsghnJ1A=;
        b=wBGG7Fpi8JsbQNUT5dm9wzgminnL90B5tglhmQ46GpMwsNVo7PWPGrIs64ZJCRMymH
         /4HkiL7m3KpjamOeum4m2KqEHghCUBlB0XK9WZTinkzKIYD2Pjt4DZoWhZkHcqHcR/90
         GRyfxQqlEgsfc2Xak90vmJofWGRgqyzbkyPDzsQeUyoSHVEA8BA5e96tjV0aIYSUD/j6
         Z8/xSyENwhHxhlb8kZoM3GSGJdkk0T9WFW0s3zPi09NOqqOeOhpSQzS4nE7pGH0GVCFR
         G7gQrA1bI/6iRWNiQXDruJ+AEZxfrT77JsyeB8PvAcIPI4WArQ6bFor6kdG6CGFXmlB0
         zX5w==
X-Gm-Message-State: AB4q+uHDFULFtF/xIXPrKLXSkXePi2HOjBXrWmKm4a30PXkdQKFKS/sI
	gP+Fd2RCyAFvfhJFUMEB2nmRbaB4ODjSKUJVjd/noKLxdAfNEH4qStp6mjuPlXkSAuQ8uRH8ndp
	E/XMbu2m9retPIecthE6DebWjKV/Ly3RfHw==
X-Received: from pjqz15.prod.google.com ([2002:a17:90a:b10f:b0:3bc:561e:11d7])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:10c8:b0:3bb:d322:7bd6 with SMTP id 98e67ed59e1d1-3bbd3228496mr13078952a91.48.1798699088156;
 Wed, 30 Dec 2026 22:38:08 -0800 (PST)
Date: Thu, 31 Dec 2026 06:38:07 +0000
In-Reply-To: <20261229112426.76726-1-kaihengf@nvidia.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229112426.76726-1-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231063807.3712394-1-rathodpriyank@google.com>
Subject: Re: [PATCH v4 0/4] ACPI: APEI: GHES: Fix CPER bounds checks and add
 NVIDIA Vera decoding
From: Priyank Rathod <rathodpriyank@google.com>
To: Kai-Heng Feng <kaihengf@nvidia.com>, rafael@kernel.org, xueshuai@linux.alibaba.com
Cc: linux-acpi@vger.kernel.org, tony.luck@intel.com, bp@alien8.de, 
	guohanjun@huawei.com, mchehab@kernel.org, lenb@kernel.org, kees@kernel.org, 
	gustavoars@kernel.org, linux-hardening@vger.kernel.org, 
	ashok.raj@oss.qualcomm.com, Matt Ochs <mochs@nvidia.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Kai-Heng,

I went through v4 and the two generic bounds checks in patches 1 and 2
cleanly close the double-read length shift and short trailing section
header gaps. Keeping the Grace/Vera decoders private to ghes-nvidia.c and
rate-limiting malformed and low-severity sections by section severity
also makes sense.

For the series:
Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
