Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332401;
	b=4si/EtEGJADilNulQkazP1xCFb8nJ73fCAGXI8XezrSBLZjunwvG3sDWrICj2IzJyzyi
	 tqC5q/n62TdH4iUoZtKD/O1ZNmzIuXGrYFQKD3VP1BRQgelzXCkT1BbJYlImauSWiLYXe
	 P8y7JyiVdXxGRPCgmbJlIBgub5M+LeQBQo4fi+r80QNH+qQQqV1LzN9EIBB/Nlc746UNk
	 dBEDIX6O/+Zph2Lnoz98gpHkswxlNo0f1tVAqGWSKMulc7qfy/VY4jXwV12tJBvSuEZ1a
	 TmrfXNi2CPOw2Wvd5y3t04IFjq2nGSGCBJ6Ca/pD2gYkzeDtguRnFkft7clpgRW9rHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332401;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=w8D1W+Z9J+GVeIYhBm/AdfI16ZP0FM+5+Rqr+NIsL8c=;
	b=JBCopmPY1X+pnLYPhg8YrP6hgCRlibn7GfkoTqkrcmR4AiIUPJq2sGQre8K/qWShyYOF
	 QkAnSHANvECBskYT4Hjng0cRfTFAxy6jEMu3Qf+hO/biykZS0NNzRWlpZy2qtu8a46RY3
	 kjC1zKEF4CRuOutd2gH6K1aLW9XdM73eAkakFuYLOGNf83lQf3z4MomxKGou8jvsJTPXZ
	 6Ybzwvt4mh89ZCCNlGtAuccC0gqGafTkp/Sn7jnenBgVCi5H8z6TJl/vDfUklaHzHkAXl
	 r940xhl7HfyVxumi2vhTvN4633iS5/uLEiry3Tjz8J6Tvzea8QcyOb4HB2uxqHLN/Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ir872I5z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.92
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010092.outbound.protection.outlook.com [52.103.10.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5D4606A336;
	Tue, 15 Dec 2026 11:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5D4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ir872I5z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L2MDvQS6H9rmHQWS2RIQmmR2AoKEuOQ6NIWOZE3oMC+jmYQBuAvP/a03qp7eOUfj+Mo04Res5HGB1Fgq7tiU+VLm6UfdfEO6lI4AtJAECN/jpMB8ykyP6oeb6nsHdD7YkRwz80Jyg6AjWve6ht50CV3xftMKYVsD/l20ocD/i5o2zcIxGrNgXI1oOBAK9wEcn1WXIlCymVJzHCxUgQrF9BVaqbWbbjhRHGkCZcbqOF4ZOEO/ENlNKFpaaXysR/LAAYE5zGu9XKV4qP1fetX3ZOkukQDDByvkADc3TFGzBhim1xDmJVrHcryQhPMS84L9RzjQM2WJ9EvCTd1YPUP09w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w8D1W+Z9J+GVeIYhBm/AdfI16ZP0FM+5+Rqr+NIsL8c=;
 b=rWtdtQ0V0pSd7Ezkou3z41O5lsfVq5Lf1U4vf0A7gRE2XCIHK+4znnGX9IzK1/G4tyxPczr9vOuRk1bF4FV4lIWUYMuX5BDtl6EP/D+l7dw9fOBL+M80UHavI5Du9+TcoV1aJlr77wUl6qhR9/rL97nUzwXqili7vc7vKGhp9mjfpl2Xn6fMCfezWHEnxppvvwlK6opu3DGLZbL4bdQXHHHY/nvc2oBO0H4JeR/U5dyVRNVKuFHdzDJswHFY0AGZAaP8sdPV/tYQ1AQKw/pCBlx68x8yRzWtvJUX2VztlvDnvXRDjJ8YnNappJcvkw+m07P9BbKA/Cbn/RWKM8g37A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w8D1W+Z9J+GVeIYhBm/AdfI16ZP0FM+5+Rqr+NIsL8c=;
 b=ir872I5zMRciEjBmMBMKhwxuHmEBTF13rzkILbHEHBeCP+3bqZkGOkyuf0X3U7NMzno4YZeFzVteyxmuoBQG7Wh0sHq9PVTP6E5YsjG4h1GHRSr53DYaSNg5lhnaSf2HkJX4BHUm3oqeCzyNqWiD6waFx7D4K37OhI063bwc9XmIM3IwVeVba/LTkMqYXkl5f++7VJf4nc4qdEE4Dl1seGyBjP30HY81kp4Mbf/zXYXR0VgZQN2TElGvEx6S/swxvb3nObRB/0XMbSey7US9vlcKRtc9maShIuwCcb4DQcU1EM4BybiTFR2OmUDqrmYYKuMi/rB6/e4xYK/wjMZ9jQ==
Received: from BY5PR12MB5511.namprd12.prod.outlook.com (2603:10b6:a03:1d8::13)
 by SN7PR12MB7321.namprd12.prod.outlook.com (2603:10b6:806:298::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 10:59:58 +0000
Received: from BY5PR12MB5511.namprd12.prod.outlook.com
 ([fe80::b06:fe0d:ab3:6983]) by BY5PR12MB5511.namprd12.prod.outlook.com
 ([fe80::b06:fe0d:ab3:6983%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:59:57 +0000
From: Theodore Winterbottom <TheodoreWinterbottom20661@outlook.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>, Alan Borzeszkowski
	<alan.borzeszkowski@linux.intel.com>
CC: Andy Shevchenko <andy.shevchenko@gmail.com>, "linux-acpi@vger.kernel.org"
	<linux-acpi@vger.kernel.org>, "linux-gpio@vger.kernel.org"
	<linux-gpio@vger.kernel.org>, "rafael@kernel.org" <rafael@kernel.org>,
	"lenb@kernel.org" <lenb@kernel.org>, "mika.westerberg@linux.intel.com"
	<mika.westerberg@linux.intel.com>, "andy@kernel.org" <andy@kernel.org>
Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506MJ
 (Meteor Lake), two pending GPIO SCI sources
Thread-Topic: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506MJ
 (Meteor Lake), two pending GPIO SCI sources
Thread-Index:
 AQHdiuEUrAAL7KJVU0K78Yikmplfs7dbB0iAgAABRICAAUhHHoAAJPWAgAAmB+KAAVTITQ==
Date: Tue, 15 Dec 2026 10:59:57 +0000
Message-ID:
 <BY5PR12MB5511B1195A42117233A2CBAEF95F2@BY5PR12MB5511.namprd12.prod.outlook.com>
References:
 <BY5PR12MB5511DCDA81590EB57E7F9F40F9512@BY5PR12MB5511.namprd12.prod.outlook.com>
 <ax6sDfTWg6xmFj29@ashevche-desk.local>
 <CAHp75VdUwPzTNmL7_+7JxZzuMi1WS+0RcPti0Yjm9eg75aHr7Q@mail.gmail.com>
 <BY5PR12MB551130360898CD468C689067F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
 <ax_ff6gjLQy88GgA@ashevche-desk.local>
 <BY5PR12MB55111AE82D3AA69EB7ACBA72F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
In-Reply-To:
 <BY5PR12MB55111AE82D3AA69EB7ACBA72F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY5PR12MB5511:EE_|SN7PR12MB7321:EE_
x-ms-office365-filtering-correlation-id: d042c25f-7d27-48fa-2060-08df5a9a8edd
x-microsoft-antispam:
 BCL:0;ARA:14566002|8062599012|8060799015|19110799012|41001999006|31061999003|24021099003|15030799006|15080799012|25010399006|51005399006|102099032|3412199025|440099028|4302099013|1602099012|10035399007|40105399003;
x-microsoft-antispam-message-info:
 =?Windows-1252?Q?n6l2zUlSqgsqzuxeKYsU2AqV6e+CBRJyFZYEaI6b5jqZWJwNlOQq+2uy?=
 =?Windows-1252?Q?6kc61QQOyOWJ1FLhUGiOCOpLuON8A2lkPcTY7S2Hm6W915jTbr+pie9l?=
 =?Windows-1252?Q?0AZe5FhexJnX2kgXr3rHmOjRDfH+P0jEobryFSFXCzNKcr0B4IFnfI3G?=
 =?Windows-1252?Q?CUYjnLq4iYatpMP7YwVW/+/8tlQcjQPDB0SoCSqUKIYtsgLs+LBYtJ3r?=
 =?Windows-1252?Q?ybBFh4bu+QEFQn2HKZT9qCVx+uuIVfZP+oM+fkb7WqhoodP6VuRaR6ed?=
 =?Windows-1252?Q?3GwKpI+qXHejDdip1J6mzE4GkmWxbbGQ/1SykDR+axIxGqBB1VJCu093?=
 =?Windows-1252?Q?O/IuOvJubupdhYFRPgCidp4se4RkAZqF9xu3G8CZjKwITbso/nSK4lQt?=
 =?Windows-1252?Q?b5pjWtJMuSMQzthOYHzh5S8Zilmz/ro8QRqbm2YyRENIks4w7tCx8d4l?=
 =?Windows-1252?Q?zUnS3Z0/D9f0X9eiYWVvEX5D+kV7zOzN0rC0T0nUvQf7xjXO1RblhPo4?=
 =?Windows-1252?Q?cTRzJLUO970p0BBIkzQ8+RI/beemd7P72853MfXn2rMOxk0HQkk7fjCQ?=
 =?Windows-1252?Q?bdgZFVu2eVdjDwI6CFWoo2hbt5Tm5l0PmutS4hVje6e2QLlIZz+XeBAA?=
 =?Windows-1252?Q?BBDo9ELZP79MIS+lCbYPD0yc74r/jvZas5Nu4nh2K63AYBxU1BUouT30?=
 =?Windows-1252?Q?vHI8Ywy/8OTajTQQX2rOe16IhKiDWNCjbLBz9luFR0IBBNTKXffFddZ5?=
 =?Windows-1252?Q?G+sJ1uIMIIbJFI/sdZ4zfnr9okmytdYK2P1p23DPxexfFaNbYClwqQzR?=
 =?Windows-1252?Q?LBs1OTTaAaw+0HoGv7OG7ou+4om/gu+jm76b85OJA1qvnN69ECQS7KVn?=
 =?Windows-1252?Q?aXfm9KRPjTaIimnRegydR0L4Za9d0zqar2NGVdVU3Q9PQD9YVoVe0XYX?=
 =?Windows-1252?Q?5KCzoU0KttKXOgag2o6Sbory0Ufg+VxWW21ohb4AH+aUNglk6Fjky0nb?=
 =?Windows-1252?Q?auTOXpDv/NyG0ibHabpK/tRaRUJvmiAt+vK3cgCB9OBYKkguk8je6Dt4?=
 =?Windows-1252?Q?aJN+r6io/eIRUUVi5UCFt9THwhnlwqIlFe9QfWyG7XxTWsEKbyVMPYHa?=
 =?Windows-1252?Q?Gks=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?e1A6usY7AgZwcBcqnGyF2/iVVlIW7bQ1fg86SUSL8Fx0ipbOk8rE/9KC?=
 =?Windows-1252?Q?/mQf7aHQw3QSRUzr75sm0WNVY0M/I+AtX/gUaFa19DUjZd0zp54X5YPZ?=
 =?Windows-1252?Q?ELqx57nM46IjZIPPCiz9c4r/Mwg20MrvECkK4xi3mcDcVPcuNIUtBZWn?=
 =?Windows-1252?Q?GK0eSKUXx9oOsOYDkjWi6BR+sotIqHJ2BY/b5QofA3kbjPUjjR1VbwSL?=
 =?Windows-1252?Q?aDEdq7WaM17eUfqpzZblD0I1QGQhuiblz8/L1UzA0vvYiaAVGJdlvjEy?=
 =?Windows-1252?Q?9CXCRB7KsgmHg2Y5pKLWPvnbi/CGbxgvn2mfCAl4k3zGUVgZQQkesLne?=
 =?Windows-1252?Q?thmKD761x5m8lren115SFBUTzfmDa3ceTsKvZxY/YEw4FXZx7moybVQt?=
 =?Windows-1252?Q?iou4r1qRkAiOtjlFbuYGeW320FZO7lJWwiTnshYq+2LXZwXgVuSY6K13?=
 =?Windows-1252?Q?3xe1Yos3DhNCOWI5wUAFwj5ffwjv314eZcvIh0TXT/gk1gAWIS7eq468?=
 =?Windows-1252?Q?hdao1QWKVraS91Vn2LbMZYp5yykGu8vILb2LXMFyChJne0TN8v8OglcZ?=
 =?Windows-1252?Q?mR2Zwk69m+ovl3QdqiBNxvew9Yq3O4u6rkj9bkUdMZGW5gOh1VMZachP?=
 =?Windows-1252?Q?k1C+axGlG3T3yiAR1cVdvqDvpZcFFBAn2UKSus6Lm+AM9C0w06xaiFEA?=
 =?Windows-1252?Q?cfVsmcZL3D6tIElHbnA/Ve35uKTjW9hixoKePSuUkKaYQ6hEv6AQQp8m?=
 =?Windows-1252?Q?oMMAWLnhbSJ5W/wENHeo36yF09pvey284Jjp/Gu3/BXmC0543k96vmvm?=
 =?Windows-1252?Q?xwY5s/OD7klY6Mv8511qR67L2/jBcuE09kNvnIL2MYQmLr77ttfrQamn?=
 =?Windows-1252?Q?3RI45pxAFRgq7Zww8V94eaaQv/Z4ftTBkVPfxiXTVwqmZey/L6E1iU0e?=
 =?Windows-1252?Q?q/2eMzBAS2fsVS7C+sammnnvxFIrFUBFlU9gvz+Vj8MxXuSUz6jyjOpI?=
 =?Windows-1252?Q?ogFZjBY6qucjv+0KS7S72A42YEOxXWcvZqlGwZoCqkdyxvCt+xu1Lyz7?=
 =?Windows-1252?Q?f7bnSdMRsn/HiAzzgBwCkGRouivK5EUEBDKHnQXEe+CDWLPOxGUYcM4m?=
 =?Windows-1252?Q?F05s2W1clZ+qVYUgL9mtmUeyIsTCACxZXfzctbtzmXFflMV2Cnz2/1nj?=
 =?Windows-1252?Q?Txre6tXH+EREUbYxR8Y8pR7s3Ni39MLDgveIMB4vXGisePGsWT+G/kUA?=
 =?Windows-1252?Q?klfC+8MCMFCXhAtEPMOnuOcHB+yRcUi3wuUchZK3p1wL0Bjl/ixeix/V?=
 =?Windows-1252?Q?GTLCst+v2z6qIJEf5YEhttDf+yXqmWb9Kg5056nK3rYtGVDvmq2nLNcB?=
 =?Windows-1252?Q?h7zQ1AaUSDIo8sMfm6XnLF4T3LaYtN5QxMXV04xqAOZUK9t4jxwRy36w?=
 =?Windows-1252?Q?uWFh2zVGIL53qO9JKylu6t8DmEbdeJUFhlVXzWyggXCBg2qTT7iN9kO7?=
 =?Windows-1252?Q?ee25FdP/8IVce4d+LpnoJBAsplXqWw=3D=3D?=
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY5PR12MB5511.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: d042c25f-7d27-48fa-2060-08df5a9a8edd
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 10:59:57.8108
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7321

Hi Andy and Alan,

I have some additional experimental results to share following Andy's sugge=
stions.

Jiri Slaby from openSUSE provided an experimental kernel containing both An=
dy's pinctrl interrupt initialization patch and Mika's ACPI wakeup handling=
 patch.

The experimental kernel was tested with a matching NVIDIA kernel module to =
eliminate the runtime power-management discrepancy that affected my origina=
l locally compiled kernel.

**1. Combined-patch kernel results**

Kernel: 7.3.8-12.gdc6b848-default
NVIDIA driver: 620.85.02
BIOS: N6506MJ.313

Unfortunately, the persistent GPE 0x6F interrupt storm remains:

- Stock kernel: approximately 2,664 interrupts/sec.
- Combined-patch kernel: approximately 2,715 interrupts/sec.

Both RP12 and the NVIDIA GPU were runtime-suspended during these measuremen=
ts.

This suggests that the apparent improvement with my original locally compil=
ed kernel was likely attributable to differences in NVIDIA driver availabil=
ity and runtime power management rather than the pinctrl patch itself.

**2. Premature s2idle wakeup investigation**

While investigating system suspend, I discovered that temporarily disabling=
 RP12's system wakeup permission prevents premature resume:

echo disabled | sudo tee /sys/bus/pci/devices/0000:00:01.0/power/wakeup

Runtime power management remains set to auto.

With RP12 wakeup enabled, the kernel reports:

PM: Triggering wakeup from IRQ 9
PM: suspend-to-idle
ACPI: PM: ACPI non-EC GPE wakeup
PM: resume from suspend-to-idle

With RP12 wakeup disabled, the system remains suspended until the scheduled=
 RTC alarm, and the wakeup is instead classified as an ACPI fixed event.

Re-enabling RP12 wakeup reproduces the premature resume.

**3. Stock-kernel A/B/A verification**

I subsequently restored the original openSUSE kernel (7.3.8-1-default) and =
matching NVIDIA module and performed a controlled A/B/A experiment using a =
60-second RTC alarm for each trial.

Results:

A1 =97 RP12 wakeup enabled:
- Runtime GPE 0x6F rate: 2,656 interrupts/sec.
- Suspended duration: approximately zero.
- Package C10 residency increase: zero.
- ACPI non-EC GPE wakeup.

B =97 RP12 wakeup disabled:
- Runtime GPE 0x6F rate: 2,666 interrupts/sec.
- Suspended duration: 56.077 seconds.
- Package C10 residency increase: 56.056 seconds.
- ACPI fixed-event wakeup.

A2 =97 RP12 wakeup re-enabled:
- Runtime GPE 0x6F rate: 2,661 interrupts/sec.
- Suspended duration: approximately zero.
- Package C10 residency increase: approximately 3.9 milliseconds.
- ACPI non-EC GPE wakeup.

Both RP12 and the NVIDIA GPU were runtime-suspended before each trial. No G=
PIO registers were modified, and no manual GPE masking was performed.

All original settings were restored afterward.

These results demonstrate that the system wakeup behavior can be experiment=
ally separated from the runtime interrupt storm and that neither experiment=
al patch is necessary for this particular workaround.

However, I have not directly confirmed that GPE 0x6F is the specific GPE re=
sponsible for premature system resume.

**4. Remaining S0ix failure**

Despite achieving approximately 56 seconds of Package C10 residency with RP=
12 wakeup disabled, the platform still reports zero S0ix residency:

intel_pmc_core INT33A1:00: CPU did not enter SLP_S0!!! (S0ix cnt=3D0)

The PMC diagnostics continue to show several unmet low-power requirements.

**5. Questions and further investigation**

Alan, I would particularly appreciate your perspective on the following:

- What would be the preferred method of directly identifying the GPE respon=
sible for the non-EC ACPI wakeup during s2idle?
- Could the shared GPE mapping between GPP_B_20, GPP_D_22 and GPP_D_23 expl=
ain why enabling RP12 system wakeup results in immediate resume?
- Given that selectively disabling the GPE routing of GPP_B_20 and GPP_D_23=
 eliminates the runtime interrupt storm while retaining GPP_D_22, would a p=
latform-specific workaround be appropriate, or should this be handled diffe=
rently?
- Are there additional ACPI or PMC diagnostics that would help distinguish =
the remaining S0ix failure from the GPE-related problems?

I am also corresponding with ASUS Executive Care regarding the physical fun=
ctions of the implicated GPIO pins and their intended firmware configuratio=
n. ASUS has requested cross-validation under Windows, but I have not yet pe=
rformed that comparison.

All recent diagnostic logs and experimental results are available in the op=
enSUSE Bugzilla report:

https://bugzilla.suse.com/show_bug.cgi?id=3D1295382

I am happy to perform further controlled experiments, collect additional tr=
aces, or test proposed patches.

Thank you both for your time and assistance.

Best regards,
Theodore Winterbottom

________________________________________
From: Theodore Winterbottom <TheodoreWinterbottom20661@outlook.com>
Sent: Monday, December 14, 2026 09:41
To: Andy Shevchenko; Alan Borzeszkowski
Cc: Andy Shevchenko; linux-acpi@vger.kernel.org; linux-gpio@vger.kernel.org=
; rafael@kernel.org; lenb@kernel.org; mika.westerberg@linux.intel.com; andy=
@kernel.org
Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506M=
J (Meteor Lake), two pending GPIO SCI sources

Hi Andy,

Thank you for the detailed response and for including Alan.

Here is the requested output from the unmodified openSUSE 7.3.8-1-default k=
ernel:

$ grep -H 15 /sys/bus/acpi/devices/*/status

    /sys/bus/acpi/devices/ACPI0003:00/status:15
    /sys/bus/acpi/devices/ACPI000C:00/status:15
    /sys/bus/acpi/devices/ACPI000E:00/status:15
    /sys/bus/acpi/devices/ASUP1A04:00/status:15
    /sys/bus/acpi/devices/ASUS2018:00/status:15
    /sys/bus/acpi/devices/ASUS2020:00/status:15
    /sys/bus/acpi/devices/device:2a/status:15
    /sys/bus/acpi/devices/device:45/status:15
    /sys/bus/acpi/devices/device:61/status:15
    /sys/bus/acpi/devices/device:62/status:15
    /sys/bus/acpi/devices/device:63/status:15
    /sys/bus/acpi/devices/device:65/status:15
    /sys/bus/acpi/devices/device:66/status:15
    /sys/bus/acpi/devices/device:67/status:15
    /sys/bus/acpi/devices/device:81/status:15
    /sys/bus/acpi/devices/device:88/status:15
    /sys/bus/acpi/devices/device:8a/status:15
    /sys/bus/acpi/devices/INT33A1:00/status:15
    /sys/bus/acpi/devices/INT340E:00/status:15
    /sys/bus/acpi/devices/INTC1042:00/status:15
    /sys/bus/acpi/devices/INTC1062:00/status:15
    /sys/bus/acpi/devices/INTC1062:01/status:15
    /sys/bus/acpi/devices/INTC1062:02/status:15
    /sys/bus/acpi/devices/INTC1062:03/status:15
    /sys/bus/acpi/devices/INTC1062:04/status:15
    /sys/bus/acpi/devices/INTC1062:05/status:15
    /sys/bus/acpi/devices/INTC1062:06/status:15
    /sys/bus/acpi/devices/INTC1062:07/status:15
    /sys/bus/acpi/devices/INTC1062:08/status:15
    /sys/bus/acpi/devices/INTC1062:09/status:15
    /sys/bus/acpi/devices/INTC1062:0a/status:15
    /sys/bus/acpi/devices/INTC1062:0b/status:15
    /sys/bus/acpi/devices/INTC1062:0c/status:15
    /sys/bus/acpi/devices/INTC1062:0d/status:15
    /sys/bus/acpi/devices/INTC1062:0e/status:15
    /sys/bus/acpi/devices/INTC1062:0f/status:15
    /sys/bus/acpi/devices/INTC1083:00/status:15
    /sys/bus/acpi/devices/INTC109D:00/status:15
    /sys/bus/acpi/devices/LNXVIDEO:00/status:15
    /sys/bus/acpi/devices/MSFT0001:00/status:15
    /sys/bus/acpi/devices/MSFT0101:00/status:15
    /sys/bus/acpi/devices/NVDA0820:00/status:15
    /sys/bus/acpi/devices/PNP0103:00/status:15
    /sys/bus/acpi/devices/PNP0A05:00/status:15
    /sys/bus/acpi/devices/PNP0C0C:00/status:15
    /sys/bus/acpi/devices/PRP00001:00/status:15
    /sys/bus/acpi/devices/USBC000:00/status:15

I will ask the openSUSE maintainers about providing a distribution-built te=
st kernel containing your pinctrl patch.

I have not yet tested Mika's patch. I will ask the openSUSE maintainers whe=
ther they can provide separate test kernel builds containing each patch, al=
lowing me to evaluate them independently while controlling for NVIDIA runti=
me power management.

I am also continuing to pursue firmware engineering assistance from ASUS to=
 establish the physical functions of the two GPIOs.

Alan, I would be happy to perform any additional diagnostic experiments you=
 recommend.

Thank you all for your assistance.

Best regards,
Theodore Winterbottom

________________________________________
From: Andy Shevchenko <andriy.shevchenko@intel.com>
Sent: Monday, December 14, 2026 07:22
To: Theodore Winterbottom; Alan Borzeszkowski
Cc: Andy Shevchenko; linux-acpi@vger.kernel.org; linux-gpio@vger.kernel.org=
; rafael@kernel.org; lenb@kernel.org; mika.westerberg@linux.intel.com; andy=
@kernel.org
Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506M=
J (Meteor Lake), two pending GPIO SCI sources

On Mon, Dec 14, 2026 at 10:21:44AM +0000, Theodore Winterbottom wrote:

+Cc: Alan (he is GPE expert here)

> Apologies for replying privately. I will keep the mailing lists included =
going forward.
> I have conducted substantially more testing since my previous reply, incl=
uding identifying an important confounding factor in the initial patched/un=
patched kernel comparison and experimentally isolating the individual GPIO =
sources responsible for the interrupt storm.

> SYSTEM INFORMATION
> ASUS Vivobook Pro 15 N6506MJ_Q543MJ
> Intel Core Ultra 9 185H (Meteor Lake-H)
> NVIDIA GeForce RTX 3050 6GB Laptop GPU
> BIOS N6506MJ.313
> openSUSE Tumbleweed
> Kernel 7.3.8-1-default

Just to be sure, can you share here the output of
        `grep -H 15 /sys/bus/acpi/devices/*/status`
?

> INITIAL PINCTRL PATCH TESTING
> For those who were not included in my previous reply, I compiled and test=
ed commit 8e5ea87931e7d98626186d6ab6fed3bfa650d825 ("pinctrl: intel: Mask a=
nd clear interrupts before requesting the IRQ") against the openSUSE 7.3.8 =
kernel source.
> I performed an alternating patched/unpatched/patched boot comparison, wit=
h all three tests using systemd.unit=3Dmulti-user.target.
> Patched boot 1:
> 41 STS disabled unmasked
> 0 additional interrupts over 10 seconds
> Unpatched control:
> 160143 EN STS enabled unmasked
> 33274 additional interrupts over 10 seconds
> Patched boot 2:
> 41 STS disabled unmasked
> 0 additional interrupts over 10 seconds
> The pinctrl_meteorlake module was loaded in all three tests. No manual GP=
E masking or disabling was performed.
> On the second patched boot, the total SCI count was 112, consisting of 71=
 GPE 0x6E events and 41 GPE 0x6F events.
> The patched kernel successfully registered the touchpad and initialized N=
VMe.
> However, the patched build used a separately generated initramfs and lack=
ed the distribution's proprietary NVIDIA modules. Subsequent investigation =
established that this is a significant confounding factor.
> I therefore no longer consider this comparison sufficient evidence that t=
he pinctrl patch resolves this particular interrupt storm.

Would it be possible to ask distro to build a test kernel with that patch i=
ncluded?

> IDENTIFICATION OF THE GPE ENABLE SOURCE
> Subsequent kernel tracing on the unmodified distribution kernel establish=
ed that GPE 0x6F is enabled during runtime suspension of PCIe root port 000=
0:00:01.0 (ACPI RP12), associated with the NVIDIA GPU.

This sounds like a wakeup event that helps to get RP out from D3cold. But i=
t's
far from GPIO controller features.

> The captured call path includes:
> pm_runtime_work
> rpm_suspend
> pci_pm_runtime_suspend
> pci_finish_runtime_suspend
> __pci_enable_wake
> acpi_pm_set_device_wakeup
> __acpi_device_wakeup_enable
> acpi_enable_gpe
> acpi_ev_add_gpe_reference
> I independently verified this relationship by alternating the root port's=
 runtime power control between "auto" and "on".
> auto: approximately 2764 interrupts/sec
> on:   0 interrupts/sec
> auto: approximately 2728 interrupts/sec
> on:   0 interrupts/sec
> The GPU itself could remain runtime-suspended while the root port was hel=
d active.
> The GPIO status and enable registers remained unchanged across these tran=
sitions. The difference was whether the aggregate GPE was enabled.

> FIRMWARE WAKE GPIO IDENTIFICATION
> Live ACPI evaluation established the following:
> P4WG =3D 0x141096 (GPP_D_22)
> P4RN =3D 0x15
> GGPE(P4WG) =3D 0x6F
> The RP12._PRW method uses these configuration fields to determine the wak=
e GPE.
> However, GPP_D_22 is not the persistently pending GPIO.
> The two persistently pending and enabled GPIO sources are:
> GPP_B_20:
>     Firmware GPIO ID =3D 0x141014
>     GPE_STS =3D 0x00100000
>     GPE_EN  =3D 0x00100000
>     PADCFG0 =3D 0x80080102
>
> GPP_D_23:
>     Firmware GPIO ID =3D 0x141097
>     GPE_STS =3D 0x00800000
>     GPE_EN  =3D 0x00C00000
>     PADCFG0 =3D 0x80080102
> The intended wake GPIO, GPP_D_22, has PADCFG0 =3D 0x80080100.
> Live evaluation of the firmware's GGPE method confirms that all three GPI=
Os map to GPE 0x6F.
> Both offending GPIOs appear to be configured for level-triggered, active-=
high SCI routing, with their inputs asserted.

The GPIO to GPE mapping is setup and configured by firmware as far as I kno=
w.
(GPIO) driver has no clue about this.

> GPIO ACKNOWLEDGEMENT TESTING
> I also evaluated the firmware's CAGS method for GPP_B_20 and GPP_D_23.
> Both method evaluations completed successfully, but subsequent register r=
eads continued to show the corresponding status bits asserted.
> This is consistent with persistent level assertion or immediate reasserti=
on, although I cannot conclusively distinguish that from unsuccessful ackno=
wledgement at the hardware level.

> EXPERIMENTAL ISOLATION OF INDIVIDUAL GPIO SOURCES
> I developed a bounded experimental kernel module to selectively disable a=
nd subsequently restore the individual GPIO GPE enable bits.
> The relevant GPIO community has MMIO base 0xe0d50000.
> GPP_B GPE_STS offset: 0x230
> GPP_B GPE_EN offset:  0x250
> GPP_D GPE_STS offset: 0x234
> GPP_D GPE_EN offset:  0x254
> The experimental module validates the system model, BIOS version, GPIO co=
ntroller, resource layout, live ACPI routing and original register values b=
efore performing any register writes.
> The results were:
> Original configuration: ~2731 interrupts/sec
> GPP_B_20 disabled:      ~2733 interrupts/sec
> Original restored:      ~2728 interrupts/sec
> GPP_D_23 disabled:      ~2737 interrupts/sec
> Original restored:      ~2738 interrupts/sec
> Both disabled:          0 interrupts/sec
> Original restored:      ~2739 interrupts/sec
> Each of the two GPIO sources is independently sufficient to sustain the i=
nterrupt storm.
> Disabling both sources eliminates the storm without globally masking GPE =
0x6F.
> The resulting register configuration is:
> GPP_B GPE_EN: 0x00100000 -> 0x00000000
> GPP_D GPE_EN: 0x00C00000 -> 0x00400000
> GPP_D_22 remains enabled throughout the intervention.
> The original register values were successfully restored following each ex=
perimental phase.

> EXTENDED RUNTIME VALIDATION
> I subsequently extended the selective GPIO isolation experiment to 240 se=
conds.
> During the corrected interval, the GPE counter remained unchanged, includ=
ing during GPU computational activity and subsequent runtime suspension.
> Validation included:
> Two successful CUDA computational workload cycles.
> Approximately 266,801 CUDA kernel launches.
> Verification of 1,048,576 computed integers in each workload.
> Successful NVIDIA GPU runtime resume.
> Successful subsequent GPU and RP12 runtime suspension.
> Short manual peripheral functionality testing.
> No observed peripheral enumeration changes.
> Successful restoration of the original GPIO enable registers.
> Hardware-initiated wake through GPP_D_22 has not yet been independently v=
erified.

> POWER CONSUMPTION
> In the first controlled validation experiment, average turbostat measurem=
ents were:
> Original configuration:
>     Package power: 11.11 W
>     Core power:     3.79 W
>     CPU busy:       7.04%
>     Package C2:     0%
>
> Selective GPIO isolation:
>     Package power:  8.96 W
>     Core power:     1.88 W
>     CPU busy:       2.85%
>     Package C2:    23.40%
>
> Original configuration restored:
>     Package power: 11.04 W
>     Core power:     3.69 W
>     CPU busy:       6.80%
>     Package C2:     0%
> This represents approximately a 19.3% reduction in CPU package power.
> A subsequent experiment reproduced the improvement, with package power de=
creasing from approximately 11.73 W to 9.18 W, a reduction of approximately=
 21.8%.

> SYSTEM SUSPEND/RESUME VALIDATION
> I also developed a separate experimental module to apply the selective GP=
IO isolation during system suspend preparation and restore the original reg=
ister values following resume.
> Two RTC-timed s2idle suspend/resume experiments completed successfully, e=
ach lasting approximately 56 seconds.
> The selective GPIO configuration survived suspension, and the original GP=
IO enable registers were successfully restored following resume.
> There were no observed suspend/resume failures, although some PCIe and in=
terrupt-routing warnings occurred during resume.
> The system still failed to achieve hardware S0ix residency despite enteri=
ng CPU package C10 during suspension. I am investigating that separately, s=
ince eliminating the GPIO interrupt storm was not sufficient to resolve it.

> CURRENT INTERPRETATION
> The evidence currently suggests that runtime suspension of RP12 enables G=
PE 0x6F for its intended wake GPIO, GPP_D_22.
> However, two other persistently asserted GPIO SCI sources share the same =
aggregate GPE. Once it is enabled, those sources sustain the interrupt stor=
m.
> The firmware's _L6F, AL6F and SL6F methods do not appear to contain expli=
cit servicing or acknowledgement logic for these two sources.
> I have not yet established:
> The physical functions of GPP_B_20 and GPP_D_23.

Their functions in accordance with PADCFG0 values are GPIO. And the route f=
or
interrupt is SCI. The real idea behind that is what OEM connected to those =
pins
on PCB level. Not that I may anyhow help with without schematics.

> Why the firmware configures both as enabled SCI sources.

Exactly a perfect question! But not to me, I would love to know the answer,
but this all is done outside of the pin control and GPIO drivers.

> Whether their persistent assertion is expected.
> Whether permanently disabling either source would interfere with any hard=
ware functionality.
> Whether the original pinctrl patch independently affects this problem whe=
n the NVIDIA runtime power-management configuration is held constant.
> Consequently, the selective GPIO isolation should be considered an experi=
mental diagnostic intervention rather than a proposed production fix.
> The diagnostic modules perform direct MMIO accesses. Although they valida=
te and restore the relevant register values, their accesses are not synchro=
nized with all possible firmware or driver accesses.

> REQUEST FOR GUIDANCE
> Given these findings, I would appreciate guidance on the following:
> Is the sharing of GPE 0x6F between RP12's intended wake GPIO and the othe=
r SCI sources expected on Meteor Lake?

No idea, it is not related to the SoC, it's related to firmware / platform
vendor(s).

> Is there an appropriate mechanism in the Intel pinctrl or ACPI subsystem =
to handle persistently asserted GPIO SCI sources sharing an aggregate GPE?

You can block them as "spurious" interrupts, moreover somebody recently
submitted a patch to disable events on some dGPU on AMD machines.

https://lore.kernel.org/linux-gpio/20261125-legion-gpio-wake-v1-1-8d49be040=
868@proton.me/

In that thread Mika proposed a patch to handle GPEs in ACPI for all. Have y=
ou
had a chance to test that one as well?

> Does this appear to be primarily a firmware configuration or event-handli=
ng defect?

Most of the GPIO related issues are firmware misconfiguration / misundersta=
ndings.
But driver's or system's bugs are not fully excluded.

> Are there additional Intel GPIO diagnostic registers or documentation tha=
t would help identify the intended physical functions of GPP_B_20 and GPP_D=
_23?

See above, nothing more I can tell. The driver pinctrl-intel.c has bitfield
descriptions for most needed ones and you see no magic is there, I decoded =
it
above for you.

> Would a more tightly controlled test of the referenced pinctrl patch, wit=
h equivalent NVIDIA driver and runtime power-management configurations, be =
useful?

Any additional test cases (even if they are not appear to be related to the
changes) are always appreciated. A comprehensive testing is what we usually
miss for Linux (or say, non-Windows) OS.

> I have also contacted ASUS requesting escalation to firmware engineering =
and
> opened an openSUSE bug report:
> https://bugzilla.suse.com/show_bug.cgi?id=3D1295382
> I have retained the diagnostic kernel module source code, complete kernel=
 traces, ACPI table disassembly, GPIO register snapshots, power measurement=
s, CUDA validation results and suspend/resume logs.
> I can provide any of these materials in whichever format is most useful f=
or further investigation.

Perhaps Alan can give a fresh view on all this and suggest something
interesting to try.

> ________________________________________
> From: Andy Shevchenko <andy.shevchenko@gmail.com>
> Sent: Sunday, December 13, 2026 09:35
> To: Andy Shevchenko <andriy.shevchenko@intel.com>
> Cc: Theodore Winterbottom <TheodoreWinterbottom20661@outlook.com>; linux-=
acpi@vger.kernel.org <linux-acpi@vger.kernel.org>; linux-gpio@vger.kernel.o=
rg <linux-gpio@vger.kernel.org>; rafael@kernel.org <rafael@kernel.org>; len=
b@kernel.org <lenb@kernel.org>; mika.westerberg@linux.intel.com <mika.weste=
rberg@linux.intel.com>; andy@kernel.org <andy@kernel.org>
> Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N650=
6MJ (Meteor Lake), two pending GPIO SCI sources
>
> On Sun, Dec 13, 2026 at 4:30?PM Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> > On Sun, Dec 13, 2026 at 09:07:35AM +0000, Theodore Winterbottom wrote:
> >
> > > I am investigating a persistent ACPI GPE 0x6F interrupt storm on an A=
SUS
> > > Vivobook Pro 15 N6506MJ. I have narrowed the issue down to two pendin=
g and
> > > enabled GPIO events that the firmware's routing logic maps to GPE 0x6=
F.
> > > I would appreciate assistance from the ACPI and Intel pinctrl maintai=
ners in
> > > determining the underlying cause and whether a safe kernel-level work=
around
> > > is feasible.
> >
> > Isn't this the same that was reported earlier
> > https://lore.kernel.org/linux-gpio/CANRTNrMwu27kejOB=3DG3XoTKHuD5wbwvjy=
myEmThWB_zFkBH6Sg@mail.gmail.com/
> > ?
> >
> > The patch is available in my tree
> > 8e5ea87931e7 ("pinctrl: intel: Mask and clear interrupts before request=
ing the IRQ")
> > (in the browser you can get it here https://git.kernel.org/torvalds/c/8=
e5ea87931e7)
>
> Sorry, wrong tree, the correct URL is this
> https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/intel.git/commit/=
?id=3D8e5ea87931e7d98626186d6ab6fed3bfa650d825
>
> > and will be passed to v7.5-rc1.
>
>
> --
> With Best Regards,
> Andy Shevchenko

--
With Best Regards,
Andy Shevchenko


