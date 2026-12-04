Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406790;
	b=jlurIYaxRBtgxKbZUkZloZmTdoGo7fhjedH1MIxiZeKc+LxzhHdAil8Ch2udZMOQ32t0
	 EQrVwXleQ0rAj339TakwKl++AT141A8wm9u6Np1Vu9YzHrXS7IME3OwKFzeGQNuAykZkF
	 AOk1eVr6P9ojMJZ745c9w5dlnjXN0dpZWD6i/p779OIWZh3Ak0yms7UXBuAoiXrMF2ytN
	 Gy9lxdoFQ/FXVMZcqFlYHT3Uymb/SKBeUuJETm4MNNLA3rCuzF3BTNbsJgmE0J8Mz7EHf
	 5I+AAAGvgCMECfJCnk9hd2veBfx6+HYdABGjqnKm4h75JDFN7FXPIfUreAyzVma4o9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
	b=Sgt5liCbUa+AmS7CmNd4LeXKMeaGK/TNECmd0rqqjzoI7TW4KLRPpib6KyOnucINkw1y
	 +qHZn+op9RcEoN7VATg1Q2Z1wLBs/zKx/XdqF/vQ1ht5OXiNX90rrytiotER7udm6LN/5
	 l/M/WRjaVPpcr+JpaE5eLwNHvOyXP6uMEXHD6KaQD+uqglqjToZA5U4eBzeWkEuEuDl04
	 KNBuF1PEmEBBu+GvuJuAMIwYbtTOL/ML5qmD9DXzuqtL7zefW3kPZiK+6klymK14L3npV
	 mxUhulw6JgHVUTHtwkEiPu/KU1xXvNPAZNx+3Tt2nRNQOuH14lrQq8O/pDIDFvSw/ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="D/gdCxwf";
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1A6606A330
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 17:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1A6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=D/gdCxwf
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921e7e4b493so9901956d6.1
        for <linux-acpi@vger.kernel.org>; Fri, 04 Dec 2026 09:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796406789; x=1797011589; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
        b=D/gdCxwfQt1nm1pLaG+lThpd8BO5yvXQ3B7IpqhyL8IhqLW7SB+ttoad4s0bWIXx7W
         fw8boH04FM/y16SaCSlmLFNHbOjM3LjgjmrAgSR2/fzIQpUe+pHVu5hYUb3lVhBgOiWn
         7rWXy+MxJ9xuDUX1ipY6OZFQJKA8/x/63q6AU2yqhlhI6Yt2StF0KVZulxj+1spUV/8T
         TFs29eN6PRiPN+CCLwhmu8Le4nT7qO6y5OYvhUYWPjB9HpDbAS9eu1c/BcA6ys9FzAYu
         R9D1hxp2FYESk+h2s5q9aDlzNDDKFpJxaXnHC2+AQhEDBAtwmpW+0qPoFY3/IonAzlOU
         C+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406789; x=1797011589;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
        b=s4vCkG0MifH+zaYd6PdGJ8+ZhQ4/J0NXmo2dPjc0OeD3fafbwW1HLla3tf7/vHRX0I
         eG1EnYUrMLje6WqMqyL8iPc2g6h7iUikMaj16mqmP7fMjz16ZhPpSihztCBUPHP/M/35
         da3rMkP1556sMp6edhBXi9jd3cBvJ3/28HtxMpzbuGNV+H0kLlbhq643Z9cONkEqMvv6
         bhAwBAz2ujiFoagPEK+qdFJWHjMBgdasjPPXHuteBy74ZCQWF+i/bgl6NtKQzbhMTBa8
         hZs3BGbJtx/yBWFkeIG7yf2K7IdWk8f0y6/ewpWzlYwvx6MCiMAmqIklAzZQek28+5BO
         GLgA==
X-Forwarded-Encrypted: i=1; AL+hErEkrwXF9Me5jbCrZ6sfmyYjqWvS1rSVGS5lqpdot9LMpmzmDywSg5NAGgPMeJHspEtNQLdoFluX7BWJ@vger.kernel.org
X-Gm-Message-State: AB4q+uF1H4qKR5RH2ptdlJXQJx3VTUoOLYcLlXshkxaYsJ37fALSxAvS
	lTJvJ/sdocu2WOYHjfH7LRRdPm4iVVzd2KsygFHOoYi3ueV/NKfFLvfrxASlyoqDPJo=
X-Gm-Gg: AZFdTZe9Os7E3hp/UjBX9ZI+l5R0z5gLNOzhtdz6hP0RFp06Iu9jX0irzPiVhjWhEQo
	IgzaR/fwts2P/Xtpw7zZN42mDVOBcF1mQzYJdF2rMptQKU1Xrz9cJjGTfvNIAN3gYxKWENgSuYP
	/pN48FTrfTpJ1e4AakCQQobX0MbdLVJ5TlwEkKtGOZDkqLPfrBzo3YHV/9xTB5wYmfHNy0fWgUD
	TcWUQsnKTUh8zGKKSYBNrL7oYRCHYAG2igNIdr0AHYUpxU+B4eJzq3Amyw7MzBJLVftxhKnrLF7
	kkVT6O0l5mQBxOwejtzHvZR0QsjizkNmsQmrZ4ep1iPJdsFPU6bmYbfGORLGxMXScu4UVxcVPul
	0s6N/rny73//i3QblNPYO4lr//tkg7W3SGt4krcBeRFImRD19BeJhRBnGycDD2Y8ga0YVpejk93
	Z2BCVazmipiXSKtMevjMxs9Jw7BjE/IYxhLSW1B8l5RRBhmXfBIlrpRyUISAs4VX5xQd0BEjznc
	a128KobKmg7JCHHE265iWiWkA6oEvYrkdn/bOC/sw4Uzv5XxIwy+J8lccxwjWLV14eElvnz8jdS
	DZVMMO6B/5wjgI/1pBmeczwqoBSMG5GimTM4bhs1p/VWrkfMWcW9habbwsdFCG4cqVA8GOZsKsp
	6CTbEto8=
X-Received: by 2002:a05:6214:2b81:b0:921:1ac1:34e2 with SMTP id 6a1803df08f44-921e269d0e2mr46847126d6.24.1796406789293;
        Fri, 04 Dec 2026 09:53:09 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627efsm27335736d6.15.2026.12.04.09.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:53:08 -0800 (PST)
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
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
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
In-Reply-To: <aw8XThqaTZg_yJWR@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
Date: Fri, 04 Dec 2026 12:53:03 -0500
Message-Id: <179640678376.2841792.12783333256826172134.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 13:52 -0500, Yury Norov wrote:
> 
> set_mempolicy(MPOL_BIND) is 5% faster with this series for MAXSMP.
> 

just for additional context, you're saying calling the set_mempolicy()
syscall is 5% faster, or some other operation associated with the bind
after it's put in place?

if so, calling set_mempolicy() is not particularly hot-path behavior so
this isn't really useful data.

> Performance: MAXSMP vs 1 cpu x 1 node
> 
> Baseline:
>  - cpumasks basic ops are 3-10x slower;
>  - nodemask basic ops are 10-32x slower;
> 
> This series:
> 
>  - cpumasks basic ops are 3-10x slower;
>  - nodemasks basic ops are 3-10x slower;
> 
> Before/after:
>  - cpumasks: no significant change;
>  - nodemasks: 70-75% faster;

This data is confusing.

Baseline vs This Series are both slower? slower than what?

How can the baseline be slower?

Before/after what?  The series?

Please help me understand.

-- 
~Gregory

