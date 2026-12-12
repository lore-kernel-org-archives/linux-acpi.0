Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033802;
	b=asx5jGJdDAfXfjvW3ZzMyiDlTNuspca6VT99exbP1ob0JpIjEE0ehod7jKcAbQM8WL63
	 R0DD1uBISEPIRveSx3h8jDrIKlKXomyckv4Wx+Sces1CYYaP9hsD0hJs3apIZmShxLF5u
	 uLiIyGGcg4doTd4AirPfa4erwQm/Gpu6DyFaxMjqbJGXEeZbSUVYt6eHfmRQCzawnOJtN
	 9UbFn6Am7HoBwrXLBGv09maIHDIWzfGDO8/Al5QYswWpp4LsdWa6mRU4Kc0QH3fXwA04w
	 1Dj72bthIyjyE2BkAz7TPxKapDiE5wOdplUUcQhD+ztteW7ICFzj6jLzzuk2EqJMkQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lgyPh5/hYPH4AoGy/BVP8hs0UC0PLAjzlB0HJz3rKzU=;
	b=Zcz40Xah1OumpmoCk1fZIe9cnjThG9DGDYpmVLintd9uLOmYy/aH30CsTjDyvTSX6Y4T
	 /sHWhpS1OHT2L4UaswufX6GHiS/o8nldS954pl3pdKmb/jUwa43F/qJOn8FedU9XBOYw2
	 VUeqaNd0jTTKZjLKkBrGn0srGto5tauWWQu+h3OSDt03IFKkk77nL2Jng0nXSy3HcsotU
	 0DkDh56DECUI4kvT1Kisjov2TxUZpXgmvkpkaG7i9CFGMNHu95lbk/7Q6X7ljXEsx64bf
	 bkU9HThHQ+bZj/vc8gDAPu33e67U7wOh/lywAWuK5rZcXgcUNKgp+9O8S+N1aprFJwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cob+J6y3;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA89606A31D
	for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 00:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cob+J6y3
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1482477a91.2
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 16:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797033801; x=1797638601; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lgyPh5/hYPH4AoGy/BVP8hs0UC0PLAjzlB0HJz3rKzU=;
        b=Cob+J6y3U13CNiW+uSPIdHGsoTi0YowWgHx4IG1wLgDcR8qBAOHtPCBIaeQoDMV9YY
         MMCh9vcN2p/vlkY/xzcuxNzQGqTzkxxt1KFLBNp0zhUHheNn2IDi4bWhZK9yeVIg8ZMt
         Tzz5ARV2PugAWGSelpUHBOe60svNmdu5+CiO1FG2nXcw35bjXSXjms2ytVw8Fqm4bHgE
         WuI8qB3MY1Y6dwBCvNRfXOVG+5KZh84mosfzn+4XSx1O/uOSpXXvtmWAcmRfYCeJm0PO
         n+epB54dP82aXRWXGaNf3ddhDQ5UjpLqBJTbeKuVxRmm5GMnzfYnC3Taq8j3/whDdLAt
         HYhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033801; x=1797638601;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lgyPh5/hYPH4AoGy/BVP8hs0UC0PLAjzlB0HJz3rKzU=;
        b=mTlIKx8RI/366rDufEx+offd6GdBGiHjVxVmjwOOmSO4AEGDd8ueu8LnYHUEvFi6Rw
         AD1OlWMg44Whu404cDU+jsiMgbV9f3vY+ZxlzxB3EzrqD0j7TNAQH0tEDCvuGm7/VIKe
         Jacv1ledUK/n8JM56HPMufxbKDkDm5ws8d4QyOiaIdu5Msohk1+2kPnZUN2c8JLKGJsC
         qLcrSAWxD52aCd5cvEL4XBRjuFQVY5HPhsdGmpEg22SAYWo5HAK5OW8pAgyYHQDnOXJ2
         3nYlZmdtmXCAtW3UqQVSe8ULX1RFrJxVQkomdt+Kju9G0J3FAsf3gi+raZcDYJRq+osR
         qOAw==
X-Forwarded-Encrypted: i=1; AL+hErGb8OCZg1gqh+cGdR2OMgPN3+Xa/aCZoqDqJ7PDKJ3UhwRthI1hTE6EkAc78J/E/71gJ2N7jBnnGQdU@vger.kernel.org
X-Gm-Message-State: AB4q+uFsJgeKMmD6YgQCWrH/a82YaOHKOSc5QMhnZmZZDMss9EPu2C7u
	eFIc3rP8lDL/rxjsp7TJRjJuxXAiaSFp1Qip/l58B/CIjcrtYCNYn9502gDuRgWjxTmb7MwDSYk
	BqyS7A83LNB1z8LIJj80ZswXPbWdbVmBNqQ==
X-Received: from pjhu34.prod.google.com ([2002:a17:90a:51a5:b0:3b8:6470:87fa])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:35c5:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b8ba7e88d6mr3571661a91.20.1797033801197;
 Fri, 11 Dec 2026 16:03:21 -0800 (PST)
Date: Sat, 12 Dec 2026 00:03:20 +0000
In-Reply-To: <20261111-erst_missing_id-v1-1-ac12ba315d3e@debian.org>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261111-erst_missing_id-v1-1-ac12ba315d3e@debian.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212000320.1071426-1-rathodpriyank@google.com>
Subject: Re: [PATCH] ACPI: APEI: Fix ERST record walk looping on a missing record
From: Priyank Rathod <rathodpriyank@google.com>
To: Breno Leitao <leitao@debian.org>
Cc: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Borislav Petkov <bp@alien8.de>, 
	Hanjun Guo <guohanjun@huawei.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, 
	Liu Xinpeng <liuxp11@chinatelecom.cn>, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"

Hey Breno,

On Wed, 11 Nov 2026 07:50:01 -0800, Breno Leitao wrote:
> Remember the last missing record ID in erst_record_id_cache.missing_id
> when erst_clear_cache() is called on a failed read, and skip it in

Nice catch -- breaking that infinite walk against buggy firmware is
super useful. One catch with keeping only a single `missing_id` is that
if firmware exposes two bad/missing IDs, `erst_clear_cache()` overwrites
the first one so they ping-pong until the cache hits 1024 entries; it
also stays sticky while `/dev/erst_dbg` holds refcount > 0 or across
standalone `erst_read_record()` calls, which could hide a reused ID.

Tracking cleared IDs in the cache (or keeping them marked until
refcount drops to 0) would cover multi-record firmware bugs cleanly too.

Thanks,
Priyank
