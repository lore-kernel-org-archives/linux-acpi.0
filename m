Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341646;
	b=FAqXIThlcCpTegFZt7vagXWck9pJuSRVvkXD+q553sRDVf/evLYeQeFjlNMmWVu4iGBL
	 VOkDu9FbdxtuLUSue8UHsF3+Xiopj4fcE1SiFjunOhk5REmKYuJiIcLhPHEhU5jsLD38e
	 xUPX2IqDCbBJv38Mfe8auCne/ZF+xtLnbpxo66WrN9WgOGlkEOoYrhj1e73SAdHNv6OCl
	 cwL9oq1oud4SIvx5Zirn+bQukgy0xMtPqgCdjIaawqSGGin5dugGxiwQKTT/iSI83qaRg
	 A3N+I/1+8x7uJB2aXslXGdaSkWrM5hKjdSUqDpPw5KdVAMAdgKJQ7kp00dK35kLPozA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
	b=Yx/mxi/AwEmIHv80PeqNCqVFTMlET26OoYK2/3pxrwJYA8/w8PLiTKmQ7zQDog0miI0n
	 OmXBJm/yS7Uv9wMqK+Vtehv/Ik/SQ4iYOZhAehnoMw7A2Gvlm2/z4vPO8DicU5ObskAg1
	 fxLYn7Zy3SHEV7iKrvrJzjbiDY4B96XyvTSGj+4mxk4JX7RFRD9yvQ4Ry3PqoG0go9nsZ
	 MVbeXCfNm27IHQ6j9sYacjHa/I85Dh0NQBO3u7X/mkqdwNLxcTEa/qQv1NS2CbDPb22Eb
	 LDA/XM7OImmw0UBsGCxqvhnCYvlvqwRytQ3Kur3CSrTxqqa/lNs/ejQ5hgj8mfoobhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvQLU5na;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kF6UC9JZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F263606A32E
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 13:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F263606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvQLU5na;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kF6UC9JZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1VKU351413
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 13:34:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=; b=FvQLU5naPVDXoHKd
	3OB4IIKTOl1CBZHt7dd+KDA6IfPq1Y/9ru8aUdkSNyAr20om2q8v3ZiOmB9FvxNF
	q3jGIE9rWbKNjGiAAbfQha64e6iT4eW3Zc72w3WBoDzHDlvOtUzvMw+K0rhjnlgw
	JVmrronVhzMvKy2UNL61kJCmWkhQZw45kxnuzOARtIIwPqESiB5QggZhiqAFil+R
	7ajgpYh27iDcodIajl0mlcABUd5N8mpmYfLWM+GW4XgNvOq+5vRFVkqZVScNJrQd
	2iO5lbYFMq8iFp+kaoSHtQMFP7HKJDJDEZRxeCz+ppVjcKDSCFMM/ecuc4Hyvc4o
	T1CrnQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6guknk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 13:34:04 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso50453137.3
        for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 05:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341644; x=1797946444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
        b=kF6UC9JZAL7Pc0ZR5mhiurojmEYwWgrHUX5FxeMcKBabBjrA4yAAarYFBDRirDCrZm
         45TddnXBvVL6v6byb0UkhThrWM1TiqwAhHgIFJUWIhE6Qgs2OyP/K1T1sjlrro2Z+ecA
         nttcIRf5lz5GHosRtbCOtFpO95mHEulke3uwofT+Qr0uqfIwzVZTVcofdfGZHUxtg4xx
         6SBn85ad31PTHWTonNoOrcHmn6G9O8uub2eVkea97tzjiNmQlxCQrV6QOB13EqPBy7nI
         xORTElVtZuiSv20NxUe5wMVFZ0tntg7BaPZjGWP6CFteknEZWOsCuV9R9k0WEtCgFXgY
         WFOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341644; x=1797946444;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
        b=SYOh3Y3oqJPF93uEq5UYc7+yQgvOpkxV3yEgtSE10YAJFGlEDR1mb6Nkk5zTFVw+Cr
         uiN1gCZ7LnD9AZV8Y0hRtPFAmFn9b880xrBeS9qI49g1NPFvJvPjNSCiy8pItxyDPyPk
         Jw73Hmkd0FPv53c9h3SbTuCiLDXckF7aAGflDRWMyaWVYsFmDy2KKYeXRtCtFQfQIUnc
         QZ1Vjf+npWYGABfCSj5RuroAirouInz3HYRZj5jA5Wtc4gjQ0ef9MnRTxsLVA/CQOoeN
         hpuI4C8VJmE61SmUW/5JLt/cjLPOQFUg2rWVqqxHdPRmM2YPmnRFJkrbZqKkLdf6ibkI
         gsoQ==
