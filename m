Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796360397;
	b=L/80WyjYb1rlTplE4/qa8tXURu/N7LjrqCfbRnwJrVa81peyliQWWKX3uhbz4SW88UAw
	 M4L9b/egnhb2KK8ym5flMsdgCntEZQ4s7R23ffxX1+8wejMKSWae73jQKFKB1K/WOXGp4
	 TukPfKQ6dPzlbUzYywUZMw5dIQs2CPkH/X0znbvvsQGmOnC8vIuv4gKlRY7F9fwGUe+V6
	 uitkA7ATQZQPrE1OKiLLNxOj4Ec1rHbQIfOYJzZroX9GLx9CIdJGwgFA6TtRs4HBGGrYp
	 m1+7CxU/3DRjSPCafxh9jhBsi1xMzBZf0xEbCi07uIPXFAv00oDcHSuYcAdtjrXQT7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360397;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=C7Xj0Cpd3f1Jf3wPJ3xnKD/bUNLiJwTocvzEK0tkMys=;
	b=asm9tLlQZdRNkezs2Vbm0KOAF6H76QJWGqkY8U29xQqG5THHXqiz3Dax2xZ782OetcRO
	 alyA9c7oCxiKzwsfAi1Iw3xf/v4g5/EtAaTcnbW9ZPrdgYqjYyWuc2Q0PHBFGY5DzISCk
	 HqoRw5z+f09mo207F6LhX9K5SNMl6U+NU6VRO5VZmt9FXSlvVLE/l7PhgY+3K7FSg7Bqx
	 0QFnUgoJj5cXU2oszUCCqZwJ5hjYg/RPuphMU1YffXWquKGPHHacm3S+zIeBN+nz2HRXR
	 N/fyqIccArbQ2ADsbd6XQxNyMbVn/4rFa1Xmmv51rvz8FiWAmn4MhOaiXkAOy1F0vcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YSiEffKe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.32
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012032.outbound.protection.outlook.com [52.101.48.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D67606A32D;
	Fri,  4 Dec 2026 04:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D67606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YSiEffKe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nJ2KYVx/jyNcaX3Ih7mgWon2INUPlImja8BdInG3aQvJ0UOtiFOfgMf+b5mL+1w/GJig+X2+5upPlUZVLkQSn4P5+RSQzy1H39FCSZe6IR7/hcuaBgF0QpLCEkwGGb6LLGoTqbi0VJQZqUDL6+mzIjWB7Jp1k3ipF8ZV57UKdzk45Ah0zSrPI7ZWD9mZdSVQHCu7glxTr8SszdCEYOGv6YFAuXF2y9P0tmBUfB9Tp1vs/xeipclzCE1ibzsTTOfT8C/cSPbIyDczTCaJFW1kVgm9xlqOUzWLJrvUfi/nUQhuafGazJxp+Rx+jk4bIrK+OSOxsZXkT+OEfWyGh09UCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C7Xj0Cpd3f1Jf3wPJ3xnKD/bUNLiJwTocvzEK0tkMys=;
 b=RGRhMMgMWN1ErjLM410zCmwo445/mEjk9WIva09g9pnLVMbj9g1m5KorMU2F1zXRqQcPHz1g+s1QJhygxW4fXYZUljwPBENWhdC5bFMhLkEa90NRCLZEevFIxZPNdc9jD/4lphkwaivsQ4eSfRorzH/cHG/lDrYcjxj2ogLqY9FN3/tLzcW0rRGpesBOk9PdRM/bz0cMKPiaqfhc3XhbdI64Iif93I731qVeMjg+oWft4v63RQMAGeK//rcaPwrXQbRlrB9HoFXSlS6JtIZz+IuW2PIudY1860lbL8aqF2sub7RM+bmoGmcJtpUHmIMZ1yC7YnwujwNiTlk9fkhjWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C7Xj0Cpd3f1Jf3wPJ3xnKD/bUNLiJwTocvzEK0tkMys=;
 b=YSiEffKeghYQv8pBZUFHRcPnpKGiKxUslLmwiCa34RaQsqUXnWgw84K7bcCHlsSdYZwCgsbZE4eEcebbYjs+8ikI+Y4CI0od5rd3XyQ6fWCzd0TlLdoGoZEjCZXUWu6f9501fV08dzLurOGzjMKFkveDk/ZvYT0FA5oUkAkLXsHpYV5p2e4O6jN8by7GONDF7xV7dYbQdprTYbvf5u1M9Es/eq0Ko4kMCrkdQYIU8zFrgIwY2sAa6jOozOSq7lAdFVCpbQejKhM7bqyGGkPOg1iNVU7sos3+xHViGfaFFeIMP03n/inopHZohgXNOjxtDV95hInolNE1Oa/EcmJykA==
Received: from DSVPR12MB664020.namprd12.prod.outlook.com (2603:10b6:8:3e5::8)
 by LV0PR12MB999067.namprd12.prod.outlook.com (2603:10b6:408:32d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:59:53 +0000
Received: from DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf]) by DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:59:53 +0000
From: Daniel Dadap <ddadap@nvidia.com>
To: =?iso-8859-1?Q?Riccardo_Zangh=ED?= <riccardo.z.dev@gmail.com>
CC: Denis Benato <denis.benato@linux.dev>, Armin Wolf <W_Armin@gmx.de>,
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
	"hansg@kernel.org" <hansg@kernel.org>, "ilpo.jarvinen@linux.intel.com"
	<ilpo.jarvinen@linux.intel.com>, "luke@ljones.dev" <luke@ljones.dev>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>
