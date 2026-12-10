Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796868371;
	b=W3QUq5B5ier0YItkboLEb/KW+/80y4mD2S5JBMLh74Bgh8ko5xpWvosi72jRxj5ZrAJw
	 TyikgJa6dQSxQ6yJtdfd/+DMQf6gwwsR6v38KgBiKNSHawlF4zdYl2JpFURun+ceV2yL5
	 69ozZVGuIdzkcDUvUyNH4xrH+OiLyzibPZYcLPcLxUxj3otyoBljrBrb/1kvj2LZ75IZv
	 IqLqBk8z/WIeTRnitR2QERCaR/1c3DFAhxdsvmNPn7EwyX9rM3coG3pKHf4CEVxLRgqc0
	 NbfBR7fENxqmWYlNNRxs5UMpFZQBte/EbaPIoV91OMt5kn9lRUt4mstZeAwOEsUNS2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868371;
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
	bh=6x2SZycUZUmfnSWH3EFocjn3VrynKbKtNrX1CxkNgAg=;
	b=2CMpwVy/cNngnI6soaKIPJA4p3MA05+YTsjwp4VYKECrLKnJb1Q5/dtXoAVMn+QJqX8v
	 dCWmm8oILvp4HBxKQURRXezZNADzwTxr7D06T2bBRK6SlY+BkZ7jTq9/2Xlwrs+W8Ptky
	 7VvGNC17yn7y3m7Eu5794hvHu8leRuhgAiAANoo+pD/7fj1ilnHDVCIGsL9R9MZHK72kx
	 yMIZdmPyOm4QbPl58essWfy1/uDVLdpuXiSrrmWIEDESrUs+xiMh4k1bl3em6HcsF0VEC
	 9Qe2G0u7QiywHU/xaQT/Hob+csOoCehWCJ2Hq6N+pH6t65KrQobWYVNVY9vQn+RMMqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C5MQ9paU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.51
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010051.outbound.protection.outlook.com [52.101.193.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52834606A323;
	Thu, 10 Dec 2026 02:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52834606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C5MQ9paU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lPlvkEh4xh2FMrhUS7h94zcupvEF/7PbH1b28P/G2tyzt1XpLz5xx4FhOwmXMImaQ9CTc7Ajto6yrbgDssLsf1f9VjGP9sg/4/ydB/k7jTkcQngdGHJm4oR+rm487DYQvVAriQ6jnVLslZu6//TzXdkSC4+9ghslzTKzp597pFgWgvdJRM3GXByl407V392GWBsSc2rKGkP6+Ch/wyeIioe6if8euQzXw899Dj4UHlmNjmkoBoAVYTKrmQHJEByWgHgxEiCp10FmRw2P5SVGt2n/LXkaWA1gcogKZR7iL38y2UsbvoHbcjcO5nuRu2PUIQngQDbrQseX+L8QXLBsPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6x2SZycUZUmfnSWH3EFocjn3VrynKbKtNrX1CxkNgAg=;
 b=OJlzknWjoX+U0SLhFveYOULYXI2FAtRNAWizqhyjx1PCjdbsG7lANfW+PT2OlzDbeKzHooqoVZ+xcjtdl4SmmlxmKO8+Qqc7MyYtjWYlJNR6O/yZxQ0BlEQQfKexPRAa0y0zAi2T73xsWtv0SgIkmzwRXWjRuYqin8HteWReoq0i/iRl8WcYEDax1wsOnV1scXbRfEPUFMppu2fbSR6nGgZggvaY7Zxqa91G1dxwF7lBYZmsaFK9X5xupasphGSgXkG3OrJ6tG/3+bCxazmbIZCwwOw9SmvxtvfDjYDoxQPxz6gv3xB3t8pys9zrQVXM7rXq7fuMXksPEV41soFSjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6x2SZycUZUmfnSWH3EFocjn3VrynKbKtNrX1CxkNgAg=;
 b=C5MQ9paUE/rt012rYL+jK6JaHY6WU5siR7nAUNA+CPfnUOsFrl7pP41TpvtGCgUW6FzYA5mOWEE/tIrTHGdhenPKewN+7E3paWpTor/O39xUJ2iF/Dj30Z2xsYpcIPKvghrtfNGSa5bpbeLhhleFvAJ4CTiiVXk9bFOTJK/8Q63ZkW3Jf6D8hNdQVdKKJRmCx5lRR11KGqJdLmIZRXzNjP/zlJTEteSSyl8G3IdleJd2F5HvCF4ocW56pfweuvLoUp5uCpchcNl4CqeFt5f1LQ8gsw5sm4rvrtssYltDCaB9ng94XGOvCSTM7DkrS7DPBUMX1OXas6S0gvgnCIrHmw==
Received: from DSVPR12MB664020.namprd12.prod.outlook.com (2603:10b6:8:3e5::8)
 by CY1PR12MB9699.namprd12.prod.outlook.com (2603:10b6:930:108::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 02:06:07 +0000
Received: from DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf]) by DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 02:06:07 +0000
From: Daniel Dadap <ddadap@nvidia.com>
To: Denis Benato <denis.benato@linux.dev>
CC: Rafael J Wysocki <rafael@kernel.org>, Hans de Goede <hansg@kernel.org>,
	=?utf-8?B?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
	Armin Wolf <W_Armin@gmx.de>, Luke D Jones <luke@ljones.dev>,
	=?utf-8?B?UmljY2FyZG8gWmFuZ2jDrQ==?= <riccardo.z.dev@gmail.com>
