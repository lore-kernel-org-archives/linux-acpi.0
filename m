Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796619697;
	b=v2nkxoZYI/vePetG3Brvq0u3tcCPYa0JPnRSS9cK36sFTVWdJ3jRujJqPwToXIocxAfz
	 ZFDHPLPLZ7U7KlwfreHIJocmH6vAhZd5uHx5jGdNWlYNDwcGxoCg6WCRnJ+tqGVtCYJf0
	 2yXSlJ6bA9s26gPGhXUWdk+dj3EY5w8gBM0AVFXxVNrXSI4rHMJvuVcSr2g6Ir8+MpyW3
	 hLOT9twekWSsCZ4n90UbQ0YjB590m3i3VQmgDdLy6elA2VCvxJTcTBfZnZDPTo4y2vRjl
	 Uc5OCTiQmnUKl+D8QcWYaxA2vsX1JfA82Y0HEW6/HOBxiVtSBnfgLtZr3trxG7v6sRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619697;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/ODGgwLalU8Cv6u8X1ss4Bu+mgdWkPR8BgqcuZhT2Q4=;
	b=GiD5Tvgj4UovvZJWyGYXzV7GCnHDJtt0vnNszotPJ/49h7ngwL/au1Y+rIaSwxsOFPbC
	 oK7SIqZGLGBz7PI728niAQU1fCc1pFm6zKK4GWzx7iNZjbp1V2zkBEpBnvYgdXzoDz1R1
	 WEmnAIbcDpPEAPn47AATZXvuPmxo+vKEYxbOv2gi6mC/faEfaTixctaZYNvPofhqicxe6
	 MJxTNDAEMPYzelneSoPTje26dTQCB3HHyVpMm7J3LCKxERZGUjvfNC+7uZ46zYyEnNvYc
	 DYU3joYbeip6TvrkP9PTaAIg/wSLnx7m9bG8ZbcPyMrRNQtPvpphayQcrGJ/QZilWhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bFFZkHde;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mm5xstaM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD013606A31F
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 05:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD013606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bFFZkHde;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mm5xstaM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746IFA2916537
	for <linux-acpi@vger.kernel.org>; Mon, 7 Dec 2026 05:01:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=/ODGgwLalU8Cv6u8X1ss4Bu+mgdWkPR8BgqcuZhT2Q4=; b=bF
	FZkHdeyWX5BqwusQ7ENdIkS+xil0ZY01aV1Hc4Elghif0gKShSx0kLURckjrS0xo
	uJuVCkK1MmOjbkk5hSumaGBrkF/4kIL+QsmZGOfSoqWCHdYbom32bX3FuE/vllDN
	9jlstk4lvY523zFO4utoAAvcsH8gzLQPTnzIa/yYjFW1zMxb3skXce8cKUqbpycn
	qwW/A4CG3OW+KLoDalwl9aZ5CcQUzwfTc0jSctRdXOALG1NhUwvDGT3mKnXijsky
	DbtaZrCyVllxLy56hvDsODZyuE4qAgmW3ZwWkhJD5RBlUyTCuvz0cyPZC8frrs0G
	5TJQXIpbVHswMFccqtGw==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4wsq0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 05:01:35 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67994010b21so5513048d50.3
        for <linux-acpi@vger.kernel.org>; Sun, 06 Dec 2026 21:01:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796619695; cv=none;
        d=google.com; s=arc-20260327;
        b=mrPDWhSHDlBR4umMXrA2n6zD6iN9h3LNQYd/b9IHXrq8Rpsoky7n0YCvKe3g/2ydez
         qcS2nErNNCPckOW5lA73es5/bb9XHL2vUz6yN0hXEtwONttyMSYh8xyEnYiLTm3gTrt1
         D7DjvuIWA5WXVlM8CsPCVBwiqTKE0WesDgnbtZa7k0g65alvnOYPA20B/1knxR0GKnr9
         kdt1Iwc9zzda5TQZn9YNSziQ7Mg3oPTTgZaCvZembR2DGyHSXL6AXt2sKxoyFlik3GZR
         qwaofZN9pzIJosUjL9I3pDCEaqnBUrdje/KsHDKXPZFx1Mu2ZcOikEBUbAc5dc6nGbBj
         IZGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=/ODGgwLalU8Cv6u8X1ss4Bu+mgdWkPR8BgqcuZhT2Q4=;
        fh=tujH1B8C5XGVGJovqWydrkvG3ynmIDUgiRq/4qVNM2M=;
        b=DjOckEJhxA/b0cUwX2knwv4nlcXsmU2CRypdlogvuo9VHdlzoELGmjA/ZMlWGswGAP
         XINhSQv2WfRce4eAGDB3C3YF7oF05f67Dy7zGZ/jQV/zTsiRh9cvyFhMCF8dU6C2tyem
         3SlbJ0lkjOwD4xivyTWVH5rwbFx93TQ+6FOzElf3Qbgyiqa5Y3fh1XnxmHwUxH7i8ceY
         mERtdqAzO+kkIrLYBEokaH9H/5RpqDUa0MfyDVRoboV9fK2r3T2Qr2u9ifxbNTc2X1Mw
         q0zHUAk45W79OKrpuzfRnEeCQEngskSfDpxUaCMgg/6MUnj/lv0SQYpUMIbvHiaT98Uo
         poDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619695; x=1797224495; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/ODGgwLalU8Cv6u8X1ss4Bu+mgdWkPR8BgqcuZhT2Q4=;
        b=Mm5xstaM4/igKgAhmj99YcHOUQuGOuyXKD1KJyptLlWSKjRpb5225uyJqy9661vKUr
         H0fATv9tjG3/cKBqSa2kXUSDnWK38TKHsitoIqmTX2fyPpIHn4AdWsvuOdzdmKUjDtJN
         jWYp72jrJD2Vpa3szQ7DiBsA/qopZDZXyIwqSeF9oH9Q9xYdtOG0Mwluhei7hYeUQAJM
         QEjgYyy/+naNMUP973/9iRqlieFefkf/znGBuhSu4M1/T/1MVwWYqivPgccppXRgLpnp
         sSe/wnHZbMTWPQJUjfNSekvT1QhfisTg8/iESznn3U+SlIClMAdrHSlZo62eWEF5zgA4
         VXLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619695; x=1797224495;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ODGgwLalU8Cv6u8X1ss4Bu+mgdWkPR8BgqcuZhT2Q4=;
        b=kRSxj8+gHd4s7OmLpspJXED8+GqdPiBz7croIx3gNI1J/PTMhKqi/sVQZgizgMME7+
         e7lNNTDytEA4m4owF9S6kc/IyFp3VhkhUMXpfTlu1wRgE6C4ka+J62N4nko5IbatOPSe
         iqDqvakNNX8q3lzEY1+Tm/qts8NJ6B+k5pf0vzQMR0fs2Zn3t1t6SVHKlYRaq5GG6tJD
         vSJNOwbGttG5Kv/6n93H/bT72E5QeJ9AUNLdGF2w7J6FHiB/WhwoFheGeNKo4pvvCOhZ
         Sq4uvCRUdFggxCh1pCYJ6qP2kixczhVAbKdbhPCzgmFGgTFenTVKmBEHvCJZhNIj/zvI
         PxSQ==
