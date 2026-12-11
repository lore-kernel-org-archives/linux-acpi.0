Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033522;
	b=3d4r5dLp8zVqmX5ysi8XCnCVLqPd1LTr/fEJWBhvID+qt2sB3Tk1pUSOB1PMZPwq1UbS
	 HuoAvdxMc3WQoGHbdI4Bx1tedqA+FWk+1xhsGBmZqfJm5VayG862c92UnqcsQoDaJoXFs
	 aCgsDmNpvYv3T3JgdxSQadJKTPD+lUkEs8JN1YfuF8UM5/9ztUfmcD2efrsiADXt4wsGP
	 QVTH+RwaN0+YjRYh/yqNm9h0eaq3jHxP0zZ86zmKELH74tuk+GUeciLG8JXI2A03EWM1E
	 4vMD1Olt0yupW8UHIjArYuUmfW2YaI9yMEE/7/ywHX/3/YGnBPbbW4f+R0y4oo2WM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=q9iD3RzPs6biy/oGlpzfrXmLTxPg0tA5ghzTPV7bFvE=;
	b=i2gX2zxPIahi2Mo1lg7vA0PJIAKUA25kFBndyAiiXNS+51ImnTdpSOGPb1LlyOiHQrSe
	 amOgTY5Q0+VXQ1IwwRtQgcuW6y1iNZlCXiTlIQEG5DRoZLIamaUs5RV4/QHusRxO+wiS/
	 M9+QbXxl3UsBgbLQBLgI7zO4corYyVPilzOAwE0mm5eg4Z/5X8yQ30tXpG7Ewz8xIXm7Z
	 4ljKY+2VHQJ/GNQrlgAMbVQl6QmbPqks+t/YAn8clJnNpYTTGhky3SnrosB3Iv0oAS9Ee
	 GtPiK3n8jX/n9yXcqfiIM0Seo/Z/p+QfZmMzfVEqwltszNRwyC4oekgo+iLTxw7YHcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hahUKXuj;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9DD606A31D
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 23:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hahUKXuj
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so898218a12.0
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 15:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797033522; x=1797638322; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q9iD3RzPs6biy/oGlpzfrXmLTxPg0tA5ghzTPV7bFvE=;
        b=hahUKXujHEkkIFq1Ux99XLpL+U4uEgIMiV4kr1oYLWZtHIjvg3/9kUEvlnH7CK41Ge
         LjR3EcpV2DLsEbwXEi9GqZ9yMCvYWYx2Ocdm9NyD1N8FLdnBseBiexPMAUyrAyyRRKbr
         1lo6BOPprbqi9xbsuUY2uN+ZcWkHmyylJwJ/GZNnLaK2krL2O29OkCGLsfZU/DpkNpjM
         0QPRl1I4nSBn77UcgauFXTl8yC0mQfJU/fuySPCzTs1c7httnxs3U4rYfsp3zUvCLRDS
         LqEDoIlRSz9Zq3yMndMsSuKG049+JQCn8+xJ1qLf7E3ZRhtpTi64xRlDWT0BP8GgM0z4
         0WCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033522; x=1797638322;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q9iD3RzPs6biy/oGlpzfrXmLTxPg0tA5ghzTPV7bFvE=;
        b=o2h8ANd3JFOPxArJqBzI6EY+JISeryF9Wa0EXNEDgzj8IsSLlqNWkbIJz2aBl/Zveu
         HSHcQETcKny16xUdq4CI6dX1Tzs8FU3bb8wsM0yE0xjL93lpZQUh47pqM6F5nSmg7VWF
         3UTe3JvNfsRiNs/NNRie0Fb4AbaNBaXHwhIwUZk7S8HZ5lpReJ7AmdIa+UhePddgRU3h
         rRtu/60FaduGsA79Naa8VeMQ+SYCnT4VS+IAZZalckTFMXVAlXXsZccV8JP+oj1yT435
         U2GO4X6OXg8teGpmPoE7HbRl/EY2pmtLskqnqwVKLnlfIuxad5DY/ceh6McqhK7R4LBS
         4fmA==
X-Forwarded-Encrypted: i=1; AL+hErEOjcFy7ebkniqfFCNI6l5g2jfSEuugSr83RpLwJKEYqpQxNeGcV4hV37uGe1M15s/I9HZPaagUgM7i@vger.kernel.org
X-Gm-Message-State: APuU4Z/IUtVAZlGlFaHG3dbldSCUM5ezqb6pFweAIyJ3ikXv6WeLm/ky
	mSE6WksN71TLYYieykU6itJhAWT5cHDq0TswdN5vmLKnrezJ/meLWn8Lq2qUFTsb2oZFy7LVCBc
	YZOIBo9YG+A36kfO9MjqDm+M9EpTyny2Qaw==
X-Received: from pggo29-n1.prod.google.com ([2002:a05:6a02:829d:10b0:ce1:50cd:1de2])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:c883:b0:41c:2370:1961 with SMTP id adf61e73a8af0-41f32a93de3mr3940424637.75.1797033521383;
 Fri, 11 Dec 2026 15:58:41 -0800 (PST)
Date: Fri, 11 Dec 2026 23:58:40 +0000
In-Reply-To: <20261128095546.1364-1-luob87709@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261128095546.1364-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211235840.991346-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] ACPI: APEI: GHES: drain per-CPU estatus irq_work
 before freeing ghes
From: Priyank Rathod <rathodpriyank@google.com>
To: Bin Luo <luob87709@gmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	Borislav Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Bin,

On Sat, 28 Nov 2026 17:55:46 +0800, Bin Luo wrote:
> Convert the estatus llist and irq_work to a paired per-CPU
> ghes_estatus_work structure (all callers hold a raw_spinlock, keeping

Solid fix -- draining queued NMI/SEA/SDEI work before kfree(ghes)
closes a real teardown UAF, and scoping it per-CPU covers both x86 NMI
and arm64 SEA/SDEI cleanly (confirmed x86_64 W=1 C=2 build and arm64
initialization by inspection).

If you spin a v3, it'd be nice to refresh the stale `ghes_estatus_llist`
comment above ghes_estatus_work and maybe note the PREEMPT_RT cost of
syncing every possible CPU in `ghes_remove()`, though the lifetime fix
itself looks good to go.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
