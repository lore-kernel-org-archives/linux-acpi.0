Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664273;
	b=u6jP6E6XW4R1rKh/dBCMznkmbmHnw8OXtq5QCDg90k32fnWMPWf6ZWRQwQvyufsIbdxx
	 t3jq6tBY5X4O1TSUHcKK0LhRIbFGDhGECz2m9qoK+YV49vLaCj1a3rGDUo5JKdrDMyfZg
	 mbBJv01G8cKW59tqhsEbL93PXTQBd6KJvmW8Ae0vvp0zis+uM95OzMekMYqV6fN4KK7fd
	 APA//Emwkdci21niCHidM/HOWvHKPUCk5I9YHluBTahUXhNfVXG5Np0pbR3Yn8HN9g8y7
	 C2H8lxj/QeNWY9I1jFKcTVER06v9GRLwv0WEEuBoU5Y+TQD0smzZQTUzoziX+MJcOuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
	b=AExABBBKj8xJ06BUv8r9tA/9aU1+IftMLVSqNJ2e0NnEB6OWTb5UzisBc1CU5tVdLWMM
	 oJEadtHIH7uk8Pz5zuFa8GvoXq5DGXu1B8ytx52wZALy6LbU2JP/aQwq+hQ2UL/roiVrw
	 tHCYaYgXTLz45KCU3MhZWsRQJI+uEaK2UAjobYJHJEvl9GkzFD5JJ1HCktVAZjGmFJqCK
	 QKlkHTFwYZEzittDv88XzpsSUf1Fooed8fuijodQv+yloeSccqjzpdpSrgstAwVV32qOs
	 dQMtzpCQpplsatFPwIX9PkVb5KbNzO6PA2CSe3yQ6JZIr/xxSBe0pBZR00CVon3U0aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uwKEx7Z+;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127BF606A326
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 17:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127BF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uwKEx7Z+
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55ade1de0b4so37476191cf.3
        for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 09:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796664272; x=1797269072; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
        b=uwKEx7Z+o29TuGVSSWd7irQZ9sg8M6q3vQBtVc55JjtIJRG+TRNo/SC0K33GHEFG+3
         uEtgjS8r6eWr1Pj9aY1spWkz+IafbJlMYYfb85+MpOvwittJ4u1s9gNQUSUcp+kCAmTe
         qIG+dSbku0+XawEZgYjbVO6Tt5dA+heBiAXl0VZnfJFgBK+5YemUa+kyBVBL/9KWfkpf
         RUxfOc4N9fVSn7aRv9s9a2poYud7BCue2lmU1uTKYZt8ipm3NLJdP0q+ysCU+8yKQfOb
         cGW5VNjaT2Cpz9EQx8AvzQNiNx/zV+mUQYcViRsTUxqUDrj/aNSfSXKLASmW3rdCQXrk
         RYeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664272; x=1797269072;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
        b=JX8/ZlXB1jrtnNQF1BEJfvusQadXoChiCf41xoEB61ecJmFk+Z6EbO73w008NhlqL1
         McC1HB/T4PGyikU0apG3Qt2+sOM0E46dZRX48sCMytr5KLTyqMF69/TfpD9OZU9zFg9U
         P7oTjhemK+XGmc0YEYG9A0gOz3WocnIdyVV0aEiziPRWpfmFWQKdn+SZpXXzpOHOeCOs
         NSxF+zVBblJk2hLONc9xOP3s6BlYezcoffo3eygek8llFKReO1bbcwoU2RmNHSf9YEsR
         jICQ9u4n2WZtsahyN/r+nYDuDOSxG99sgTfh3lPskyGYYXkwdj98/pV8SGC3IVc1wq2o
         d+4g==
X-Forwarded-Encrypted: i=1; AL+hErEdPUIe4iVCY+AWJAZR0s4Ss7UQ9KkpSW7dDPdGRLUr7Eizzyc0Ni6pCV8bEFqkX76GSt97HMyKU7yk@vger.kernel.org
X-Gm-Message-State: APuU4Z+xz20KjWvAH3IgBXHk7yaa3b3qMIHo8DNuldR/ipXrcWv5AFvl
	RXnZTFc71BERa0+oPDAvk9AeZd9lhwSj7YF54UM2OdfhOYYNl2Hhd6d6Y9Y8LQ8vUT0=
