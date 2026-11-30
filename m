Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041791;
	b=LDXECu/nWWGtM3Ux3ngPhMKKvzL/4mnHFPAzmDn1YkUvTHcG47gOxAFLC1ZF7Qh/trm7
	 jbNE6i21S43bC/cLB73y8gpJh9dvNJ06kAyY1RjeIkjFj3zHthnyykkfrLaS+dzrnHRAj
	 267sd51bT4ECkdsTocAtCSA2S8ShlwLEXBL0FgYZ2fp+Hli8UhuxSR1Mk/2cMMBRTUazn
	 /E3SNuPujrLweTNBM3+JEVOvkv16d4fWAjFa+MGxOV78I84x/NKDhDkC9LNXRMgh/I71U
	 SIgfAjtYL2Rc+QGlZYWGofOuqEmVE81IOuAajn0WHnoDWDft2OXeeIb8GY1mbwH9JNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a104owN33FSJigvdIY9sL5NCO7pvpOJzg+0k4OzKY04=;
	b=ExlzcbMmQuDP85Y4cZnNVumOc6spWYjMBlXtGTSMnoHUPMtWYaLPQB9YsHr6sk4jR1CW
	 IgR9y4OZpbobG5HCn7F16qk80xViYqtx6L8jK2igt9/Z5dtJqR8F4sRcQUYPE3PnklZgZ
	 ZhxwHMUYRHSfhuJnKLmsuzwKe4D8KofZj8/S0OO91K3MBK6FPiPXbROdKM6oqfKD3Sr4Y
	 yrxp+oDR3qW+wjjJ6oumJ+eMFuZYqdF4sR/SJl/sij1v+Zk/psccOJtJa795IVaGSmSyt
	 aejXkvwe0FV6YNJFtO4J4B/mDRskDldpbXgFcQIV1+75IHHXlrGroisS4Lo5pXlR49w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iEVIc+N6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTcirGW6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EB4606A68C
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 12:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EB4606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iEVIc+N6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTcirGW6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UsKN1721322
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 12:29:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a104owN33FSJigvdIY9sL5NCO7pvpOJzg+0k4OzKY04=; b=iEVIc+N6hPG4GjvB
	CR7grvdtSHje1JzptDFNPdPCOipo9oD5MXf5u5xFXyxzS8rBayAUFOwE4RT8t50F
	Y3quGShRODPPn6GebIpIovoSAxz6v4mEEvyGKZr8yQYlmAl9TarXl4U5t/MHD3VZ
	i3OW1d424f41dFzmhFDvJ4uzupOavt2jUd6vYoG0h4Dy81m3esaX1RqERLoOriNg
	J6QMzU/oFLA+xGUROTHxF1mKBWlJa+ulwh+qn6rg/L/5jv0Yd0py100kzr8X0ihP
	pRRPxb2RqnT2Zc0u4ABu7EtQXWGfwV54GUiMwgkPc+zTb/bkxdZp/QMPJQnFH6E8
	++TGtQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfs5ta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 12:29:50 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4255fe98dso2281458a91.3
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 04:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041790; x=1796646590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a104owN33FSJigvdIY9sL5NCO7pvpOJzg+0k4OzKY04=;
        b=OTcirGW6ilfs37aJGrhluvB6fGShlZJIB1lXhOwG2gWpPBsUcOIAQqvOAbRZli7RZx
         qSPQKxRGtctwgXth3XpQrAgkxFj/BVHXMoxUaenGA1hsp2aM5BZ/Y+apJxVaKn/KMyxQ
         n4dbTGBTIYjv/yX8hIC7k1pUWh0mwZYqAmrjPdBWa75C0G60BCytDHao3FPpT6arxwC+
         UTQ9phIZwiP5lnfCKj8J8PvodiZqVf/4+kT848DvYSmjFRNCZod7ffb1Q9ECsCwbA3ZO
         OpJA1yyYBAYIqDe/X3tVyDwOojUkryzYtw6mQN5dpzKji+6UDkFX4E7wB+c9Sw1Tk7Iv
         ZQiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041790; x=1796646590;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a104owN33FSJigvdIY9sL5NCO7pvpOJzg+0k4OzKY04=;
        b=unmEHbQQiPr6UpzzdgugLnV3kP8H9JAHgZKqH4eJta/0c+vTro/bCykCUQRxsy1yMZ
         Zg3pP48M27ZJ+bHAhudvvcIElvHjDi0QFbb5KxV5/yBZe3jlI7eFn/VU72jjKBpM3Npi
         gRmVRm2WTxPCV6rPtmsYK6uk8UWOOQfjnSAdYtXPbQnjHkHvjbJrnbdiF95MZmP7FPkd
         E/tlzT0A5PK+U4XuL7Ztn0yqwE7UzB9BNGQ0OtSyYjCKw4EKeO7m+ON1wtvLeZXcU3S1
         +vw4H6/UovFeUfgXOKcEGtzQLSJzDonHcJM261Jfm1w817hsifbgAeSR3EHSp0YnjilV
         wxSg==
