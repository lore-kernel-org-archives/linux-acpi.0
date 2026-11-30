Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068780;
	b=NXafxBf++g56CT519Dm/xYGvuULXiSuDkUPqtPivchbk/jqNYf//F9Ut9if2dG9pb1YC
	 PrNXFAEe1BDAj+xAcygewv4+rPeMfn0MSqURNDisn3WR4GgfmUUbNh9pSCl1MGLWIQh0i
	 Sqr84SAHMHSO3ZLL43Ywu1+s4B1Uk/WeTsahqIVSAH4XP1DB7RCXoSJ5L4RdGzQM/t5OX
	 cuKA54Mbqwlr4EgUe8BlnEGlor2v1NjM7SkyS9Bbjt47XwNxVzqqEYVP6uWi3f5VGTDzi
	 2VHcRaECczFigsNCyTOKdM91wat9kzh+4tTXQ+Yse8UfOLVB8aW5tjYfCOoxGfvZRUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
	b=Q1ncD3epOTC/Utrrn4t8RU7LclevXGcA99hA4UfbybkR+FLTdEfynhxRbsOzADr0yec3
	 9yk/ZgKg7yn4VtHBYihBLBrhDH3hHdTSQ7qIAuCz88/Y98HmM0R6y0nrXuA2QwVcyLt/X
	 EXVyGEYKWytFCn8R92gfH13kNI6VgnuLRfY8v9RI/urVihKN7cWkwDr0Iuk2yo2D9TJGB
	 MTrbTCiZG+NHz87dXMUtx8KZZuvuy6E5J+Az+2RN8spSzYmhJaZb4gfkOa8mqochc9xtr
	 dHMDvErP8vJVIMXLjhzolAl/kkxYE8rcKuFSrT2g9fs1+IEGLpAQ9emv0IYFs1HyChA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ik3yhCgV;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49B6606A327
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 19:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E49B6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ik3yhCgV
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5361e313e63so152762321cf.3
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 11:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796068779; x=1796673579; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
        b=ik3yhCgVA3t9bY9VAfKag0UjqWRi72YHk/qB+SfuWNHSEO/DOU4yv/hCjYGMH65Xkg
         H7vp3cmcpxA0MO36D1ZS36gjAmSx3VOX9+QQGjVqrv09z+gb0Yvinp2wYICmveJVC95d
         tNeQfVefu6Tz0jqI52Xk55oahsUDPbVrqNRR4k1nN/Harf5i5gmLyd7gCNuIuatR72v7
         fCYrctzcXVfLDRnW9Zc1nmCbxOP7zuLCSZlcuWXEIDuakoTPjA6ZM+xtGTwQj5eOagCg
         MqmACyFhVzilgoGAmx5G1+e6/hz3Gn76cBXqVBcH32mMZTSo1Eyrsz6122mUdRJGmuV/
         HwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068779; x=1796673579;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
        b=hxvU9dwZpn2nYRjGKjHkjrAysHLDjH/Ob9CNsL5KHvsCE3T3ahQT+1rxkk5Qmimqsq
         yVbyv+nvLK1N6JT3zICdPmyaFrgISi17MzHluAFv/eXt9KKVQvcz9JkwZ0xor5Xap1W/
         z22qFiOyFBAEtB1YO4UuYWRJIBgA5GVuJcGCfYvak2HT9JBAngi7ebloBLO7NKlgxf/c
         8k4Yxos0MAqp5mXqNnT8aU4+Xs62VDpwohxiyHhhxmx07DExk1+2C2W+pLHZdpDaQ5Ld
         +yIszIcH/3viq4tVul/rCL0zzPZT2eYTpwjgQ16pTeWd4s+wtz45GIWtvp3A5IXAdrea
         U7bA==
