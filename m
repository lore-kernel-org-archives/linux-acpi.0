Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575410;
	b=qQ9j2ASNlSXjcuQU7Kh1Bf8v11y0rwx8PNxTNumeGILj3GW/AsWxCi7lNytVYqk7fUJQ
	 Ha9AcAnrgbSkL4OBzkQh13+q0thw3le6Ng+34P7gB7VqJT9shpIssSMeDadye5rUajn4T
	 BqJjtrQj2r1zgzhZWi5ssJKYCEwu0wUnD6UgIiid2n89Xw+L/7jKYEN4G73a+Q5iVXE33
	 iMFvFFA+yzVbZcsaJGAYNGBOR6ovdlnjchvsuNQMIV5f/e5RJaNcn/BolXDIkwd7hDpYs
	 l+LnZ2hiZoUOp/sO7lWNirrCi+oCAMIzvrnECckiW7Fr+Uz9GF0g+3LP9bTNQs8PUpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575410;
	h=DMARC-Filter:DKIM-Signature:To:Message-Id:User-Agent:
	 Content-Transfer-Encoding:From:X-Original-From:Content-Type:
	 In-Reply-To:Mime-Version:X-Lms-Return-Path:Cc:Subject:Date:
	 References;
	bh=vhmR3wDKgxlecoCpzC+tCv702YAb9GPWQtMInpyKXU4=;
	b=hioSjCPOVpRRTmvoRDQOs/+0/345D85K50igd34isCXKsMbx2VXjy/Ghl96WECidn2gb
	 3pfzNrFJF0eyel5AO6SpYlLfTcpXv0fRc1fiFAu29hg0VddGtSMmdP2w9rXeKWROG8FkB
	 jQHLacRdo3JcI0BjeruE90+uWMtdaAVD1TbvAjv/CbpkGudNKMVK3qBPL+3QBphjbJ9sH
	 ac8PZ+aEjH/cLPAnHEC+B1pLyjF+w6Kiuana4E2s2ybFdb3s3vSZDB6xAKxW2QqYdnRh8
	 DZl0eiHo4Y5jYzfL+YQCwM1dMsl6PyK942Qwkjx4d/6qezJcuDUymPSCK31avphMc2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="dJ03GaW/";
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2881606A31D
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 06:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2881606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=dJ03GaW/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797575402; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=vhmR3wDKgxlecoCpzC+tCv702YAb9GPWQtMInpyKXU4=;
 b=dJ03GaW/eEPTbtGHtDNtDqmYafuNDUsBILSeMbQFzJNXmkeE4562YfaVZfUuk1H9LJ/nru
 DLnDaChtWfXQe4R4ABPkPRkUwCR7/Rvhk+/+MwK6pGB9uxAt5yZnFAYTXDarakbXLynHTd
 I52hR133U0Wd47KDfx1XEuMagdvfuuZd2Amq25Xw5eKCNw3gfD/bXO+h5MQcw8U8FiQno4
 +yhWU/DsZm6P6SLVsijphMjZFnWJN2PK20KsG4Tqic9X30LvI6ojqYMa97GfhxJ9QQS7Op
 fWn5kMHqbgyQ9pwfU1UfhGkj6P+q3LPPfGCp0kpKAV1LKbUOe9E19Rb+P1K4XQ==
To: "Priyank Rathod" <rathodpriyank@google.com>
Message-Id: <76d3673e-5ead-4c8d-82a3-f73ea2a71aea@bytedance.com>
User-Agent: Mozilla Thunderbird
Content-Transfer-Encoding: 7bit
From: "Rui Qi" <qirui.001@bytedance.com>
X-Original-From: Rui Qi <qirui.001@bytedance.com>
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <20261212000604.1124127-1-rathodpriyank@google.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b24d2e7+081403+vger.kernel.org+qirui.001@bytedance.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, 
	"Catalin Marinas" <catalin.marinas@arm.com>, 
	"Will Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, 
	"Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, 
	"Borislav Petkov" <bp@alien8.de>, 
	"Dave Hansen" <dave.hansen@linux.intel.com>, <x86@kernel.org>, 
	"H . Peter Anvin" <hpa@zytor.com>, "Tony Luck" <tony.luck@intel.com>, 
	"Hanjun Guo" <guohanjun@huawei.com>, 
	"Mauro Carvalho Chehab" <mchehab@kernel.org>, 
	"Shuai Xue" <xueshuai@linux.alibaba.com>, "Len Brown" <lenb@kernel.org>, 
	"Chengwen Feng" <fengchengwen@huawei.com>, 
	"Jonathan Cameron" <jic23@kernel.org>, 
	"Punit Agrawal" <punit.agrawal@oss.qualcomm.com>, 
	"Osama Abdelkader" <osama.abdelkader@gmail.com>, 
	"mrigendrachaubey" <mrigendra.chaubey@gmail.com>, 
	"Peixin Xie" <peixin.xie@linux.spacemit.com>, 
	"Vivian Wang" <wangruikang@iscas.ac.cn>, 
	"Lorenzo Pieralisi" <lpieralisi@kernel.org>, 
	"Ricardo Neri" <ricardo.neri-calderon@linux.intel.com>, 
	"Dexuan Cui" <dexuan@kernel.org>, "Dave Jiang" <dave.jiang@intel.com>, 
	"Fabio M . De Francesco" <fabio.m.de.francesco@linux.intel.com>, 
	"Breno Leitao" <leitao@debian.org>, 
	"Terry Bowman" <terry.bowman@amd.com>, "Dan Williams" <djbw@kernel.org>, 
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>, 
	<linux-riscv@lists.infradead.org>, <linux-acpi@vger.kernel.org>
Subject: Re: [PATCH] ACPI: APEI: GHES: Cache EFI memory attributes
Date: Fri, 18 Dec 2026 14:29:22 +0800
References: <20261022115218.1937861-1-qirui.001@bytedance.com> <20261212000604.1124127-1-rathodpriyank@google.com>

On 12/12/26 8:06 AM, Priyank Rathod wrote:
> initializing `*end = 0` on lookup failure would keep the helper contract
> clean for callers

Hi Priyank,

On the riscv hunk: correct, arch_apei_get_mem_attribute() is not
upstream on riscv yet; it comes from a separate "RISC-V: Enable ACPI
APEI support" series still in flight. The core of this patch
(arm64 + x86 + ghes.c) is self-contained on mainline, so v2 drops the
riscv hunk here and folds the 2-arg definition into that riscv series
instead.

On *end on lookup failure: agreed the helper should always write *end so
callers need not special-case "was it written". But 0 is the wrong
value. On a failed EFI lookup the function still returns a usable
prot (the PROT_DEVICE_nGnRnE fallthrough on arm64) and
ghes_copy_tofrom_phys()
applies it to the current kernel page, so *end = 0 ("prot valid nowhere")
contradicts that. The loop consumes one kernel page per fixmap and
re-queries
at each page boundary, so bounding *end at the current page end is the
maximal
value that never carries the cached prot into the next page.

v2 will set

*end = (addr & PAGE_MASK) + PAGE_SIZE;

on the arm64 failure path, which is correct on all page sizes and lets
the "if (prot_end <= paddr) prot_end = paddr + PAGE_SIZE;" fallback in
ghes_copy_tofrom_phys() be dropped entirely. x86 and riscv already
write *end unconditionally, so only arm64 changes.

Rui Qi
