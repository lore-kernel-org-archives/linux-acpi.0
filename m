Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664980;
	b=DKlrwezJqTM8VrbVNJbNR1B36epghNfnmnFM86uTNtqVljhCJDvuxEwTf0e7xDxkS13D
	 ja8UW0ypzaPkCkhK1EO+8NDNoHbmOwd6ihM0YR7lOXzjRMT3t7rGV5RlVncxLAMpvJrBv
	 bOxmAwZ9AX1HNvsddQSiJtT19dfv8RV10oVCt9buJW2UC8ZDN0kls+6kyP+ompLabUkHe
	 c9JSCP0YGOZx7Rwmb9mA58Yj9S3+586kpc3wEzsTuOudCFDYLfGfH/QeW73j3aRs8IsjX
	 TCcPV/wjXU0qMien8+HeXKlz/sKq9lbLsUa1S3Ja3xx7vA7YmQyUIXG/5xqdT8J4t7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=15hzb8niPEQD4Jh4K8qJvmkNBjHKccmFAEJCHX19FHE=;
	b=E15HrDbMBXTJ1Dp8ci7M7jK5XVeNb/FEudqYFSXHqqcMdK+IK2sjxRCUarYvmoqRWn1c
	 npBFz2v8FuCD6kU68A9or5/Tf2Sb/76OdHvQfke6y4mdTIbGNW1TzqqyptQL68ur8uRq4
	 fLRSkWY2pIa+yP2CRwSJ9cCZzLCdb+waeu2SIQQzfoLMOSN2hTFr/lR7EeTgpqMgjwBjO
	 Md0BEgAFRRSqQ82PLN/A3YLhv+aJyR9AAWZeq9I40T2ue4M+SGQHpu1ORgtDHH1FqznUI
	 She/7AeeKnCunkSbVg9KOl9EA2U8Jb/eXt21drqtr23Pj280X2j5oqpSXp8WYr6y/Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yhz9eeEG;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342B2606A326
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 17:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342B2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yhz9eeEG
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94a440c3a02so323358685a.2
        for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 09:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796664979; x=1797269779; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=15hzb8niPEQD4Jh4K8qJvmkNBjHKccmFAEJCHX19FHE=;
        b=Yhz9eeEGgIUMIzhb7x8S+CaV0vdCaHhbISpYp8XLMwc+PGJjFpZJA7cMAiRpsOvf6P
         1253LSsJoBR1ypWS7ipUKFpxRfpRGZwY0+dQzZK9NXK0rLOZuUZMCG0D0pICepTIh9W9
         wXMIAeY0PtYc3xHHSHBmVz8qvuuSM1Vpc4jL0ZLHt3sa61a9kUQE1MdNCsPM31HJjI0m
         G0XyhNPt+uMDgrnAaGI6cFBK/LOsg+lNyvR4RGOCbROw2/Mqpi4hmEfJjey0acqr5XuQ
         nNqdeCjvncJc/5zFCTDvfWQn2+8QDvccUxq2YPj55MbRCcq0fjmJ4io+2uCmq792QD3j
         owVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664979; x=1797269779;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=15hzb8niPEQD4Jh4K8qJvmkNBjHKccmFAEJCHX19FHE=;
        b=Xljgei9xfGSUBWAh2dBB2jhqgo6JTdTih6AqPDNSdHJBvMOpCaokdeFFD66KdpbODi
         7ujo9NBppUSgJ65Z8nPV3inlmr7ysxD3gtxJkJD1PbGLbTle/z8JHxnt1+IQ2+OCF6iz
         OYhyrbswykMzgGt1aQVAZ4Ij/uA2fZee2XucwQ5fMGamKruool8b4Ta1QtJ3KvgQlih5
         Q07qnsy/sB4/Y/1lQtLSZ/1w/BJMIY8lKj4nR1yJw6da1t0FjZUiXoSQzUznoOdYjyfX
         F6SZu5x3PxeD2ZEnnRA8zKwP/5BMOx5VP+BPiIZ9KDYIk8ecGeAtmYRpnFnErplHnzR7
         erdg==
