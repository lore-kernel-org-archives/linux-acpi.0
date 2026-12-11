Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797023163;
	b=221GcWlLDr5gfQqAGV8BiJMrO6Ne+/WuK6WR0mt2kWTQJa0cJCTaJVuhwm02qUbfhE+g
	 JpA8CxkByh9JC97GgZ09auICDZQDx9+QCPfQAQPXllesw/RBNBAQN1N3z54CQ5t+y3COo
	 sxCpUOloqo979dCmoHQI2vQMLj/mcGLwF2ryjr8dQflaIu9/C2CTSclSf7WNqnVeMA2id
	 LRsRu43oVv/sL/KoJzrQcglpmripFe61YCbJVFzs6qk0UAJX9UpucOpu18ZYrwWQAxfLf
	 5JqaFWlLgO4EAnfaZyYgK6cZ6cGCrj+uKGb7K276MYbYhYR0QsJcHAlmJW1gfebmFaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nTR063OD1ARWGg1sDm5QCmnVU1NAUkluwE1BD2ZwNCE=;
	b=HoF3lgKBQBluf1BdDY0yTgIdRB/Hl4bc1JzcP5L1rct9OIuR2LwnTJp2BZAz+DZoo6AJ
	 txIrBZnZbZlldCRfnyE5DiCGHjmZMq3FxwrE8j+T32UcsuqVM55zfop3lwxUllEndG3OE
	 KMwWBzeVdh4KfCqG0DIQOzPouHKBbqcQfeQBoJuiVBLJ24y5wC7ZVEXcWsL5jjqE7k27x
	 uiZ2AHYuHCy3+0MM8i0/M13cys+ukReomfuqEOHtFP4r4DlXVWk+/aNXld+zss5pOo9dU
	 E+2LC2YhhK6q3Pfr5LNg5MEdkNoZ0m0FlQYQs+pdvGQGym2Haup42DCXvOaVw5zljiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsscaKNI;
	arc=fail smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E947606A31A
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 21:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E947606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsscaKNI
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso679031b3a.1
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 13:06:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797023162; cv=none;
        d=google.com; s=arc-20260327;
        b=G790Q2B+49zV8+hFnKFBVMQ5AdwnWBtPI+zZ0AoNvZY/YmuGsM7rlSvCDlAlSzBs5p
         SaVgzzp0PgC++GSFyyrR4nbvTjuqnRiVt0JjFs3jvn/NEyZV0X0R92WOXsiAe3oyU0+k
         GvB/fPz35LigxBxDKbR1xrb0YbCfZQ99vq/voNUyW4K3LbKmmgP7QoVO6VGp4eyyXfnV
         AXicf5umCZ+m8Xdx6gHpzWRDXJAEGzFzEQ/fVcRMmZa2Dq4zrE4YCBCWEQ2Lro7Fdh5c
         l6WiUklnquZU0QLOUitSTFxeKQljWEcccVIHV8RTQ3I/X9brMvW1IUhhrTvS5KCgwTWO
         YSxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=nTR063OD1ARWGg1sDm5QCmnVU1NAUkluwE1BD2ZwNCE=;
        fh=yWdJVTR+vKIYG7+NrVDRi/Xe5hLISuxuP5Oy/LlCSLI=;
        b=N6lr6uQqbNvLPdCZ1SSd6m8ldqNk6Vy4yGUG1n0K5mb4r+PzJXo7UFfeQQm2cJ4TAy
         xR8MxM8ymSyMZuzEwACMc5eqYDxdbgtPdgIXaVAnHs9TlkbvhIi1tHl2zDiGQFi6FPlA
         UU5eUllhjDCquqgT7u7wEl68gS2uVBCY7ttz6rG7tn/w64erURjMgfeIIhFKJpaoHbID
         i7R1tYSDp/BcadYQh/bnkT8i440NT/zvSKx4i/ZvuM27e+AM25taeZwC+w8Ey++KW5cF
         zUcPeFgYQxj68SrpJ+4rBPz2oBUmLakmOgNEkf2d0UshfG5VfwlB36k76/kPFl8L4I16
         4/ZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023162; x=1797627962; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTR063OD1ARWGg1sDm5QCmnVU1NAUkluwE1BD2ZwNCE=;
        b=vsscaKNIhH9+Wki40mzsNHxsbzotIqh5Ec3+0T9LiwYQy+H3vidojxA+wS2a+y3lL7
         3AB2FnR7Sr/Px8DPfynmQ/PN67xyZ8pp5lHLTkPMR+hB6M8rif4Nb5p8oIk401WTtdeR
         qRsoCp0Rjk/Ti9PjLnydHDCY1XMr0P8rprZHgn5ydJiTlvCWqrYrLPS9tBNv9vo+iXs9
         3G/n2MnuyEGffu5SHO2odivSz8kTi5k1VCmg2MIpP+Qpc0rSpxU9oeNGId1qsgReLhqa
         ZK0ffCB+1XPrBKo5aAAZXBT6nKg92YjAcJg0OduvzX9NryxXFLPhcyuAbbzYIuIH6qEx
         wg2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023162; x=1797627962;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nTR063OD1ARWGg1sDm5QCmnVU1NAUkluwE1BD2ZwNCE=;
        b=T49e6om8Cg6c0dsR/qsBEh4BnrFuqyf6F+gDg7e60rss60g2pXh5P/9k+4OqiHXiCe
         cBqneRexgvGboZyP7FxTf+OJoPKUyuIiUvXYq72V3ziXoX/XbF0apWsSPhUbwuG9YumD
         jiHXtMqRIWmAoSl/4MlixWCBbMGjoOCEr4LxDcxDeZWg/DQJHA1oKBnad5f8PxbKw2EF
         v4wE79D/5ma8AhfWDhLaN3OwFo1Y8t2yxSYi4RI108h5bmlVGqy98tcJ1/I4+WgDvrrw
         nT3+3eDy7SK59gfdjZx/DqgbUWSgBqLGGEUHXO0QgAvRuIexW1VUlCr/oS6LNcgDE576
         rWcA==