X-Forwarded-Encrypted: i=1; AL+hErH3GETdtueKMuHTfOUfz1a8IpWMPp7T2/MAkMRLj5EN+1+ZMDZNbbQFzbXi5zHyKGALz0eBCGxZtO5x@vger.kernel.org
X-Gm-Message-State: AB4q+uGO6cjBX3UtOZzlwIQvDsQ3ZtRk/ee2W6sCXWiHpZgcoCU6c8ra
	HHPbSY2hEUuaZqtYXgU75qGunbxe/vm68AiEamX2mgP5wJ7ybpytnJpH5qTuCu+wyGcJmT217dp
	NZyT1Bp0NwidVISjLDQE9hgmb74SX/IT7ue4D1R5iSFbXVW8boZIntf6dDYW6pxYb9ouMfeJ8rt
	CIo+5thP0LA3CYLOJ59pnb11TaygqJkiIBwWZnZ8M=
X-Gm-Gg: AZFdTZdeoB1h327EEkUyorcs50NpdhyQxpMnv0UHJcJ3GqH0L0DgoleEX+4vEeEJNrs
	1+223xhzM+nR0Bk+r3pYmZ9z0XyEzvUxldlMYBAymWh0CQ7BSDPIF7GR+0/0xkIRao5JQiMTXfL
	qbhQpsSOmj6CiY7e0gvgheKKhHIdcAhSv9U38+Jxo/qoocgbNYzCRF4eW1qn4=