X-Forwarded-Encrypted: i=1; AL+hErHc5PU99nsFsHN3bt8uYBZepoheLPMEWxIMWQ5zlfJiU65haoRj7ncMRXW+NAe68qZHB6xnvHxMPTFK@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ud6t1L8IkT8wO1BmHit8h4JQyvE1Cj91HkCmhBBkulKyuLs6/
	26yroL0y37rgeIUPzaRTi/2nYOjPTI6RO9p0hzpCsuXr7U2/O9OVi32k+c2LkbYisFM=
X-Gm-Gg: AZFdTZe8CZatUBRARak1+sDyTcDsb0sa9ww2GNiKF/ljZ1EkPEWYOIeQdlYG0bNCznj
	t1DtqnceG3P0XCF3+Kx1nVBFG3INvbwict7J4FP9SIYorKIrw6ysinMO+Lcm47DYPMpY2Ev4JF4
	3xfEmuYq8ZhMnLxQQzy6quddsJfZHMhPE8zllnbgdslxj166uHfU+U4H+I9sTbH3g/aYgcWh8Ou
	vsF/y+Bz9Y/nhLr2SfE4P0X62DmOtbmXZj0MXHn/fIPGQF6fcBKNTKWAS+ssp881II6HfkFxcph
	xWKOt8W8q84gAPDtDXR2rv0CUf/uVzS5HJkQFPsmTjwVn7zvJ2jMzvxGgGhKrCPtVsQe5x0faKU
	3y6912Htv/GGQXTsuUeyHcOeBX3vpZVtOUUA/lGFnff9qve4UpT6ycyKVf8nCaNLK64N9jWpplw
	YhoudPrU8LM6EnjpVbDiTy+gL8t5sp1Yn4Rbi57tHpIPHoIIH5e8uAWkhQI2t+Bp/dxK068zLe9
	JlyT12NRLly8j2pJw3Ub+Jy2dFUuz9nyLD39XMMjb3Euc8IAOE1O6nt69tEXJn8W0kJA8PNSdjc
	sBvd2jLjsfQQgbO9DvYSTbr2+w4jPPGuQ+YpM4ROKf90KArCvho7uGiL6GIFjLJKFEn/5T1qj/G
	V5JmUgp8=
X-Received: by 2002:a05:620a:f06:b0:949:8aca:f44f with SMTP id af79cd13be357-94a8268d841mr1775245885a.4.1796664979145;
        Mon, 07 Dec 2026 09:36:19 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4cf03bsm975640685a.26.2026.12.07.09.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:36:18 -0800 (PST)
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
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Yury Norov <ynorov@nvidia.com>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, 
 Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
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
 Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <axbrjpKhfsZ--lQL@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
 <axbL5UqJuopSuMZ1@yury> <axbrjpKhfsZ--lQL@gremlin>
Date: Mon, 07 Dec 2026 12:36:16 -0500
Message-Id: <179666497694.2841792.8004094931466633273.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-07 17:26 +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Dec 07, 2026 at 11:12:10AM -0500, Yury Norov wrote:
> > Lorenzo asked if this change has visible userspace effect, so I
> > demonstrated that with the most obvious syscall. I'm sorry it's
> > not a hot path in your workload.
> 
> Just to clarify (my mail client highlights callouts like this...), I was
> asking Yury to actually mention the user-visible ABI changes here and
> explain why he's doing this change + how they were tested :)
> 
> Gregory, if you feel any of this is unreasonable do let me know! I will
> send you a nice HTML document with an apology in it ;)
> 

Set seems mostly fine, nodelist walks and operations can affect
allocator fastpath while things like hotplug events are holding
cpuset locks to update masks and such.

My initial spot of UAPI changes on syscalls and cgroups just has me
concerned there is more surface area subtly affected and I didn't
see any callouts for it specifically in the changelog so it makes me
think it's not well tested.

Might be good to test the linux-test-project uapi regression tests.

If those are good then it's probably fine.

-- 
~Gregory

