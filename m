Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241623;
	b=A5oMNbSx0qISjh7rnD8clV8jcaZ2CPVyZvmR0sF/H/YtqdNaHhFS1wClXlDWXa2319qX
	 wrTPO2dFiwuxoCT/nf0rwGUkVlPEkvkv2eXZgte5ZUUy/xquNQ5OyplbRtpYbu+Ync0xj
	 WSgNvHP8qQ2lhLfKektDjQe7i7NiPI6qXaez/faZM+itIdOKTBBHx5yqMOX1jc9YiT31d
	 We/MgZ5TPkiIV7SKeED6E62xxxJe7u40Sm+iyPO/HlVTxk0R9xXU/k5Veqj9sHjTKcGmU
	 iWW+qBDkUgmrkWf/TjEgpX70wMOtx6b5FGRYVQM+YOuhOIvCeW4F84nx3O3+m7TM6jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241623;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=brKFQwxaE0CquUmxJ8Rc8QR1t/5S1WdaKJN+wB77LKw=;
	b=5GMaUgdXwWtyek3vWkY6Da+gGdtzqgp2KmArZWhN4lY2rR6nRIHS1A/xnN6cUepEO4K7
	 /VGHDNIF7h8MtTP1V2PSZ/uKyDDKxK4c5ZfKYoXhfagLzmRqeb1KXyMVHiSspx/G8u+Ti
	 EJ0VEvM84lQSTyNovK6M/Sz09dduqiRLL0OHf+alKxeutrDYAL9+CpT1S9XMcmY1WcJRi
	 kq2Z9AI+P0A0P5AKDRl5tSwBvIPZSYLbIvBFvJ95Ekm2US9HrQVRoKB6q+MaxN3fSwhOd
	 KChEJOojL3WXBdvvzCd0clP01cM8w4xI2l2tFu6s2dZzxDusvEj4Kn9QkmZ7pmXLBQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q9L0CMsP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfeyfyzJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAA3606A31D
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 09:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FAA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q9L0CMsP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfeyfyzJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8vdOI2988378
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 09:47:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	brKFQwxaE0CquUmxJ8Rc8QR1t/5S1WdaKJN+wB77LKw=; b=Q9L0CMsPobISrLIr
	eT55qbefyNGG0ppqNfrM2zbzi67WO7WV/4r2PV9f8X+qnibzzdqpRZR8p6hQkqAs
	qk6rO72hZ3UloHyLE93ifOHtDqTcyewBE2lVi4//T+uKI7U4IZ26Sf+zZ06mGXIs
	nqkiQhuW+oBvidQLK5V55KYJFWa9poJTbaHUjw3wbnS3FoYh86u0Nb46T5bqXKeh
	4vcc8gaUC9AlnhcY4gGiravui7OBZGd8ZT+bxzvLxl4/pbfXHY0SbVv4St0ocCnx
	71pGfuOhdnyPWS/q4GjrTwA38Q+O4eq1DaTi1EUMqpnC36W2BZoNHY0lBsFXadSj
	faYpjA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd986n3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 09:47:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d32f54d21so59229341cf.2
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 01:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241621; x=1797846421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=brKFQwxaE0CquUmxJ8Rc8QR1t/5S1WdaKJN+wB77LKw=;
        b=YfeyfyzJ/Bx0InoFO/+7asgQKlplQ00T4VNVnDkbTXyLg1dE6WiV4GlDMZsJmX4gVt
         sXtziGL/n/K5Ur25/1TdPZPiJcYqfn2CMmCCWKvZWyVAlNo1MdffWJwYR1vyTN1OPPbF
         Z6PfQ89KpZ8RCEM65tWFrzOt7ZSm3uaJBnwCFE+fXVbEdaStaU3LdKeuIQxw4qjsjEHA
         cPJ317WCy2bEjh0uuSG2QWi0M8muxC4330c4boB7UmEq8zE08cElMUJvRyO7GtiqfiwD
         VCozC8OrG6yB3w15z78Irb8cVdcotHEU7KduBtIg1h2vDNb/LEmztZ4n//mbKQgXqOPb
         qS6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241621; x=1797846421;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=brKFQwxaE0CquUmxJ8Rc8QR1t/5S1WdaKJN+wB77LKw=;
        b=rzI4Yq7lMdmoUiQmpbfvU7A5LMw4NfA12/HpD4EB2H8EsbarmRrxXCnAE45gs7Sp+h
         Yz/gZrrO89N41DoH4qSdbenOufp6NNrWr/vYrrKpMKvdBVwk2eRczUE08iqtUUp3WcrT
         KfSP6f1QhldvLtj0P8hh/ua7QiRAad6ictalhfSiTMlYz68x0EgcsliiMYKrAI2P5ior
         HxKE1qlm2jB7ILqhDcnoM9dfJ+Ul11q0S9Kw9bqSXJAA8LdnC92ltHhsapXO6IQVA3vi
         KkGN4CQ9gL5sL1ttFJkJpwHA+lLeOjxeWKTiLiS5/nF/SCa0xH3sBaquMXeUGG5d0C2Y
         OZcg==
X-Forwarded-Encrypted: i=1; AL+hErH3YYaWT2+OmUTN80ph0cIwd93z7NVdQS/RAdk4tY19o2VNXheSZP574N79CnHzDTqhFf+ceDLvaikP@vger.kernel.org
X-Gm-Message-State: APuU4Z9tsFqocZo4GFEBfi+uvcTP177OW5TfdaJKNWGmsZuhNz/bcy68
	z8CeWwyG73qiGMCSa4byoqbexQwe+AEPTYM5555UnHc8blg5ODsRmzMJzBhHy0Y0YLjOY2ug+lu
	eOPmmOIGJFUbrg3Un+C/drbxsOTRuTU1Gnm5JZyHBxKU+pmMS/lJuKQxBWqGw9sMpcZr8wi7m
