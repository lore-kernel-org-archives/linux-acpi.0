Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667318;
	b=vOivq6G3DF3cKoZodRq2mQGmbMKdNDuzupLdQc1wcMHP2j1P9FnDGHLF86TuWsosOo6j
	 MIwQidbrUvcQDuZardkVeO4iWu6IxcAtMlE1b/GvYvFnUcDZ0sGhax6ziy4cYfROJ7yuM
	 m/9PlLXnyghufO7Ya+IWCdd5k/HWL9jL98WdA08+qdXUHU9o3ctkWOTOm6ARDrBQdQJyz
	 gaT4FhzngFeRHE7eZw8EwajTrCCz9YiRByUN1dUEzFHgJPQDmkboU61yRsSc9GEgQn+r+
	 ZE8uNuthxMIzaGftEahSx4hnTnXcyOCCVPjIc4UWg7W49dgUovgO0lZsPAvrlZLq5eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
	b=3FTzFOgOa1fP2McVts1xfOelBnGVExW/jC95iBV/QyyRobiqceyBBJDtH3arVt0UaAN6
	 A4D7QS1nCQQJUQaMR5LfrexLpY5wenO+LK1u8bpAWNQE82PwYS3GCoq8rI+0JJP5X6xrZ
	 eR3A7w2pxreYkAXXelwCXtdMxtTNw/N9ed+OBFqMDssjNfbsqN3OiiI9+9qIdbRIM6XKa
	 Fk79irhKWG+W+lyfsDjVV7S4tXz4CI88cc6IPxZQg/tzFTctLKLtjrzaCeovq4E/T9Qls
	 WYedOVcC3ZLelmcU2Vn+MBS21mnR0ExEoZ2/r8nSyIokuJDIRpMVMnHPfEoOdkJlIRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uELIKIYl;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF83606A334
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 18:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF83606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uELIKIYl
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f22a8515eso301972685a.2
        for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 10:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796667317; x=1797272117; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
        b=uELIKIYlHgJoAZoughXMOU0bIO9cTFfLT+9VtltGFKlaCXBxI/BQLAzg3MotodvlNl
         hOVhkWTAJKFxXg7cUPqiRuPYyxii0U2jr4hV91wfezorBMDf2wPk/hcgIFztMfMmeqcp
         lMF5KBanYJN32NYAcVBYOkpdnx87X4lKl0jcE//5bVMwQrWdcmxBlcuQjZlcqMONeFk+
         ZY7xDZuopwu0X38FKRHV5cn8/p3C6/geAsIBnFpJCh6b4dBBllL6x3sOcryOe/X2KSNG
         z8mA3XkPoelzLp1zwlRA+f9d4105a40iNiD0FZrfzJbLApq9UBDY2ljuXDVPI74+unks
         LMNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667317; x=1797272117;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
        b=2TMHPjYwNeVj8niF88Sk/YWRmWrPjytE++89Kw8wWGz5+fAnkUD29lutLnhGrywtE7
         N1/HsUn07YufIvu/ocYiA1N4AXiswmCfVC8ZqV5zinPPcbo8M/QiIXlzi3xIlFhbxXas
         ROM032YbhCRpscW82ZnM3vozdkafYgY9udntSyLz8efXKwxip/6SmWgs34atposC1cb2
         +9xPWTqqXR5O1b3AVn9wCu58lTc/mOlZf7leEVt3oXIQbepxYyR1I1CqunfsZMt/oJ7J
         yi7x1/0ISNz+DYXiStzImcXNnX7/ncIecMtjXiGE6wH5SR1HGqYhKCBjUeEoXOdnLQeY
         w4eg==
X-Forwarded-Encrypted: i=1; AL+hErECL8Y3nDqqSEi9ClA7xJW4+3OA9Rj4HkkBUjVDvEB53U6aLIjBV8tQI2sRQyGrCG7cY1T98uhFDOcw@vger.kernel.org
X-Gm-Message-State: APuU4Z+KBodERCs/2Fjm+NP+wg6FgTGsjxl3XGKQRB+6X+0++1OyDRcE
	KsPl9Cjg3el2CMCh+4axnKqGvPSr4QWQjZ+lhDmkVYFSYWLllJU35eblhRej7dAsZuo=
X-Gm-Gg: AZFdTZef8ccrZtqLd9ovdwQ96z5KzxEzj3+pVoBJf6IEej35J3Cq4SBglGs1g5zY60T
	tsPIvnNmboW3heKym0bwfHl7Ep8kfRrqV/IQf6u3i8/4gFWwNeuE4ZM64qOSuvWKQT2n9Vut11f
	cVlJrxXospZ8GnoUHZEPlNoAg3dZ6CXvrVZoLxcdgeotBpEjyKtLhKWcUSSK0f2Qw1XmOBvi82w
	V0+HifzhrZhGvleYavD0onzCqYLG4GHcjTGRIA4abSX5e4Tebz04kGbkCY5iLsD6Zy92huM5Jst
	N6W6v56q3i7lzXnuVe7u4kQeu1mZkspDJ1+8HwTQylXd+S7H4YyfMDKUGeCJALdfUE8dovZquy4
	2FQenY0qBbyOTvC3jrjQVlLe109w7hLPGfpFd7g4CY5gR/UW9GGxMBmiQNMcMourDVWLsHGq4qT
	XC9yr3Fz3gKi6vvTKyfD1Nz07NVuP1L8hNrnMkb0LUTxV3N0V5BS0jjhUeOR2nXQUOe7wUClhyv
	KRh7l8kVxV2IA9bdkv+jYLPgDuWvRwnuNOU4O9mZr3WxJy9FSo7ojnsbozaVIFMO3CRVDKKCewP
	dI9n4brCrUJrB3L5vCpe70nMD4Jssd+S7zlmgGUZRnlDuJbB2ZrnSVdTWiENMxBKlG9h3qCzT7E
	jJ+aGB3U=
X-Received: by 2002:a05:620a:618b:b0:947:8354:c694 with SMTP id af79cd13be357-94a82df5783mr1643579585a.49.1796667316959;
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49f2c5sm977321185a.17.2026.12.07.10.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 07/11] ACPI: NUMA: switch acpi_map_pxm_to_node to
 runtime nodemask length
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <20261127230128.111933-8-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-8-ynorov@nvidia.com>
Date: Mon, 07 Dec 2026 13:15:10 -0500
Message-Id: <179666731037.2841792.15795392216532420375.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking condition.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>  drivers/acpi/numa/srat.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/acpi/numa/srat.c b/drivers/acpi/numa/srat.c
> index f5616830f5a9..d7acb2e973a3 100644
> --- a/drivers/acpi/numa/srat.c
> +++ b/drivers/acpi/numa/srat.c
> @@ -74,7 +74,7 @@ int acpi_map_pxm_to_node(int pxm)
>  
>  	if (node == NUMA_NO_NODE) {
>  		node = first_unset_node(nodes_found_map);
> -		if (node >= MAX_NUMNODES)
> +		if (node >= nr_node_ids)
>  			return NUMA_NO_NODE;
>  		__acpi_map_pxm_to_node(pxm, node);
>  		node_set(node, nodes_found_map);

This code is used during __init to actually fill the nr_node_ids map,
which makes this confusing if you don't know nr_node_ids=MAX_NUMNODES
during __init.

That would have been helpful in the changelog.

I doubt we'll ever allow adding a new PXM at runtime, so this is fine,
but please update the changelog to reflect this nuance.

This is another example of "subtle changes" that aren't laid out in the
changelogs. I agree with Lorenzo that these changelogs are incomplete.

-- 
~Gregory

