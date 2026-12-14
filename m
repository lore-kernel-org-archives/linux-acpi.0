Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289709;
	b=sr0WEpFIC/KTWkZJccQQmKIg3oXKePQuHPJk2/U03sEmTm6QizOJFpJ6dnc/dEqt6c7B
	 LEsTJW0dsFSm7eKt3ARLx+KQVhmAAntAwNi/F/HStD6VB+o7ezCcJb8ms+DEZG1TFRfQp
	 Kqt2WBCeyTTY4AP4NWE+5qfzxiWOiZrIlPIuhOV4WMcQfPlgms3A0gp0dVVWpPt1PCQIs
	 5hK0Fu4T7VCyZHxqOko0iMczF2hOjiRv0aFH5vSxbu3h/3rvsoh/EFj3cn79atqih1LL3
	 gYRSDJQdA7YAOxbR9dxXv34y3x1EFGImkM65q1luK93M65Szwidy8d8M1YzPLv+TBPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LfMYZXKbZaxvQi2eDJJThuPgNxcH3N2dR0SRZObyz98=;
	b=zU2if0PW0CtZ7WwaOPZj5OEhx8PNSqmuTUa6Mo+ZW0zwsZeqc55l2Hl8deMOyHuYDKME
	 3rhJ1vhqb7Hf6MXrfLe0C96XIr8YgevuNktRsIKzz0wjoFJDRyox59UjAX99yWyA64rO5
	 ohv/9+WsdY3MCjpyVLIVF1RVvImvPHD+WSNOMSA0cT1LY9IaORdHspkNqExmk8sUD2oP7
	 A15uA+uKxVbyjFKfF0XZyxPcrr2+c0x/f5mKnL1u1PZieWjPB7WQQ/X5bQbP62vmFtHmP
	 JBYWV9cWGHeGbFR+GYg5UhCUbHppNDJhQRyCPKoJnTWj0tiV4BjfDGngvZI5crOYdUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS9CzUl9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MU6wd0uB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDCA606A321
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 23:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDCA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS9CzUl9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MU6wd0uB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN72DJ1319813
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 23:08:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LfMYZXKbZaxvQi2eDJJThuPg
	NxcH3N2dR0SRZObyz98=; b=HS9CzUl95XDEFpe1yx9TxQkiPqwna5gG7fSom5JG
	MukpPxW5MNat+WgqdJI+DJQYsZ/le+8zn8NCQHYWN1zJLTc7hYqC6W2NBQFr5Yuz
	EYLefy/44OVS3YRJ4ogzN6+Vd4PHnYPjpMFfwZrooX3lKKjw5It6HY34qnxSBUnm
	2gSp8Ats3U+/KngpKbWFaWZy0wcWb8ipJrgSgJkB6rk98xpawWRx3DA0LuWIT4uh
	NEH5Khf/SoeDQEZvrmgRbDIiYXegoq4GpDa8EAws2Uu1fxBg+Im9tGR4+EP5qwSL
	0fp8ygZNvSHYaFZurrLEpEIpsY11uxE0r+M27XhmRjn9Ng==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcjxec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 23:08:27 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-382af5cfc58so220535eec.0
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 15:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797289707; x=1797894507; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LfMYZXKbZaxvQi2eDJJThuPgNxcH3N2dR0SRZObyz98=;
        b=MU6wd0uBue0aUpcjKEoxjvVeqzo46fzMBpaPxM60devOaJhE/gNSkAo//qmLZgCyM/
         Bi2vke3b2ICeXJLqYDrTy7InsKqmTXDk7Mr8py3Yj83+AEDauV8e1r44YPcFjqhCJKGJ
         pcx0flNAhC2uYpGpBO7Sws8Kr+gj3ElJBXG5Qrexz+3Wl2fA/e720BCUv90TrjoeCMc0
         B6g6mjZnI0iLA+FKFu9XzBr6CkYo7B+HjH5CZHJGMiF6CHtC1/fYmIWQ5Ae8FjHJRskm
         8RcoU2YOxPSZ4iixOh3hrF03qagdoWmBHx5AZKwL4DBw3NUs3jtkC+XUpN11MxiAF3ug
         LOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289707; x=1797894507;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfMYZXKbZaxvQi2eDJJThuPgNxcH3N2dR0SRZObyz98=;
        b=oBJuioDaHKm9etViBi+hWm/GFqvyQxAcOmbw6J+gyaBwbbhl0EhAPFEeAzQ/GN7+KT
         DVCRy3NwfPL4EkpOb/npIsxIkrurYnbZxOt2gT/fsU5FDSXe6zh7jy7IRED4QjPm4/d+
         W/aQf5pZ4XoxrxIpFxSXi09gvPp9sMXeNohl1bH1JH5wVacHURGsP7uMTdVjYjwRBx2U
         rIwudP2/m+m27stTb7inbwLDrMIgeTzkjh0zd4nBTex7fSNw7AOUFwW/PFs7hUMjQG5V
         vUWyAOJRSVIoE1XUaDapeCsv/S/0p/osSd2ouC33M9vwMwkOwBpc7InSYHCHM1GgWNoB
         I5jg==