X-Forwarded-Encrypted: i=1; AL+hErFWJgn+znmuCke5BK5Kr0nnPfy1OeLbfj2PWOxk77CqJT72mBbEnD43rDhPxt5rXbD2JkngGmjS4oFF@vger.kernel.org
X-Gm-Message-State: AB4q+uFzywt7zyLdXkTiTBza4zpqEdeN47lr40/Z9raNXqbM4iEjOMeI
	FH6tuXeNKI5sigVJ4A30JTuYNCBM73TeqjwEP+TkrsQbNX/W+qIhYKaQskVD0ASbRIpyh8msedb
	rlNyX4cw7BlcwUBjbzk55SOUUFm1yDBNZleLw3jHxswYv7smiIj2tuQRFUxDjGVi8
X-Gm-Gg: AZFdTZev9G6EtiOy0hnJeozDNJ0/e8UdxKfllsMeF0veGXVD67WTJKoy8WwxqX9gB3+
	uQsvBxUcMtyYyrjk0qzn2hj2LP5oOnfbI2MehEC+pSfR+T96OScBCgx9jlfrRwP/WUVDKhnTmZp
	SfEkezCsv6HCdG9DI2vmURuVRW0aI/u4nSkBwwEEcJxuNCbOfDFlft19MaZWjDApzhGFL/+ax8e
	N8jSFTsCS3q1ZHP13aSPjcprE0VLcCJkmImsJN/D5MVN9nCxTqKr/5QjdH+ygRFMkjqg+IUcfg1
	uozsXR1FyBdK+np/19S+rK/sJNufnXlSc/37opQhcrIOnBbtfOEb1n99PO/TKugb0U6nqqPvTgK
	U1wx13/XAQ5mEOSJrhko8P+xdIxC6NlxQwuCG8h+ETv0Es6HrrKeU1Lr44AQk7UHwFN1+yXHKxJ
	X+b0rv+3+gTpBY+5KVkZyEGFYHdQS1f7VbdnCHeqjPtIzNPgKshpkr7EIYKUIextd9+9Im331w
X-Received: by 2002:a05:6102:b08:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7dbbeecc92cmr645214137.0.1797341643808;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
X-Received: by 2002:a05:6102:b08:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7dbbeecc92cmr645199137.0.1797341643337;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm86254805e9.10.2026.12.15.05.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Heiko Stuebner <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, "Software, Inc" <source@mvista.com>,
        Alex Marginean <alexandru.marginean@nxp.com>,
        Andrew Lunn <andrew@lunn.ch>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Arnd Bergmann <arnd@arndb.de>, Asmaa Mnebhi <asmaa@nvidia.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Breathitt Gray <vilhelm.gray@gmail.com>,
        Grygorii Strashko <grygorii.strashko@ti.com>,
        Jan Kotas <jank@cadence.com>, Janusz Krzysztofik <jmkrzyszt@gmail.com>,
        Jason Cooper <jason@lakedaemon.net>,
        Jianqun Xu <jay.xu@rock-chips.com>, Keerthy <j-keerthy@ti.com>,
        Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
        Linus Walleij <linusw@kernel.org>, linux-acpi@vger.kernel.org,
        linux-gpio@vger.kernel.org, Mary Strodl <mstrodl@csh.rit.edu>,
        Mathias Nyman <mathias.nyman@linux.intel.com>,
        Michael Walle <michael@walle.cc>, Mika Westerberg <westeri@kernel.org>,
        Peter Korsgaard <jacmet@sunsite.dk>, Rosen Penev <rosenp@gmail.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Song Hui <hui.song_1@nxp.com>,
        Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
        William Breathitt Gray <wbg@kernel.org>
