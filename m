Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815189;
	b=F1vIb4uJdIPzNz3GoUH9rsZ3RXoULHEPhuDlWR4r+8CxiEejBVIxFWtnFqQw7frwa0ZI
	 i6rWLP21pFnR7GvrSmxJxA73ndNeP2N4UkDqVUtca+2aLH7L6TAUyXmfY/fWUIGEw1yPQ
	 86FpGe3HduOa2k0kQWu/O19A7VBwC9ITgJQfRYvTzbZmN2YRPZwq8GdapzbicAlAMGYM+
	 ICKQ/j1Gxw24otXNSEtw/jR4CRUJm5v0WK5hhmtqKpRqZBTqvaD3UYVquL7dIxryDOjvQ
	 0T3nxnFjmBQBQwpB+3dN8jtGZ7yc7lM7E4B7UD3HS6QgZfxYogkSqLQoQS3fD5kaPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
	b=xqUM4oEOYW1kRxUwwqCFEaCCF9heqiytAML2nuYC/e83bkw0x5ioM9Yhq2lQ/piQ/4Lf
	 TmcswqI9EmRPJVSq3mcUoUe9Vvyk25kMdhSN5oMNn+xWiAMSlVpUUyQviyGxnpBSfHr5w
	 q7VPIhq3p3ZcpOpgfXOsDqoSFf8MkOLl7U+uyqmQm2jMzS0PkmVYvawBZ5fBFFQ8FZzRP
	 MeM6rexbIEXj70TTZfnLKz93azWXH+oWEqb6O57QESZcvTsL8e/SZSX/9TSFGjQRS61/G
	 eJOgDBjSZNvzzqpjc073WbNs8pI/uF2KwnfZGpcI/2FJFWExpG0WCdM/1tRWbowfhrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBCFWS97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+im3OtN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55799606A32D
	for <linux-acpi@vger.kernel.org>; Wed,  9 Dec 2026 11:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55799606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBCFWS97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+im3OtN
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMro1498664
	for <linux-acpi@vger.kernel.org>; Wed, 9 Dec 2026 11:19:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=; b=IBCFWS97+Dqa6A57
	kWcW8CSAfLelj9G2kk2ypT79GTvqeCoigzEFw7PW+Zxb+yM47iMO6r4kHJlNgUNy
	Ff659VFKfeNsjd8kWUMT9qQViuPY0gsdlZNMj1nzQ+3mAmDaZadAOmWMu5Rehc3K
	e6YSk43ozmhStlASrsYNdfw0cYxvBM5YoRkSygO0lYoRWLW2RGG61EptDIqZc+y7
	aTThynbVmoOs4uPGj2+24s4js544l1Ob4wyHg9paapAu+Es1u9XLxyOqJ9QFvl1A
	zz5NEnm5WFLXPf9RTk075hsfNUXTF6Bk8w9Y02b0S7sbwdin0oDFuRKWKmH+XpLi
	35q0+A==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1ba6k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Wed, 09 Dec 2026 11:19:47 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99064f8c7efso403858241.2
        for <linux-acpi@vger.kernel.org>; Wed, 09 Dec 2026 03:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815187; x=1797419987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
        b=R+im3OtNfm3f+YvpKtYx2NerpAaBXodd/6EwOlDfOXbVjaOyIQgsyGRFFWgYL78RIz
         3d3HSDy0qz6rMhFpzhM2mH6+TT0KbXQnCbNYZNA1+vsby5VZo5JMIjCPeYh//PIhfDJV
         5rlPGiHrpSalJvXHzRpYj8jCy9xfSR1zyCndabpNa+UktZ0uFNrvG/Q18sPsHklqxYU2
         +0zc925zrgMA+j7ufi+IDSR1uwCEaH+y2eSWwxa1R5JANn6ddFtk0xkY4VMgMLQMcFL1
         VERVRFN2601UhjZOr1nzLYZC95IPFvKOwNkp61Bae6zPjpSrTH/UQO5JW3uTsJWzvrGZ
         qaxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815187; x=1797419987;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
        b=kynVKpFg/IAxrntOc5pumPQulYX9JyYgEUgtUfsomQ7cmAWRf81dJSCZZMVrBzR25w
         3GfRV39pZ/XUVQcez4hikryMq+Mzb8S/r7lPtxsfzCse4JEgOvxxNDmXrz4Wrf9HV6jt
         wcHrRwz0usJ8x/GyJMm+GtV4hqGg/lnBdTW11Pyp/ABollvWDor3S3qLF/cqJjIcIa7u
         E2KK7uSf3ooYK69Hy0fCOABAeP1tT5R1vYPHbcko9BgLOMKWq1NNraoUpPE+0dPdiVVy
         2/mDd1Pyiu8L6I2kZzlqvPJ73FTUk1zB9eGpE58sx15kQOSWO1Cv4PDyJ68/AFXMultw
         e7ZQ==
