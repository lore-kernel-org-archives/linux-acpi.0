Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351678;
	b=suBuWX+TciKyEXOYEB1+I/l+SHM+H0KLeILwCrYRL2NgBO7R0vhsUVspoVc5+noTQhXO
	 lNbWFDm2AAHYZWwcmOrm0iGLnUTFGrLBxseB69skCs35JPxCPHYwfxBEkrxNkmq4nDHvy
	 7V8JMLI/clyrpbu00NIK3DOdPw83ZvRg0Q//cZCwlHWj6XMrJ+mEnOB7LK6NSetdoMbF+
	 XNEM4OyInT8dN2UwM/02hbruCUqIbTVAoU0f1n4pZZv4RMhFNQSrHgxFUyYscf64rvmec
	 pI41MNiS9KJSmLESe2sYfTIfXBpXzh7wqgj5qyoBEO0y/jQmX0j9iOcy6tuHKjWaqCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351678;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jGdyrdCsj7JLVsqQDQxq8LilF62lR4luir9lxZKRGHw=;
	b=DR1RL6Pvw7ZlkdZQg0dtn+TBycekXzg8aWmt4/p+Kpjg7VVS+qzL7w9tVmmd772hznsw
	 yUAS/d9+Qcd1aZ03n18gjdgEBp1+Fs4R87YdCl12OxAMXQA73WwErUCKTZhAgBWgDqdEJ
	 Pqt2xYIEGiDiMlIgTeEOlytxGlIaU0bQZFmnhphQwlkyaFMypVSXki1NLnvjmxsGF8nTb
	 rcdlui138LwL8LoGFdotxY1DWlWW+uI1VnT7z0RaeFWRuLrE8Ka7ybmjebxS31JE1seML
	 /1Wt62hm62XQ/Ss2MdOS78Kvr5DfXNMdnW+54Z08oEANsW/DbaTHYSbI95dc6IIxmfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dRdo948e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.60
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013060.outbound.protection.outlook.com [40.93.196.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE65606A31D;
	Tue, 15 Dec 2026 16:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dRdo948e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BSIem3I6V+Sg84dMS+RpZy2OlfOplZkaZmj8S0Tn+3wH9Cp43HM4yiqrjjgOchqu7tfHj5D0d/iV/Ub9GiuzNyPcRs3J3rAZ+g/2zjyMrR7nhov/1YRDt4zrzssd8wYjXFEKhXRFePjNXqrKoa/gMVOYoIQQEWBGdToT70eFtDmIj+ZWpjneLklwR7c6thm1znCNxrrmGy4L5274NWLagZZoiJTG7FP/W1Oe1F4aRC/q7dB/aLNdqLeuZTLut1yoRW411jd65on2SoUkAM30kkMnnNZKoZ31kKYYbuy1YQTbVAjeyhknHax4ETcMZ+ycNVsJmY9vgJdlGoxQAjKKew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jGdyrdCsj7JLVsqQDQxq8LilF62lR4luir9lxZKRGHw=;
 b=a7evfhfsQZKA8sdD8kAcZX+lGsv9gQTIKS6bBCduBWP1iOOvxR4MFPlNXNoqpuM3/Kn6YIMORRepFU0fVIctgKn7loPJFizzGjoBILJ5B/pIbzhxOy7TgLQYmpAYDHr4IfSwPqP8f0ous5y/X7uRlqrxyDwFTika2QCxphmd6RpKs/0uM+fvjhydWRES9dZ8Z7BVArVULtQl7M8leQiFyQmJ5qW6rf9ya1th1quZCIJggP5LupXcFwC4OGwbivRnsePeaGnqH2XPGNlFfWNQ7aMhM+VyZXdusjngHvkNZ271KsEShD3mkb6uoQLVNAd87uHM+fJ062Veof2OYmVSXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jGdyrdCsj7JLVsqQDQxq8LilF62lR4luir9lxZKRGHw=;
 b=dRdo948evcy/O3dojvfcB43ufX+9EaA5n9QLmJRP0KtoCWW6GEeVYs8BPCQP0YGWb8EtHB2O1AxYYks4MAEDJa/YKAMTh31Rivhzrx80HwD2ScoBLpGqdLESDJqQcckY11e3b49zMZxYjaonmeK9+egpI/sEgAa442OKRYdIUoDvU7lGl+yqEPF9E0+MOY+rSf4YsgLtDerzx9vU15OsbIIjXAYLtWNrk4pIrTQlfuFVubInTrDKxUM3mFP/dw4PT1wmfNWz4UCbqUj0vNHLIEuWJTWGsIhyjr3lPyC9l8l9ZC20AcSTNuHdf1HUWCTruksY6E5VUwOlgmSPRNuG0g==
Received: from DSVPR12MB664020.namprd12.prod.outlook.com (2603:10b6:8:3e5::8)
 by CH2PR12MB4040.namprd12.prod.outlook.com (2603:10b6:610:ac::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 16:21:13 +0000
Received: from DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf]) by DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf%4]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 16:21:13 +0000
From: Daniel Dadap <ddadap@nvidia.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
CC: "hansg@kernel.org" <hansg@kernel.org>, "ilpo.jarvinen@linux.intel.com"
	<ilpo.jarvinen@linux.intel.com>, "linux-acpi@vger.kernel.org"
	<linux-acpi@vger.kernel.org>, "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "denis.benato@linux.dev"
	<denis.benato@linux.dev>, "W_Armin@gmx.de" <W_Armin@gmx.de>,
	"luke@ljones.dev" <luke@ljones.dev>, "riccardo.z.dev@gmail.com"
	<riccardo.z.dev@gmail.com>