X-Forwarded-Encrypted: i=1; AL+hErER2z+CZ70zKQI+ua7Tnic3Z7dGU0n5LqIDGikRNdOy1UV7iuupbZLA2hWrVGz9J6R2lv1u6RzEMHUr@vger.kernel.org
X-Gm-Message-State: APuU4Z8tQV0SYPpfJiVUVew4PTKcEvNKnKCua0OSGneZgjxXUN1+yChm
	qqSdMpmltMciSgumI/Lu9ic+bE56OPsbi97oJg0pOTGfU9vgXEvMcT4aGVPj3iDi0s6ZEFybG9e
	1YNLmpER5r03KEiOxNr3DyE1cvlbA1qPw5QdBRHJvNXzH2xSIuOZoISUkc6K67fVE
X-Gm-Gg: AZFdTZdvdqM+ZQBCM01FT2HeWgWXjGcn+3FTtVfIGIuwpWYAjLXh/Az+Eql3vE0cxnA
	cCtp6jwgvCpclfV7jI4qsPYEy6CpzJRlCH0R2HRHmTV5zPgcQUCf1xfgvKa2hbHtnufXEhzox4B
	OgLsph68+QbDi7CnvQVtt76/q2GD2O4RhtzK0k2J0MzIl74xT33J0/XdZqXp2Cwiq8n8hiVX3MK
	C95bBawT3No338cV9BdRqQbw6l12q4owdKySsBbcNAVopBvz0vJKmSRwWuqNveNcusw+Tb9kYd1
	kHUCzFxjIHy1qK4egVIS+EgGmbvR97KNkEMSyECX8FrDWTUe8/bL2sSrhAGJYTXdhCKPQB9456T
	BZc4JqUlTtUTI7ZRUJosHRkJyRU8kxAL9yzUJ/OcxkbN9B0p1FP6ZoGmuj/+Zq392QvvJi4mr48
	7et6FS
X-Received: by 2002:a17:90b:48c9:b0:3b5:4208:81f5 with SMTP id 98e67ed59e1d1-3b542088567mr15390741a91.3.1796041789855;
        Mon, 30 Nov 2026 04:29:49 -0800 (PST)
X-Received: by 2002:a17:90b:48c9:b0:3b5:4208:81f5 with SMTP id 98e67ed59e1d1-3b542088567mr15390688a91.3.1796041789350;
        Mon, 30 Nov 2026 04:29:49 -0800 (PST)
Received: from [10.217.216.194] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm53237682a91.13.2026.11.30.04.29.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:29:48 -0800 (PST)
Message-ID: <1fd73960-577d-4a79-9666-05175997237e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:59:40 +0530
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
Subject: Re: [PATCH v4 2/5] arm64: ras: Add Device Tree frontend
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ruidong Tian <tianruidong@linux.alibaba.com>,
        Tony Luck
 <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Peter Zijlstra <peterz@infradead.org>,
        James Morse <james.morse@arm.com>,
        Sudeep Holla <sudeep.holla@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-acpi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-edac@vger.kernel.org,
        Avaneesh Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
References: <20261118-aest-devicetree-support-v4-0-936587251e8f@oss.qualcomm.com>
 <20261118-aest-devicetree-support-v4-2-936587251e8f@oss.qualcomm.com>
 <20261118192543.GA261024-robh@kernel.org>