X-Received: by 2002:a05:690e:13cf:b0:67e:64ae:914d with SMTP id 956f58d0204a3-67f7242c94emr4444747d50.24.1796619695068;
        Sun, 06 Dec 2026 21:01:35 -0800 (PST)
X-Received: by 2002:a05:690e:13cf:b0:67e:64ae:914d with SMTP id
 956f58d0204a3-67f7242c94emr4444735d50.24.1796619694735; Sun, 06 Dec 2026
 21:01:34 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260813153851.47947-1-pengpeng@iscas.ac.cn> <20260813154123.51566-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260813154123.51566-1-pengpeng@iscas.ac.cn>
Reply-To: sunilvl@oss.qualcomm.com
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:31:23 +0530
X-Gm-Features: Aa3M54o-RchfZyllDGFSka6_rfw7B-ooyMVfKqxHUr0GrTd0vfz3LAY1OTC2qbA
Message-ID: <CAB19ukGJPGJ0drHOtV=oQggfAE8cKJL6nbs9Eh7m8e8PMkmdsA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] ACPI: RIMT: validate table and node extents before traversal
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Sunil V L <sunilvl@ventanamicro.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: roW0FdfARNHZPdIB8MaCk_-HzHl445cp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX1vZzaEMTACyc
 WA/Dg6HbL+B3MFs/KifeUky9+ZppuLSaaYZuZtHPNNOb81EdxxD9jjkoz4wlqgrYf1zjHWhYBJE
 Sv6j+4dbNo/a1T5+KIwkw//xBVjR+Fs=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b163db0 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=c0QQTNGtTZgP3mIqTloA:9 a=QEXdDO2ut3YA:10
 a=zgiPjhLxNE0A:10 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-GUID: roW0FdfARNHZPdIB8MaCk_-HzHl445cp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXygQVrJMvpZaJ
 sch217b2JOrGYNy/LOwN/f/PSGQp+ZKPL/h24S6xzJgvamiYtPsFcyQ+PuqSwo2zag/gaRW7Hfx
 bG9qTeCbYfVg0LY27zN3F7Fx0cR5lzsdj77axAYRLp76O8CPe40lajBBzmGxDrjzGTOJpRzQGPa
 yuNZSx1aiM2yVyjuaRvGSmNgprMX7VbgDUYasO+zX0s3wqSsC138ghBniklL1R7cxTkhOnysYeK
 UrygOMTOh0MTAHGMHo/BNR67dPRqklnwOoQvM63tVKa0xxkLXkRumrdtRDHFqjqtnFJLrDG8OjB
 BwYsCfXt/LQlMeswgVy0gdBZ+cVOklF09VSWPlMwvtDgxFziXUAOXDCSuIRLgW0C/9E3B56U26j
 K6n5vgB3uWf2u+Xq5uEg+LPo4NnZ928+KXZbpJVCfLm3FJE/9+ui3Rs1pXF0X6DVYoIYXeP9y4r
 kWwAePhITv6aOXrV+PA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

On Thu, Aug 13, 2026 at 9:12=E2=80=AFPM Pengpeng Hou <pengpeng@iscas.ac.cn>=
 wrote:
>
> RIMT walkers construct the first node from a firmware-provided offset and
> advance by each node length.  Checking only whether the current pointer
> reached the table end still permits a bad root offset, a truncated node
> header, or a zero or oversized node length to be read.
>
> Validate the root node area before constructing the first pointer.  Bound
> traversal by num_nodes and require every complete node to fit in the tabl=
e.
>
> Fixes: 8f7729552582 ("ACPI: RISC-V: Add support for RIMT")
> Assisted-by: Codex:gpt-5
>
This is no longer required.

Otherwise, LGTM.

Thanks!
Sunil
