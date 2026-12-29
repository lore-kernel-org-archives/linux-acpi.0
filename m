Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529044;
	b=P/Mlnazb+B9qNwAEd3HiDtlH3WoIM2Yq4gtrMWpgJijqdGGaxmERsJSSlgb2fq/4F1CX
	 Mudy1gT48Kv+Si2/RXBbv+ZCoDGMXEX0TvSetjMAITIsbU3p49jSWJ52kXlPYBqzmOf2n
	 +L/RkcCbrbckiP9YLb7gENS7mocJMlLNnkfcriC1adaEEZxCvQddBadlLIVJe1Su3GIGI
	 DQpDLl2YXgKxBnjx0u66hZqpbIE2mkYGQ9NSLTUu3OA+Fjglqd0nEMl7PmhzFolOCvelA
	 ELX4aAlVP7HQblTSB3J6+NsY0BMTEyq+H+y+Sai3HVp8DA7baNCG1tJoXO2jpYSoHHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529044;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:Cc:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=YpD/oc59fa0Ce2khl+1/pCOPj6HWBDJH+Y/a1Nue6CU=;
	b=fekZNn6gq17SuCapgfrZ69ctsAm8CHTJ7SAg+QfbgL3RbP1DTq9yjCuEwr/OcPi7W6Ji
	 sJ6MzvsuM5sOnRaP2aztUjb7W6MYYqd8jWKualefXm4QB++K7p1Ddi+aVn533K63z0ram
	 RELkLKyLqhKGDwkx30yCFJPqG+3+zyz0e0a7DxJZNIqqX8zx39RNsZ2BfhO/zXbJdgrle
	 BPGuvTQ3M2Gv++7r9O45CHzMhuJ+9sCmweSwCZOoaYqRjiL6UY4rOnDeFSS8k1Kj+78K8
	 7ARO4CBv65G8hg/a14SnYLl0BmhJ60IsW4B9KAp8R28mgpUPB7xpeS3IELMYDs+A5rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.76
Received: from out28-76.mail.aliyun.com (out28-76.mail.aliyun.com [115.124.28.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6303C606A31F;
	Tue, 29 Dec 2026 07:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6303C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1542369|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.0103647-0.00225696-0.987378;FP=1872267589488377579|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kYL2okP_1798529029;
Received: from 172.18.24.170(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kYL2okP_1798529029 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 15:23:51 +0800
Message-ID: <65c2ec8a-2ed4-46eb-969b-427cdf772a52@open-hieco.net>
Date: Tue, 29 Dec 2026 15:23:49 +0800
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
Subject: Re: [PATCH 05/11] firewire: ohci: Preserve the cycle-timer workaround
 on Hygon
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
References: <20261223065800.470334-1-wanglin@open-hieco.net>
 <20261223065800.470334-6-wanglin@open-hieco.net>
 <20261229062415.GA92166@sakamocchi.jp>
Content-Language: en-US
Cc: Borislav Petkov <bp@alien8.de>, Yazen Ghannam <yazen.ghannam@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>, Pu Wen <puwen@hygon.cn>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Tony Luck <tony.luck@intel.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Len Brown <lenb@kernel.org>, Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Mouse Zhang <zhangzihao@hieco.com.cn>, x86@kernel.org,
 linux-acpi@vger.kernel.org, linux-bluetooth@vger.kernel.org,
 linux1394@lists.linux.dev, linux-edac@vger.kernel.org,
 linux-kernel@vger.kernel.org
From: Lin Wang <wanglin@open-hieco.net>
In-Reply-To: <20261229062415.GA92166@sakamocchi.jp>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/29/2026 2:24 PM, Takashi Sakamoto wrote:
>> @@ -337,7 +337,10 @@ static bool detect_vt630x_with_asm1083_on_amd_ryzen_machine(const struct pci_dev
>>   
>>   #else
>>   #define has_reboot_by_cycle_timer_read_quirk(ohci) false
>> -#define detect_vt630x_with_asm1083_on_amd_ryzen_machine(pdev)	false
>> +static inline bool detect_vt630x_with_asm1083_quirk(const struct pci_dev *pdev)
> Within the same translation unit, the inline function specifier is
> generally unnecessary, as the compiler may inline the function at call
> sites as part of its optimization process.

Hi Takashi,

Thanks for the review. I'll drop the inline specifier in v2.

Thanks,

Lin
