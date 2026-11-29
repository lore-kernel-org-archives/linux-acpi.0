Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795926624;
	b=w/gQxpUZVH6NFvzwzP+wp7vPHtk7lNocEo63otj9cJtdsLNW6jDkQQoINdfksyY8+UEm
	 UKOmQBKKmIEi+szmZPWFfQ62cFYw2ylsA0g6DCOBRKKpAnhdYJL8+TuqL8Lz7dbMy7j4l
	 t8lnPWh6eNC5prQDKjLp+2W86Z6xSxBpB+rSbr4fobdqCNBshZgZzlRDkLEi7nc9a2Q70
	 VpDgrsd1sJ9v+cw05Hjjdv6I0U9lgfd/OM5nnicxg3ci6zuIi4mDXsOWh+19iWNcufL6R
	 7H60oboQ5x7VTbT+fFBanXNibazsPZ4ufSGd1lYzNH690XdKWsZ/wHJp+n4sPC6Cg/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795926624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
	b=04ocrj/UgHJIWCWgAIrqMat47ec7XZJVKvjXzCI1I1jqcKmzEeMC63ojFxL1Y3n947TE
	 L1qf8Av7EceQyws06h1c6BXpV11mzEBe4z9jxVi6EBeGKw77AWhwmtT8Wxy/PnThdWWc2
	 gcRFOAPN9IeP7pCsyRcmMsAnZ7jIUcpQPM7WNPM6agmSvJ0quDcrJ0IogsDbTuzRoiKPM
	 Vbw4MHysveaKLSsfhS0Fx8sjPj9JJg8Uw0RbfRKwflvhA8rNc8DV77COd+e/Pf7u0tLNa
	 udTeVxOm8c8TAvbbYaON3Iigi9tv48aSL1IYf3wzmuA3Vkq702PB6LjftD6gpOOkz/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ZDjAmn7K;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2161606A31C
	for <linux-acpi@vger.kernel.org>; Sun, 29 Nov 2026 04:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2161606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ZDjAmn7K
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so14623892a12.1
        for <linux-acpi@vger.kernel.org>; Sat, 28 Nov 2026 20:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1795926622; x=1796531422; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
        b=ZDjAmn7K9SYNlUgCUmNyGb6N27X7KnfPhbCrtJfQaffCdI/76kKxNgJ2owff+2C/xT
         5hA1J6U5vYzLNKmTmFCSeDY3wFm5Qni1xlNL+RzIfjRB2VwjPKIzbLM2wk0ESD6PDEMw
         3YlShOeo9lDydY/WsfyJ5NVFnmXOO6xy+HIlI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795926622; x=1796531422;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
        b=MWWtlw++8VsjKpMq5rClUniUlSaOwal0D/5V6GOt9HWDfq41PL9lRhCjdZ+doYZeaL
         8hh77MZ+GIZu/wASjLEDNWOgPEQbBWHbhAD667Vb17zFWGKiYpZf09rbxCd48YBV6Pj/
         NjvZd4FwBeAfm361FR88qvNc0OYNlxI4SIWBWhGeYWL+aR/zZpDyrUmnBsOBEWMy+cu+
         RduTzdYUZSt6qVotiZ8cDlT6iUqaBE+EIQr5wprJzjZ6dQAuY0N6hxv7ulQeJ62IDieq
         SwlwtMW9by8+v9Cstgqge2ls0xXkJM4fMVMpZIYdSaNm85UwlYeBW/PbpM7x0PCKEEF7
         WobA==
X-Forwarded-Encrypted: i=1; AL+hErFG98gGYOTRpyH7Kz1VG06byi6zd8hpO5PDxWCXueRfScaxFs4zjQZIEZDCnmfQQNzB+3X0kyyOfIb3@vger.kernel.org
X-Gm-Message-State: APuU4Z8kITcBGlMbpB5bYlchtLbrfZ5PLZ8rngv9ifanB4si9Qpja0QK
	kcuiqV7NaPl2x8VO3d5uNLHcyrXTBav89tw3j8OFO8UPgQ04cJcx7yFCXPV2nQxOBZkPcDVjAFr
	3r1aIuYE=