Subject: Re: [BUG] ASUS TUF Gaming A16 FA608UM: working backlight device
 differs between MUX modes
Thread-Topic: [BUG] ASUS TUF Gaming A16 FA608UM: working backlight device
 differs between MUX modes
Thread-Index:
 AQHde6JUor2pzzw0bk6vTAdpIU+OBbc9kZMAgAAYzQCAADA4gIAA68eygABQ2wCAAETHuoAABKiAgAA1ITeAAHizgIAMTyP/
Date: Fri, 4 Dec 2026 04:59:53 +0000
Message-ID:
 <DSVPR12MB664020DD633E4E2333D22C35C5BC4A2@DSVPR12MB664020.namprd12.prod.outlook.com>
References:
 <CAMnz_-Dgg2eCgZxcCaGuKPV=3-kCfg7ajd9w=vs2fGL-Cb6hvw@mail.gmail.com>
 <f1b7d729-771a-4fba-89c0-996a8a168126@linux.dev>
 <ce46d69f-2a3e-45fe-abe2-f643f683d09f@gmx.de>
 <CAMnz_-Dztuj3CRsxcVnfe2=OCB3tTJzK6Lu7-AKfkbuqn5N-UQ@mail.gmail.com>
 <DSVPR12MB66402023AE5250384B26515942BC432@DSVPR12MB664020.namprd12.prod.outlook.com>
 <CAMnz_-C02J6CznPD68GgWCPCWEDSGsq6hoC+AJhsZjw39H+hhQ@mail.gmail.com>
 <DSVPR12MB66402044074D6A8B1EDC584825BC432@DSVPR12MB664020.namprd12.prod.outlook.com>
 <94785b4d-c807-4465-84a1-25ae317df4b8@linux.dev>
 <20A82893-B458-43A0-A3B9-0C090BAF7F00@nvidia.com>
 <CAMnz_-Bah1bg9mR-t+oTnDVMXBwwm9n3GJ3cPB=q-X2y+_=YUQ@mail.gmail.com>
In-Reply-To:
 <CAMnz_-Bah1bg9mR-t+oTnDVMXBwwm9n3GJ3cPB=q-X2y+_=YUQ@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DSVPR12MB664020:EE_|LV0PR12MB999067:EE_