X-Gm-Message-State: AB4q+uFn1MBPGV1b+NaG6jOSxr2BoXGk2tp0uEoZ5dO7lwcdEdYCfhsO
	gaMjpGfTPx7kXG0iDCU5zZN121TqVbyDHXbhWEFtXsbUCh48RA4g1lmDJwsDj9RPyJLQ/l8rKJZ
	rHzamsUYOTdElQvAjA9wkqnaYPZTWi+YBxrICjgB8tADdjd6L4TRMxO8t2qJ93Wmr
X-Gm-Gg: AZFdTZdcibRZ9v8DkujxPwZc9sv8RxX71wGefOR7zZDX/oD/OIMKZdIApGfZ56ltfhv
	NfPvxrdGbUB3R8MRuWDDCe0tUbP/9lNSiRrXO9ujpigC9znkYTEEE/hS+VXGDYE4hhmxbV76YV4
	jqF1y+AS5DFjzrcCl8STDdRHK5ZGGZdddrBR8rBWLpd+F0dAZ448bMWZtF73FY3pEp46dvgTsxL
	RM72q8oye+ugh0bHHfB65hPqmIFxsHRtruujp5Md6Kdj3ABxXUL1pAnQdan4UqwiPp5A6AW2dXZ
	F/bSj+pfHCLNm9gttkPVmEDYsR60Ur3D9doBV+wObP1Lh+1IoLeaniqJGp6OfSkT19YHF950FFW
	rplKO3Yi+hEE+/Jy7wOLVQ1FCHU+3Mog9wqqf4FqaWjzELTqQZR/aWilQl+jQXvc+dZY7kzcLQ2
	9lREfIG9ugA0z8Z0+480NJvsBkltF2ioIdR1bbhAUAy09gM7tAkbUQtEx+jUIb5Q==
X-Received: by 2002:a05:6102:26d2:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7db4887a12bmr1003182137.0.1796815186704;
        Wed, 09 Dec 2026 03:19:46 -0800 (PST)
X-Received: by 2002:a05:6102:26d2:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7db4887a12bmr1003157137.0.1796815186221;
        Wed, 09 Dec 2026 03:19:46 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm5733105f8f.44.2026.12.09.03.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:19:45 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v5 09/10] gpio: shared: remove unused field from struct gpio_shared_entry
Date: Wed,  9 Dec 2026 12:19:42 +0100
Message-ID: <179681514904.54133.11469910087885381930.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com> <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: -zT-pXTh445ggxAL3Ujw_K2-WSqPugil
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b193953 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RlthYGfdBLm5Zfim5RgA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX52rgar8Kyeev
 tuO/jRk2BF5Iq0tmdKi8W4lA6/LJ91VO2Mw090Enf5buIfAEk2TuVoaToDugpdLL34N3e1fTr1X
 upVvZY6k9oIV3KcBT85V8GZZhImdX35IGpyD1eQVUoIV6gsYFpqOcV1OqW21Tebv50Fgk1p0C9r
 cfHw06ZRU+NG9votQrr2PPHD8IG8yC4PalrRaTps8grlIgIHpOjdhZqCNwxogMnwZziJwOhW56X
 xOWh2XE6CEESvo3aDsb/GI+LeceTrfc+MmVPam+C/XdNQpNa+dnU4Vyzift1JFihNcgSsL244Dq
 DKUHm/T865LY5JXmJwuyz8vFP6H8nTwLOklRSQNjz1OALMoQtR0BUdhcgddgH4CQjWrzPYkFvXc
 JstvWrPfCwmSn/2rwq0aK3ekl+wNCJ95OoOm7F485xQQ/J7A2GgADRzwpS3658lR9iKfgAb++M+
 CWmJdWuV3W++dfAF/cw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX39VDDApGWMgG
 NGU9UBEAOMjtQtGHmkAmwyVGg01icdQBCK+4hNAv4hEDeW+Dz/KtbBibgNfo03w/c2B0wIsy51D
 7fget7QLZi6ktSRlA25+B/BvHH8vQ8A=
X-Proofpoint-GUID: -zT-pXTh445ggxAL3Ujw_K2-WSqPugil
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090041


On Mon, 30 Nov 2026 15:47:58 +0100, Bartosz Golaszewski wrote:
> The index field in struct gpio_shared_entry is an unused leftover.
> Remove it.
> 
> 

I'm queuing this stand-alone patch as the rest of the series likely won't
make v7.5 anyway.

[09/10] gpio: shared: remove unused field from struct gpio_shared_entry
        https://git.kernel.org/brgl/c/4e35a458f32e59e22c5a0b3e13f418e3e5122852

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