X-Gm-Gg: AZFdTZcZ0FC0Im8yZQ0dZ4zQUCDWq6CxXV2vuLE/Av7Uc2lx3Qu1YROXtEMEwXoi8/A
	vp5ONHPPkhPLx4PsiI4wX7qg1IyDIUzoYiwcwIGfCbKbGLoSmhfAjof8n/uA/GWU3SkEmB1d2mV
	C5z75eSxQrf/r6x6odQxJ8aRecMyR+ytJUVuTBVisHUEm3o1q7+dAJy3bObWm1jW9TK2HY7W3gJ
	xJ32I2ZKT2wuFZl6wmDTjdia7YprEhpDuV2frcYkf8w7v/A3EMyz5RRARZW4+uIrQawv7muHwT1
	VPqSaoIkQaDOHWn4eQg4RXn53jGXt6O0126ULBua0OuE2R8EMOBIe/mVUjJOpQ5/81BAFeGuBBB
	uW3UfR2gQr/fnm6ofqHn0uf9qs66XsOnXh0i3XL817HT6rtI17cMbA/Q2vGfsElnE1ouWEk4DMH
	9iR5K2ZQWstAcZdvCCxUqq2mgDelEJkWyEGJnxKmA5tFtVuBqtuWoFVtryO/gt3wX2ANSNQMjoE
	heBrpaIW5KYXEJ07xaZL8pvKrR0r09bUVA9hzPjxxpDFvx8DaFlQjQmWEfOcwVF0qongqfg/OjH
	k186OyM9AtIUdTbCnZdJ/X6HtqnvpQ79vqaZbx3x4c95K/IJb8nvZeUnZSGbAkmDiqIBzxLifnD
	zJjGEijH3
X-Received: by 2002:a05:622a:4017:b0:536:5696:165e with SMTP id d75a77b69052e-55e384a3896mr169053781cf.2.1796664271440;
        Mon, 07 Dec 2026 09:24:31 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm96458761cf.4.2026.12.07.09.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:24:31 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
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
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <axbL5UqJuopSuMZ1@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
 <axbL5UqJuopSuMZ1@yury>
Date: Mon, 07 Dec 2026 12:24:29 -0500
Message-Id: <179666426957.2841792.12489590114591138616.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-07 11:12 -0500, Yury Norov wrote:
> On Fri, Dec 04, 2026 at 12:53:03PM -0500, Gregory Price (Meta) wrote:
> 
> > if so, calling set_mempolicy() is not particularly hot-path behavior so
> > this isn't really useful data.
> 
> Lorenzo asked if this change has visible userspace effect, so I
> demonstrated that with the most obvious syscall. I'm sorry it's
> not a hot path in your workload.
> 

set_mempolicy and mbind are not hotpath in any reasonable workload.

generally people aren't changing mempolicies at incredible speed,
and if they are they're likely migrating memory around and that's
the primary overhead.

Patch 5 has a lot of runtime hotpath changes but they were using
MAX_NUMNODES as a terminator which was likely being returned by
helper functions when nr_node_ids was already reached anyway.

the answer can be "mostly there's no real observable change", and
that's fine.  However:

> Nodemask_and() measures like this:
> 
>  Configuration  Unpatched        Patched 
>  1 CPU, 1 node  0.2567 ± 0.0043  0.2580 ± 0.0046
>  MAXSMP         3.4804 ± 0.0408  1.0016 ± 0.0073
> 
> Now you see, the patched kernel uses runtime nr_node_ids, which is 1
> vs MAX_NUMNODES, which is 1024, and it makes nodemask_and() 3.5x faster.

Seems great.  I imagine there are some hotpath uses of the ops that
will benefit.

Don't see a reason not to go take this as long as the uapi pieces
are dealt with.

> In the HTML attached, you'll find more data points for different
> NR_CPUS and MAX_NUMNODES combinations. The overall conclusion is:
> switching to runtime number of nodes would accelerate most nodemask
> ops 3-4 times with this series, and switching to the sane configs
> would save another 4x.

There is no HTML attached and I don't open attachments from the list.

-- 
~Gregory