Subject: Re: (subset) [PATCH v3 0/9] gpio: Fix lifetime, bounds, DMA buffer, and IRQ teardown bugs
Date: Tue, 15 Dec 2026 14:34:00 +0100
Message-ID: <179734157526.45613.8511539072248806619.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXyk/K3qDX9VBA
 SG/jy19Ogx4d3UMpT67n/7MMb8/sKdU926HPxcy2a4UrGAW7fblhiid7W8mXnX1hWRgHejNRqcm
 9QiZNgbiWPtLetZfeu1h9l9ofjuLlUY=
X-Proofpoint-ORIG-GUID: p8g7MQ_PsjopupzDG938KM9HUQKnkPd9
X-Proofpoint-GUID: p8g7MQ_PsjopupzDG938KM9HUQKnkPd9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/vOOzpdDfVpq
 CvGNrA445OmNnKl8CgeMrs5WIMD+F+d50CSRXkvRPtm3zQOdpzsuWmbTZKQtyOYO5Ab0d4yIW4s
 un3gnmC4CxmMmRaWjrOEMeYz34GfPZTl6M9N+3BoPzCdU22v06qiQbxDSLV32guttHD2bJ4PTZl
 udI4CFCzEc1fvvsV2oqEIer/7j35mbCZLJoFlVthK5QadIQ0ssXGoKNtwSDU/d1WUVZdc5M6C5f
 kfcNAcOjaHgJKnEV1uU1eMMVt3zrrJjSCOAIStzKKO7RNw+xL3rXIXsFJH5kEXXECQmhSLD+JzJ
 Lg7SQZpKavXYpKWB4B/4CEoYr5oIhbJIs/A/UidaGbBn21O/yRPPBicysbNaZ8z9USo1eHHIJlY
 Ig4TRf0uwF/dM38sm0zruzJf+q1ci1ywHCJ5+sFYnH7N8/FPjnKHMzIFooS2dR73Xe1NgRyjbBB
 yIXb9Oq7StbQr3z23BQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2141cc cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=VUSkN_GpySbFFxuhOp4A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053


On Sun, 13 Dec 2026 16:40:27 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series addresses nine Critical and High severity reports across
> gpiolib and GPIO drivers, rebased onto linux-next.  The fixes cover
> bank-count validation in davinci, gpio_device refcounting in
> gpiolib-acpi, chained IRQ teardown in mvebu, pin-range error unwind in
> rockchip, fastpath bitmap sizing in gpiolib, suspend context embedding
> in mlxbf2, IRQ masking on remove in mpc8xxx, DMA-safe write buffers in
> mpsse, and COS_ENABLE_RISING bit definition in pcie-idio-24.
> 
> [...]

I'm queuing the ones that were reviewed and cleared sashiko. I'll let you
address remaining clanker comments in a follow-up or just respond to sashiko
emails if they're bogus.

[1/9] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
      https://git.kernel.org/brgl/c/05a86b7a2153f94da495e48f5c57fa67c8a0039a
[2/9] gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
      https://git.kernel.org/brgl/c/e0559bc121228b6b7265cbf0a7749589cbe2b6b6
[4/9] gpio: rockchip: Unregister gpiochip on pin-range lookup errors
      https://git.kernel.org/brgl/c/fac1f0836597cb01e19d061df455af23b647429d
[5/9] gpiolib: Avoid undersized array bitmap in set fastpath
      https://git.kernel.org/brgl/c/90c87ac3faf17ce336bc6cde1da63409877113a3
[8/9] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
      https://git.kernel.org/brgl/c/5d46fbd62334e90251ba94cde5c0032f06f6750c
[9/9] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
      https://git.kernel.org/brgl/c/9c028d8718fce795bfb9299bb040179a8b135af5

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