Subject: Re: [PATCH] ACPI: video: Add quirk for improper dynamic backlight
 source reporting
Thread-Topic: [PATCH] ACPI: video: Add quirk for improper dynamic backlight
 source reporting
Thread-Index: AQHdhtinoqkQxOQpVk2oaJR3XauimrdVWz4AgAAtGgI=
Date: Thu, 10 Dec 2026 02:06:07 +0000
Message-ID: <0A921FCD-4CDF-4A9D-A80B-E14F34FE7654@nvidia.com>
References:
 <CAMnz_-D1tuK1th52nOUDX0FCF6dpzuXAbaacmVAtviMf5-NhiA@mail.gmail.com>
 <20261208055336.462758-1-ddadap@nvidia.com>
 <3cd277a2-1617-44ce-ac37-49f97243b661@linux.dev>
In-Reply-To: <3cd277a2-1617-44ce-ac37-49f97243b661@linux.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DSVPR12MB664020:EE_|CY1PR12MB9699:EE_
x-ms-office365-filtering-correlation-id: 61a57890-7b22-4e68-9451-08df5662275b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|18002099003|22082099003|10067099003|56012099006|261021123027099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 g5Cv4IcstreKUWwpSTFdwCg49kZVhQU9kr/uswBU0pMbQv9rwKfNG2su3k1cJGEcz1+baRfsICpVwDmAt0g+FalC4C2Hb4xnaLvhNJnWTUbVPH96llPnYq9uIByZno/T/2aFNbG152YYthqyhbmZPWqkOB8cvULw03bsTjCRXvZUCcNOWCt1MXZ1PsLAASMpJnGqkbHA7C4DYUl9NNObr0NP1mCtWwD6KTNgQSqugEEsBASWSczamf3mXXUYDNdjxaiGO4iohYWueS53iTlOlQFEsKXYqDcHavcNXoaoH8MEuJnNuCtDiu643sPjTKYzHaiRlyae7+3GcNbgUmp5sHEU/tjwu1+akFI5XC1esCtUMl7qV8s3kMURcO1d7IPIhBvHN41CLGs/qyyQMQBMO9tOtkF/af0iK7EA8SCkdIjF+wKxn2K+4t8NVSIOAkLynV8X6cMurpYWxUJGPV1W8ul1Mlsb2nHpdh+IPmdn1aUmtWZ7nel/AoD/OzUVae2loa1OjkoKYxtabR/wvBcnCNEA4kO/W4cabgf+PUrFo+u9VMAM6itIjYibUjQK5suR6MTJiVBReINQ96YsJJAApJB5sx1VuliN9MXZ8aDvfE9XLpsRgh/eG6cCDTX5pGgY1Lgk8uiLGaBfxnkarcykKKw493zs4N9X2y+4BKkoeLe1fP0DmBmuz7bLuNgi00NuH5+R8QfAE39zfRANKVftY74ABvTTRNCaqPNmXoDiTV0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB664020.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NGdORkd2dVE1RzdEVkV6N1o0b2wvU1k1YUdHdWVTL2FUbVVrS0FueWRoaXAz?=
 =?utf-8?B?ZWxUQnlVRkNaa2RpTnNoT2JmbVhsRG5KUURPOGlFeHgyd0VMM3FKc25KNTZ1?=
 =?utf-8?B?YURIWnlZVUNLbFQrYU80eWhVais4MldtK1NjdFMwLzBiclBwRWNkSlNUWXRC?=
 =?utf-8?B?eHE5Nk0zbDVkUHphbHh6K2ZVem1oNGlNRUhnQWFhYUpOK2ptRURSUjZuUkdi?=
 =?utf-8?B?OFhFaHdYb3VpdDFxY1lqb1VpQlBVTHdDektEbGl1bXZDcEUxL1psMUNHa1VO?=
 =?utf-8?B?WnN4SUxNNGE3bTNzNjNodmJhYmxpK0N1Wjl2WjNvYkN3a2FCZmpKRi9WZUR1?=
 =?utf-8?B?SHdYNDdNcU9NTUhJYXhGbzFjaUhIa0dSM0t6c0I3aldoSUtqQ3NabFpIT0xs?=
 =?utf-8?B?WE85QTJPbkVYWDJCbG1kSXcxNlVScTVXTVovdWZNK2piTWZ5Z0RWVk5Bamww?=
 =?utf-8?B?cmxaRjRMYlZ5bENZL2lObjArSjVnckoySXZUcWlReUVMUzYwR21pUGRaWXdQ?=
 =?utf-8?B?Y25Ib01kaDFXaG55SFBySEVNbnFnMTl5Q1I2a012WUxzS3c2MTRwQXBDWDNY?=
 =?utf-8?B?VUdYeXdpRW1xTEo0aXZCeThaUE5NVmxuV29BR0ZEbGZFbmt4SWdpRUlhMlpC?=
 =?utf-8?B?MUo4ZlFPSEtlS2MxUitSb0d5U0lobHVBQmkxTVBNSENOa25xR1FGQzV3NS85?=
 =?utf-8?B?Y0ROZ25ySFRsWnB3OXVaTVNxcDM2WXR3RktqdzBUSW5uR1pieVp6NGJobXI1?=
 =?utf-8?B?andxOUQyNk9OZW9ENTFtZlRleHVSM25nLzZ1MUpuWU9BT1dFWUw3TUlub0x3?=
 =?utf-8?B?WXdVTGI5SS9Fa2YzNUZVMWt3bHgxL1IyNTV2ajVObGZESnlEQ2UrNEdiZ2xq?=
 =?utf-8?B?NkNkdnZnK2dDb2d3dElEdlFleEVIVFZoVEdPY01wdFFWVzNnNDN1M2FxTWJa?=
 =?utf-8?B?VmdyN3l3R2YzdTkwVE5oM0xTZjNZemRscFVQV1lmL0syK3BISk5ubi9SRzZ2?=
 =?utf-8?B?MDQ3QTZtdERnUy8yWXp6RjFLWTliMHBoS1ppTUZqcGZwYVZFSHVzTk9XeWpy?=
 =?utf-8?B?Z0hjK2dobVBwV1F6blBJb3pzYlFvMUVWeHRMVE9uS3Zac21PZVJJV3VTNCtv?=
 =?utf-8?B?bWNCNWtZSDF3UEhjZGRabVJRaXZXUFpWNlBVZXg5MmlHQ2xOMGFLRG0zaEc2?=
 =?utf-8?B?eGRoS0cweUVhNkVFeDdIRC9hZTR2bFFRZEFteGFwZXFBa0paUXVKUWNaaDBV?=
 =?utf-8?B?MTN5NVNUdU03dGJGZERpVnNRWkNBTVR1bGtTUlgyTlUzYkIxdit2N2o2ZGVy?=
 =?utf-8?B?L2RUNFdBdW5mNlcvK0MzQ3hUaFd4OVdwSTZhUGp5cFN4TWE2WFFMT0I5VUpH?=
 =?utf-8?B?L0FROER4RExGZWtiRFZJbHh5dFliWmN3em1jekpDdE81aUp2TGNydkN6N0VK?=
 =?utf-8?B?NGhnWEZlbS9ESUEySzhXQkU3bS9sM3dSOStER2lKMFB1WXBiL2tVOGlnQnlC?=
 =?utf-8?B?REl2UDRkK0NvQzZFZytXRmpSWnBqamJIZzJYeDFyN1R3L1NZMnNkVW9QaWNx?=
 =?utf-8?B?VnVOUXk2MHFYUHRORTdlSDFPSHoxaWpxM05zdnRJWitLcFhsbzdIR0NvYVJF?=
 =?utf-8?B?STJHZzF0MEVmeTZMSEJQbGxNKzliTGhkc3I1UHFNaDZZdWdONG9XeVVmd3NK?=
 =?utf-8?B?QUI3ZlFnMWlXcjVmMnN2blY1TUlZc1F1SWlua2M4aG9Gak5NUXV5Z3puZUhi?=
 =?utf-8?B?b0NFTE5yMkc3UFpvbnVFZWkxSWwrc2NXT1g3Y2tPbm51c1BMRGF0S2pMMFJu?=
 =?utf-8?B?dzFwM3RYZUpzbW5sWnlla1k1a3N2NlAxWUJaL05aL2E5a29Wb2lFeXJ2bUF5?=
 =?utf-8?B?Vi9QTzNuQ0x1WFUrbjdrelZpakJaamJxcVpkVWxwS3JzTGgzSHNMcXpZdGw4?=
 =?utf-8?B?d1RHVEl5YVpOQlVibTZNZ09yZU55T3BMMHlHRFZwOW5yRGxndFN4TUpTN2RM?=
 =?utf-8?B?MFkvb3p0N05KRXVueXlsWE1DRERTMVNyWmZLN2lnRUJvYnVvdHZndnVOZTVB?=
 =?utf-8?B?dk5JZGpiSGZkWWI1WHlYYm1iQ1N4WWRwaFN3eHhBWDZYelM2aWZxOTRFei9I?=
 =?utf-8?B?citPU2pkY09MeTMyK25NZlBEUGc5dHJlRDQwRHQvQWpFWTZrYlpNMnlFNWlY?=
 =?utf-8?B?OVJOOGJmZm13ZjI5SzZkTnMxajBWM1hoZ1hTNFFzbzFQN2VseTVEaTFwdmZq?=
 =?utf-8?B?QmVON3pINnVaeGxEckpZVEkrWEIxYXNkcjBscS9ERDNjbzhTRSszUEh1N0FP?=
 =?utf-8?Q?g56w2iLGxBP0V91esU?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 61a57890-7b22-4e68-9451-08df5662275b
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 02:06:07.6978
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dWczha6VDURfxu4VJUKZbxexGEhhUxDhPL6FmLW11jk+SyDKsIPorUoD9s3uDUEudgo4WAvv0Ycl9ZbXOZmEoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9699

