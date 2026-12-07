Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625187;
	b=O/nGRPK/eF8z3HO5HTCwTdJ8fL5Lq7KKILZeTarryweGifGidoOvrp6ZaAgGWoeKOuKC
	 uq8JpOgbo0+vwaKPJH/9PdvjDIQPe1Jgf6wlvOES19H6kAacGJdD5BrzzG0kIUMmFv58u
	 VEVYmfDpUbhpsePMERhnN+GtQvanczWCUAkiaBh7MnP52aodI5x51ddn0xR679QcTogNn
	 fS5j29J6bel8ORlY5wgjV8WV1PRgr7Wroomrh7EiB8iq1f13qoNIxj0wkfot+aKsIKfMv
	 ygutREvbXdG8a8Cn+VoB2rRtQwC04+LQliJPLf26JNv8r4cCikclow0wHkVkZ/MZELA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625187;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8Y0cAZIbv/9R5gM+biEG0sMd233BrGmUGIiAZ6b8K6U=;
	b=FZw+IqXxSBK/Egg+UssYCMJnVQTGYdYId/yxRyGRlGp/9VTkYVObOBVkxgl2zI2lac3S
	 soPQmS1jnkSiC7lsWQHfdQAOkw4sMIt1cwZhC0eWGCcRHRf+ex+aMW07jHQGQlWWggFJY
	 O2g5tEu8awCNL0TXgVE8Nk99TaisghEgt1pvHxMlanQVGdh0GTN9zIZNtGUOBq60FTcI5
	 sAA3B7xiON5AfesK6AIJIzJkGFnOxHpbvpRINnpyoizrpjAAHpPKq9cdltWPGVCbmWLsW
	 xaZzwx2U30BHvNpld193byeXVfWN5kNNmbCSs+lcW79OGEJORHDM+afWDdwaJyReXlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="n/3cLLHG";
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D54D606A31D;
	Mon,  7 Dec 2026 06:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D54D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=n/3cLLHG
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796625183; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=8Y0cAZIbv/9R5gM+biEG0sMd233BrGmUGIiAZ6b8K6U=;
	b=n/3cLLHG5PyQzuZpKabWxOiGx7HmE75ZrXkUWfJ7Vkgw/E0XQZCD7m3/0fYY+Ik00e2kkrZTp3IIlDshy/yKMLJS9MXSvIjCVTxDhfTLDaIvaEj8dDRxjeXnetDfC3Bs29pXRFO9HXAQ2ZB5tKdosLrKNgtV8rh/B4oh5QAXh3Q=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=19;SR=0;TI=SMTPD_---0XGPWK9v_1796625179;
Received: from 30.246.178.33(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XGPWK9v_1796625179 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 14:33:01 +0800
Message-ID: <112e4d8a-eb9c-4aa6-9c47-f05b18c98f3f@linux.alibaba.com>
Date: Mon, 7 Dec 2026 14:32:59 +0800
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
Subject: Re: [PATCH] ACPI: extlog: Report error severity using GHES bindings
 in MCE
To: Pierre Gondois <pierre.gondois@arm.com>, linux-kernel@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>,
 Hanjun Guo <guohanjun@huawei.com>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Maciej Wieczor-Retman
 <maciej.wieczor-retman@intel.com>,
 Pawel Chmielewski <pawel.chmielewski@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
 Breno Leitao <leitao@debian.org>,
 "Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>,
 Terry Bowman <terry.bowman@amd.com>, Dan Williams <djbw@kernel.org>,
 Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
 linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev
References: <20261130172112.348520-1-pierre.gondois@arm.com>
From: Shuai Xue <xueshuai@linux.alibaba.com>
In-Reply-To: <20261130172112.348520-1-pierre.gondois@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/1 01:21, Pierre Gondois 写道:
> MCE extended logs report raw CPER severity values to
> log_non_standard_event(). GHES relies on the GHES bindings in
> ghes_do_proc(). The rasdaemon interprets the severity
> as a GHES_SEV_* value.
> 
> Translate the CPER severity with ghes_severity() before reporting
> the event.
> 
> Fixes: a2995f7dab51 ("ACPI: extlog: Trace CPER Non-standard Section Body")
> Signed-off-by: Pierre Gondois <pierre.gondois@arm.com>
> ---
>   drivers/acpi/acpi_extlog.c |  2 +-
>   drivers/acpi/apei/ghes.c   | 17 -----------------
>   include/acpi/ghes.h        | 17 +++++++++++++++++
>   3 files changed, 18 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/acpi/acpi_extlog.c b/drivers/acpi/acpi_extlog.c
> index bf5f7b1a9aea..45efc10b51fb 100644
> --- a/drivers/acpi/acpi_extlog.c
> +++ b/drivers/acpi/acpi_extlog.c
> @@ -247,7 +247,7 @@ static int extlog_print(struct notifier_block *nb, unsigned long val,
>   			void *err = acpi_hest_get_payload(gdata);
>   
>   			log_non_standard_event(sec_type, fru_id, fru_text,
> -					       gdata->error_severity, err,
> +					       ghes_severity(gdata->error_severity), err,
>   					       gdata->error_data_length);
>   		}
Sounds reasonable to me.

Reviewed-by: Shuai Xue <xueshuai@linux.alibaba.com>

Thanks.
Shuai
