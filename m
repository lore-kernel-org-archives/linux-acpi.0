Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817312;
	b=rwHPbeZFspihspM/tekd9nWQ5tmIpcja28/ZxydEbaUcV50LdB2zf8zzK7k/fsOaDDfC
	 24zl8W3qf1xEh4dvq8xdKke+44eGS+YVKvUuM158Mh9wSopvkbUGp5fQ8TYxmwSQXTFeE
	 FRfw/Ks774l7neDLZ0t4rF1f+h+wdQ94vC6h66tJaKZaY3SUs0+vM5yyq2LWL9M+xvOhQ
	 NdFCececvYQD/FxN6D3xQ36wO5o8Qvj5DwK1m5c6PwCI0Cmacz+jR3BQusPIntf42bR3d
	 bywjKeJPUl6aNKs7o/8z1nkzZYleZbcdOqvFQYw65lrDrro0ed6CNKvAPW8yUWUKDKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817312;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TfpJ960dZBxqVOEF5SC1n9eM+tMfXd8aqlFGKCMJUCo=;
	b=CC1M04G6dm/zPd/tQk0Bt/BVCYmd7GzvcSg/s2h3vbOnSpAFZAdBDaodOpg0U27RQD29
	 NFC9Mgh+Fngk/X1OqJgR39FftRuy+FTez1K51I9+OckBnL9YoWDIHqZZvAFAsL+FIcbDF
	 6ssgVBEpUH61rkM0JpAOkMNtGiNCPsLc2kzO7DN4Ouz9Vk7fFdpn5bzpoDtVzZZcehzGM
	 Q4lCiflYDWL/clrJpaZDueR8ZFYyWUHxJJd1NpnX8EvXABYHPCMzub63/efZx2hjblc2H
	 dJ3X9owhef7tKOSSmnNVvtttIVAB5w6/ptetit3W0Wt5pn9Lzy8lZyoj+36ipBF2sHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eEo4vWlt;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D345606A31A;
	Mon, 21 Dec 2026 01:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D345606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eEo4vWlt
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797817308; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=TfpJ960dZBxqVOEF5SC1n9eM+tMfXd8aqlFGKCMJUCo=;
	b=eEo4vWltqYQqs7+fvUhaqfUWaPOYqvD+rxi6XGLdiJuAxoTkCWKSUDDAaH94ht9AWTQLJDJ8MaJa9eWza97MabHRWkJs/5KrXhKaxcM7/C94CPE2nIrIdHND8jVI6itGYbPOcdhpU9Dz/XUf9aVYobsCleobUP08pXo4JtT6khc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XHjvEmM_1797817306;
Received: from 30.246.161.76(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XHjvEmM_1797817306 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 09:41:47 +0800
Message-ID: <17765435-a573-4020-adb4-eb416b5dd28d@linux.alibaba.com>
Date: Mon, 21 Dec 2026 09:41:46 +0800
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] ACPI: APEI: GHES: Add NVIDIA Vera CPER decoding
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
 Kai-Heng Feng <kaihengf@nvidia.com>
Cc: linux-acpi@vger.kernel.org, tony.luck@intel.com, bp@alien8.de,
 guohanjun@huawei.com, mchehab@kernel.org, lenb@kernel.org, kees@kernel.org,
 gustavoars@kernel.org, linux-hardening@vger.kernel.org,
 linux-kernel@vger.kernel.org, ashok.raj@oss.qualcomm.com
References: <20260724122054.36162-1-kaihengf@nvidia.com>
 <20260804122318.88193-1-kaihengf@nvidia.com>
 <DLTA3UZV3REO.38GIFKJFC8B58@nvidia.com>
 <DNMJ6O0MFON4.325I7Q723VELZ@nvidia.com>
 <CAJZ5v0jYirp7AoEkdPWJNGs2bGmsuBbTUeacL7mKbu0Hj97AUQ@mail.gmail.com>
