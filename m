Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.200.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851707;
	b=KhRfMLvSrAKdXKcnHDhcKj5yraeifwB/yjqXCWsYADLmwLRTflfcQ9C871J0f8+cqHAn
	 22uNY007bG8maxUxa7M30UJ57Wn+a9uSUcOl9wwOFvm6rWqXb5D9rGrEhz1ygWLvb31us
	 sV1pduBC7lV7+ok6ieCUUwuuvTyjwlQimBA3chkybaS1xbjIN0xjyUbiD3cwJS4T//jbq
	 /Ym2xpAZvbND/wS2LeyMD27FQzCQPUk0hHADPeH+S8PIQLEJoQN3b6ztThJL7dPKupjp0
	 hhCEHNF+P4VhrFkOOD5vtWokr2KtoErBR2AqkGphCxpcLIJbmgFfBe0+zl0Cm1+Wuxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851707;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=luCJDHdrUZHKNVKlazbOPmGm6WLKuweoOD/FfNgzVKE=;
	b=bJEO3BMVNFY/mnc5c2nooRm8YpWLwGZpSjK3NEv1XPF15hNYY39PBqmH1rx1x1pfHG/9
	 NZEkyyjCRb6e+GKLXlG2WMy1i0owGmCcSBOAArKCH3O8O8xaiIyWydlmFZ+a+bz+TzNsQ
	 wOYhPb6DnQhWpboFqWxGJC3z+65m6mSJcCSycxxKuTtVp7L89e9ngjOUn0LraRid5rWga
	 Zy4mldf/g3YPXTpqbanxx9PWYgYAmbXh2dtlTbUIhJP2RzRCCXCnOXMoj/j8isR34Zbqg
	 rFsrfAJKgyOe2TpmaLy0JexRYjbzNhg/XObslO3R/wODD9WIHwKpcbXtjce/14PCbWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernkonzept.com;
	spf=pass smtp.mailfrom=kernkonzept.com;
	dkim=pass header.d=kernkonzept.com header.i=@kernkonzept.com header.a=rsa-sha256 header.s=mx1 header.b="J/waatSG";
	arc=none smtp.remote-ip=159.69.200.6
Received: from mx.kernkonzept.com (kk1.kernkonzept.com [159.69.200.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F887606A31A;
	Wed,  9 Dec 2026 21:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F887606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernkonzept.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernkonzept.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernkonzept.com header.i=@kernkonzept.com header.a=rsa-sha256 header.s=mx1 header.b=J/waatSG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kernkonzept.com; s=mx1; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Reply-To:Content-ID:Content-Description;
	bh=luCJDHdrUZHKNVKlazbOPmGm6WLKuweoOD/FfNgzVKE=; b=J/waatSGKfZ7+D92JUsZfz35u8
	XlHDZvAtHkEHDDwnaNrDZW2kFtZ0YG5GLs5CFzjZBxj7he0+4WMM55uUyBTWHvMHAJAdHugs1bTx8
	geUd4DgZQsnvscQZqcdmM3NedrHsispB5dxT/YofxDTznKMCyWrkK4C86giHXuIwBJwDhV8rZac00
	DLmRanqck+d/r0dPI+lx3/G8wDCrgcoxRm1P5+gXx5y3bDnMn5/kD182JOP7TaZIF9Xgif6tcTdxd
	ZQLGZwvwmp1g2IaC0M+0pHQsndaOm0JWQSLZvUXvi3SIoWzDTFmMx32jhuKnVUup4DEvF4DraaJI3
	KBKfUf1A==;
Received: from pd9fe9894.dip0.t-ipconnect.de ([217.254.152.148] helo=[192.168.2.26])
	by mx.kernkonzept.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim 4.98.2)
	id 1xbPCy-00000004FfU-36D8;
	Wed, 09 Dec 2026 22:28:16 +0100
Message-ID: <f5b5784b-6dca-47e2-bcba-0cc1916acaf8@kernkonzept.com>
Date: Wed, 9 Dec 2026 22:28:12 +0100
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
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Sasha Levin <sashal@kernel.org>
Cc: Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org,
 linux-usb@vger.kernel.org, mika.westerberg@linux.intel.com,
 regressions@lists.linux.dev, stable@vger.kernel.org,
 "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
 Salvatore Bonaccorso <carnil@debian.org>
References: <CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com>
 <2026-12-09-1-daily-reply-0002@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?Christian_P=C3=B6tzsch?= <christian.poetzsch@kernkonzept.com>
Autocrypt: addr=christian.poetzsch@kernkonzept.com; keydata=
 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
 T5WSo993xA==
In-Reply-To: <2026-12-09-1-daily-reply-0002@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

thanks all of you in solving this so quickly.

Christian

On 12/9/26 10:20 PM, Sasha Levin wrote:
>> So my recommendation would be to drop
>>
>> 5b9a6f177d60 ACPI: PM: Avoid initializing power management for
>>                 absent devices
>>                 (upstream b91ad39f29ce, 6.12.121, fixes the one below)
>>    4c20b872f666 ACPI: scan: Stop calling acpi_bus_init_power() early
>>                 (upstream 2f4ddf2bd1ba, 6.12.119)
>>
>> from 6.12.y because they in fact depend on the mainline behavior not
>> present there.
> 
> Queued reverts of both for 6.12, thanks.
> 
> 6.6 and 6.1 carry the same pair, and Salvatore sees the same thing on Debian's
> 6.1.y (https://bugs.debian.org/1156818), so both get the reverts too. They can
> come back on top of the wakeup power resource rework once that lands.
> 

-- 
http://www.kernkonzept.com
---

Kernkonzept GmbH.  Sitz: Dresden.  Amtsgericht Dresden, HRB 31129.
Geschäftsführer: Dr.-Ing. Michael Hohmuth