x-ms-office365-filtering-correlation-id: 497f982c-691c-4fcb-5d52-08df51c36f2b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|6049299003|366016|23010399003|4143699003|11063799006|5023799004|261009223027099003|4053099003|22082099003|18002099003|261028144727099003|261022075727099003|56012099006|261026121527099003|261102123227099003|10067099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 ExPpVV29va0cbLWUbJEw3sHhMAHSmgHZDWD9Oe08P6LTMYZEbgXb7D4Ns5JY25P1VaJnp3PLMnoSUbgAWlpepWzraT8wRctBqhMdQDDT2fnFHKy7ozbY+KRSG2JX6OyeQVYxdhTmYXDuocBxp/60noJpYfLF2zjUqXpXdzcOVZkDaNPJc8KGw9ZvEHaJEDiAjbVnHHeE2T6ABq+RFJVXCWLIkeYhKydpDMjelns19hfW0l6PkBpxeRS379ALHu793MbyK9EDrg4khhhJGBPIRd+cCMu6bpZ3ptUjIlrZ02r3g8xDxwxO4qpJDsO2nqQSInSTeYm4CMq9HFqvvEflrCHAdV8UzUjlJyaVjbY2KJ3RNEJDufX5TSNV7/M3/7HYWKdG7HkK/yzVCaX+WSHtLXesHobzuCvamOaTuHYYYW2pW7Q4SpBSkfZQKkbdhbQCvWMS3ItLwPy52WNJKPIp3Fajkvpp8rE2bd3eN/Wexw0+1bszLZ+QLkbYUGrudVGhhpFOgKtTVgMjmp4Fw53+XIZWrvhAoK/8WIY1yzx7K0YT4MDCN9KV/Tt7Dy5DhY9BMkoNglgMw57ccwwYbSEO692vAVVOUaDujBGLmwGCkWnvYEiKCMiUZw34AOfW+IouoDHj97KRtTrvRfMx78MSoQTyp3G7ri4wBLodPx3oO1caBJ1IY18JyxChmm56hL4XzymZQU/USwnBGs5EG/9W3/PaudlPgMXTl6/ays5iVbc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB664020.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(6049299003)(366016)(23010399003)(4143699003)(11063799006)(5023799004)(261009223027099003)(4053099003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(56012099006)(261026121527099003)(261102123227099003)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?W+k9YMwOqNXoIfAIh3JzbLmnEsxmDbJBoCvd4+MwaggUhRwGmZwp2T6hkB?=
 =?iso-8859-1?Q?dptjdqL4d5lc/t7BYRPDZuDpSdBYpUNQPqlGh0mC6CAHIAo1b12nj8qKOR?=
 =?iso-8859-1?Q?Ah+4gB0Tf+bNQcIuDZxEPXDtuvTLRVU2ZbWit5QJkebvSVNQm4x8Py0DTT?=
 =?iso-8859-1?Q?1fTQh0Pw9JlrmARYVLnTt+zej0zIXEP5qpNFCtd8Y92ATruqDd1lMh1kKu?=
 =?iso-8859-1?Q?IPmUw87wC8VHaP5I8lh5aa3LHY4WwP1Ob+FSYNTnNlwjLdIELqtz42IZEx?=
 =?iso-8859-1?Q?exdWVmyW/dlQAHNlrmUaCZ2mO3P2xb0Fe9qjUX0UxBl7VkIPZs0o/Y0lnA?=
 =?iso-8859-1?Q?YR3mpbNRJmCbldFKCyHp9gob1pv7tehpi7G/5HhSM4IBBtonordmDm2ikt?=
 =?iso-8859-1?Q?9zqHFCeRkLgu6aWShcRHpIXM1+mfV2cl+Pi3MYejuIrzH1FlXy1ZG2edys?=
 =?iso-8859-1?Q?mlttYwIp/RUXX/MTG2zZ2OUb0p+7toeSZTIx+YMjWpDWbnc7JAZWma/3/n?=
 =?iso-8859-1?Q?9wKqpbQ9KjIoS4qLuNewO0wRjJH2l7ypcgttkpx8+f4da6sAl6xLduoHao?=
 =?iso-8859-1?Q?cM0JhzVf3GmxmfwcJL4WAuy79SHEZCFEcLzEiYVcaIWbcDHbakId2mMNtU?=
 =?iso-8859-1?Q?oPj2wDGmQfcwpm5Vqv9xQWPgrAM9bt6vUbkFitgSFwAKCEAyOYkvhLdJrG?=
 =?iso-8859-1?Q?lHUaBbv6pPr18HMP0zqE+RV2sh3tORfxNsQUPd6JR+NdNMyTyvV5pVBKvS?=
 =?iso-8859-1?Q?W/dR3BsW0zeuxMzXU9DpImcgA/5eXuqxShxtOiDuc0nWSpZ/EJdf3H9JBQ?=
 =?iso-8859-1?Q?NnZ+g5UoxYJAoE5i9NVldwtnBfmtfCeZYEqScS0T1qwKhz2aNES7i3iUDr?=
 =?iso-8859-1?Q?4NmRIN/A8D2ID6WUqJ/CXQLvr4P4vcr7Ga/LlgnAwU8OclwQayxmm9xHnm?=
 =?iso-8859-1?Q?frW+QJYJ6dh/wTkQy3H/E0gTbFlpKsXClZXSGyxQmus4HBTD/zbgqjmpl9?=
 =?iso-8859-1?Q?aFmvPM9Bit0jUtVpHHmMqyfjxp61JmIwFtT4IZuCsa9Z42Wcug3xJC1DWD?=
 =?iso-8859-1?Q?nKyGm1SipA1TujAMN1RkH8tmAlPRDGVkaCXgsRqyz1VIrYmZKrqbVAXAG1?=
 =?iso-8859-1?Q?1wqEXoZnAwqj18V2OwWAQGOdx/ES4nrEq18Bub0kWteUvsiSqHpg1uYaxv?=
 =?iso-8859-1?Q?IENFr38/4iD5mX8zVxJQYIBRD67Ex7L7bmfw2LrApInOQPJOBr7xXV4sV/?=
 =?iso-8859-1?Q?XL8oUdCloW5O8PFkQCSlN59rm6NI+OYsdc693w0EUWIgT4G5VS2rpmGZPC?=
 =?iso-8859-1?Q?kkkqsklqztUvtEUG5Ve/VGh0fUFMnVH/+9kp+cPuApQT2bSMkHCBpXhNTT?=
 =?iso-8859-1?Q?EgtQ5N4h2DtC2pBF46ffPOPLM+538FmMlD8Yt0ZlDT05BXHalVGxXRm1MO?=
 =?iso-8859-1?Q?VPuxns05uRMIPzC+QPKyM4emzFlZYFuSeN47p2H0i747TmM8v/a9ULLd/s?=
 =?iso-8859-1?Q?gFaAC52SPEFwI4MhwCp0Z3HazsRGozM8pTebJPgrA5yNL5lq+YRUZBwm1z?=
 =?iso-8859-1?Q?X8ybbEWbNyOObsJpQ8VuhjcK1JT8F5np6TOI+6dn3VwEjZlymqpRvFWDbo?=
 =?iso-8859-1?Q?LCjDABC+5kcdkrQbeJUkC3BSvTuhJ/+9dhMEt/bnG/Vd9eb3pwkVQ+aJnS?=
 =?iso-8859-1?Q?U8+8v0SDCwpz/hoEw/Ol2f9rr93HNBI3IcLNcaNB+igaYEVNOxVKzrIMxN?=
 =?iso-8859-1?Q?iSz2FEdkohSJuOOFAmbaC053GCJgZ1myRQbNMv3w4fhBhYDOIRNekXFOKv?=
 =?iso-8859-1?Q?xhI12xuY1Q=3D=3D?=
Content-Type: multipart/mixed;
	boundary="_002_DSVPR12MB664020DD633E4E2333D22C35C5BC4A2DSVPR12MB664020_"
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 497f982c-691c-4fcb-5d52-08df51c36f2b
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 04:59:53.5384
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: G2ynOX/NCx1HwAx+9xQOn/DrDepJjGFI3CShoNm7RW4Wi5Ox1zc+ziSG8zEo3GpC+334xlpL4Qa0HfDp1KlQSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB999067

--_002_DSVPR12MB664020DD633E4E2333D22C35C5BC4A2DSVPR12MB664020_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 09:48:17AM +0100, Riccardo Zangh=ED wrote:=0A=
> On Wed, Nov 25, 2026 at 23:14, Daniel Dadap <ddadap@nvidia.com> wrote:=0A=
> > You could also try patching the kernel instead, maybe with something=0A=
> > along these lines [...]=0A=
> =0A=
> Hi Daniel,=0A=
> =0A=
> I tested your kernel patch (the later version using=0A=
> acpi_evaluate_integer), with these DMI matches filled in:=0A=
> =0A=
>   DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),=0A=
>   DMI_MATCH(DMI_PRODUCT_NAME, "ASUS TUF Gaming A16 FA608UM_FA608UM"),=0A=
> =0A=
> Kernel: 7.3.6-1-cachyos-a16test (CachyOS tree plus this patch),=0A=
> no acpi_backlight parameter in the command line.=0A=
> =0A=
> dGPU (gpu_mux_mode =3D 0, G40C byte 0x07):=0A=
>   /sys/class/backlight: nvidia_0 (raw, max 100)=0A=
>   brightness control works, no "Unable to read" warning=0A=
> =0A=
> Integrated (gpu_mux_mode =3D 1, G40C byte 0x4a):=0A=
>   /sys/class/backlight: nvidia_wmi_ec_backlight (firmware, max 200)=0A=
>   brightness control works=0A=
> =0A=
> Hybrid (gpu_mux_mode =3D 1, G40C byte 0x4a):=0A=
>   /sys/class/backlight: nvidia_wmi_ec_backlight (firmware, max 200)=0A=
>   brightness control works=0A=
>   dmesg still has "ACPI reported no NVIDIA native backlight=0A=
>   available; attempting to use ACPI backlight." and two=0A=
>   "Unable to read EDID for display device DP-0" warnings=0A=
> =0A=
> Happy to test an updated version.=0A=
=0A=
Thanks for testing. The reporter of launchpad bug #2134615, which you had=
=0A=
linked to, confirmed that the ACPI tables of the FA608WI model appear to=0A=
contain the same bug as the one observed in your FA608UM. So I've changed=
=0A=
the DMI_PRODUCT_NAME string to "ASUS TUF Gaming A16 FA608", which should=0A=
match both of those models, as well as the other four FA608 models listed=
=0A=
on the ASUS website:=0A=
=0A=
https://www.asus.com/us/laptops/for-gaming/tuf-gaming/asus-tuf-gaming-a16-2=
024-fa608/techspec/=0A=
https://www.asus.com/us/laptops/for-gaming/tuf-gaming/asus-tuf-gaming-a16-2=
025/techspec/=0A=
=0A=
I've attached an updated version of the patch. I'll wait another couple of=
=0A=
days to see if the reporter on the launchpad bug has a chance to test on=0A=
FA608WI as well.=0A=
=0A=
> =0A=
> If this becomes a formal patch, I'd be happy to have a Tested-by (and=0A=
> Reported-by, if appropriate) tag with the name and address I used on=0A=
> this thread. This is my first kernel contribution (I'm 17, if that=0A=
> matters :) ), so I'd appreciate it!=0A=
> =0A=
> Thanks,=0A=
> Riccardo=