X-Gm-Gg: AZFdTZek8PZPoRyjqgGuc5+8aBYseDRhYIGE8jzo0IYDT2Cgylra/cwPXNia3IG6P3Y
	ugW9/svAX/5rnMVdwT+dlbzgqPFX8r0X7H4YjNqf1tOqFzHKzyDMfhjH6WiAeTr4rndAYeC07Wv
	cYeBWGqOeJtQqfQ666H27W5Rq8BZ9yIL5CyjT8OQxPetUmu5wrsLHVPYoluO+RGDJun19YRIqZl
	c2OWHU+e9Yo056DKVqlGqoH/EZUJEsIqiRRqxWRINqT0YVj/PiHjhk56LfAG2chECuGJG7BYPb7
	2q3qliOCu0edGULexyAMbDG0lOwRJB5eN6yyVrRcSeBISB2/R2RRPAGR5nZxYtmEJxenAvL48kL
	OthEgmE1Gy38qp+5jJvMF15u+5QhG8AxzJuppdFAYDyxRGQculE6N58qeMUnOIEglCXoDRe/gvE
	qJvXypgQ==
X-Received: by 2002:ac8:5d90:0:b0:536:9140:e2be with SMTP id d75a77b69052e-55eab5f3b59mr106674911cf.74.1797241621360;
        Mon, 14 Dec 2026 01:47:01 -0800 (PST)
X-Received: by 2002:ac8:5d90:0:b0:536:9140:e2be with SMTP id d75a77b69052e-55eab5f3b59mr106674601cf.74.1797241620887;
        Mon, 14 Dec 2026 01:47:00 -0800 (PST)
Received: from [10.40.99.77] ([78.108.130.194])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181af6csm151043266b.85.2026.12.14.01.46.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:47:00 -0800 (PST)
Message-ID: <52307ef1-3c11-4e50-a3de-bf185b905be4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:46:59 +0100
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
Subject: Re: [PATCH] ACPI: EC: Add quirk for the HP Pavilion Gaming 15-dk0xxx
To: Abhishek Tamboli <abhishektamboli9@gmail.com>, rafael@kernel.org
Cc: lenb@kernel.org, linux-acpi@vger.kernel.org
References: <20261210040311.46742-1-abhishektamboli9@gmail.com>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261210040311.46742-1-abhishektamboli9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fbb16 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=rrvG0T/C2D967D07Ol03YQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=lEQlOt4os--F1eIdXjIA:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: s11egNtkofl01qXyCP8NCunS2cfqEebi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX++oOfQV9ZSBd
 T5dg6PTcXikcAVaYuyPzqbSln1KWBbN2zlpi0AC1vRQMpWvwZnw3bnKKT9dQvSDB0i62xNiafJ1
 dDhzf6P+nSQwvQjGXQqDeLjJ4ccR5mqzAI2SUOKLdK4SB0OdbPq+M/d4bYCRR3sg8bxqcYxnfSi
 toeuqYj0/Jkl4FdTap+C1kYYXzw6hFG7bGGR23szsxhdBh0IWLR3zNH/jWTqlHE2qaz/dSXrScw
 kgOaA3C0BlpbqJ4LecCIEaLyezRAjHDgX7CaQsg11aZyDKK8+f3aukgRljPsBhwFPQl5N6SKlTE
 82Os8nHGyglr9VhqeZRa0e+Z/JQnjmawOswmYn5TzINY1AEYyugf21od73JfZcTSvopVUNdVZSc
 vKYpwhzcK5uLBOdC9/GMWSljWR9c2L+E+boz2o7eM1bp11lwJ6TOhHYSqWVsC2RT9ym91V61HRa
 EULiCFXbSDOVPB20VVw==
X-Proofpoint-ORIG-GUID: s11egNtkofl01qXyCP8NCunS2cfqEebi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX2pPPrGj/pHiU
 QvaXuyW3KBlrq9IeNFJygdIQWLVkazaYA4aNww8unE2NC/CP3AT1B3+DtFRtHMH+LlqME8oxKb7
 4QWwxkcRyCbV0DZ6LSsIlIfZcUiqVRo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038

Hi,

On 10-Dec-26 05:03, Abhishek Tamboli wrote:
> Add a GPE quirk entry for the HP Pavilion Gaming Laptop
> 15-dk0xxx.
> 
> This fixes the brightness keys, lid and AC adapter events.
> 
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=222408
> 
> Signed-off-by: Abhishek Tamboli <abhishektamboli9@gmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
>  drivers/acpi/ec.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
> index db24a9a252a8..4a296b037d36 100644
> --- a/drivers/acpi/ec.c
> +++ b/drivers/acpi/ec.c
> @@ -1997,6 +1997,17 @@ static const struct dmi_system_id ec_dmi_table[] __initconst = {
>  			DMI_MATCH(DMI_PRODUCT_NAME, "HP Pavilion Gaming Laptop 15-dk1xxx"),
>  		},
>  	},
> +	{
> +		/*
> +		 * HP Pavilion Gaming Laptop 15-dk0xxx
> +		 * https://bugzilla.kernel.org/show_bug.cgi?id=222408
> +		 */
> +		.callback = ec_honor_dsdt_gpe,
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "HP Pavilion Gaming Laptop 15-dk0xxx"),
> +		},
> +	},
>  	{
>  		/*
>  		 * HP 250 G7 Notebook PC
> --
> 2.34.1

