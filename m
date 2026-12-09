Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805540;
	b=czwehQkEA/qvGZmt0GO+PNd9VRTrTqNvoD1ftUyBZQhxMGhch1YiT6fB5JLxGHrya0Fg
	 H08EYGv6wKbxYx8Ph07BMgikOotXXwdAjIEQV42PxVqjMwIx4I2vnRbt3l5KGc5FsvXko
	 Pb8dmQBOUVv9Y8AuhraEGz5SwAl481aSk7gK85h2yCVVOCG3tX1CTfYp5kAh4uTH90SML
	 RL19jNDIQLl7gx2C/ba+MfgdpAuG/f688AMQhSJgA3t4osnaqvfHt2I8w6a/EgXjXJcSw
	 PUpaWMLIyoE4Hc8/2PB3I2yF1MJVupw6N5WUhYbh0aSEgP96XGKpUZzsvoEMqnB79yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
	b=temJnkepijbNolmadGNfDH7PXRs2wjZ88cJgRja5vc/hKd4WVKuhQkMGcEtNnSlkKWba
	 uVWoVm4BCiAWAGWzmTB7ZhaeO+YHfZow9xcYg0YLYXASQD1Biez4YsHQJf8F5yACVSsYk
	 dthjtixSVQgGKFG1G17hV1OxNPrKWb7qYFroxHEm0wX+iJ2W/dpJWsb8pYw5bmR7bgXAP
	 MSAaOW62GadNWyAfSEw9p5wBtIpZwGZzQ8P4BLeAyosEvx6aK1SQOhydZLfY/154GtkuP
	 5Mb7nqr1SUrHe7Yr/3ZHPOrFbohhPvfch/r74eyPCX12Vt7/WzdXHYlGsEL0M9W444w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L35fSEop;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1PR2VpE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B69606A31D
	for <linux-acpi@vger.kernel.org>; Wed,  9 Dec 2026 08:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L35fSEop;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1PR2VpE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a8l51842181
	for <linux-acpi@vger.kernel.org>; Wed, 9 Dec 2026 08:38:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=; b=L35fSEopk55bG2t/
	1iqgYti3gQLD1Vs/aoktbNLNnQ9E47KCz3WW68o0oiDLC+pkiu5kK/rEC8RhB+Ni
	1FfK3uODBwBcLFaA3SXhbhwoSUrFNGCGoMBN9Zcx32XeeQSIC9BItuGH+A9DcrMe
	tP/kEJKSj0n+SS2xp7M4pcL6p24iHccMwrKv/ZKfSIM35nSHZaCAzuURN+kUxsaS
	/1KzoLlHu+Qx6nLSVcguy64FH2hu4StaURNERSWenWJgDjOnrNuk1XuSfkqHjpuG
	zfLdNFQRpNMh2KTwJ0PjNVuskKdQir7xPrzMfQhz/bfX6xODddEaZvGXxoATQT+B
	sOtOdQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcha47-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Wed, 09 Dec 2026 08:38:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dbf67a45dso8240261cf.2
        for <linux-acpi@vger.kernel.org>; Wed, 09 Dec 2026 00:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805538; x=1797410338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
        b=R1PR2VpEcvQlCsp8cisM470cJILcy+rLlbN3DOU2giLJJ+VEedLuIJ/ZZlkkH3Ncd4
         63Qce6tJ+EQX2GMB9virpbiEcTGqI9T885setzaOdKcrLVVBC+AxNBHAqc3cdmgvrQHj
         G+5AcqqWuy89v5I8hbZCC6jJMGD5po+yPQ5Ur28LjgMksBCbx+Ju9/FkQScsVkMcTNGs
         mDJL8q2BKK600ipJtFunZfXq+MrV7NLJIHtRIUUhwwHb770K5iDQp0jzklmR95H0tor8
         AqY/COVgJ/WJVDly7cEK0tlIKzukLHcXm+ZHStTapRZwARYSGL1UQUUAAG3BM9ypBI1u
         xSEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805538; x=1797410338;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
        b=a4OmXcKUb5CPuMMHraJnat0B5VUDcGtbw8s7oUiE2rxUm4JkiyGf6/dpHCXZiyhBDw
         V2GpPxXCtCH79OMBJ3DUoZC/5EV4yNm3HN3jLC4ufi1wErLhXcgi3fICIJEB4AX89IfL
         Gp96RB7fIj5I26WIxdUB8uM5j5JacUsR2bEr8G4jTyUp+Vrv3hXpBOijkxrI/+aWWoKf
         K/l91n705a13Zz6kFVr7Dq8S1mCp8wzMHmFG2xIn40a6Vr/9OnUDpOT2/pjb3RX/APCp
         h+sKrdsSud/UNX/0DJ/U4DHJ+zo80nUbA5TRKnNaM2uE3ib9iJHBb8gkzt77WzDDL5Cu
         aFTQ==