X-Gm-Gg: AZFdTZfp29HWbx5nGhJK8lCWqRaklhDP3NxNRt2Vlg8iAnbxgkec8PdzMY13LXq5RQw
	ulOiMDLklDzLHzqOabajrXgExNBi1oGIJ8L29G5KfUsfgxND+icjBrRxyVLHh+zlFxHH6aGaYU8
	t12rkQVr9Yisb3PrP9iImLsZdYvw5bw5Ettn/3VGKy2nF6iqzcLSrfMG+ZW2k7a+gGmKGixAgg+
	TJZ7Rvh5GndXnOEXOwpxfHvafh5GEmCEkwExz71ofE2Hvlex1RL4hs8vz/GGmKa6aAdlTzfi/FZ
	LIMRQ2LTNo6RQxzaFJEQdOpx58k9g1qDs2+uTD/gimiHQAVdj0v1B/SXmSvak3KZ+aYYbXVkWGf
	crm8R3PsZR8LlGQSDAoLIYGN8yYRK+GegZ5W4D/9K4ho4+Q0roW2dFyvy0E7Qmz+Ou8oXxwAqTM
	GbJ8YGGyUFOIz6jRJ3GhHajeooYBVjikSubKHFFx73flMCqYwl1Hrh40Wo3x9pvk1KlaC34oN/M
	xcTeRDDHi+M2VQbYFTwrs9hwy/kb8VxTH8B8cQc9MtKTVeYxMHNoz7lMMlsVmLKyOFRvEnp82j1
	gduKCvfsgKUVmlCtTHkSnoGbhdnXhFOrPbbKZrwLcMI50sCardwlGhcDF6ErcjTgpjs6PsOQ5H3
	iG+0=
X-Received: by 2002:a05:6402:2105:b0:6b7:6485:23cf with SMTP id 4fb4d7f45d1cf-6ba37e935femr22874101a12.42.1795926622260;
        Sat, 28 Nov 2026 20:30:22 -0800 (PST)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com. [209.85.218.42])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm10887253a12.30.2026.11.28.20.30.22
        for <linux-acpi@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 20:30:22 -0800 (PST)
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51373ae637so554297966b.3
        for <linux-acpi@vger.kernel.org>; Sat, 28 Nov 2026 20:30:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFJrhN1NGIRw/rKGMsEnaC6fXAyxR9FTGS1dIeBiOWRxQfFjjSSwlmidWink7znOdrJ+GnYFhSBcd49@vger.kernel.org
X-Received: by 2002:a05:6402:ea9:b0:6bb:57f0:6912 with SMTP id
 4fb4d7f45d1cf-6bb57f06ee9mr7437147a12.41.1795926133205; Sat, 28 Nov 2026
 20:22:13 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127230128.111933-1-ynorov@nvidia.com> <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury> <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
In-Reply-To: <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 28 Nov 2026 20:21:56 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg-yRn_ZYHMnG1FrWKfoD5_W7v52Nz2jdAUUxxPgdvF7Q@mail.gmail.com>
X-Gm-Features: Aa3M54pM1vyMhwS-Ru4hoStPt4tsT8sVqtyni4KzyDf6TMpNajHzoL8nMtDqZ44
Message-ID: <CAHk-=wg-yRn_ZYHMnG1FrWKfoD5_W7v52Nz2jdAUUxxPgdvF7Q@mail.gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
	Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yury Norov <yury.norov@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 20:20, Andrew Morton <akpm@linux-foundation.org> wrote:
>
> otoh, I'm sure our downstream have considered all this and have good
> reasons for these configurations

LOL. No, I think you're giving them much too much credit.

Their configurations and complete random noise. Some of them used to
just set CONFIG_MAXSMP or something like that.

             Linus