From: Shuai Xue <xueshuai@linux.alibaba.com>
In-Reply-To: <CAJZ5v0jYirp7AoEkdPWJNGs2bGmsuBbTUeacL7mKbu0Hj97AUQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/17 18:34, Rafael J. Wysocki (Intel) 写道:
> On Thu, Dec 17, 2026 at 12:04 AM Kai-Heng Feng <kaihengf@nvidia.com> wrote:
>>
>> On Thu Oct 1, 2026 at 2:13 PM CST, Kai-Heng Feng wrote:
>>> On Tue Aug 4, 2026 at 8:23 PM CST, Kai-Heng Feng wrote:
>>>> The NVIDIA GHES driver currently decodes the vendor CPER section used by
>>>> Grace systems. Vera uses a different section GUID and event layout.
>>>>
>>>> Refactor the Grace path into testable decode and print helpers, add the Vera
>>>> event decoder, and cover both formats with KUnit. The Vera parser follows
>>>> the extensible CPU information and event-context wire contracts: it accepts
>>>> new minor versions and extended information headers, validates every one of
>>>> the wire format's 0 to 255 contexts without allocation, and retains a valid
>>>> prefix when a later context is malformed.
>>>>
>>>> Printing walks the validated raw context span a second time. It limits
>>>> verbose output to 16 contexts and 32 key/value entries per section while
>>>> still validating the complete record. Existing one-context output remains
>>>> unchanged.
>>>>
>>>> The companion ras-tools series adds a fail-closed NVIDIA EINJ validator for
>>>> the non-fatal Grace CMET-INFO and Vera CMET-NULL samples.
>>>>
>>>> Changes since v2:
>>>>   - Move EINJ tooling out of the kernel series and into ras-tools.
>>>>   - Follow the Vera CtxSize padding and alignment contract while retaining
>>>>     the legacy opaque-context encoding.
>>>>   - Accept compatible CPU information extensions and validate the complete
>>>>     8-bit context count with an allocation-free cursor.
>>>>   - Bound verbose context and entry output independently, while reporting
>>>>     omitted contexts and entries.
>>>>   - Add wire-layout assertions, partial-context handling, severity-aware
>>>>     diagnostics, and 52 Grace/Vera KUnit cases.
>>>>
>>>> Verification:
>>>>   - x86_64 KUnit: 52/52 passed.
>>>>   - ARM64 KASAN+UBSAN KUnit under QEMU/HVF: 52/52 passed.
>>>>   - ARM64 GCC and Clang, built-in and module configurations, W=1: passed.
>>>>   - ARM64 GCC full Image link: passed.
>>>>   - ARM64 sparse C=2 with __CHECK_ENDIAN__: passed (one unrelated existing
>>>>     arm64 vDSO declaration warning).
>>>>   - Strict source checkpatch and git diff --check: passed.
>>>>   - The raw live sections were decoded independently by libcper at commit
>>>>     b83878a4aca9: Vera as an 80-byte CPU CMET-NULL event with one empty
>>>>     type-1 context, and Grace as a 544-byte CMET-INFO section with 32
>>>>     registers.
>>>>   - Vera live EINJ: a real 80-byte CMET-NULL CPER from GHES source 8193,
>>>>     event type/subtype 0, one 16-byte context, and zero entries (not the
>>>>     firmware-rejection record seen with the old selector).
>>>>   - Grace live EINJ: a real 544-byte CMET-INFO CPER from GHES source 896,
>>>>     severity 3, with all 32 register addresses decoded in order.
>>>>   - Both live runs reached the runner's PASS gate with empty tool stderr,
>>>>     captured the raw tracepoint record, and restored every EINJ control
>>>>     byte-for-byte.
>>>>
>>>> Kai-Heng Feng (3):
>>>>    ACPI: APEI: GHES: Refactor Grace decoder helpers
>>>>    ACPI: APEI: GHES: Add NVIDIA Vera decoder
>>>>    ACPI: APEI: GHES: Add Grace and Vera KUnit coverage
>>>
>>> A gentle ping on this series...
>>
>> Another gentle ping. I hope this can get into v7.5...
> 
> Nope.
> 
> For ACPI APEI there is this rule that you need to have a tag from one
> of the designated reviewers (listed in MAINTAINERS) for the patches to
> go anywhere and you have none.
> 
> There are no tags from anyone at all on this series if I'm not mistaken.
> 
> Thanks!

Hi Kai-Heng,

Could you please resend the patch set? I'd like to review it, but the 
original email body is no longer in my inbox.

Also, could you include a link to the ras-tools patch set in the resend?

Thanks,
Shuai

