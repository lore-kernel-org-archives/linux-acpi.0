Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050100;
	b=f1rBVpG1C3N2TxjszPsc+Meewb2GD2XFIGBR1JSYyNQ33qQ87lX40Uy+9qoEYbPwVwQH
	 8+U3Z8GMK/o0a8MCLRtcQakbZLut1v+AXxbUQlno47sXhJMVGGUgw/nd840jxDL2WU9P+
	 7oIGm651+sck9JIHQjuyEehwOWjqpeBHo9SMVrLYIkr8ZepdYECQUmHlaZc7P/t9ypU6M
	 0mc9B+PdSH6O5BIh+D0nimIurvMLRP5fa9Y7HcOxpyKiNnilFu3adDC6kHGe3Uo70STR1
	 Mk4gS/d1sbQyyQtmPmU7lSxOd1Pp+4TAsCQO7twdBPgBUCfcnFFIVRvHwvBmDNO02kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
	b=eEVXfp3mSeHCax2fBLkvvbC2xqt93svyBLAeg/kCGd6k9BtGSICUL1Vj1D6nX/TKi20R
	 gKdd6OQVn2QJd2WXe5C1XivCFOj2dk9ufyxSa8pss7erRLpRo2fE2GPNOdidD0wrikGsu
	 bKM7HoWbEzm7mmKhkPK+rwHuFzY+1JkhVpXt5xq8C/vYwR1FxODM2R1TtfhDffIxoltta
	 OYvGJDqmpRdPaHK40aQah1cQz1DeibuF3hZO80s6arsl7vvvqM/i3nxfVgYOMZZEi8B/l
	 h8YyesjQD3h8BC+a1++pngcXDZwvB85685bHT37uLFvywsHlydIeMyDQWU5inESG8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpREWKg5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FpPtCOEY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC36606A69E
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC36606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpREWKg5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FpPtCOEY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD7xeq3096616
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=; b=cpREWKg5tan/iflj
	Khy1O9OAbhYJCwpd2KVLMgcA56RGEdZ7q41LS+SgUBIVUtmKIhdXQV0KqBp+iERk
	E4ceIcJyFi4YU/WihxkzQo+eUCZqAGgSi8Hls7BK41r5CmMIgLaGrwQos+sXkcWD
	BcRsC6OK55Q4Ej7ZxcHgB0BhlWjcNQghbhQPwL/e6N1k3enKs3iXh5SBEsAvpLrW
	VCmXsv6NQeJriBiwcbvuh1+QWbeX+pwQWctN527huYct8IfTyw/HWmRPDArJ1GS/
	jD7V+TWurHkAdq2GnBctuFxSXlPNP+Wjl0dgyMAyg+czCgVmAs3SR0Ms6JnF6Wtn
	e7Nr4Q==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8mvg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:19 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4ed72293aso147817277b3.2
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 06:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050099; x=1796654899; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
        b=FpPtCOEYJOOVLeE2VBxWo7+d4iQGJj/HB8eNhz8f7l0EusBsLN5IeObUKJrjMzglPX
         ldyZSI7CU+v0YY9RVw3N9D2G1MkRgfui6GD7dYs7jv4TM38Yq6pP2Wv+WQs9soLBtjrv
         SYXTKuacFJ0NIQ7Md5L3bK0owcMXJ3bJCaE8JiT8dljppkbKlCg3Z5Fso9IUF1L0uAkP
         FxvNvZlxvrC/sWGhjFqEfT5D2EkUWydz5HMsZ1cb9TZuR3PcgbddXto+b+SLIVbp7WCk
         fXpxCrLhzWwwTJP2vu/gQPtMPXbQQUzInsOCZCP08SK9uKXpxa8FKZctvaTrdti6yC/L
         3asQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050099; x=1796654899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
        b=0InW3kQEyf91DpDFbLmyvpuGKSQBzlhTktPjcJNaJtRLpy4zwt34/WScUXr55c9DZF
         bumG8Y1XMGs2rCM+xf8PECaXrJu4oN71sUC61zw7mIzUF2QpBM7POJ/SLAGtlbHRuq7A
         mFL1lHr9pq1PXmD7snfWoX4ysHlPQCgvSKYi5L1EI1dzrxfGPAtCfVeTyAPdt8NEauo/
         ftBFjbhIbJTABvxc2s5kVXxqFF9s1c7Vcnp1kHRyVFnsN3SYCnhRO1XmnEK9SLCtmCLW
         PXZE+NrnKG8K08M7Ao1QGN289UqIHS6iDBZIY9m6ZcuT3eoBmGt4vE2c3Xr+Gq17fOjH
         Dqew==