X-Forwarded-Encrypted: i=1; AL+hErHlsEkFS1XyQMB2XEbgUOaWppvMnxeSxEqSWgg44Xqye33eIyw8dK3sL11OqrM1USUfgric5uqnGZOS@vger.kernel.org
X-Gm-Message-State: AB4q+uELOyEY+PpvC3Wg7s23LZEREmDU2nTKBtpWVWEGfWy+Tv32bpDD
	aQpM/J2GPdvF1ictBiLk5pQ7U2AOyu7BMwTlYYcaDTX5lf3UK7/0WPlLvy9k3scPPIbvCMxKQmI
	+fgaBfu5faUL02+C6BQzBqfQzNQiw8itgdwYcoI2QTPCIv93FPj06H4cCmvGf+gLk
X-Gm-Gg: AZFdTZfHdcmCcBqRrWcFkigfawtx5fUop+9JxXFiVgrsyy/cbNynalbQfO+eow4wIjy
	sEoVQr/8W7XmX5QjWZS/5dyHqF/o6IYDVfvV89VVveNXVLiVqUZPyQeX1x1KQrPkjiaYDtLTYla
	+76xuT305ptAZ4JDHJsmcd+MeijeaMBTFiGltqRTX/GY3P+tDNqAysrZRNszVGxp3omiAIj2JvM
	pzOVbG/OSe9/YSyv5CxgK9xVBi3uFjnVbAye4Cpmpo596iEKzO/5dDr9D0TSWY10moqR5QsnxDn
	GJBhJzSEXmdAzk4pATuCtzNX7pQqmGvsKu0Gp5goh00F87gf7p3kMgipYUFbDUi1yoHmXn5+nXQ
	PeY+WOpQetljB9cviYEsVv/6vEX4V+pIniXUnDSPV7iXCVvCO2BKtUmWdotfaEz6beLT3yvdyRN
	7R2CryN8m4RcYhw1p2Uwa8Ww==
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-38a40ad6d11mr289714eec.20.1797289707045;
        Mon, 14 Dec 2026 15:08:27 -0800 (PST)
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-38a40ad6d11mr289668eec.20.1797289706545;
        Mon, 14 Dec 2026 15:08:26 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm177009eec.9.2026.12.14.15.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:08:26 -0800 (PST)