Content-Language: en-US
From: Umang Chheda <umang.chheda@oss.qualcomm.com>
In-Reply-To: <20261118192543.GA261024-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX5y3KDcPIjuaT
 l52gEdit5ek9q82aW65Yta5RM3q9fxhJERdhYDOqJZNsPLIPRWRPaMiyFoVaJgeSzAwHmOKcltD
 peL8ReNCh7OVJcMwLCoECDnYmdkM/CI=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d6c3e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=-iMsp4SClMSE_NrrK3kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 7bzbi81AomBHIWDfB4z1ET--WT5pW0DL
X-Proofpoint-GUID: 7bzbi81AomBHIWDfB4z1ET--WT5pW0DL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX0r5hG4sY60Oe
 DgtJfq7eDbGnWlxkUkFFAHMZFBWxdVgxmEc14K/vXwfJH2J2m2kAt5uNuqUYIJUtwjl4qorKA0a
 HmhzLHL0fvpijgz53lK0m1Vbukvs3NtBW3+QNMYgan8NwBGCt4dpJvLhjjAaxd+Agdkh66x/IuI
 QYkXDDbC2lzSBLoABfLgkHErvKZ/KJh9ey1okhsK9BcLM6YBYCj6MyT4+WlxGFJOOYQmsGpPcU0
 ipvccjzTtCycpzGurJCaipb/szaQKvDpertb7xnYUS+bPJ5/M57amLTq0k9eAj78M/jP2VnFyKl
 2zK+543Amhzfczk4AuOMZza+RTFqXNnznRSBIS+Sa/llwBkXSo8ik5blszGNhnD8NCI/Hcz1C6s
 kA8yK8YFJaqxzWMBb678OB+zh1odRh/tAiLqkSHTL9LYgxKOc6Hutl2KQTc02Bw8HWur7WI9n29
 L9nclpTC/T5t/8tvglA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300049

Hello Rob,

On 11/19/2026 12:55 AM, Rob Herring wrote:
> On Wed, Nov 18, 2026 at 12:48:21AM +0530, Umang Chheda wrote:
>> Add a Device Tree frontend for the ARM64 RAS driver, allowing it
>> to be used on platforms without ACPI firmware.
>>
>> The error sources defined in DT are registered as arm64_ras platform
>> devices at boot. The frontend produces the same software fwnode properties
>> as the ACPI path, so the core driver probes DT and ACPI nodes identically
>> without any firmware-specific knowledge.
>>
>> Signed-off-by: Umang Chheda <umang.chheda@oss.qualcomm.com>
> 
> [...]
> 
>> +	ret = platform_device_add(pdev);
>> +	if (ret)
>> +		goto err_put;
>> +
>> +	pr_debug("registered RAS node %pOF as arm64_ras.%d\n", np, pdev->id);
>> +	return 0;
>> +
>> +err_put:
>> +	platform_device_put(pdev);
>> +	return ret;
>> +}
>> +
>> +static int __init ras_of_init(void)
>> +{
>> +	const struct of_device_id *match;
>> +	struct device_node *np;
>> +	int index = 0, ret;
>> +
>> +	if (!acpi_disabled)
>> +		return 0;
>> +
>> +	for_each_matching_node_and_match(np, ras_of_match, &match) {
>> +		u8 node_type = *(const unsigned long *)match->data;
>> +
>> +		ret = ras_of_init_one_node(np, node_type, index++);
> 
> Why are you rolling your own platform device creation? The DT 
> infrastructure will create devices for you. And likely you are getting 2 
> devices for every node because you are not setting flags on the nodes to 
> prevent that. But setting the flag is not the right thing. Moving all 
> this code to driver probe is the right thing. That probably means some 
> refactoring have a common probe function that the DT and ACPI probe 
> functions can call (assuming there can't just be one common probe).

Thanks for the review. The intent was to reuse the existing ACPI flow,
but I agree this is not the right DT approach.

I'll rework this to use normal DT device population and refactor the
common initialization logic so it can be shared between the ACPI and DT
paths.
 

> 
> Rob

Thanks,
Umang

