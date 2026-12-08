Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696644;
	b=l9F6QfHTIavyUcRXh+Cbt0sq9YoaB59Abd8Y/RhVT5xl2sLNdi4vE6gNhB/4LxeAq9XW
	 0Bl3E8/wEE2zDL3mcT51eHvtOGDrWbufpX1qa7vG+NKk07rR7ACGRmcyWj8R8DPGxzR85
	 C5Erv4uU1G+MUA0G0horvCQZ2t1wCjzb+QCBRmdSLpXw+leca3qYpllnz4pq5Dmikyxbg
	 aeiwsvoopEJtBXFYv5KXo+ws3TmoLtN2WvcnruDEpzJQJzC7aHtE9+t7U072RuSQOVHyS
	 0YhN+e9r71sGwtrFh3IFbzD5aMmYHpvp1Dfb4cV/j1b75CJEQn0UdhD4hQRo2lgshbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696644;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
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
	bh=e5NtdYVKkTg2u0PsHB3qTXYxa8LhLAfB/dg9JG5DpZw=;
	b=j95tleFXInjL8/jPoisCMJ3WNoJT0eE8V45FXfdDXPgXDY9ulzqc2QfA7lwkHZKZOohV
	 /Ii7OnXidkpb+ZpMvVaUEzqzO5ZSAuP0tOyJSjmVbrGx3LMWoi2givB5Qh77lUIHtk42+
	 khwWSS+lNEO9Tr/+jj25E0d9lzW3wYfA8RdXPh9QZEyFqb9THWISD2Rk62NvoUD4Av17E
	 MRyFmPXMn0bRw/8ubyFJnhF7ysCUqUTQ5AX6PU238faLplbiyp7Ca5F3wBoaEswtu+EeF
	 aZnNhucKJoBPUccb4ijNP+Xle/sPpeFQrzUMit/iJqkUdC8+RN9hiUZ+D/6XQlmEmMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TotXnjJX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.22
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011022.outbound.protection.outlook.com [52.101.57.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD053606A32F;
	Tue,  8 Dec 2026 02:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD053606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TotXnjJX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ydfIzkd6td2+pFbo1qFeALIbN22bn3TipP+Lh3JOE3aHAh57D59SN3cFCGGdn/DE83xcu0T0W7GcFyupozPylUF5uXcaZXa3FtUJV94UOvGHyb8wxbleB1El7IWB7CIAkLMqNtOSWsuJbHWHl4GyTzbhVjjIEjgk6RdVStPaWHYMY9yhNXSLgf1ltoXwVfwC8kpk4BN9STj+rKH744azfmqzYDLOeHL+L4jpv1IhFfIPy+dsph/jtIvxVAzx1zlie3WGQBTxww3t4JK5Jv/rhuRfq+iwlkSPNZy55tDRR/ACESsl/+m9TwOfikBeN3TNlTu5V8QouruSYVl3IshkGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e5NtdYVKkTg2u0PsHB3qTXYxa8LhLAfB/dg9JG5DpZw=;
 b=bSlJz3OsEBnl0tZHTYpHcM8ffLVy1Ank8wzIJu5+Ixnhug7LWXaDf4dl/8NKGC7cV2fxL1t7gHwZvOKBirDyqBOqKzjUIcHRDDJ5ntEKspJ3dbz0vw23LVbhPk9CEvR076tiVAnfFXk0m/YwhBcNRYggpKCOn7xCkjh1t/755ThyC6ZRJKpKPC8khDRSkhCi1zubGqTHWDEq515uIcfeJg6JBWZipsg4h8CT1ftzLvaT6hyM0taZB2Zd5tEwt6ANPss9+uDFPxnnORwNXswYFI9f5Y40SOvn4Y736fq/iqgXgCYBZ9tt9qLn4P5Xvq5m71NhboHW/+99ZV33ZRijaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e5NtdYVKkTg2u0PsHB3qTXYxa8LhLAfB/dg9JG5DpZw=;
 b=TotXnjJX6Qltjx9xMbQr8/Zq256xL6/Cqt4fI01/OlXZv1s83EyM4bzyOuKjGxfV/3GyQO1WIiKbhFG58LJI8syszG1NOfpzXnEZvNHYMW2vlUKVPbIQ4v2pSXOL1gSoUTD7uY7O8GZKYyJwSt8VQ5kdTb/fuhBonCyiFJacriarhBl4xf6qFjUo/E6tdmNYcZUzan7reQXmjoqWso/BxbxtZSNe5pG0sEdiym2HU4UViFB3bdbG6xQw0ltrZqovb9nh/9J+md3R/2DzZRbeM326q7+sxsbdLZUHg1izhwwt42rsFpdzIPBB5I2fa/yf4V2NcZJvpq4OjdrnVvHXTQ==
Received: from CY8PR12MB7290.namprd12.prod.outlook.com (2603:10b6:930:55::13)
 by LV8PR12MB9419.namprd12.prod.outlook.com (2603:10b6:408:206::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Tue, 8 Dec
 2026 02:23:59 +0000
Received: from CY8PR12MB7290.namprd12.prod.outlook.com
 ([fe80::a8ce:7b9b:3e72:d1cc]) by CY8PR12MB7290.namprd12.prod.outlook.com
 ([fe80::a8ce:7b9b:3e72:d1cc%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 02:23:59 +0000
From: "Qiuxu (Leo) Zhuo" <qzhuo@nvidia.com>
To: Lee Jones <lee@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, "Rafael J.
 Wysocki" <rafael@kernel.org>, Hanjun Guo <guohanjun@huawei.com>, Shuai Xue
	<xueshuai@linux.alibaba.com>, Ying Huang <huang.ying.caritas@gmail.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH 01/14] efi/cper, EDAC/ghes: Pass remaining buffer size to
 cper_dimm_err_location()
Thread-Topic: [PATCH 01/14] efi/cper, EDAC/ghes: Pass remaining buffer size to
 cper_dimm_err_location()
Thread-Index: AQHdhn/aXVC36wx9c0q7B9A+gi5Ur7dSaQqg
Date: Tue, 8 Dec 2026 02:23:59 +0000
Message-ID:
 <CY8PR12MB7290B722FE0AB467F8F8B50BD1562@CY8PR12MB7290.namprd12.prod.outlook.com>
References: <20261207191843.1919506-1-lee@kernel.org>
 <20261207191843.1919506-2-lee@kernel.org>
In-Reply-To: <20261207191843.1919506-2-lee@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY8PR12MB7290:EE_|LV8PR12MB9419:EE_
x-ms-office365-filtering-correlation-id: 9c7a2f37-9663-4c6d-98b0-08df54d2512e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|38070700021|18002099003|921020|22082099003|56012099006|261028144727099003|261021121427099003|261102123227099003|261026140227099003|10067099003|261022105027099003|261009223027099003|11063799006|6133799003|4143699003;
x-microsoft-antispam-message-info:
 N4jzDxsMzV3yzrI4F+nQvaoAZLwxWAbTliggkN7FaplWtEA+D6fHs43+dCXoEKyz7f4Q7BHcEEjwsH5+yeiLE++MTnjUhHqqbQh5PKBJewCZUxMFPZcOV2I3Djxs71LXDH05EaMOKxQV8PKX6ifgxr9XILzQ8HNxb42d/8vsOVwAtvzeFJ9/pJ9A5KGchYlnvRdNu6unptvkHitq+9ZFTXnl7a+nm5+TGanYablUk9Z5nsz/zyUG9w+odU36TQ0+k5sTwlhkJ27VJdpzjlgoWN4JkoFbyu4X2mhM9NSLr/DR7gwQ6NoTf+VLKiKEa5B0p19xdGDg4vtrouhIUHxGTrHD01Jv58PiR1E+GZKKoGpBwXJI8DRKsV5ARv6Ho42s9A6teQ7iowY/qykCVrKRP+w/dMTCAO7N4VLfpXnea1onv1SpmO/k/+9cLCGk3znp5e9el6pS+w1+bxthGiZHeFoOqMgH0vT8H+b5Gn6zeMr9qYUJd0vG21TidJByN7Lg2jlcLQWthL5+RryPJoi0O6GHI7Sz896SoQJzXmmv8/4Cf6Id7xxnvvLSgg8QIRgSgEP103uIieClv1ZF0cUgF+Teg33lADrzAlJg+zP5SCTdnrxlSXu3N4xoP1KH0XCYhGp5s4fQnkHtsAnnowc+eljkJw+PINY4mfoMN+z04oJogoLEcckCnruUvDYCO4G90+A2r+imq1YVARPJnWM5bEXg4PFltF93Ifevhsc3CgCxli8NDijauUa3+gpxAylz
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR12MB7290.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(38070700021)(18002099003)(921020)(22082099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(10067099003)(261022105027099003)(261009223027099003)(11063799006)(6133799003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?CPjdpNOTDfbaP3AqX3c1YPsNpqlaw35RTube3uwoTHp+rH8B5IJHjM1YiAUx?=
 =?us-ascii?Q?/NdRgKbdD0Ep4ZLPPkFjT/xn0J4ywLV/Po4Mn5xa9HJRzKJik1cjmJX4Y91b?=
 =?us-ascii?Q?d9CPaFIIMlHAydiRwoBEX+ZKJLhvt12wg8FZfsiL+FHavUA0kcDwcs1Xeuay?=
 =?us-ascii?Q?C3WUf8cTitioSfHaqC5cEGrsGzrWUOhSJn7aTYjpcpD1pqx4eAwWW+dT9voT?=
 =?us-ascii?Q?GIARb1/CzeMEXIw+rY2jRb9PK47ZX71AWrxxTvCrxBqy3ZjdIzhd6x/G46iW?=
 =?us-ascii?Q?s6Z3jeMzgc2dxuidOQqt+dxIsSpYCtljb/CPhTLgCCJ+UzTPZB3ehOSMNrdl?=
 =?us-ascii?Q?e2RefImJYsZ2cGIxAhLDjX7FSDp551WCkX+BOETIN2GjmxxlDzlntwIZyu4d?=
 =?us-ascii?Q?ARe3lSayNjzHGp9Fx56O8Zg9kNnoCYWFlGlQBdfvWQNf+0bnDHAXz9bGYCCJ?=
 =?us-ascii?Q?cIYOOtFpIK9XA+S7K8kWFQgUMmda1u83N5/+eC52jsgLmTOkHLnjLM6wTfVA?=
 =?us-ascii?Q?2cqEUIn/kFPSeXX7mPJFqDs+FhWToA4v9Ohs+OXbKKcEv9Qrfwo+iUcyC8Jw?=
 =?us-ascii?Q?jsB98KcSsrqVPlRxeXrZyI9QqqA8TjCnWnF1dXC5/LEB+KcCrDSrPYnTcG6v?=
 =?us-ascii?Q?XfLTM9wMpYPenMnzcj3T+QWujZoWmmj7qhVFKzituLfI8AVQ2eyN6zVWl07Y?=
 =?us-ascii?Q?Z4Sy1xOi/PJqGUFHYkde3rXNR4qqRGGch1Ec06tRfk6USFjNrVOh4ihDoggv?=
 =?us-ascii?Q?BG2oLpd5xIXME0wwptggpdXywirvZR5g9EVJSnNyuzvnyjGc89yB3C+goiU8?=
 =?us-ascii?Q?v2/wZsRUX8GunAlffsMkgFMUI9MO4P702TsZJz/Sb2fSBkgyZylLTuAcrxjO?=
 =?us-ascii?Q?vJtIcRzHpRvaywUYkXKjD2InjGH5hzzSVLloK6BiV8G0XDaoBn8vTLkGoMi2?=
 =?us-ascii?Q?2y7Roy2XA17ymJc/qr9tOqZvNY4b/17HDDkHluU4lFdWjliaNH+o9b1rCpNo?=
 =?us-ascii?Q?WS60X/r7AyhWlFZYiCVgbZBUjhendZBt0Z+S2H6lTlG7plXV1DCJ+kQQqyAj?=
 =?us-ascii?Q?FbrBel1PFd4+GW7qjuii4qbo/a75KElxcqAdKePaQYkG7fG68ZaL/hMqE4Dv?=
 =?us-ascii?Q?e8zG3+Fu0ea/ehKSoqTq4wDJHSH/+PKtbJqzXwUUKut7eCEaId8hStN4Zo0u?=
 =?us-ascii?Q?AWFL6Z3yXVnd1fi0New6XiiqVtyNMhoaN5VMihlfSkW0I/56INS5Fy4G33dd?=
 =?us-ascii?Q?e4IMyawtUnMDRqC3KPKcGFTSAfri0N/NCDPdPCmW5jLDVfptFoCPG081YO6J?=
 =?us-ascii?Q?ev190Q7/sMrJUbjyqlDlSJPild0dKeXyClhfIwBWRDzOivVkKEwrgrXlO0C9?=
 =?us-ascii?Q?7HItRZ0hxqabad0bKyUATjsCA/1IjNXMgH5ZJ3qrNuf3LyeKFZP9y6cXRUXd?=
 =?us-ascii?Q?lo0s+YXnaqA2hgPER14d+B9JEbdzsuzsNFlCq0W/ptMGFBGBpLfCFYTMu91S?=
 =?us-ascii?Q?mOuNDXyi/7kkIZ9fGjGcBf+MzRqxTVUfIWyN5WxcO0HhMAPyxczqIkscGYTb?=
 =?us-ascii?Q?Jkhrc/XTlHydZZLXatvtp7XpTa6Gt0I1jQJpSJUpvkY7tT2Kqy6pNEr6kvmC?=
 =?us-ascii?Q?f63PW0I1X2G8gOQK4+pEMz5mTp0EDq6aMae+Ck+D0ViW0swydmaD8Ez/fe9n?=
 =?us-ascii?Q?ewAH9mXQ/e/PGz1FpXSaNRQEcgT7LT6E3j80g+b0nG4VMDWw?=
Content-Type: text/plain; charset="us-ascii"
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
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7290.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c7a2f37-9663-4c6d-98b0-08df54d2512e
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 02:23:59.1154
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nLlSYqNj3OjdNa0mH4Enw20GYpxnjb1YeWT5VUT87bSWosBALj6Vpv5l+bzc4/5pyHkt7BCYqgyZ8IRkLQwWQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9419

> From: Lee Jones <lee@kernel.org>
> Sent: Tuesday, December 8, 2026 3:17 AM
> To: lee@kernel.org; Mauro Carvalho Chehab <mchehab@kernel.org>; Borislav
> Petkov <bp@alien8.de>; Tony Luck <tony.luck@intel.com>; Rafael J. Wysocki
> <rafael@kernel.org>; Hanjun Guo <guohanjun@huawei.com>; Shuai Xue
> <xueshuai@linux.alibaba.com>; Ying Huang <huang.ying.caritas@gmail.com>;
> linux-edac@vger.kernel.org; linux-acpi@vger.kernel.org; linux-
> kernel@vger.kernel.org
> Cc: stable@vger.kernel.org
> Subject: [PATCH 01/14] efi/cper, EDAC/ghes: Pass remaining buffer size to
> cper_dimm_err_location()
>=20
>=20
> cper_dimm_err_location() assumes its destination buffer always has
> CPER_REC_LEN (256) bytes available and uses snprintf(), whose return valu=
e can
> exceed the buffer size when truncated.  In ghes_edac_report_mem_error(),
> cper_mem_err_location() first writes into the LOCATION_SIZE (256-byte) e-
> >location buffer and advances p before calling cper_dimm_err_location(&cm=
em,
> p), overflowing e->location (and adjacent struct edac_raw_error_desc fiel=
ds) and
> allowing *(p - 1) =3D '\0'
> to write out of bounds.
>=20
> Pass the destination buffer length to cper_dimm_err_location(), switch it=
 from
> snprintf() to scnprintf(), and pass the remaining space in
> e->location from ghes_edac_report_mem_error().
>=20
> Fixes: ed27b5df3877 ("EDAC/ghes: Unify CPER memory error location reporti=
ng")
> Closes: https://sashiko.dev/#/bug/linux-8ff31738-53ca-4e54-b907-536280c5e=
367
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

The fix LGTM,

Reviewed-by: Qiuxu Zhuo <qzhuo@nvidia.com>
