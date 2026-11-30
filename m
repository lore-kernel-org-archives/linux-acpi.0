Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067862;
	b=aDsKD0SxzGXu2BKlIqgDwoWHgvmX+GXp/yzQkfnI3qPJJXEQbxxpSZGJtjniJDVK7d6w
	 M7IDtZEr71AH7SV5o3jE/Hd2YnaH84H7cGL68+vrkXHSUHfkEXTSazQr7SzxF52zwvCkJ
	 zdR4RsldV3WkMU1OTYFmW72Uq2rmk3gYIXH5/bZXID5uy+HDzSk9BXi/SHi/3tY6DOMQn
	 ebU/25Un+166ZsNYajx39V9jo7a2ZnmZBp9/jC4FujrroFcMsGLk+BfXisqPRvvIUOeqB
	 EkMriAVlVAGUOQGzOn3G8CDcXEfclj3lCH781+3HRfZSktv5KzONJJWSsDg24Krv8Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
	b=wannV3gwe3Ib3GAkSUBXoOvWZNQHLyG9NXJvy6pLk3wVFCMHq47jKeYxHuZRXFql0qts
	 C9dgkzJDDucL09e5EJsXwXSJ+a2+/wr+oZBNb662y68vXqEKZHZr+kqlK2iOIDlVVKHbN
	 c9xhEyqME7IUPCYKNs918ifvM+LghND/G4k2zv/saKDlj8vGnC72Eqw9rIsAOy4SPmNTN
	 IsZ2+ZzN+UDJTlq+So74eC5Gw9WOksUHQ+4LkmsFTvS/R+t4hMMpsSXbuh1VjSl7sAa3u
	 bO4aCxhT8SNCbvIfx2Vu1tAt6t3rmYfRgxuRZwq0YSvpBJadbzii8dHB9sM/d8azEJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=koU4ndb4;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49496606A32D
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 19:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49496606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=koU4ndb4
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92100b756b0so83312196d6.3
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 11:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796067861; x=1796672661; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
        b=koU4ndb4k+B8k88hd9HhWnGJYV60APqA7+gZIFPfVbTmjnrxB9RPqcPizKeLYD/vtq
         QiuGajt48M2TGr6ExdcZtKrS6kipWoAfY10GsYhlhcKw08bLaqEaVT0wljhJmivcJlvs
         vuKJE37tmOxwWp99n4Ikv7zMieBHIuppNRmi6VW32OkV3EikCPd2t9IaTBZ87Dnpm+v8
         h3kxc4nsmF9j2Yaf/MklA/BdgK6kETnN71eBWFNqefqdzvDUedk+ybmDzDPMBPA7pjUY
         2FHpnwPcsiWaPn/5fhyk0LFEMxNFb1RHsHkO3AEk971jr9E0//1hxC+MnIgL07W8L4GV
         NhFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067861; x=1796672661;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
        b=zovT85QEqx183CZACggGVGRMRrqwxsEoqG6fbkjZd1uhT3gWu4daf6S2VSUvW8jotC
         JU67rEgSiJ8TjSPQY+sxTdGN/kq+tV/jO3TRcHPJEwQ9X+CSo8n9EgdHMf+zCp5C1nog
         MUU7dSk9DJAnUqSJTYtUgZvbLbj1bzYDP4H41tynaWe1eA5sl4tDubqrmLM8dfP9RMTs
         13cQJw7LkSXRlOhFPxqnWoN1R1j5ktvMINmfRxjUEH4xTe7LnIGJAb5F394Y9ePmBZHl
         7D0Yw9t4pJojlKx4kA6FZpxVAbO3aEglYyOdcxZ4R7dxKJsjjnRp1NX2/vLKi3sAlHLW
         ihug==
X-Forwarded-Encrypted: i=1; AL+hErG2qcXGLJdK1JNfNmpdqFGu3ixXxc4xz8b2j9/lrCOIkpAXzT8fBNnQUj01GYwc5AZ4v7Qe0l83e3KX@vger.kernel.org
X-Gm-Message-State: APuU4Z/KTqX/vDLxHSWNcgMdyRnhHTvAWkNyH2y7xSmn8bzOo/lMQ4um
	uvP8z+PrwGArOegIGI1UufTFtOsYFGB7HZ4V55envcwQ/C3c5OEs8bADJ7hDrq35cHg=
X-Gm-Gg: AZFdTZfhwZ8ABMzxTeyT06JWXHfTA4I1ctmPZ1fXYyY+5tek4SFgN0byJVFdzo7HS3G
	zCf0wYH4yYXWHVEgxSBh8LrCs9WJpiPF4Tsyn4sljPu3805MINtAix16vOzIQQhx4+4bGFVqT+B
	pi5imOdZuGDYorWd5vsqej1HtpCw03CyTjFb4YhVJYsgdSva5mT1W26p7PJJO/CdGcSsbwYhBYl
	hNVToh27xbcWKflmft/B+nyjsqSkyMw+nb3+PLid7Psgd7mjeTTm28PtlWNwPu+4SEHNvnPHA1Z
	VHiyeHPYSCA5Zm9ABpUvFIqHCRvTfdqd/isbvngUEbbf/rUw9i4cNHccO7P5eHcU6eagazVVRUa
	DTd6oA0EENSKvoLajixtJVBu6bpDaImXecZszIkQCgMWCq7kj0k+ljA7/bpgvPKXHdnsYDxHq+l
	AwK86I6xQZqsH+hDv4JBebfEvQgBB1m2+xz+Y+gzsQm8JtXZy2kP2dYTt3pBUeXrhLUKzgon8CO
	XQrig+dHbdfrNKu16aMadMJTf+lAajS7wqR1aaGRRA/ZScJ/AZVm8Ry+RE66V9SOYdyWOYl2kY8
	h5BwpYbqzbpDt7jxywl3uNLUBC6Hu6LTIegF1wYgyvoqXnnZwrEIBUhBabEPse/D1ILzO8qD/6+
	MUAA051iQ+c6ollSxrJe5AiF1w4Bd
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr146460876d6.38.1796067861223;
        Mon, 30 Nov 2026 11:44:21 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b50besm300319356d6.9.2026.11.30.11.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:44:20 -0800 (PST)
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
Subject: Re: [PATCH 03/11] mm/mempolicy: reject migrate_pages source IDs
 beyond nr_node_ids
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
In-Reply-To: <20261127230128.111933-4-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-4-ynorov@nvidia.com>
Date: Mon, 30 Nov 2026 14:44:17 -0500
Message-Id: <179606785774.412063.4544398580306436192.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> The runtime nodemask conversion limits source iteration and weight
> calculations in do_migrate_pages() to the runtime node range. Reject
> userspace source masks containing node IDs at or above nr_node_ids
> instead of silently ignoring those bits during migration selection.
>

So previously a migrate_pages() call with:
   nr_node_ids = 2
   possible_nodes = {0,1}
   source_nodes = {0,65}
   dest_nodes = {1}

Would have successfully migrated memory from node0 to node1, and
this change now returns -EINVAL.

> Check the full MAX_NUMNODES-wide mask after copying old_nodes and return
> -EINVAL if any source bit lies outside the runtime range. Keep the
> existing destination permission checks and the do_migrate_pages() API.

Can we just strip those nodes from 'old' instead?  That would keep
userspace behavior the same.

-- 
~Gregory

