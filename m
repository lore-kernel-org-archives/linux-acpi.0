Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669069;
	b=JTsuG5EkgDrPJjA++P/ccsJ6pDwUtu7E2hj5Ku9zgmwj2n4qB6vs9e+es9fjOVW4YyJD
	 /5ZkUGP8HVC9OZtZivY1apg8uoahaIS+FWM4oxT04I9qR9o3cDnFJ1tCqoWymJdkoPNmY
	 8TmJq59A479WMyILoQyykWdvm9pjqrJ+mOUBzxG0AUK1u9teMRQDra5kZkGgAQhuJMoKA
	 3lXGRWvicz8k67/DnPxyZ6Sd35vNvVXhyFr+rMEcYEFpruO3C64W2x1AcK5i7QVxgPIIF
	 4VAn/j4B0hpGGum/OV/dvoPPTFdGmAftVAcHQ6eVvuUJkFw0i2bUpHUh5YVKBwROSfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
	b=gxqk9fEvPXDoBYQYXXaSI3NCGULWcNUTPHSBpCcD69DaZUDcBtLtY03N5uXOI409bidO
	 njjl1sB/GmFLRF9nCNIVyuPHGEbOzLHYPZCt/GvI43aQAIyMRImHpDoMJIz2KJl9DX56p
	 AlZ4gcxbCQlYm6MBDJq/Kl8xfyVPk3qOZEenPegDjt5uhTnjy7UhBa1KVlNIBTi7jCIPV
	 C2jegZ3l84ahQuI/8RPxCTRVwJpj4eccs8Ee5FaNSreB4P7azljaGuU6aT97JT+DLk1Il
	 ibEzpXGoCpOwWsS23q5mIHu3JkW80FCB45oy8GmCyY/xvpCqEJ0xR9pXz+h+DzOcsCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZN/pjQoP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64430606A32D
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 18:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64430606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZN/pjQoP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV7qe3215857
	for <linux-acpi@vger.kernel.org>; Mon, 7 Dec 2026 18:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=; b=DQGcE642x5ielnhh
	QFcQ9aZsxBytqJ6qmhHrifW3mp9Rusx5eRXwFeO3WAWvZWW7oAri3qC4zgNUNEIF
	zetHukC9ddYex77mOk15LoDHcVyPHtRPSrNTt7+Kh+Pvo/ZaVfUBqsLKeB/VS3BU
	ySYq9yJlGw/tIf3KY0zXUn1pyCQcIJz2tjFsuak+epzzYDQM4ovIH4fdGSXT/tFA
	tBjxUCFLhYkb9e78PSYZmzNvttHoZkFSr/mpy3xW1mK3Fua2rT6bo7eLjbGco4su
	/9iZdUlyKuQ7XkaLagGdTHNaVlf5uO45CL2IM1L0qct6JkrEyonV6hVdjD1BdOaR
	d5dWSg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0uepu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 18:44:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so660400085a.3
        for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 10:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796669068; x=1797273868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=ZN/pjQoPegU7T8GhjQ2OKpSQA50fvrS/1NWKVfHThCMHPVuopf9PnyB8zYI+HqhM1L
         5rADc7xsGmlK7RxrMwANRWM10QrGeAVmIKw6DRR0VqvxFTSjBPr0y/KMbA8Ot773/TQs
         weZToFDEDLUnWbUEfTtXHh4276ok/Ss79Rz+Y8KbiKU28iINiC7aVEQRcOC4szb736RM
         siT12jcu1sLEJ4/GY467TTQ4L/K6VHEsxf1vdsTNy7UmqcKYQDbr1aVPKXrXIynutBq5
         bBUHcQmateIA09MytQcHgt49R9SF3fA44xC3hC/jd9Ga81JVo7bbMbWVCTKxC+Te7Y3Y
         ukpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669068; x=1797273868;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=SGuYhZO1e0p6YFgGcRAZdrs4nE+FN/g3UyFfnkSUmQ64iGWIIHMirBFzZgJilK/nAp
         Suzf16Oykpr4l9/bvd3mqrgngcemCaXa83jlp8/UqFH9+Qv8nM2VP4ns4JWc+v+6qrUR
         wyXVCx2lhuUyzBlfrbV6iVmwb0KRuwjAllkrHMpAS+ptWbiyEyTIy8XwtxIxeKNhvQ+y
         e4C7lAuIuj2FrCSwTIepKdbTLG1DYO58WEaWLf32ZjDLJYtabyD7sHaaWH0igxPjRM6Q
         J0mDNamzFqvrdtdY2Ubmc7UHIcKxlq22A9MrsxV95nXAXa7yG5/SjYddWnOWkkwRqAFp
         fsnw==
X-Forwarded-Encrypted: i=1; AL+hErFRxG4hIn7RaESPvja/gfWZ3+NlnSvNN2VohjV+LIr89Az5W32LiPLCwgvW3dtQkGQzrB3Gy4lwulCW@vger.kernel.org
X-Gm-Message-State: APuU4Z9PD3Ayx9unw2FQUr9IjuKtc7v1aGzVUIe7f67tsI96WSHN3Tjr
	KlGNJ5jgEA7jdrMzF0mkZQKe/vTDOdLEbLtI6B2rz9tqT+bvLkp+IEZTevTihHEq3Uw+8End5oM
	G4IRvg0/Yq2c/aM65WwcJRTMtW+lP0LcyHnXRn5R0V0W03sS6xCS48ZJFcZk8xIkQ