--_002_DSVPR12MB664020DD633E4E2333D22C35C5BC4A2DSVPR12MB664020_
Content-Type: application/octet-stream;
	name="0001-ACPI-video-Add-quirk-for-improper-dynamic-backlight-.patch"
Content-Description:
 0001-ACPI-video-Add-quirk-for-improper-dynamic-backlight-.patch
Content-Disposition: attachment;
	filename="0001-ACPI-video-Add-quirk-for-improper-dynamic-backlight-.patch";
	size=4180; creation-date="Fri, 04 Dec 2026 04:57:59 GMT";
	modification-date="Fri, 04 Dec 2026 04:57:59 GMT"
Content-Transfer-Encoding: base64

RnJvbSA3MzRiMDcwOGUzZDgxNjQ5OGFjZmI4YTY5MGE2YzlmMDY5NzcwNTRhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBEYW5pZWwgRGFkYXAgPGRkYWRhcEBudmlkaWEuY29tPgpEYXRl
OiBXZWQsIDI1IE5vdiAyMDI2IDE2OjUwOjQ3IC0wNjAwClN1YmplY3Q6IFtQQVRDSF0gQUNQSTog
dmlkZW86IEFkZCBxdWlyayBmb3IgaW1wcm9wZXIgZHluYW1pYyBiYWNrbGlnaHQgc291cmNlCiBy
ZXBvcnRpbmcKTUlNRS1WZXJzaW9uOiAxLjAKQ29udGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFy
c2V0PVVURi04CkNvbnRlbnQtVHJhbnNmZXItRW5jb2Rpbmc6IDhiaXQKClNvbWUgbm90ZWJvb2tz
LCBzdWNoIGFzIHRoZSBBU1VTIFRVRiBHYW1pbmcgQTE2LCByZXF1aXJlIGEgZGlmZmVyZW50CmJh
Y2tsaWdodCBzb3VyY2UgZGVwZW5kaW5nIG9uIEdQVSBtb2RlIChlLmcuIGlHUFUvSHlicmlkIHZz
IGRHUFUtb25seSksCmJ1dCBpbmNvcnJlY3RseSByZXF1ZXN0IHRoZSBzYW1lIGJhY2tsaWdodCBz
b3VyY2UgcmVnYXJkbGVzcyBvZiB0aGUKY3VycmVudCBHUFUgbW9kZS4gQXMgYSByZXN1bHQsIHRo
ZSBiYWNrbGlnaHQgY29udHJvbCBvbmx5IHdvcmtzIHdoZW4KdGhlIEdQVSBtb2RlIGhhcHBlbnMg
dG8gYWxpZ24gd2l0aCB0aGUgcmVwb3J0ZWQgYmFja2xpZ2h0IGhhbmRsZXIuCgpJbnNwZWN0aW9u
IG9mIHRoZSBBQ1BJIHRhYmxlcyBmb3IgYW4gYWZmZWN0ZWQgc3lzdGVtIHJldmVhbGVkIHRoYXQg
dGhlCmltcGxlbWVudGF0aW9uIG9mIHRoZSBXTUktd3JhcHBlZCBBQ1BJIG1ldGhvZCBmb3IgcmVw
b3J0aW5nIHRoZSBhY3RpdmUKYmFja2xpZ2h0IGhhbmRsZXIgaGFkIGEgY29uZGl0aW9uYWwgd2hp
Y2ggdGVzdGVkIHRoZSB2YWx1ZSBvZiBhbiBFQwpyZWdpc3RlciBtYXBwZWQgdG8gYSBuYW1lZCBB
Q1BJIGZpZWxkLCBidXQgcmV0dXJuZWQgdGhlIHNhbWUgYmFja2xpZ2h0CmhhbmRsZXIgSUQgcmVn
YXJkbGVzcyBvZiB0aGUgb3V0Y29tZSBvZiB0aGF0IGNvbmRpdGlvbmFsLiBFeHBlcmltZW50cyBv
bgp0aGUgc2FtZSBzeXN0ZW0gcmV2ZWFsZWQgdGhhdCB0aGUgdmFsdWUgc3RvcmVkIGF0IHRoYXQg
ZmllbGQgY29ycmVsYXRlZAp3aXRoIHRoZSBHUFUgbW9kZSwgc3Ryb25nbHkgc3VwcG9ydGluZyBh
IGh5cG90aGVzaXMgdGhhdCB0aGUgZmllbGQgd2FzCm1lYW50IHRvIHJlZmxlY3QgdGhlIGN1cnJl
bnQgR1BVIG1vZGUsIHRvIGhlbHAgc2VsZWN0IHRoZSBjb3JyZWN0IEdQVQptb2RlIGRlcGVuZGVu
dCBiYWNrbGlnaHQgaGFuZGxlci4KCkFkZCBhIG5ldyBxdWlyayBoYW5kbGVyIGNhbGxiYWNrIHRo
YXQgY2FuIGV2YWx1YXRlIGEgbmFtZWQgQUNQSSBmaWVsZCwKYW5kIHRoZW4gc2VsZWN0IGEgZGlm
ZmVyZW50IGJhY2tsaWdodCBoYW5kbGVyIGJhc2VkIG9uIHRoZSB0cnV0aGluZXNzIG9mCnRoZSBm
aWVsZCdzIGV2YWx1YXRlZCB2YWx1ZSwgYW5kIHBsdW1iIHRoaXMgcXVpcmsgaGFuZGxlciB1cCBp
biB0aGUgRE1JCnF1aXJrcyB0YWJsZSBmb3IgdGhlIGFmZmVjdGVkIG5vdGVib29rIG1vZGVsLiBU
aGlzIGFsbG93cyB0aGUgY29ycmVjdApiYWNrbGlnaHQgaGFuZGxlciB0byBiZSBzZWxlY3RlZCBy
ZWdhcmRsZXNzIG9mIEdQVSBvcGVyYXRpb24gbW9kZS4KClJlcG9ydGVkLWJ5OiBSaWNjYXJkbyBa
YW5naMOtIDxyaWNjYXJkby56LmRldkBnbWFpbC5jb20+CkNsb3NlczogaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvbGludXgtYWNwaS9DQU1uel8tRGdnMmVDZ1p4Y0NhR3VLUFY9My1rQ2ZnN2FqZDl3
PXZzMmZHTC1DYjZodndAbWFpbC5nbWFpbC5jb20vClRlc3RlZC1ieTogUmljY2FyZG8gWmFuZ2jD
rSA8cmljY2FyZG8uei5kZXZAZ21haWwuY29tPgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgRGFkYXAg
PGRkYWRhcEBudmlkaWEuY29tPgotLS0KIGRyaXZlcnMvYWNwaS92aWRlb19kZXRlY3QuYyB8IDUy
ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA1
MiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9hY3BpL3ZpZGVvX2RldGVjdC5j
IGIvZHJpdmVycy9hY3BpL3ZpZGVvX2RldGVjdC5jCmluZGV4IDIwNTBiOGZmNTM4NC4uMmM0Zjk0
YmZhZTYyIDEwMDY0NAotLS0gYS9kcml2ZXJzL2FjcGkvdmlkZW9fZGV0ZWN0LmMKKysrIGIvZHJp
dmVycy9hY3BpL3ZpZGVvX2RldGVjdC5jCkBAIC0xMzEsNiArMTMxLDQ0IEBAIHN0YXRpYyBpbnQg
dmlkZW9fZGV0ZWN0X3BvcnRlZ2VfcjEwMChjb25zdCBzdHJ1Y3QgZG1pX3N5c3RlbV9pZCAqZCkK
IAlyZXR1cm4gMDsKIH0KIAorCisvKgorICogSGFuZGxlIGNhc2VzIHdoZXJlIHRoZSBjb3JyZWN0
IGRyaXZlciBkZXBlbmRzIG9uIHJ1bnRpbWUgc3RhdGUgdGhhdCBjYW4gYmUKKyAqIGxvb2tlZCB1
cCB2aWEgYSBuYW1lZCBBQ1BJIGZpZWxkCisgKi8KK3N0cnVjdCB2aWRlb19kZXRlY3RfcnVudGlt
ZV9kZXBlbmRlbnRfZGF0YSB7CisJYWNwaV9zdHJpbmcgYWNwaV9wYXRoOworCWVudW0gYWNwaV9i
YWNrbGlnaHRfdHlwZSBiYWNrbGlnaHRfdHlwZV9pZl90cnVlOworCWVudW0gYWNwaV9iYWNrbGln
aHRfdHlwZSBiYWNrbGlnaHRfdHlwZV9pZl9mYWxzZTsKK307CisKK3N0YXRpYyBzdHJ1Y3Qgdmlk
ZW9fZGV0ZWN0X3J1bnRpbWVfZGVwZW5kZW50X2RhdGEgYXN1c19mYTYwOF9kbWlfZHJ2ZGF0YSA9
IHsKKwkuYWNwaV9wYXRoID0gIlxcX1NCLlBDSTAuU0JSRy5FQzAuRzQwQyIsCisJLmJhY2tsaWdo
dF90eXBlX2lmX3RydWUgPSBhY3BpX2JhY2tsaWdodF9uYXRpdmUsCisJLmJhY2tsaWdodF90eXBl
X2lmX2ZhbHNlID0gYWNwaV9iYWNrbGlnaHRfbnZpZGlhX3dtaV9lYywKK307CisKK3N0YXRpYyBp
bnQgdmlkZW9fZGV0ZWN0X3J1bnRpbWVfZGVwZW5kZW50KGNvbnN0IHN0cnVjdCBkbWlfc3lzdGVt
X2lkICpkKQoreworCWNvbnN0IHN0cnVjdCB2aWRlb19kZXRlY3RfcnVudGltZV9kZXBlbmRlbnRf
ZGF0YSAqZGF0YSA9IGQtPmRyaXZlcl9kYXRhOworCXVuc2lnbmVkIGxvbmcgbG9uZyB2YWw7CisJ
YWNwaV9zdGF0dXMgc3RhdHVzOworCisJc3RhdHVzID0gYWNwaV9ldmFsdWF0ZV9pbnRlZ2VyKE5V
TEwsIGRhdGEtPmFjcGlfcGF0aCwgTlVMTCwgJnZhbCk7CisJaWYgKEFDUElfRkFJTFVSRShzdGF0
dXMpKSB7CisJCXByX3dhcm4oIlVuYWJsZSB0byByZWFkICVzICglcyk7IHNraXBwaW5nIHZpZGVv
IGRldGVjdCBxdWlya1xuIiwKKwkJCWRhdGEtPmFjcGlfcGF0aCwgYWNwaV9mb3JtYXRfZXhjZXB0
aW9uKHN0YXR1cykpOworCQlyZXR1cm4gMDsKKwl9CisKKwlpZiAodmFsKQorCQlhY3BpX2JhY2ts
aWdodF9kbWkgPSBkYXRhLT5iYWNrbGlnaHRfdHlwZV9pZl90cnVlOworCWVsc2UKKwkJYWNwaV9i
YWNrbGlnaHRfZG1pID0gZGF0YS0+YmFja2xpZ2h0X3R5cGVfaWZfZmFsc2U7CisKKwlyZXR1cm4g
MDsKK30KKwogc3RhdGljIGNvbnN0IHN0cnVjdCBkbWlfc3lzdGVtX2lkIHZpZGVvX2RldGVjdF9k
bWlfdGFibGVbXSA9IHsKIAkvKgogCSAqIE1vZGVscyB3aGljaCBzaG91bGQgdXNlIHRoZSB2ZW5k
b3IgYmFja2xpZ2h0IGludGVyZmFjZSwKQEAgLTk4Niw2ICsxMDI0LDIwIEBAIHN0YXRpYyBjb25z
dCBzdHJ1Y3QgZG1pX3N5c3RlbV9pZCB2aWRlb19kZXRlY3RfZG1pX3RhYmxlW10gPSB7CiAJCURN
SV9NQVRDSChETUlfUFJPRFVDVF9OQU1FLCAiTWlwYWQyIiksCiAJCX0sCiAJfSwKKworCS8qCisJ
ICogQVNVUyBUVUYgR2FtaW5nIEExNiBGQTYwOCBtb2RlbHMgaGF2ZSBiZWVuIG9ic2VydmVkIHRv
IHJlcXVpcmUgZGlmZmVyZW50CisJICogYmFja2xpZ2h0IGNvbnRyb2wgZGV2aWNlcyBiYXNlZCBv
biB0aGUgR1BVIG1vZGUsIGJ1dCByZXF1ZXN0IHRoZSBXTUkgRUMKKwkgKiBkcml2ZXIgcmVnYXJk
bGVzcyBvZiB3aGljaCBHUFUgbW9kZSBpcyBzZWxlY3RlZC4KKwkgKi8KKwl7CisJIC5jYWxsYmFj
ayA9IHZpZGVvX2RldGVjdF9ydW50aW1lX2RlcGVuZGVudCwKKwkgLm1hdGNoZXMgPSB7CisJCURN
SV9NQVRDSChETUlfU1lTX1ZFTkRPUiwgIkFTVVNUZUsgQ09NUFVURVIgSU5DLiIpLAorCQlETUlf
TUFUQ0goRE1JX1BST0RVQ1RfTkFNRSwgIkFTVVMgVFVGIEdhbWluZyBBMTYgRkE2MDgiKSwKKwkJ
fSwKKwkgLmRyaXZlcl9kYXRhID0gJmFzdXNfZmE2MDhfZG1pX2RydmRhdGEsCisJfSwKIAl7IH0s
CiB9OwogCi0tIAoyLjU1LjAKCg==

--_002_DSVPR12MB664020DD633E4E2333D22C35C5BC4A2DSVPR12MB664020_--
