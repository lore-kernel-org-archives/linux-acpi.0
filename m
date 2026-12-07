Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665971;
	b=fxZ4Mt1m2kVNMN2WOWpOAQ+ZS2u72eAr3jHLuU44DbLxvbJiQ4BHPx33suPlsr6bcz8I
	 Kk9FtJvhqx3dssl8kKxMcPx8bIw0eKxOlXXTYfyjYDKuIeUtIGWPoD7KNizV1LV+hOs5v
	 PEYRNp9WMAqxV9oYdVQIh5t3jQDhLSwz2yAkqNlaNMJxz/p8AN+oJXEytlMXu016bUsz2
	 wikIgHvF5im6FXU1L85A9o2YLz4GhfNvP1VIaNfUaffOncPMFe/LKGF4vBiwb3OX6CPXL
	 1nhk+6gc29SvuttppJMpdn8J5F082bWnQfNw/2YqD7rcqtfdcSCiaue+5EgvaJRtzmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
	b=MoWHjcWI2tIcQN0/n5SXrzmsalPPgY/RmhNqT/VWO4dr+t99MxA8pJOjwXHbLMJzo2UD
	 KeASJhlnvWr+b3kOu1jSXF+GX5d1hRrZmAy5bHGM3OgHsJTGTqpnhffTNmFnZKW9X9tvK
	 Z9sM3XP3PWf8FRejrboX22ZRD+8X/1k3C+IfqY99gmD2qE9AJao47U8NWgOyzpsU8se2u
	 6KzixZKOnQq/bxmqrwpKz/HXWaEhxZ48LtePovDmamyhfUSAvFxt938dDqj+gGz5fkdPv
	 uBS570S+a+RJ6yBIBztEAMAnz5mAjlpUwtcnGDPFybmXYOyHmA8LLAcOuBGlVfQ13yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ITlOlmds;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449AB606A32F
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 17:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 449AB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ITlOlmds
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5364d86f7f0so46045541cf.1
        for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 09:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796665970; x=1797270770; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
        b=ITlOlmdsgKcACJk+fsJmEb4EgMGxbjES58pOBVYAJDlJAysKI24GQTBdp5UhNFyaOS
         6SWxWLJI3jusX2ZV1gdRXbi7nejWzqIR4goZRtZe/aPiEwZOW6IbWkePeS1sfOCGcAmw
         67yxxdAa1fPzUjgznSNUv/jUVsSxbV8nHMciOQFWjIa3OfH1F41jkX7/ApsonxJfY2lO
         SHwjHs1+O98SoTVE3213TOvWeUYZ6I9C9sAhrLelp4PdEmCuVMfAicl0jaWvd6nk9LNH
         ED11HwYQr0RkgLbmFTKRE7uxe2yLZ6w/VK1H+AZspPwLGN3NmIUMzWO1GQFV1M0n7mRJ
         vGOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665970; x=1797270770;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
        b=RpDxyaZeXL169D1NzJbFmwgLkCexXD5LPvTvO8CV9K1CLTrK9FU1gWTio1V/GtvacQ
         q9PbhIk1ybmUz3/n79Wa5rl6pyXlNH7swIUU12VMqB1W/3+Fu4F7W7FR1xqb+fpFoMk3
         di17Sefk+wrmarL1ggeEH0qjMB1uMKCnCU63JmIYsBjbo0YJhH5lqjIJ9CkmiRIMPDGf
         VIxAAVlL7Td+PksWUsik148wZRWIjUTciw8XAJYGGKJOIKuU/rCqs7KA84z18IC277vd
         CcrURTQ26MtvueUAc3TMoTMorC/sxLPqJrgrduFm+BjGTMgJ2Zguz60e1X3BVVekYMcL
         mSMw==
X-Forwarded-Encrypted: i=1; AL+hErHwhWjw2Ly0TO5cbTXeKsJu+0EWt2XghMISEONiNAYnLIF6DaPEyp2DfgGoyXV1GcaE9m/e5rsdWjfU@vger.kernel.org
X-Gm-Message-State: APuU4Z9TfVwhNokhnAsaH81GMqD1uao3pQF3pVBdlgbCaYXZ6nOqZtq0
	2B3iA1XgJdbuqQIbMl7uZ35pCS+NT5GKxkfWEScWoy5Or6Q9R4vS6ukfNnJHyuLRPRY=
X-Gm-Gg: AZFdTZfqusQg4l3A5ha8x7Uhe0vnjVMY47LCWXhNFmu1graG8usd6M4O45t1cvXb481
	DDuQM5NdL5zU7WXbjEe7NnGcOBhgiiMzu2oQeCJpTUzCiBWmWKNIAjugBh1NTshw349aTunC40A
	x1SaU+dzhy70JRTD8Dyc2mP2lZUomCU0p10ZphKX+K6AbzvgjBp7NlbWB8Ms0p88JfAUxisryIm
	J2te8+1MTRTmTWnxIzmrJk6pwCsHrhLGru67he0qjBP0SsB8ML36qfcQ2LVaJR26iFWeLglSEq/
	kX0+saEHQDpV8Q7NDc4PLMrv0hUQmvRBQVaDHU8LbTeUECATFcLjtYvkQuMPgdJpU92Iz18qbCO
	FsystM+9/Ov/39Mk5c0tau1ZLTArI3OZvUFIqqVoKW9Ggys5w8R9GNewm3geHyVF18z1sJ+o5Jk
	oJV/Qu9uJwngw4uzjr8WA5Y2kwW7KbaSCv0mlWtaKxRuwp92UW+Tv06yvRis72XumBLmPC+ozpE
	MF3gt8kC8CnFJdMbkl1u0CSTdvnXl93ChutxEBPGhsgqJbq5TW7FmJzp5hIpn70BjLng9PLuFeG
	DqcXbTrlHoRQ8abK3jCKBhAv7QMXP4lkK7jvxxPhDMXJM5smstq3/oE+7q+KKyNaWMwsWnUaR6Z
	T7N/2jx4=
X-Received: by 2002:a05:622a:4d3:b0:535:a5f7:d586 with SMTP id d75a77b69052e-55e38d7d996mr152829651cf.64.1796665968307;
        Mon, 07 Dec 2026 09:52:48 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a93b2sm93587736d6.38.2026.12.07.09.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:47 -0800 (PST)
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
Subject: Re: [PATCH 05/11] mm: switch to runtime nodemask length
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
In-Reply-To: <20261127230128.111933-6-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-6-ynorov@nvidia.com>
Date: Mon, 07 Dec 2026 12:52:46 -0500
Message-Id: <179666596673.2841792.5088745516095122436.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking conditions.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