Subject: Re: [PATCH v2 1/2] ACPI: video: Add shared header between
 constituents of video.o
Thread-Topic: [PATCH v2 1/2] ACPI: video: Add shared header between
 constituents of video.o
Thread-Index: AQHdjCozIBqJTQsicEOFWIscQLoVwbdeD5WAgAAQdMI=
Date: Tue, 15 Dec 2026 16:21:13 +0000
Message-ID:
 <DSVPR12MB664020163E019BCCF723BD92ADBC5F2@DSVPR12MB664020.namprd12.prod.outlook.com>
References: <ayCFbrEPUpbkrXNj@ddadap-lakeline.nvidia.com>
 <20261215002052.212854-1-ddadap@nvidia.com>
 <CAJZ5v0iN=r0v-T_OGnZaiNtXTzqwgumgZ+rbEyZ+eu87=S0OrQ@mail.gmail.com>
In-Reply-To:
 <CAJZ5v0iN=r0v-T_OGnZaiNtXTzqwgumgZ+rbEyZ+eu87=S0OrQ@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DSVPR12MB664020:EE_|CH2PR12MB4040:EE_
x-ms-office365-filtering-correlation-id: bc7dfc19-1401-4af9-7a2a-08df5ac7703d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|4143699003|38070700021|18002099003|22082099003|261022075727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 P+eDsPqd5eV/i0LEC1mFZWOBesAX7o3coM55GS8EFcOiJ0eIA4IUPDW5HvcRNsxj75aPa70B7cJiZMnhtwRo65puMIsVSk6saL3WvBLcVR2xWdKPzQ72sd5bkgg+CcOHDWqWRo/teDRVUporz0xGKrA1xvfapaJ7P53kEblulTVCK3MD6d3KzB7HKN89j3LhyqLJfyh6QlfFp0VKIfMyZlIn/jxIvLaOtTXTwkg8IrNJVSHEG1IUTqyYEhcDg3YIxoXC5MknNtVQEc6DPeqOKCT0LN7e+i6cZ8NtDUZNzrn7LjK1OrF5iOv6El7FQBlhQZqatgEYjrvF8gkxGamTTb6k7MYs1synXUCeVy2b3iCqFhTJmd/aKhE9tDKuPXWYWLnQ9ppJ6GBWLo6WWiARRgRXRGcxUdWG/qigSIIkMMz1RP0wbdNrWa1+TWHFz1+6r3sLrcUvpWIe0XXRkTE4QPb0eNP32tBeJPQln9qybGwOVrnRz9QadFtP8P0oXKoHnbVk/yxl4xaa166/L2synLc7oYPBNwcpBnOn3tmTmzPOkrnaoj1BEg9P44X2Y+XwbRZJ6vUI22k60OFB+ntUeqllLpJKaUUoCzmWZ5QhwZ9Lk0d1Onr8jDi+wYl16FwzO3WG5r1QCgDphcU9KCzIsiJFn6buWeLKbyoVlF9GJhMLyQRVUU+Q46nztRwk3rc/3Ob4ENwdvH7+BkEO85hH5WbnuAvDAzM8pwG3Fc9D57U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB664020.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(38070700021)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?UD65BZNIhh+hsXtQbd6XCbHJS5RDA3n0yIWWl9VtKbsLQp6wKO+06pj/OF?=
 =?iso-8859-1?Q?gjWCOFiVF3y3uORwopFoNyJISv6o/68ngPCLwvVPD4LK8xd1ZNr1TZnK2v?=
 =?iso-8859-1?Q?kkoHXlwxekgvcIfYIfdqPY31aCIpniUNr7nBhwLrvemduGAlbIzaRRWfkj?=
 =?iso-8859-1?Q?Ki7DxdXXm/k5+TdI5bc+GqlNHypMfnmuffl2SL4L+un84N4GWDMW4qKcDb?=
 =?iso-8859-1?Q?qB6TaGlnY6zWJJAkXyU+ZDDXR/BzybS8fL65BHsIudkyg0aIRw/m4IupUS?=
 =?iso-8859-1?Q?s27EjFfYJYMMhjN3wgv5GuJAzqlgFl9dK8f8M5Rph4poFHBPXqBIsokW2W?=
 =?iso-8859-1?Q?oNar3axl3257WI74VwGnbwEUCxp0sveE3QQ3pKKXQhnbyFXFsoOJfsuFcM?=
 =?iso-8859-1?Q?pS1FfG4Ub/4yLTwVvYBlwvBnNDv87VCf6e3ZvJWIYX9zSpdOep8rvyIvKk?=
 =?iso-8859-1?Q?9Dy2csUCCenDWdoswzGeIvIqiVt8NeXxIsyu8cAO1TxpTdCFdlFE4TPp6u?=
 =?iso-8859-1?Q?XEm0AllDLRH0g/KGpwShyPJy2OodZPzk1ny093K5DkAGPqyBt7tQQLZGco?=
 =?iso-8859-1?Q?Pwxj5LmbOo6Zlky3RGZf8nOHdvNPcpz8jWvkK6NeCu/ija5TfHfxw8Zvd5?=
 =?iso-8859-1?Q?S0Bnd+CvKLf0IPOs1tc8EpC3rHQGbEUcZjXDzJuvB3Do/Rqd5uU2gykQut?=
 =?iso-8859-1?Q?SNCQijIh1Dy/Ol4zqChJJPdMzxzj9XoqNia9A0IZZd3/1jG2QCKIJ7Enwx?=
 =?iso-8859-1?Q?pY8JmRLRpA2xaCBJZtwBNTtJ0Ytg7GkBRA0u3Esrc8aC0yOUzFZ9U3OP4i?=
 =?iso-8859-1?Q?9OIWz4z846ljQhudr2xDsJqzIBfp2c2lEKrS5vP5yOVwZOqqzeSrvrLCk5?=
 =?iso-8859-1?Q?U9llleV1Uz2k3rl7fm/+NTuPfLRYs/XdOy2N7hivChjXsJtSrGV6D/mobV?=
 =?iso-8859-1?Q?gUNtLH4OTEtFDJxdClkCyq0dxix8DIj3Z+Qu28dx6JWPm7tDfwU0j+wXaH?=
 =?iso-8859-1?Q?YdOWPyV1nIIGtj1m2wWJoOjWG3Vq8eRTKaJ1nszxyZDnMEH539Qz2qvMjm?=
 =?iso-8859-1?Q?KlVH4xRy8/cpaBV2OBdk/Wzoc0SPBhgiIjoZW5ThT2pxnSokE6loxUlhHT?=
 =?iso-8859-1?Q?NrrfLtRUUdHCBPtilRwnl0V+UTwtRjkBJkHvRehSPfhZpnpJ+1EeKK62kt?=
 =?iso-8859-1?Q?C9SslJ/4dTw1iDOvKkvQXcbeuLeTZAuwPmu/OS1GY7OliSptyy/9G1pwj9?=
 =?iso-8859-1?Q?Q2rzNUwNreL+gORXOwIwXoPEZ6G8/Vc4bEbpHAFzd6AvWpsGhY5cY5kHTz?=
 =?iso-8859-1?Q?G1+7Zkl1QVrIC8QRiV3HMLBblhj/2K175kq9D3ztRfgCA/AYYSxxeDkuC3?=
 =?iso-8859-1?Q?fB5gPvKFohd69mYH0TolQ9xDLMKJUNDYzndbPqurXABvJgK4vaTE5B7NLz?=
 =?iso-8859-1?Q?3Re8e8vseveBUUkw0OM2S9Pd7Nu8rx7HT0+2MufqHjIe6LkzQ+YZdihIg0?=
 =?iso-8859-1?Q?NqPUVPmE7jv1wLwV0B0yqTfandnWb76VLC7TTZ8DMPVv/WCeVUb5ffgBh2?=
 =?iso-8859-1?Q?hYGOJ6azu1MpDTXsmP/uv0p92+544Qcs7eiTVueKr4zmIz9uPdOcTMMxJo?=
 =?iso-8859-1?Q?EEg33IeFk96oFKXUSqGj7OQ1t7dyqzwR4oqiuO2z1bROtZKypQmGm3/jsQ?=
 =?iso-8859-1?Q?oRLO/BZwwxG1O8DPuIak1hYSky4HwhsiVY0PmQfKWks+HgdahwYLBdxLkX?=
 =?iso-8859-1?Q?JTuFDajjrnjfKD9C9q50RVcGi3o41fUbMGoypWo/V3bSpfS/kh2aIRgJCQ?=
 =?iso-8859-1?Q?o64wpKRZgw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB664020.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc7dfc19-1401-4af9-7a2a-08df5ac7703d
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 16:21:13.7802
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: t9V+co1YJ6KQdRqcwZBd7ON+4ukoQmEX0UCCICQyA09nunN5/lA/2ZVCC3n6aS4efsT1NknDV6mrGqfzQNTEog==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4040

> This is not a usual place for a local header inclusion.=0A=
>=0A=
> There is a reason for defining pr_fmt() before all of the header=0A=
> inclusions, so why don't you follow the rules and define it in both .c=0A=
> files in the same way?=0A=
=0A=
No problem. I was worried that somebody might neglect to update it in all=
=0A=
locations if that prefix got changed in the future. But if that happened,=
=0A=
then it would be such an insignificant and trivially fixable cosmetic bug=
=0A=
that it's not worth guarding against, and this module is nowhere near the=
=0A=
level of complexity to make it worth doing anything beyond duplicating a=0A=
definition for pr_fmt() in both files. I'll drop the header and send a v3.=
