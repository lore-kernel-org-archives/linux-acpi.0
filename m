Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033966;
	b=PYbzk+dEc1S1wEbFxkTlKxmSjUpgE/kKa/2iQYtxvcm77NZEnF8Lut+uJSS7/gJyXodt
	 xe2mMBVUVJmW08SqZiJ4fkI/VN02kBbZb3xxy8Bc6cSHxQFXyfnT2sDjc2jcF8uv2O0om
	 c5V48NoLDmt+w4s15fca+HoDUnm+Vc+Fk7ufWqot5VOuEZ94khg872LFUUk9WT62Nblsr
	 4NKbemmhX+5vPSogTTq1PkALueI5OyZ9i2WaR70Np5KSqWZGrX3L4PosaqpUjruDb1WMn
	 XK+65MFMBuQxAijE5Mbs44UuwcYDyenZqB9I/5j7UGLMdK99/btJD7WIGfYOc/dYYFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cdCRumTW5akqkV6bxCkQwa5z6BAACEIC6KOtePXIPOk=;
	b=fjxswkVsRl7OXUwxF0mhuAkBkl2BFzI1rZSIxfnZF9DObVZ4qPbuhGzlCMB0NH/pR+v3
	 wAT4GbIdTIg8Pm1qhAdaQ67XauKdVESgzAbT5BKeqaCRcimsTtbY5yUughKW1/myd4U9F
	 ECNoVDjNrk/DREfsapne5XkUkRIprtdkSlmr8OcceIr3j4DIkNLTeYbFryVi6Qy/4Fo9D
	 UsauAIGi2i89K4IeEvr1Skr7WKkHnEx3CfyL8/u361oe9W/pWbs+ZRqo7O7b2A9t6ANFH
	 +8tiOrvZ+ktvLWyQXBFHx24Qw+2eM456NUzx0EA1H6TXbAUDbjXgY0ePS3rSX+SFLIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="H/sCdlAJ";
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A563C606A31A
	for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 00:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A563C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H/sCdlAJ
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e1a621de0aso923150b3a.1
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 16:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797033965; x=1797638765; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cdCRumTW5akqkV6bxCkQwa5z6BAACEIC6KOtePXIPOk=;
        b=H/sCdlAJWO0yDTxu1iULsNoa+Lzdo8oOFhLgRIjKnyvZqfMzCdIuVAIEbvxWuqB7Lb
         HxT6ZdKjg2Rz63P38RidjFTe+lCvg794Rvp6kCKPrGMCf0iwu+KC17uGxQqR2qKnYamV
         VSc9Cc193VqK8lYQJvI+O0x5XK3QaMY0UkvQ/irPNwbBvGgnImUlX5lE0jsGSP6XD3aZ
         Y013qad5kSvc/xmhKw6GM1n6dzcZ3UJMqMuHGthI7mB4XQPygPe0DpTj9nyE2aoDKfE/
         Fc/vmwddWpIZSONb6xiYkPL+rMi6b6gjt9js21vm2I3ihm17YS7QfB8TolxUpZSJSPVj
         YJVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033965; x=1797638765;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdCRumTW5akqkV6bxCkQwa5z6BAACEIC6KOtePXIPOk=;
        b=X95MTztsWy+atCAn00/zbNwNtJ5df/qLWunKGWdKeXqEfa4uip7R93fhDtHrkR1nzV
         gChgZJ7Hn4VKvGOJEOgKqAFZcqcntOWeC8/HoUoN2ccdVS9mtB7mDnqwL1jGL4T+sRJr
         GdZRpZrXjHHQLBzUhYtOzZGRbHu8hfaIKjvaBVQi117/eFqKElQnv8wcxNT9UIFOY0S3
         R0LygDCsQ3cRni4Hj7fps0+1jxpsYR/zS9iijkZBm1Wxj9jppGRuoNo4fdo64sYWp58z
         I4vrq2OQIISdpSpGz47NC2coLMVFM9wc4x4bQRf7QfxnmR/rJFnNBz8/XLzE67Zl06Bf
         Qx+w==
X-Forwarded-Encrypted: i=1; AL+hErFZIdOFU5DmsfJ0FEyUJs3Ws1HqVEuSnbcblm02UEBWiaRaPWbhCoX5Nj3Ilq6LKqAsoyr391vUZF2j@vger.kernel.org
X-Gm-Message-State: AB4q+uHuxkLOePH+Gd/95CgdBX+DhoQzyZTlMyBrFUPwLQfsC+4rMXWC
	ERMF/wQHHeaThkIAi2HOVxS9lCXSpgOfyTKBCNV42w5pXKVNIkMzBi1N9Yc+WKgD99Djy3K9G6M
	PB6Cl2cV0hpEJXW7ycx2wi5DEpkDyfjzNeg==
X-Received: from pfbhw21.prod.google.com ([2002:a05:6a00:8915:b0:8e0:5884:671d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:1ad1:b0:8e1:bab1:bc2 with SMTP id d2e1a72fcca58-8e985b7507emr209902b3a.47.1797033964734;
 Fri, 11 Dec 2026 16:06:04 -0800 (PST)
Date: Sat, 12 Dec 2026 00:06:04 +0000
In-Reply-To: <20261022115218.1937861-1-qirui.001@bytedance.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261022115218.1937861-1-qirui.001@bytedance.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212000604.1124127-1-rathodpriyank@google.com>
Subject: Re: [PATCH] ACPI: APEI: GHES: Cache EFI memory attributes
From: Priyank Rathod <rathodpriyank@google.com>
To: Rui Qi <qirui.001@bytedance.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H . Peter Anvin" <hpa@zytor.com>, Tony Luck <tony.luck@intel.com>, Hanjun Guo <guohanjun@huawei.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	Len Brown <lenb@kernel.org>, Chengwen Feng <fengchengwen@huawei.com>, 
	Jonathan Cameron <jic23@kernel.org>, Punit Agrawal <punit.agrawal@oss.qualcomm.com>, 
	Osama Abdelkader <osama.abdelkader@gmail.com>, mrigendrachaubey <mrigendra.chaubey@gmail.com>, 
	Peixin Xie <peixin.xie@linux.spacemit.com>, Vivian Wang <wangruikang@iscas.ac.cn>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Ricardo Neri <ricardo.neri-calderon@linux.intel.com>, Dexuan Cui <dexuan@kernel.org>, 
	Dave Jiang <dave.jiang@intel.com>, 
	"Fabio M . De Francesco" <fabio.m.de.francesco@linux.intel.com>, Breno Leitao <leitao@debian.org>, 
	Terry Bowman <terry.bowman@amd.com>, Dan Williams <djbw@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Rui,

On Thu, 22 Oct 2026 19:52:06 +0800, Rui Qi wrote:
> Return the end of the matching EFI descriptor through the APEI memory
> attribute hook and let GHES reuse the computed page protection while

Nice optimization for fragmented EFI maps on arm64 during error storms.
Heads-up that the `arch/riscv/include/asm/acpi.h` hunk doesn't apply on
mainline yet since `arch_apei_get_mem_attribute()` isn't upstream there,
so it'll need a rebase if you're aiming to land it standalone (and
initializing `*end = 0` on lookup failure would keep the helper contract
clean for callers).

Thanks,
Priyank
