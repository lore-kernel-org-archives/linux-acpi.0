Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636715;
	b=rOwidQ9Mqja9gokgXfnqQyTs/QYKjlad1nQmQ71vJ1HL5wwaYAWLxhfPrsxIIZe12y/l
	 y5ce6zMeaJLjJDWtvktdIM4Huoos+UmV+k5iCipmFOx8y7bPbYf5N7IRydriUAXlhDIw0
	 bLNzbCBVLr2SIfsjGzNVESqFt21FhDiP+UI1CwB2g1RLpRQxJtYhCGJbCGkf6nyz/TilJ
	 GAu6aT4Gv1Q1RJ1HUZQtw9iWn1D92AGW66qQ5mpXC9BL1oU8fHF2+JOKxHJgXPxjfvoN8
	 2GvVqyHENTmSE9wk5MKL9Voi9q1ihYKQygpo4JLz64LQN3oulmGCfjzUSN9Azj5ngCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636715;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=24DBO14iJoM7/IrnNdPhuIccaOdQiuTM7xuGvSpPfY0=;
	b=XuTiKZmmXwsStCAEoa8OkXKSLsT/b/dS6Hfjg/RV7SoI8GMrCdFXfw1XFv4Y7MBjhmcp
	 YXmNqbHlA+FqtVCAmepWQpI0e1zX9p15P5z7ElPPh7L4LUmj7iwsjQaVyPQzfHzzj2B3G
	 ZfS4j/WQWGPEBTyyeujcTxPB9tm27rseJ22/gpexRBCCrKrPGoyaHAr4WbW6JnosTzTqG
	 Deu6GFOl1baEBR/ujpiBCaR9I/kND5T7u3oplOorKwl0p8ZzdM2uN7xTMxF15aWCZab5Z
	 f3ISqLkdsBpekouofm6Z8mIRZa7H6oyYAL1shkJ/ZQ9+OBmi9kxtoOJbVzGta1uZ1MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zaSKvSrI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDAE606A31F;
	Wed, 30 Dec 2026 13:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zaSKvSrI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6D871F000DB;
	Wed, 30 Dec 2026 13:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798636714;
	bh=24DBO14iJoM7/IrnNdPhuIccaOdQiuTM7xuGvSpPfY0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=zaSKvSrIX9WfQ25uhCN0kiFrG4qUr+PA/xIqabMHsxlrpxk3BYkkd9FtlxSaKQJ3C
	 Y3CpbcX56y9H5Y1XP8ajOcEnjpY0BefHimfxHFt42Vq7lP8YJR/EL0ddep0eGMBJkl
	 cygKsloC/TS+8AVDwVV7BUN8X4z/jXexdEwsgvjQ=
Date: Wed, 30 Dec 2026 14:19:07 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Partha Satapathy <partha.satapathy@oracle.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Shuah Khan <shuah@kernel.org>, Len Brown <lenb@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@suse.cz>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [External] : Re: [PATCH 0/4] ACPI: prevent memory onlining
 during dock undock
Message-ID: <2026123053-research-refill-0939@gregkh>
References: <20261229063605.3697802-1-partha.satapathy@oracle.com>
 <8efaa3e2-e73a-44a9-a27f-d08128aba088@kernel.org>
 <DS7PR10MB49900CDE3540B09EF55FDE9BE020A@DS7PR10MB4990.namprd10.prod.outlook.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DS7PR10MB49900CDE3540B09EF55FDE9BE020A@DS7PR10MB4990.namprd10.prod.outlook.com>

On Wed, Dec 30, 2026 at 11:38:32AM +0000, Partha Satapathy wrote:
> Oracle Confidential

No it's not :)

Also, why top-post?

confused,

greg k-h