Date: Mon, 14 Dec 2026 15:08:23 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Borislav Petkov <bp@alien8.de>
Cc: Shiju Jose <shijujose2008@gmail.com>, rafael@kernel.org,
        akpm@linux-foundation.org, rppt@kernel.org,
        dferguson@amperecomputing.com, linux-edac@vger.kernel.org,
        linux-acpi@vger.kernel.org, linux-mm@kvack.org,
        linux-doc@vger.kernel.org, tony.luck@intel.com, lenb@kernel.org,
        Yazen.Ghannam@amd.com, mchehab@kernel.org, jic23@kernel.org,
        linuxarm@huawei.com, rientjes@google.com, jiaqiyan@google.com,
        Jon.Grimm@amd.com, dave.hansen@linux.intel.com,
        naoya.horiguchi@nec.com, james.morse@arm.com, jthoughton@google.com,
        somasundaram.a@hpe.com, erdemaktas@google.com, pgonda@google.com,
        duenwen@google.com, gthelen@google.com, wschwartz@amperecomputing.com,
        wbs@os.amperecomputing.com, nifan.cxl@gmail.com, tanxiaofei@huawei.com,
        prime.zeng@hisilicon.com, roberto.sassu@huawei.com,
        kangkang.shen@futurewei.com, wanghuiqiang@huawei.com,
        Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
Message-ID: <ayB259sZuh1Jpho8@hu-ashoraj-lv.qualcomm.com>
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com>
 <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
 <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
 <20261204220446.GBaxM4_pbBnrQGJM5N@fat_crate.local>
 <20261214190721.GBayA-aZFdxZeTvuRi@fat_crate.local>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214190721.GBayA-aZFdxZeTvuRi@fat_crate.local>
X-Proofpoint-GUID: fNKy2SrUoVd93DrT3DDFaaPjq1xyE9Aa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MiBTYWx0ZWRfX9Z6Xx7rTUguB
 gm/L134cMrQtWOdkT/VzWnkrbPZgdTH+eDNHItHIrDtE5h+aqwH4k34EX2DC9e65ci5EYMHXoNm
 oqpOBqeQ0ZTmvmpUr1aq4pPuGkN0XIujpUInDXoJXwX6q+WVFeG4BFwvzgRj19hFqojfeABHk1S
 zcQZLsoYlM78+yXGsR+MSJRL3cll5v5zzS0v/TWPvfeM8fvwsoLpgBmtJwPjRtPUkL0bE3y4RrX
 7JWxWk+Z/1YwnmORwp9468TWQ9/7oo6jyR9HDfHDjVmTe5nt3cREEIeftUuOOHniYUx12RfTunh
 AJjbs2yuWiwsELW6svfN9bci5+wNcxfQ9BxRQyBPQUvtr+TlUNpPDQ+0X73InCoFsGj+WL/3JPR
 XJph8d9W5+2+pnHOfa8WSPFvXeDL/pLKT+UUTwFGYSjnsR8AMxRUbBWkSzcO8XQ7bVZNwq2YbM3
 MbZd29LNxua3frMHvJw==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b2076eb cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=uuYq4WzTRrhTXX7AyMUA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: fNKy2SrUoVd93DrT3DDFaaPjq1xyE9Aa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MiBTYWx0ZWRfX01lSPZ2nL2QP
 SxyT2XsdC33P2Tw9Uz/481U+39oluF6sSqajpBFR1pRLITZjPMg4AecGyfMLtBpDYcoIVENxcVx
 De0n5K/gCt8a43IHco3x1VZFqEokoHk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140092

On Mon, Dec 14, 2026 at 11:07:21AM -0800, Borislav Petkov wrote:
> On Fri, Dec 04, 2026 at 02:04:46PM -0800, Borislav Petkov wrote:
> > Sounds overengineered and not really necessary. Lemme take a stab at
> > simplifying it.
> 
> Ok, first question:
> 
> both background and demand scrubbing are initiated from userspace, AFAICT,
> either manually or with tools writing into the respective sysfs nodes.
> 
> So, how about I rip out that scrubbing monitor thread and all that silly logic
> around it and let userspace handle that? Userspace can poll the sysfs nodes,
> it will know when demand scrubbing is done and when that is the case, it can
> restart background scrubbing. The kernel driver is simply executing commands
> and reports status - nothing else.
> 
> Any arguments against that but for keeping the ugly logic in the kernel?

Thanks Boris!

I think it makes sense to simplify as you propose, if something pops up
we can address them later once we have cleaner code. 


-- 
/ashok.raj
ashok.raj@oss.qualcomm.com
Qualcomm Inc