X-Gm-Message-State: APuU4Z9n1SX8u0S37P3BsgzwDgCXUjGSgMZ7tlAb6EoaEM+T+Dy31esL
	8NqylTuKgjrCOzgVoIBmbH2CPP0QmIP/qJlWiIaQGyDB7G8yxkC8x1vJnFsZqVi3T89WLOSJxpw
	F9K0iWkuocVKYu15pJz2pqifa7q/CIbOEZMQmOnLbqEovWY+pGaIQfCactMW5qjWi
X-Gm-Gg: AZFdTZddm4tu9IxnuwIQu1Zqr5AVtVu8v5lR77oOH++DEZ66Qb/dWKGjYPXXpppOev/
	gv7DHGgxEypFTcTGARfYo0m5qacUeo2BQUz3tRp1fFABkGgZYUMFnm3wxeLD6HMO5WmQVWvzC19
	uZ9SPvWyXMnhNKfe19beMqA3aKdDMobDYgjPtLPBlm8QJqJGSuV0DxtdVaCaaVGBMLg8s1v6t5g
	8t4hllKbqUy/dl/u+HQ/Afz3ljE6JdSkqeHyLwr5yVocGhLGuZ+KGUobnq08A5XIbyO2mk2ANb1
	B4m31LspxxTwWy7pfsoh2V5Uj+E0vtXjChSYKsGgnaa4x+cPV3Uaxrh/Y+VfIeEYusqMGnRO/p9
	9KQeOOPybZQyjt/nFMYjOwEdMPj88njlkkZT+3ZF5bQhMJwgO9LxSBntWQAtlhENNrQfM8kqpeF
	ffIF6LApTKRSzrmYGB/dhKy2fNmAecHZ0dxOk69HQXq+36XAFthcL3FTsfHW03pHE=
X-Received: by 2002:a05:690c:9b09:b0:8b4:a39e:48a2 with SMTP id 00721157ae682-8b520436896mr127402407b3.21.1796050098377;
        Mon, 30 Nov 2026 06:48:18 -0800 (PST)
X-Received: by 2002:a05:690c:9b09:b0:8b4:a39e:48a2 with SMTP id 00721157ae682-8b520436896mr127402037b3.21.1796050097972;
        Mon, 30 Nov 2026 06:48:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:58 +0100
