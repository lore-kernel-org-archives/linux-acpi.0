Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066939;
	b=flvoazM6oeQNBt8LQOJYpjxZEe7/E2pVje3R3ORnbf5DLyvUxCHBMo+kfj8WquH5BENz
	 8B2Bgtk1oqiJqScWy+K8RYw81i2AFm/WnMrSb0XVBj3Qjjkv22NZ5tbOX6HyrIgzBf9C2
	 I1YhtnF1GsJ65IDkx+y1W1qnb2CUPUafP3bIoYvJsB9AlYxtQcXJNyB7PsPOFsxTTYY00
	 q7UyiEvhqlHvVfQzt1NyVeF/3S6w0lOt8QbzEa0sRDm2XeHNA3Mit1+/hp0G03nmLGhtu
	 7r3+H7LCt4BG2vfaPog+2k21sjMdww7EVnb99aRTBKD46VwQlhnY9meyxBwOdV4Qsjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066939;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dKrIWHNfYsR/sJhx4mKWYoAUVtazJQhQC9B2vPK3ISo=;
	b=UhhTT+HcoTZNdueV2+wsZnbHCAxWve6sec+hLpBLkYxnqCHMDD8ucTML/KWv6cses10H
	 y1cRk3b/6E9uF6UcD41eCi59xYVsNvra0eHFXJ3nXwF1+8pQcWhMSXUbjSq3bhx7pXBCH
	 OQFPNa8gjS8KwnOsbb/WDQirxSQaoAEnDeVDJncnWKcL+iBKeqD3z9DRFMtYGpZuJRPaq
	 mgQovzFhxJMEOzt612Y8AmdHQDhBd9jB46hTM9cV6a802Pni07JShIu/3oVbILXuarBc2
	 gyDxGL/pmCDuMo3vwRCkfHibCG8MVfDy+6RclIRjqWuhDOQGIdGXPsIxOAxPKNpqy+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BAq+r1NS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YByx4nMr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E57606A320
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 19:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E57606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BAq+r1NS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YByx4nMr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHn1OM133916
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 19:28:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dKrIWHNfYsR/sJhx4mKWYoAUVtazJQhQC9B2vPK3ISo=; b=BAq+r1NSyHigAUg+
	O0ArNRHcFsYejT27TE8CdjZjfgjilwihCDSZo30TiYC5dIX1j7mq1yQlDdg00kXp
	MUrD+v0YB4b+NuL5V2l6STI7JLcuLg5sj/ZXZB2v5TPN7r+QA2ZV9SJ0Nr/k9lpD
	k+s7Sch0GiPC5HHy6IXFpHUKKvnDA7Lfj6tIkAFlJPEnVjMgHmYwT7WdwSNVgmUz
	gAv8TFwBUbGXh66w1RSPtvRisU4W/3kC+94r/XflQ1rUfb5LajFNfynm0EbEWrSF
	O0vwHHySKucLc7TItwsJTD+yDMGZJduWFpvUZSkMUCovnUcIQE9bXbKtMRKz2cRC
	FQjdrQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyj1gd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 19:28:57 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso16268776eec.0
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 11:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796066937; x=1796671737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dKrIWHNfYsR/sJhx4mKWYoAUVtazJQhQC9B2vPK3ISo=;
        b=YByx4nMrHl0lKyGmVFWM/TGKCirbdzAluZBAp/G8jkIvMTI8NPaSaGYLuBpQd61HVn
         vmpd47Cj/TQXQYn5do3iZzl55tYtI2sNJkp2X7QivJjkjUhDecOyduz9IL2sNu1exVdQ
         NCE97L4JfCkIMMcxixgIlkazUj2WQ2UdBWbsR73uZuvm7TXDvwdJYs2HSDc0niAfu8vh
         RVilSk/uTwQMepD+GYdM3POjdxuGCnmE+TO5Unl7miu5JemRUW/IWljvy3BhTEs7XgPO
         rGV8JHN9Gi81xUEX65ANzW1KcEUxmUy7k5q5CJ5JaN9zrVub2sP8li+JflNGiN8v69Yi
         tbZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066937; x=1796671737;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dKrIWHNfYsR/sJhx4mKWYoAUVtazJQhQC9B2vPK3ISo=;
        b=Btp5AQnRnFn3jKDyi7Q8GyYcdCDsnpDB/ew3eW/TXGjiabUAU8ebdnaHqymaZf0D6O
         /Nau59siJB5OIFRQH4U58p3pqbzoDG2oIpwyctLNnsUByH89uisnKDPjRCJeUYm6LRx1
         JhGSS53tVy72kWj5gNyqza8wmGhvqHKi7xl/qj8jTXjnoIXPrB588KR7nD22cEEjRlw0
         kaoikTTVhF554W7pEL8KlnP6FdjL2PBkqSQ3J4MdLVdfxGxdvQ5GPJL5P+T954u9RmC+
         uxA7CJAThRMu1qsrS4y3IatIDNn/nUdGl2xB+t8BJHyMfywniN8nIJAzflXbExYjv+3V
         mUbA==