X-Gm-Gg: AZFdTZcIY1BTY8cr7XUJZ/kfH/HcWJAeiL7Bf1AsZLzw1E1CPDQSFoS/waDylwvk4Sr
	xb79KEzHpi0rm0f6Oky7KGHAScP38MI9fba6pr/JPe1i5JA9eFSnNuim6A3xD5jgLaWOJM5jhWv
	dW/w6XeKrfBB9PhqusS3oibQoFvJXQ5SxAA7ltEB410V9F3KoenH+6pEZ6VnMQa88QguH6oK9ya
	OOXqhfnRitD+PWHTBY8Teel1+tsYMCPokXQaspxkB6E653ggAEkyq+nQRENyul94bloCN+/6rqp
	EZcjJc7Hcotv7P7FdyMjtUYFqONB/2IQqfikVmfXTn9b+6Kj3yQNKuhs7+CLKqRNY/nRwdoJ2ei
	1CsJ4XYAhL+PDLNypYuCsZEwy6TefgdTu+FrlNG+F/q0ikGNreVixUJFYHoHruTiyPIzc5GtB/6
	2Tshp2BDmqSHVR5US4ISeUsXhqMxHviO5/ixQDtKv0ZgM8GiRE/vxbBhyhOtUDO5K0tb4r0CbCS
	pQ0VzAl11GLpB15Jg6GaHUGwGDLLd63DKycZiqJWw==
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690785485a.45.1796669067274;
        Mon, 07 Dec 2026 10:44:27 -0800 (PST)
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690780585a.45.1796669066747;
        Mon, 07 Dec 2026 10:44:26 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5560a98be1sm111023866b.7.2026.12.07.10.44.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:44:25 -0800 (PST)
Message-ID: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:44:24 +0100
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
From: johannes.goede@oss.qualcomm.com
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Konrad Dybcio <konradybcio@kernel.org>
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
        Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>,
        Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou
 <mengyuanlou@net-swift.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding
 <thierry.reding@kernel.org>,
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
        linux-samsung-soc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Language: en-US, nl
In-Reply-To: <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX+IeDrER9J7Ud
 S6b1t1Lhr9l98ZCWzWru8LqLUKXxqRFvxO3IzYe16oV40yRJJDGBE/Jt/3AhvebPyB4BZwSMYWy
 21uWH3OB5I/sqqw0gwdcO0eERHtQA1JDTPi5y1zXTwhHLsIvD56DaSyZ7DoI6uHNbQNv2E/SXpF
 LH6JSX4CZ9VVSW0AXs3eqtqeeS8itx6Vt6G7CkffI1J7CvPAQPG7sejWp3LlChkGWX2YJtgc7Re
 pcVFuXasGKHjWcj/gVVTbXj7qUtPorNK45K2eo8w6I/i1imWad1bEzc0RUz4bwA9x6iYR0BdHLP
 vrtnb/tClzu7mHrNqK/91Q4kwAZFLLNB6RLZ5lyjUqbOb2EAQKG6U3gICh3RXbjrYrF8g2GmJgs
 j1tD/959rlQM4i73LurgaxXp05uaaJMa3zNRt8kZZJ3KZuxt7Vha/3cuk/Di97N8WhrrEjaqRJ5
 ar/ttBnmx2WG1IbgSsw==
X-Proofpoint-ORIG-GUID: bGxNLP3kqS7Ur6SdSYxcic6bWRzGjdfJ
X-Proofpoint-GUID: bGxNLP3kqS7Ur6SdSYxcic6bWRzGjdfJ
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16fe8c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=cVjT5PipJKXvpAtJYvsA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfXyMt3e3Kud7po
 2rOwQ0qIfD1yO6hUYglRkG3vM1U0vQ2JiPbIQO7F5LuKi+FZ/CgBheqxMxYMMNLRp9ha7j3xcIS
 HUNx9v4KylGLOywHDRL48HNJyEYXH7U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070064

Hi,

On 7-Dec-26 17:48, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
>> struct device ptr to enable that.
> 
> ...
> 
>> static int register_device_clock(struct acpi_device *adev,
> 
>>  	prv_base = pdata->mmio_base + dev_desc->prv_offset;
>>  
>>  	if (pdata->fixed_clk_rate) {
>> -		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
>> +		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
>>  					      pdata->fixed_clk_rate);
>>  		goto out;
> 
> I'm not sure about this. I think for pure ACPI device we must have a platform
> device as physical representation. ACPI device per se nowadays has to be
> considered only as a virtual companion. Rafael will correct me, if I'm wrong.

I believe you are correct. acpi_device-s really are firmware nodes which are
also a device for mostly historical reasons, but acpi_device-s should not
be used as parent-devices since they are really firmware nodes only.

Regards,

Hans

