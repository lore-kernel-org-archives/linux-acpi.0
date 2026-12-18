Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613235;
	b=ctIDTBASGNj/YgCV4+xYfC3d/QqTdjCAHg6xus6A0hb84ABbrGUzkdTY6NJxmYIWUuF7
	 fINCfRTM8iXBfqZ9U3S5mqfoFlvslp+UiW251Ob62b8eIqfFd++d/1QO3Y7u9r7ODtzd2
	 6FIhkcsBDlzQYQAjexOwAQ9yQU0XyRjhNTVqyqmPCFP0kGYz83k5lSZIv/asP1i+Dg1q7
	 rd4vRh4kXHPoxpG2odZYfleWB45clUMTDpd8623fZIr19D2dxD+hbtTgB891w8DoSOqhF
	 sm/VJSduU0Cnd9fAVVXmovdrP8Vc6vVxamMbdi5auw9QPe8BnZzCr/zrD7zSBtyNInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MrY/r7RpacfgpAeTio2aapMYVGVNAyxqUV20I9m+0j0=;
	b=0FAfVJyoZkmCm/TrdES9pIYmJIOjJmnqTZELMuSPTECMxW3SrmRMSKTb2zGig0q43m6J
	 LbkoWK2H6/PxDGZ7DNuHCNzrs3w1G9bsdJ4tRLcS+Ch5li0i08aUcSspbNwZIefYdzqeB
	 7JGTKEl+fcOmV302cYa6ppE7SFy4OCh6d2qMHmH4a1VyBthsgQg3zpvf0T+i2LHQEBMwF
	 W4gMnedgtAMih2NJgGwgPPhKZN61U+EdSool+IHvTIoKjL9H+Svy1LXrwkhfehlR4E0Ue
	 UPuHb4usBMjSBuzFF8J72+cVSTtI7vkooSYQeJwactgyjMoF4wuEW2HDzFZx5FCtf2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hB41hDLv;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3487A606A331
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 17:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3487A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hB41hDLv
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-50dca50c105so1268045fac.3
        for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 09:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613234; x=1798218034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MrY/r7RpacfgpAeTio2aapMYVGVNAyxqUV20I9m+0j0=;
        b=hB41hDLvxd1e/kMZ00cKw2g+UlWD3P6/+BfD8CcdyAGU8bnRK1sgYbpNRAyntnB7xL
         mFuUyns2wJHyXKiwUrfj9wibSg61o4AfN8X++nCKW3sTbKtxJDWYhtYh+9ekiAkuY4cm
         vDjHCUlaAl3ryOZVJWQe7XgTpGzj94/wQ3Eba42Qlb0R/BbaYrGqH8YagOYOrgAxd6mb
         VzHgQWI4zEiJX/dDDbL/WdxAOY+G2ZL99GG4mwsQTCW6JWJCecitTyJ+a9E34kGbkapX
         DRk3EGl58g81tijv6WRTr3FvMU+/YqvFwcKkgcqNqZ1GiBc95vmv9PmtnSj+rQ1DT2q1
         lGYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613234; x=1798218034;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MrY/r7RpacfgpAeTio2aapMYVGVNAyxqUV20I9m+0j0=;
        b=D83dpjCmM9QBS1s3ksozcWlfnWIMUMg2pTwyISl4Jc56WwAcDbUtkuaaD5yaJBdVqR
         nvnDTysaEYkio1Ao4yNi+RgaId9TyAuJvn6ai9C/a3Zr8GBB94As4YeItacdpFFSbCWj
         WKKA4QE24S2V3YUCQvxQV7fcOiij8x8QM8+x6rtHyjslj6U6bAaf3rju4wAN371EACbE
         n6gtHrJcNOAAb/at8MjRMuaEqsBFu5R0wNotIHFGY5CQGRHVnuZ9TD4BNL+3rrX1wdkN
         4O0AOFN0mSeJzTf9e2Cm0k9rvkk0IEzuxXYsAP/3E58UeyF6hRpSUaTAXcHKs6Cfr9hp
         r0Zg==
X-Forwarded-Encrypted: i=1; AL+hErGNd5oshZL6FDoACTl4fTBNMc97vf64QsA8ywF+Sdwk2EnvBKmXghmIaPDMdYOh+p50uVlTRWCLaDqv@vger.kernel.org
X-Gm-Message-State: AB4q+uE9j/+M75IQxOMEVKT/nUvJeBn20vaJX74SMcEqRAdM2qL5qWmr
	bryAz2gxNdYUgbPRLBqc49OOD3fpyEP+4LSf8Nk9H2vYkFeRJVwQgycQtjCq+SNbolHA9Du9BAA
	2VECTStnAer0ylCcZRJ6EhZQHd3Hz4cYvDg==
X-Received: from iola12.prod.google.com ([2002:a5d:980c:0:b0:9e3:2593:86f9])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:e82:b0:580:313b:1e44 with SMTP id 5614622812f47-58271b2a05cmr4411874b6e.37.1797613233830;
 Fri, 18 Dec 2026 09:00:33 -0800 (PST)
Date: Fri, 18 Dec 2026 17:00:32 +0000
In-Reply-To: <20261218070619.2954249-1-qirui.001@bytedance.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218070619.2954249-1-qirui.001@bytedance.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218170032.1260477-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] ACPI: APEI: GHES: Cache EFI memory attributes
From: Priyank Rathod <rathodpriyank@google.com>
To: Rui Qi <qirui.001@bytedance.com>
Cc: rafael@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	tony.luck@intel.com, guohanjun@huawei.com, mchehab@kernel.org, 
	xueshuai@linux.alibaba.com, lenb@kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Rui,

On Fri, 18 Dec 2026 15:06:19 +0800, Rui Qi wrote:
>   - Drop the RISC-V hunk. arch_apei_get_mem_attribute() is not yet
>     upstream on RISC-V (it comes from a separate "RISC-V: Enable ACPI
>     APEI support" series still in flight); the 2-arg definition will
>     travel with that series instead.
>
>   - Bound *end on the arm64 failed-EFI-lookup path at the current page
>     end, (addr & PAGE_MASK) + PAGE_SIZE, instead of leaving it
>     unwritten.

v2 looks good to me =E2=80=94 dropping the riscv hunk keeps it self-contain=
ed on
mainline, and bounding *end to `(addr & PAGE_MASK) + PAGE_SIZE` on arm64
lookup failure handles 4K/16K/64K pages cleanly without the extra
fallback check in ghes.c.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