Subject: [PATCH v5 09/10] gpio: shared: remove unused field from struct
 gpio_shared_entry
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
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
        "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1175;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Gyj/ChOHQ3GV+pAQrZI7Aj+LCmcubDcyu6k27uxVWmY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYycxyv0Oq3poF6m+6PIq6Y6wiOK7SxaAjn8n
 4s8Z6UkUn2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MnAAKCRAFnS7L/zaE
 wwljD/0eA40NfMyBTEb+UbjJWZpkVp/g7NFGdb1FU66u175qd9xZqxSe10m9+58LFBDEWwilG8k
 1YLqreq3dtT/UJ2ngQT4xeM8PT6hXJeAtU95ABXHuQIKuss0LfXB4vulVrW+qq2yEWw/KDwnU4k
 ryciNl0M3CH0a3hyeZF24sBVo81KVpe00QQL2DYg45M/zT9oGkp/hI1V45W1MQV257ozXUbcezi
 qoGIxGPCLstSoGPgfuoW/1Qrvkd7KuVbWBx5VRuFsgxAnpwGJNyqDcqooYM7QqmNeG5E3108fr6
 Eq/N9MxdMtimebSb/zfODeiIPnLCtWzGQSLi75Dq58czfa+ki1dq6QfuuWEExDy58KTKwEqlVBH
 0PXEiPyzI1eHGT3uP05qS/iB3Sbie/+q5gwP7G9llgUYDnyz3FkjwIEC5fjp+7TpmxNLYtoXWwU
 5kOePEzlIhOLFtCQ9ZeAI9lUu3fufE/yE/Jd4Ca2xKoo6iFS0Gay87/fRWhYKFcWVCuyrXL2ofQ
 +yHFNn+3BzHis/G1c0AVj7mrTRnX5ThSJGfb0HutiI2JZeHKB3KZu6OREID5ugiDbGy4Dp08MDu
 RTQnFtIoHTe/9tDP3unDFiazKOEo1wZFxF2crrfBpxXlG0rVft+T17pALxtmlNPdOTA2uUvOODf
 DnTcxncRnPxs1Nw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX4CCs2Wr0iDsP
 SsC8325YbtRQJloxwyRIYpf+ZdklI381CpWu5wKtENwG6PDDZTO+ndH+1fmqYwggPWxa3++jj+S
 9hN7t1vlnbmHhY3e54oIvj1SkIR7Fbk=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d8cb3 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=AZKRSRgWbs_cT9JdyuIA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX5CyPKZN6ON5o
 y9YlTawM9vvlAJJ30TXWTMe0udT98PRIBWM1Zgl12yAQQZEkWKWTp/RF+yXpEbv2xBgQMPCCDXa
 aLKRyZHoUUxCbquTiQKLf3REfGixqh6fS4iO4FQ9p5bsKJ8sCXCSvEbRcbjCMI/tR5VTe8fWgZL
 wvyi49ccoUDTdfGM//p91kP7vPYMeb3PSk0ixtI1s9Fj/4ErEE0mahGAdKvhkdcvmSPn6slIqdG
 z6R5sdG4nBZLB+f2OZAa+Vq7SaAbJpTJqgkDN6s11Bp954m7GR+Uoho6R/eJRvfogQELMf+qkxd
 RxSzp0pv2CclyHmFdgUGwdFVZhE7uEBWjGNI4/QO8aLJpJNo+OTUwoZf7SZyBJO5WEQEKZKKxNC
 goJV5hYAgxh6KAbhgc3hnvLLocvD76ZRpRd4JZ1Io7F/U7axmlgj35rufQYCj3M3wMK6+rzDgOO
 f7Q/BY7zKQfkgft7LBw==
X-Proofpoint-GUID: ryksCJPhc0H5kpDedvFAl18bbNT7krjK
X-Proofpoint-ORIG-GUID: ryksCJPhc0H5kpDedvFAl18bbNT7krjK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

The index field in struct gpio_shared_entry is an unused leftover.
Remove it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/gpio/gpiolib-shared.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7f8b31ce4b9ecdff8cb8e34bdd546f44a21d9ed9..610d4b35d37c512eba6e8feab58dca2d9da0a152 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -50,8 +50,6 @@ struct gpio_shared_entry {
 	struct fwnode_handle *fwnode;
 	/* Hardware offset of the GPIO within its chip. */
 	unsigned int offset;
-	/* Index in the property value array. */
-	size_t index;
 	/* Synchronizes the modification of shared_desc and offset. */
 	struct mutex lock;
 	struct gpio_shared_desc *shared_desc;
@@ -228,7 +226,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 
 				entry->fwnode = fwnode_handle_get(fwnode);
 				entry->offset = offset;
-				entry->index = count;
 				INIT_LIST_HEAD(&entry->refs);
 				mutex_init(&entry->lock);
 

-- 
2.47.3

