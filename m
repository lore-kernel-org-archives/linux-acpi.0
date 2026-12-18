Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606105;
	b=oL+hQ6erX/XqN3SUqm4QTT+pa14EOVLZJvxXEdbbrrnr0ulBZd1t2iJGAYUV/GmG3h5d
	 9gATeEqw7twDDmLAu7u+wyhNvnAmOdKktlf6ffjIECFmYctJBWYhiG01d4xtLg1u4iP4E
	 KficEq8cLNh3dn8xJQpoPUDU9Vp4XCIpmWkYb3/98vP+RBl54igLHHX4jgrWTYGhFEjrS
	 N+v1L9N3fAePZ84UAsw0HYNyGG8/HU4I6KtknY0bAaL5yJzlEDqdR0ZbEBWU2qPI5rSOc
	 anHOj48kK6v9efQpj6w2wDbJOUXJDEFFVSfBqP7b9Z5Zue+hKquQoyw7RjCD2KOZ/nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=;
	b=PIqxpxhuTG/MkI1cQb1ogMJcl3tXr1/hoU2S/1VcdduQRVtGFPyj6BNbxO8vQVolcad3
	 Mv53HOxHwjeAx82+c+/FE9jIx+q51CUG0ds6AmxrvwmtrE4h06Ptqr7c7igDljVtb9GuD
	 9NEz/JNjI0ArVFz4jR2YSLvM5p4F1oKUOnF/7mkGcERgI8FfV7o1jJsmArq4RZ1ahtQW5
	 wKFY8cpP+tV+U3d9L28nR5Yd7Qe5Pd/xII9FY4Fh68yycALnfjIpc5RY79kujv56hKJwN
	 3xJ1w/Pi5rFvP/KlirM2ZqPdfiW5XF3eu5Ujnl8zgmjn8hdocr8WqW7sf5dW3oiv6LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OUpmrxqW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NqlEjMsK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10586606A681
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 15:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10586606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OUpmrxqW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NqlEjMsK
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEcHlM3863184
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 15:01:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=; b=OUpmrxqWNTxhuW6r
	K2W8twy67zoE0A/M++gy6SnY11RdyOrF34RGGDfAuOhaKLQBi65bCrx9NayMrXq+
	t/DuW6UQ36MINRxnyyBcgw+6exgzwkp/fVlK5FVAM4+GyJieVWN714WwxNS2moj4
	TaGo5o/wn9pTa6Hx4dnG30/I1OUr99dB2/unoM4BRRom0Hur0ng8kCeAVLUENb9i
	z2tUOy/Ja18KnEp2g5si1LSujrGplIuIFpGS0yhaqX1vAz6PLDGiPoHy+HlRjTaK
	1ZfmdP8HfXoT/10XCLD4zulxK6pfsZzdN/H+25EJoToNZT6HP/rwoZhHoKCh0luL
	AQtU9A==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfba2gh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 15:01:42 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1210f6638so134907e0c.0
        for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 07:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797606101; x=1798210901; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=;
        b=NqlEjMsKw0GzR0RmMwz/WluELglVIRl3VR9b7crVS/jG+GsI34O5BMM7kGzjMen0MN
         rZ/Jel25l24HPDOyEh5sCIjwm6H2hW7QTiR8ScD+zdHY5QIFZg1KV+4jqCWMWdDoklS6
         bEX9sXphPg6q5L5Mg7vj+nW57gHY4pX2VbVvcuy5LYL1B+9e8Aje3KuhOoQn/v/p1+qr
         X8kU+QLtrNhJwu0xdjOCU8oH/QqJvHy7HBVOldTUVSzPIzx+nJvO39+E3ZcWvJIAEwKr
         kh4pWIuf8g2duKfpSxnYri66eJUI9k96QTLn9zhU7ULDvGR1MnZ9vQSSXHnDyLUjO8Fd
         zUww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606101; x=1798210901;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=;
        b=W+Z97CMbYL2EMZV82IsQwe8yV7jk1+NZrrkIEPWXZzGmidtYRv8VI5Vwt/tdPK/d0Z
         ohLbLsncXCMM/BiftQ1axcVE2jC3PyHlV1RNVjTDlGwB19eUgOhHlcc27DajkvXZNQJj
         0L3B1qDLZY37yRR5hajDn+u5S+CERth7m9+KhdUmKe5IUmV5rvlWxy2ykEVuJ/aQlzNp
         qwjX++EDBkGrGHqVoNipi2+hZhkHVw3JDGTjlVqoVpokrd0L8YwEO8iD9f6RgTcwIZv9
         EM6xq+ve4BGV+xduvEOibx+AQdOQyrqCuwxJthwXGtB0Jkdt+36P9sC/pznkcyhJF3UY
         a4NA==
X-Forwarded-Encrypted: i=1; AL+hErFcYmBYDLY4yNd9bvVzeS5a/RaHcv/oX47mhIWxFcIy6MfuiuCzHtXcd2yZYjzeJt0BwzyxY1XqL7dl@vger.kernel.org
X-Gm-Message-State: AB4q+uHR6Lkw69uj49uLOoMKM/DaEFS2XTD4UZozfbg0rHnUZRCekBu3
	fDSddKe/Pc6SDcrDOqx6DD7B0/gw03XtmROdy4DWLMGSqoNOHGlkPnCWMxwIaENChqGNJ0Nt1f8
	yqCvWIwFW5n7ngDCk7FAWkBFgKYwQVVBv1tVCzDtB8JKaVjyIqdnZX3m3vKmsku/A