X-Forwarded-Encrypted: i=1; AL+hErExa0+nhkPWYrtw1+bLeN9F7qB1SWQ6AZUzgW0C3fWWV3RCms7aBZSYE1sUvX7roiu0V/+qd4B4NFkK@vger.kernel.org
X-Gm-Message-State: APuU4Z87X8nRebjD15ob929x3VStsxxVY/DuDSk0S1ERe5w1wSrIz8Lb
	k1MXIihPaWhAiDQqHLKCjF6pM9nciaO78FIAX9IOFIpVCGz5mfGfOgON9ka75gvmecVun3yKOJ7
	Y+a1+sAyh5UgQQiJptNOSv8cVacaZZPyIBbwTMCEvbpf4ZU21NsPNiN9MupfV31JF
X-Gm-Gg: AZFdTZe7Z3gTxn9fOemo0bmjJlEEg6tC5Lh+J0TQDKAaQQY+/61sM9lxuAoRJRX3VPJ
	3jwbRNUeOOWBRvfliFdKXHF+YQjWGLaHEp9h9OBUIdheb7DpICszxkaeKdtCpAPo58mSEoGSYxL
	cDjDETHkL8RkNbSciwAQfOqdf0uPkGQRQMFl1IZytHAKMeoa6aV4M0t5nIQ6eLbDUJ6UZF9H+Y4
	MnvnUyjp11qq/T1hWShrljaFlDhdwJACBBgtLJoXx/zQyxW+pJj8+ka4WzKWQmg7bDwl26Todmx
	xB5f9HmpWwN8cGQS0jCrMluh4nlU/sur3uKvd142Bps0/nDXtl2juZwK5xBVQPuVCBtI9DPZyO+
	wYmQi7SXzLgBDX+4RU/iwz/wLgrdl9l8drRqCsHA1bqbuEtP0X4oy6aMannx0ZoX5YH1NVgqW3H
	dI
X-Received: by 2002:a05:622a:8b0f:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55e7da5ee3emr24602671cf.69.1796805538220;
        Wed, 09 Dec 2026 00:38:58 -0800 (PST)
X-Received: by 2002:a05:622a:8b0f:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55e7da5ee3emr24602321cf.69.1796805537611;
        Wed, 09 Dec 2026 00:38:57 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11db9284sm16173835e9.15.2026.12.09.00.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:38:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
        Long Zhao <longzhao@ambarella.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Linus Walleij <linusw@kernel.org>, Michael Walle <mwalle@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Mika Westerberg <westeri@kernel.org>, devicetree@vger.kernel.org,
        Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org,
        Conor Dooley <conor.dooley@microchip.com>,
        Chanho Min <chanho.min@lge.com>, linux-acpi@vger.kernel.org,
        Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org
Subject: Re: (subset) [PATCH v15 00/14] gpio: add Ambarella CV75 PL061 support
Date: Wed,  9 Dec 2026 09:38:54 +0100
Message-ID: <179680553136.4962.13902875440366903540.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
References: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Y-TS7ikL5PXrRJvdwF_aN_hnQKA9SQQE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX1Tj8egbOlWf6
 TUH6T0QbBjR1hq8VsyMQqBikpcWBuaRbLPNYH5/G/VJHqjNPQkR8aCrGQl1bDTrevuzlnz7yZ0x
 jMZqKFtJWKwCPFmwff2U9f41ohqh8nU=
X-Proofpoint-GUID: Y-TS7ikL5PXrRJvdwF_aN_hnQKA9SQQE
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b1913a2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=aD3tmixSahfXdVE5_dwA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfXwWrXbm8Il6wc
 qms4QdXBV9Ni23At0U88RN6hwatjHdJzsrRaK3I1DouUklmU0s5AqOKIDNKEUGwLp52YKD+t07J
 r6wD1sqGhIBxpyf/hmQGM9UwnY+D/PlJRUE1DkXYxO4EkEafvMtWZkbekiOxnQA53A8/7capX0h
 7S4kNupumw6iV3HpQVQTPmxeXwulZX3QNb0+cVpdh3ENbeo81ZdL39XZpuOY17Hn2knD7kGdRup
 lCjDqg/U93x3gxGSry/B0mXSKoCgR7wEZ31n6mY7uPxPt46GxqNg/0ekfarAXBGWcW0rVtP7bfM
 mD8C+WJxLkpWWdSjB41k2uWDjV5ZyikOJ5NrkptIFFAOn7yTQ+CneokwEu7cL+TISRwuBoXsVh9
 n2UyvKTOUe4NKPfcHecSY8xzrcCQbL2alcmLh3v7pVap1i4yEH7qDwJtdCzQQKprHA35pq1zfLO
 MfpJDJJ7uMv8N/bQz+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090030


On Wed, 18 Nov 2026 15:42:17 +0800, Long Zhao wrote:
> Please take this series through the GPIO tree. The quirk, the PL061
> conversion and the Ambarella layout belong together.
> 
> These patches convert the ARM PL061 data path to regmap, then add
> the CV75 layout. They also request ACPI GPIO events for an external
> irq domain, and remove the gpiochip before tearing down its irqchip.
> 
> [...]

Applied, thanks!

[01/14] dt-bindings: gpio: pl061: add Ambarella CV75 variant
        https://git.kernel.org/brgl/c/c60131b775b56b770cd7704210aaf788cc2020f3

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