X-Forwarded-Encrypted: i=1; AL+hErGnZdn7XCiruDSbXIAwlGJEaEA5pSjszipOVnFLFO5Ze5qral6tKt9J+bqnegtd5cta3iLGL+5xixE+@vger.kernel.org
X-Gm-Message-State: AB4q+uFKstF67uq7tmteR/nrqoT3shA6HYMCqRJpazoV0ct/5+WyIEbK
	dbAzwLR+EZ1mLx4KPreaqWKbzbMi9baKklKenFOYNZhE65b//H5nMCYTAfBBnPcHEuf5JwpjLbR
	OgPtXN0meH0+Bwtv2UtlXiJXucuxv1LU=
X-Gm-Gg: AZFdTZfMD1GP69LAB7qnK56BgEoHcGsLhCf5JJupOFkPJYr7LcI5aij8FN4ivF85x+F
	dL/DqyevewiddKbY4io+ZTjOqbo12T7yEgfjdHDpDy9/Z2QI1d02xr9sG2huhDMUaf8S5PP9zFr
	H1Ajt7tS8C2J5EXO5VYGuO5RcdzKJWVDEYZCqhW7wMSTXFwZXmNGt5/eh66zexM1QTfsD79Gpqa
	6N/CVzkW12GEXYSiBzdwu4TktiohCvwtTmu5IzM+HcTyvGcH6KJSb6ibjh/j2woOb6/x8VebuaG
	Foo2HZXEXJWPuazEnO7n00So1hxZxyzcvi4t8joQY+Ks26n2RyGWdaOQTwgSG6FEnzr0mnY3H5C
	Dlu2sY97qgW9i5Spb+KMdSKo4FJFzMriFPZNn
X-Received: by 2002:a17:90b:4c8d:b0:3b4:3d75:3acc with SMTP id
 98e67ed59e1d1-3b8dd49a74amr100644a91.52.1797023161679; Fri, 11 Dec 2026
 13:06:01 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Johan_Dufb=C3=A4ck_Fornander?= <fornander.johan@gmail.com>
Date: Fri, 11 Dec 2026 22:05:50 +0100
X-Gm-Features: Aa3M54ogTNjOJs63tX_RAP_-eskWl5yNGbCtY-dNBsZ2-giJRnd0Q3AnnLuO_qk
Message-ID: <CAPHPS6DXkn5_KVzQv1BbpFRTO=yG7T_CURQnpM6fL6iY1XFiLg@mail.gmail.com>
Subject: Re: [PATCH v3] ACPI: power: Serialize power resource _ON and _OFF methods
To: ayush@beagleboard.org
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ayush,

Replying to: https://lore.kernel.org/r/20261210-ssd-fix-v3-1-3cf8d2ec9ff8@beagleboard.org

I reproduced the same PCIe/NVMe failure signature after s2idle on a
Lenovo Yoga Pro 7 14ASP10 (83LX000MMX), with a Ryzen AI 9 365 (Strix
Point). It reports BIOS QFCN29WW, the same version as the affected
14AKP10.

Exact model: https://psref.lenovo.com/Detail/Yoga_Pro_7_14ASP10?M=83LX000MMX

The failure occurred on Ubuntu with kernel 7.4.0-070400rc6-generic.
The affected drive is a 1 TB WD PC SN7100S at 0000:bf:00.0, behind
root port 0000:00:02.1. It holds the ext4 root filesystem. A 4 TB WD
Black SN850X is also installed.

On resume, root port 0000:00:02.1 tried to retrain the downstream link
at 2.5 GT/s. Retraining failed, followed by:

pcieport 0000:00:02.1: Data Link Layer Link Active not set in 100 msec
nvme nvme1: Disabling device after reset failure: -19

The kernel printed "PM: suspend exit", but ext4 reported EIO on the
root filesystem and journald could no longer write. I captured the
errors with dmesg --follow-new on a text console; the persistent
journal stops at suspend entry.

I haven't tested the patch or compared the ACPI tables, so I don't
know whether both models have the same M.2 power-resource race. I can
provide an ACPI table dump if that would help.

Thanks,
Johan