X-Gm-Gg: AZFdTZfXBoWrN72FhCm2UYE1gp/tbfm+UnTQyTFuNTOUebqgGqbvuf5OWgZoK5NX6o7
	KiHB4DX+zv9Hzv8czhEJZrT76/E/yQQWGYAs/EfdOPepDKSpKtVWsMI5JuKzLhWZ71LN+Z7ON8K
	wACIzdycBUlxeDHDBD42MmqUuXMDn1e9EhmEWElncYb/CbCO523AQ6VegkFS4LS52zDCkyXk8zX
	Alha5RsARBGt+AA8lU3NvHcS+/DEOVd5BA+lkrcDe8MZz3b5AYgYVEmq8K+roraQe2lGKOD7e6Q
	IfvWtCPoHoBhOhdA2KkFHyjwQCVtmzTb1lwyEw9mAqclfSkXqEuhpcVwLrW3EBXM3AYtkpAIUXf
	4Ql+ZSxiPxkXbHm/1uTbY+4ZxxnsoBBV4NFtu/RKHuNb6Mfefb7hpounRfIn85azgSyDXTioyK8
	XoU/LNhA==
X-Received: by 2002:a67:f610:0:b0:7dd:7d86:d9 with SMTP id ada2fe7eead31-7dd7d860253mr988252137.1.1797606101283;
        Fri, 18 Dec 2026 07:01:41 -0800 (PST)
X-Received: by 2002:a67:f610:0:b0:7dd:7d86:d9 with SMTP id ada2fe7eead31-7dd7d860253mr988101137.1.1797606100494;
        Fri, 18 Dec 2026 07:01:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c243sm2507904e87.49.2026.12.18.07.01.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:01:39 -0800 (PST)
Message-ID: <084d6fb1-a671-4e59-abf6-7e1cde2c195b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:01:31 +0100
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
Subject: Re: [PATCH RFT 11/19] clk: imx: Pass struct device * in clock
 registration
To: Peng Fan <peng.fan@oss.nxp.com>, Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Tan Siewert <tan.siewert@9elements.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Taichi Sugaya <sugaya.taichi@socionext.com>,
        Takao Orito <orito.takao@socionext.com>,
        =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
        Andrew Lunn <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
        Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Martin Tuma <martin.tuma@digiteqautomotive.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou <mengyuanlou@net-swift.com>,
        Andrew Lunn
 <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
        linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
        imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev,
        netdev@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        linux-samsung-soc@vger.kernel.org
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-11-c6e928b44ea4@oss.qualcomm.com>
 <axdRgpptABbVUdj9@shlinux89>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <axdRgpptABbVUdj9@shlinux89>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b254ad6 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=6Ci8Ao-O2_WJugAtvMEA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: 406TtpQnd-Hsd2hbTf5XeUX6iODqgY3r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OSBTYWx0ZWRfXyFP7TWRfL2zY
 DM6EKxLJU4HIQi/P84dJNg2bDBduuGjZWFaiZpJfuWWwnjO/k3wzzR8P+/Y7WTcuDC9CH2G1CDt
 8cvRaIJA9XzULc+6st0TQcmELePZFbU=
X-Proofpoint-ORIG-GUID: 406TtpQnd-Hsd2hbTf5XeUX6iODqgY3r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OSBTYWx0ZWRfX9nu2A/FSOGaa
 DX01H0+PzZavGmoXXlC+er00E46BpWojeykYA7MP2FWSYrFMn7ioYfmZFjbEs4uYLbTUmCbUhQ6
 uRTkrns5T/2z21Gd5muizkfT+UXURZb2slRx9Vy5k6ZK2gZSnkhgAZh2HoXGHqUO3oi633AJTCk
 9JgOaz1kOJZRnhejtdPeqmOxUpHgcead5CW3yDiNhv5FAP2n1FuHoJtOQGamOw9Lg/kJ19R3wuR
 vCoYty6lOSsnBKYqMOFalB5kYWPfMqXaGoy0OV2Lw+3TYa8bi8QQYImXR7nmUdDyJ6DnUC2YhDT
 eXfhlJZYEc960tQFn6m0K0ePAQrVuLy5Zkav7hYAnraoCQXz78sVkKKY8x3AVI8gDhTtMQ9ICqA
 NNIliJKDHeAPrFNbQmfOGUkNFRx36g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 adultscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180059

On 12/8/26 1:38 AM, Peng Fan wrote:
> On Mon, Dec 07, 2026 at 05:40:48PM +0100, Konrad Dybcio wrote:
>> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
> 
> For the SoCs listed below, there is no runtime for clock generator, they
> are always on when SoC is powered up.
> 
> Not sure whether there are other benifits.

One thing I failed to emphasize or even mention was that there's
added (and perhaps unnecessary) complexity in the clock core stemming
from device-less clocks.

My intent was to get rid of the cases that we easily can to shrink the
number of them, and to squash the remaining ones which require more
insight later on.

>> struct device ptr to enable that.
>>
>> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> ---
>> drivers/clk/imx/clk-composite-93.c | 10 +++++-----
>> drivers/clk/imx/clk-frac-pll.c     |  7 +++----
>> drivers/clk/imx/clk-fracn-gppll.c  | 18 +++++++++---------
>> drivers/clk/imx/clk-imx8mm.c       | 24 ++++++++++++++++--------
>> drivers/clk/imx/clk-imx8mn.c       | 24 ++++++++++++++++--------
>> drivers/clk/imx/clk-imx8mp.c       | 30 ++++++++++++++++++++----------
>> drivers/clk/imx/clk-imx8mq.c       | 28 +++++++++++++++++++---------
> 
> For i.MX8M, seems composite clks are not handled in your changes.

Right, I asked an LLM to start with the trivial cases first.

Konrad