X-Forwarded-Encrypted: i=1; AL+hErGoQt2mWTL//HUaPLhaDByi+xMF1dEei5IaOwiK5vFlIzC0vbL+dcpxUJGBREg1tqfRZH8Qyzv7UmSA@vger.kernel.org
X-Gm-Message-State: APuU4Z8cSUOqItvZ3c/q1dmVXgDeTHl/qw2yYsF6xcsqGICWCFV9LlPa
	OdOpfUdQYAbO0veYONhjH9H7Dhm2JgJ7saFWaHFMieVJU1v9Z/LTaETlEQP1m8PlVUg=
X-Gm-Gg: AZFdTZfhF2np2tLZnS5vcaefyd0L8P7X3U07nmo2mS9sm/qqtXzk0vTYJ1YuP90oIyl
	bBE/q9ex+eOPAyNfax4E8BDDZ6teoCdlQs9wfng6omE1F0k2lyTFxFS2V6pDjhaKRm2DR1PqCs8
	FW5dDRCsUsrXAavahVRvWRdwOF65+ydbaMv6CR0UP0/+mB1THSGZCW19C12tKKOPhtyhVTeEc3s
	wpddm7wGwjNHI2yLrmXlnneefpp1OOh/CUk4ThlWdTg8jYu4yCulgpMNbhGCNZ4ztErQSFahVcO
	AiXogE5gc+nJhuTERJXbrsr85BSuyMOlR9sPE7zqAV+PgpfhfTeOAZTxggi+v0Li+6tQThOrVZB
	GXMCcmL6sZG6GizBZSWu18oTgve8Getm1b29tCRp50UBaczGXrd4L+2MEUVw1goyUYnwf8s2fdm
	K9i+SWvAIAArmSZfH0VWobcZIieeassmdqA5K/njxAKEMSYqQ8UVcQx3P/tA5S3U7TOI4zaAsDZ
	FiH+u0nINp5BhzSeZvlfD3gK5s/OATDIkiIo3TvDNi1BAAHGnCimM5G0aXpO2jlcbot+IJGp/1r
	sRHuXBI9nZz82VwxlaNc60qG7gy2jz4tCupIBiAQ395SKKGCZNlqXHusueBs8FbEirlfuSifjjK
	eT4YwgsY=
X-Received: by 2002:a05:620a:a982:10b0:949:c532:c427 with SMTP id af79cd13be357-949c532c487mr4233863085a.10.1796068778834;
        Mon, 30 Nov 2026 11:59:38 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm2655922785a.22.2026.11.30.11.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:59:38 -0800 (PST)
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
Subject: Re: [PATCH 11/11] nodemask: add cpumask-style operation size
 bounds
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
In-Reply-To: <20261127230128.111933-12-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-12-ynorov@nvidia.com>
Date: Mon, 30 Nov 2026 14:59:37 -0500
Message-Id: <179606877701.412063.14508847057119050581.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> nr_node_ids describes the runtime node ID usage.
> 
> Modern distros like Ubuntu default MAX_NUMNODES to 1024, while the
> actual number of nodes is typically smaller. All nodemask operations
> currently refer to the MAX_NUMNODES, which adds a substantial overhead
> on every traversing operation.
> 
> Simple switch to the runtime nr_node_ids might hurt users configuring
> their MAX_NUMNODES to reasonable small values because the runtime value
> breaks compile-time optimizations in the underlying bitmap API.
> 
> Thus, switch to using small_nodemask_bits, large_nodemask_bits, or
> the precise nr_node_ids, as appropriate.
> 
> Bloat-o-meter reports 1-8KB decrease of .text, depending on NR_CPUS
> and MAX_NUMNODES. With nr_node_ids == 2 and MAX_NUMNODES == 1024, basic
> operations like nodes_copy() are ~4x faster
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

This breaks cpuset.mems :

2 node host - {0,1}

echo 0-3:1/4 > cpuset.mems 
before: succeeds - result: {0}
now: ERANGE

echo 0-1:1/_ > cpuset.mems
before: succeeds - result: {0}
now: {0,1}

i think nodelist_parse probably still needs to use MAX_NUMNODES or the
cpuset code needs a change as well.

But this also has me concerned there are other non-obvious, silent
changes this patch produces.

-- 
~Gregory