X-Forwarded-Encrypted: i=1; AL+hErGkiDicGKEErcn0/xa9JDY/7xa8qODoV8hdrnqxFQqNJHEQw6xnEk5Gz8rawq0dNK/ThTg9Ib1LYHqk@vger.kernel.org
X-Gm-Message-State: APuU4Z+msQTGzMfheUGv5qSquenpGtZm29EyJOUlZxoJ3vtQGynofKYL
	WCdfPyz9JHWTjR2swtDUebkUL4RD8q+fVuRMp4Pc8FDq6lsrZuT32LgPaAawpK+fw86EMkXkbnm
	SqdFWyl4sdvF9JloDwm6kwY5uH2uv01tML9R9hjz/KulPRGgZfTEtMVaImxB7Ki7S
X-Gm-Gg: AZFdTZfXihHj02dU0pTGCdRVrBeyyYaYxP52lpeDCS/H4oIdoEq0SP5AO5rsL9Ow0hf
	3XkaQU4NwhLx+AvyEYZ8ZOCuRTWxfG33voT8EJT9U+JODFexDpsttqcaKJsSPSxlnvrEL0TMS1x
	j1fiIm6ByUGa1ND3Rl8hAG/EFBOMvGcwEzBDxaOxd5m7vLOv7NFcx1vWyGiC53diZrTExMrmteo
	UW8NTUWIeip0PMQaQmnyLjOt6VUBVA2IAzcgPlPLKVxdIm8tQ8OkD4wMnV7z3n5LvmPFVktC07w
	t9FWV9sXyzpz14aPr+Jeompfhpl0LKF0hb6e9MsH4ZktkBiaoQiNy2MFgyzfmvik3ABKttpncSa
	PFoVi6K+s6r6fKWb6BkTCBOs5GOo/RnJIH0q2VaPzVlBXP2Csq1yK+UbETzPgPABHYyrttxvEIG
	f1vRM1lU/xIit6XDmqwQTfH8SsYIW2
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr46612927c88.19.1796066937027;
        Mon, 30 Nov 2026 11:28:57 -0800 (PST)
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr46612910c88.19.1796066936475;
        Mon, 30 Nov 2026 11:28:56 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm77230392c88.3.2026.11.30.11.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:28:56 -0800 (PST)
Date: Mon, 30 Nov 2026 11:28:48 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Pierre Gondois <pierre.gondois@arm.com>
Cc: linux-kernel@vger.kernel.org, "Rafael J. Wysocki" <rafael@kernel.org>,
        Len Brown <lenb@kernel.org>, Tony Luck <tony.luck@intel.com>,
        Borislav
 Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>,
        Mauro Carvalho
 Chehab <mchehab@kernel.org>,
        Shuai Xue <xueshuai@linux.alibaba.com>,
        Maciej
 Wieczor-Retman <maciej.wieczor-retman@intel.com>,
        Pawel Chmielewski
 <pawel.chmielewski@intel.com>,
        Dave Jiang <dave.jiang@intel.com>, Breno
 Leitao <leitao@debian.org>,
        "Fabio M. De Francesco"
 <fabio.m.de.francesco@linux.intel.com>,
        Terry Bowman
 <terry.bowman@amd.com>, Dan Williams <djbw@kernel.org>,
        Kuppuswamy
 Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
        linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev
Subject: Re: [PATCH] ACPI: extlog: Report error severity using GHES bindings
 in MCE