DQoNCj4gT24gRGVjIDksIDIwMjYsIGF0IDE3OjI0LCBEZW5pcyBCZW5hdG8gPGRlbmlzLmJlbmF0
b0BsaW51eC5kZXY+IHdyb3RlOg0KPiBUaGFua3MgZm9yIHRha2luZyBhIGxvb2sgYXQgdGhpcyEN
Cj4gDQo+IEkgd2lsbCBub3RpZnkgQVNVUyBpbiBhbiBhdHRlbXB0IHRvIGhhdmUgdGhlc2Uga2lu
ZHMgb2YgaXNzdWVzIGRpc2FwcGVhci4NCg0KVGhhbmtzLCBEZW5pcy4NCg0KTXkgc3VzcGljaW9u
IGlzIHRoYXQgdGhlIHRlc3QgcGxhbnMgZm9yIHRoaXMgZnVuY3Rpb25hbGl0eSBhcmUgZXhlcmNp
c2VkIG9uIFdpbmRvd3MsIGFuZCB0aGF0IGRpZmZlcmVuY2VzIGluIE9TIGJlaGF2aW9yIG9ic2N1
cmUgdGhlIHVuZGVybHlpbmcgZmlybXdhcmUgYnVncy4gSWYgdGhleSBjb3VsZCBmaXggdGhpcyB3
aXRoIGEgZmlybXdhcmUgdXBkYXRlLCB0aGF0IHdvdWxkIGJlIGlkZWFsLiBJZiBpdOKAmXMgbm90
IHByYWN0aWNhbCBmb3IgdGhlbSB0byBkbyB0aGlzLCB0aGVuIHBlcmhhcHMgdGhleSBjb3VsZCBw
cm92aWRlIGF1dGhvcml0YXRpdmUgaW5mb3JtYXRpb24gYWJvdXQgd2hpY2ggbW9kZWxzIHNoYXJl
IHRoaXMgcGFydGljdWxhciBidWcsIGFuZCB3aGV0aGVyIHRoZXkgYWxsIHVzZSB0aGUgc2FtZSBj
b252ZW50aW9uIChzYW1lIF9TQi5QQ0kwLlNCUkcuRUMwLkc0MEMgQUNQSSBwYXRoLCBzYW1lIOKA
nEdQVSBjb250cm9sIGlmIHRydWUsIEVDIGNvbnRyb2wgaWYgZmFsc2XigJ0gcG9sYXJpdHkpLCB0
aGVuIHRoYXQgd291bGQgYmUgaGVscGZ1bCBmb3IgZmlsbGluZyBvdXQgdGhlIHF1aXJrcyB0YWJs
ZS4gSWYgdGhlcmUgYXJlIGRpZmZlcmVuY2VzIGluIHRoZSBkZXRhaWxzIHRoYXQgbWF0dGVyIGZv
ciB0aGUgcXVpcmsgZGF0YSwgaW5mb3JtYXRpb24gYWJvdXQgdGhvc2UgZGlmZmVyZW5jZXMgd291
bGQgYmUgaGVscGZ1bC4=