Message-ID: <20261130112848.000035fa@oss.qualcomm.com>
In-Reply-To: <20261130172112.348520-1-pierre.gondois@arm.com>
References: <20261130172112.348520-1-pierre.gondois@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3NyBTYWx0ZWRfXybE0sWZuKAa/
 UIWlbl8gIpxVGqa1TROvZYPuNUBoCfmiWEsQ6n2wSFQByOLOAUwmt/BpsY3yY2/60887UQcZHNy
 WDQsWoCUhmliZq1te4zeJ9MWNm+PqtlEYZMbykkbSht/rw+cXlFxRHYdw13PREc90giBp9dlg2V
 eDPf4e3VPeBb9D+7Vr+cloF/zz15zCYZRJTn3dBhVof9qg4WPX/T3q4j5mZw5+4bi76WfAHCS4c
 W2PDro2GEK21YlKI4mzCUA/hxjwiEQ6BmqK/n3eNOT+drZjvJIo/o2TY6kQ15xY4IlSvki20JvT
 aCAbevr3dsPK07axARNbPg9ckQFDIEEtqQ9vsDg/L2t02+hH4EMwwgUXoowJ/CpBktAloEW0+8g
 po0jGbtKoXnLH+UcFCaKCqaCPhEIJUh9UMo3q63OsUPk+bZAymh6moXZiwPP3BwspSKUVPLQsbI
 7mEYqP+xxDX0Gj9722g==
X-Proofpoint-ORIG-GUID: ObI-O5aECs5aOqcrpYvaKvQhzIJftG0n
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0dce79 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=o1xrJUgRQe7ZY1vRkZgA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3NyBTYWx0ZWRfX65Y8+Wjdt6NX
 3PbXI+gnDVY16sNl4+ElKxEtzTTJ442Ml2YyFiN6ab3felxaITydMezSBV1eHXiICAbrL2HYyBJ
 nGT1VouYActMoCXoCr3qlwrKjL6j8vk=
X-Proofpoint-GUID: ObI-O5aECs5aOqcrpYvaKvQhzIJftG0n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300077

On Mon, 30 Nov 2026 18:21:09 +0100
Pierre Gondois <pierre.gondois@arm.com> wrote:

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

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  drivers/acpi/acpi_extlog.c |  2 +-
>  drivers/acpi/apei/ghes.c   | 17 -----------------
>  include/acpi/ghes.h        | 17 +++++++++++++++++
>  3 files changed, 18 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/acpi/acpi_extlog.c b/drivers/acpi/acpi_extlog.c
> index bf5f7b1a9aea..45efc10b51fb 100644
> --- a/drivers/acpi/acpi_extlog.c
> +++ b/drivers/acpi/acpi_extlog.c
> @@ -247,7 +247,7 @@ static int extlog_print(struct notifier_block *nb, unsigned long val,
>  			void *err = acpi_hest_get_payload(gdata);
>  
>  			log_non_standard_event(sec_type, fru_id, fru_text,
> -					       gdata->error_severity, err,
> +					       ghes_severity(gdata->error_severity), err,
>  					       gdata->error_data_length);
>  		}
>  	}
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index 5d888c82efea..1d98368d9f78 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -321,23 +321,6 @@ static void ghes_fini(struct ghes *ghes)
>  		unmap_gen_v2(ghes);
>  }
>  
> -static inline int ghes_severity(int severity)
> -{
> -	switch (severity) {
> -	case CPER_SEV_INFORMATIONAL:
> -		return GHES_SEV_NO;
> -	case CPER_SEV_CORRECTED:
> -		return GHES_SEV_CORRECTED;
> -	case CPER_SEV_RECOVERABLE:
> -		return GHES_SEV_RECOVERABLE;
> -	case CPER_SEV_FATAL:
> -		return GHES_SEV_PANIC;
> -	default:
> -		/* Unknown, go panic */
> -		return GHES_SEV_PANIC;
> -	}
> -}
> -
>  static void ghes_copy_tofrom_phys(void *buffer, u64 paddr, u32 len,
>  				  int from_phys,
>  				  enum fixed_addresses fixmap_idx)
> diff --git a/include/acpi/ghes.h b/include/acpi/ghes.h
> index 7acf209061ea..dec7eaf9f651 100644
> --- a/include/acpi/ghes.h
> +++ b/include/acpi/ghes.h
> @@ -54,6 +54,23 @@ enum {
>  	GHES_SEV_PANIC = 0x3,
>  };
>  
> +static inline int ghes_severity(int severity)
> +{
> +	switch (severity) {
> +	case CPER_SEV_INFORMATIONAL:
> +		return GHES_SEV_NO;
> +	case CPER_SEV_CORRECTED:
> +		return GHES_SEV_CORRECTED;
> +	case CPER_SEV_RECOVERABLE:
> +		return GHES_SEV_RECOVERABLE;
> +	case CPER_SEV_FATAL:
> +		return GHES_SEV_PANIC;
> +	default:
> +		/* Unknown, go panic */
> +		return GHES_SEV_PANIC;
> +	}
> +}
> +
>  #ifdef CONFIG_ACPI_APEI_GHES
>  /**
>   * ghes_register_vendor_record_notifier - register a notifier for vendor

