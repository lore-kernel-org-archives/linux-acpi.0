Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.11
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797417198;
	b=GVSlWoKzxPmgODWvLdMHoLMhGQdIYtrEsiFnhRRf8t70lE2YK9vG6rRsk3eAO2AyrXzp
	 cQeKO2zd46fxsZYTf32HqZJd59Vjfta5S/hVEC/QVV1YOlaDNDURjdr9NMCjQZlh8Ckyh
	 K8yvLwJoyjDMV6ztBZ8azlHZYV3TsUkTs3YeV/zZddMYXC3VKEp3IBDqRTvJw2J3ZjFwB
	 Zh+16eSXpAgTqkoNYErv6HFDoQmYBV/7f7eS/MAPr3WrDB081gJE+Cguw0WUpPjzn/OzV
	 mwvIyLN4DIaMOhAtQEFErefB+9J6CE/CfTp1E85/jedpuniF8zIwId4fEt45oN+gECA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417198;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:x-checkrecipientrouted:NoDisclaimer:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=c9+pOaymlMXCrlalCeW2YpJS/G85j8ftaSe8Q4CsR4U=;
	b=egJ3h92XLjiRkokvozX1Vfbwf72a0AvJyqWFF3U0evrX0VG/lZxgcR0QqUl0VN4UPEak
	 65CTLotyUojfXb3GcR2yhGx9cjkQu+t2Z9evy53PC1sjSb29FoKhv/rtv95I9z5Td2C0i
	 ClyKzpW3eA8j6D8uEksGuUYCbARU4ck2RhQQjZmjPal1BzYz/S0AoHWuwWGg205CUcBdR
	 Im6vXIJqaOVzimzhJbzrP2VM0XWnVaORm4BnT5McHx1bAPDW+ZFmqOrn7HEXp3anR134Y
	 MRqw4xUUAoITaylW0oE8Z2D/DKLw9CwYrOxl5I/FQbF/haNAKVjEP9iEJ//7O/3D7+Q==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=RXhJu22T;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=RXhJu22T;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.11
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011011.outbound.protection.outlook.com [52.101.65.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897FE606A68F;
	Wed, 16 Dec 2026 10:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897FE606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=RXhJu22T;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=RXhJu22T
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=DxLLuOM6aCo5rupCOND9MXzOcUsWSY077SrGqlU8Obwl1czdShjzWChHDxmyM02Q0PKhWIF2L0itElty5C9Avn3Oe4pQkVUIdtDp3DyBpbLcWg/yJJDIEf0szDBtm8JL1x+01rj2s+yrEC0PUImLweYWUuMXClMdjhl2N+3zM6IXpDoUM/4knMjZBvC587UpvmZJ+we8nOiYejR2Qm9wdqM3Wn6o+MfH/HpetavJ6asLK4E2UywZYN78XXbkkMBOrCMiueW7S6r4oXUkP3ORfcSz0Rol5q6Q0ufr+dT+1TyYkDPN0KBkFpQMn4me9RoYHEkZTc0DFsyh7fDHHD0Aaw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c9+pOaymlMXCrlalCeW2YpJS/G85j8ftaSe8Q4CsR4U=;
 b=gcBukqSChUJ67Amw/o+mp02Zh8bctc1Gre5z8z8h0lH1kD+7KjagXdm5o3kPGxdNrZy7OA3FUHNXCO95wIGUlklRuHFzejyRJV5+J16EkmziPk7U1Xo5cm4AXFiAy6ruRw76A/MukXzgpNiAHGRfvtV2gsAc3VmY0hO0Gs0YqYekTd/8+Nlw61peHr9CIJclaKIHJDemh0RTNsPM44J4QG3SZm+Lx7lD1PF0F76M5AhHgzdVXD9KHQJhKJJWyIOJy4ijlnM3QHcn/yIduAAXOM+bNcRjKYYbiguRM1E8SBumITZHhkGqEgU7iE7RUYFwDu8nTJWDmux1zwihth0JHA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c9+pOaymlMXCrlalCeW2YpJS/G85j8ftaSe8Q4CsR4U=;
 b=RXhJu22T17kspcpGbm+JcQizAbqrYcPOyjfvlPUmv6Tgjag6UNyxHaMyiZwvz/scQNiFSVdWGCJWEAIyUxKKRMUBpo01HoRwaH6w2LQ8ZXi6IpNwR9sDKxxjroczNdUok+GZICqpa5AgkpwLMeOPThQzP+L5SnFRonn77vc3S6A=
Received: from MI1P293CA0029.ITAP293.PROD.OUTLOOK.COM (2603:10a6:290:3::15) by
 AS8PR08MB5991.eurprd08.prod.outlook.com (2603:10a6:20b:29f::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 10:33:09 +0000
Received: from MI3PEPF0000855D.eurprd05.prod.outlook.com
 (2603:10a6:290:3:cafe::5f) by MI1P293CA0029.outlook.office365.com
 (2603:10a6:290:3::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 10:33:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000855D.mail.protection.outlook.com (10.167.240.25) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 10:33:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FdstRYvSV4kRpUvooF1dX+Jb0X3oY2ONhOdphPOr0tFw4iok5jzNFhAT0Cgf1B5TWG309K152KgNay3tMWPJfwjiDrX9GWM0WranBIy0iLoXOkg0VH16f4vAWW05l3CKyKZlDVSv4Cg+o7QJ6Tjp/fcPOYxNWQ/8lfwWZgZqAAQFBUAO6syVrZvqXHiPYOscAUSntDI7fJic06EPzimbWX7CfS7SZ+Nfi3NAG2WU9ntBfkaAVFJ3QwMoX9gCxjtHnRvrKT2Q2q5qgSxrZd6rg6hyOXcqI+xwlJ843rbzPyfNFPi6bv3rRhXxkoSG05jGqtRzuzbP1bbdyDog7dx4Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c9+pOaymlMXCrlalCeW2YpJS/G85j8ftaSe8Q4CsR4U=;
 b=HtlsBANAAL826WVpNLTzk98fb9uIVndw8XXcwjvRcMxLLhrY6EqxydegUKI0hKlkHGJ+1caw0QhpC17QBilGgIDxXIFHmfoox4Rj/9OHOXXI4sHqexot3itBTL0Cw/b9R+vSkyoXdHekIBBEQPNqfcfy0XJ8yBPm2ogj5W7cXrNQ+5dta45GH/XtrJFPwhy6BT+sT/Jt4XMpkp2UNrZdmreSdgf8BswDnVvuEP8DFOTxMYOqSMwxT3exrYi6olXu5AHoELq47aU9winbTBt/J60SgJS29eJZ2CPC/9F1zFCN0nZSBapEcOzNx/DfipGuC4Y6PxeYoFpiNvPNR23UnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c9+pOaymlMXCrlalCeW2YpJS/G85j8ftaSe8Q4CsR4U=;
 b=RXhJu22T17kspcpGbm+JcQizAbqrYcPOyjfvlPUmv6Tgjag6UNyxHaMyiZwvz/scQNiFSVdWGCJWEAIyUxKKRMUBpo01HoRwaH6w2LQ8ZXi6IpNwR9sDKxxjroczNdUok+GZICqpa5AgkpwLMeOPThQzP+L5SnFRonn77vc3S6A=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from BESPR08MB999898.eurprd08.prod.outlook.com
 (2603:10a6:b10:109::23) by GV2PR08MB119772.eurprd08.prod.outlook.com with
 HTTP via P2P; Wed, 16 Dec 2026 10:32:35 +0000
Received: from BESPR08MB999898.eurprd08.prod.outlook.com
 ([fe80::d62a:5300:bc89:9f62]) by BESPR08MB999898.eurprd08.prod.outlook.com
 ([fe80::d62a:5300:bc89:9f62%6]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 10:32:35 +0000
Message-ID: <350a8a73-5313-4bca-85e9-9fe11d170b9c@arm.com>
Date: Wed, 16 Dec 2026 11:32:33 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/13] CPER: Add Memory Error Section 2 support
From: Pierre Gondois <pierre.gondois@arm.com>
To: linux-kernel@vger.kernel.org, Borislav Petkov <bp@alien8.de>,
 Yazen Ghannam <Yazen.Ghannam@amd.com>
Cc: Ashok Raj <ashok.raj@oss.qualcomm.com>, James Morse
 <james.morse@arm.com>, Mark Brown <broonie@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Tony Luck <tony.luck@intel.com>, Hanjun Guo <guohanjun@huawei.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Shuai Xue <xueshuai@linux.alibaba.com>,
 Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
 Pawel Chmielewski <pawel.chmielewski@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
 "Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>,
 Terry Bowman <terry.bowman@amd.com>, Dan Williams <djbw@kernel.org>,
 Morduan Zang <zhangdandan@uniontech.com>, Breno Leitao <leitao@debian.org>,
 linux-acpi@vger.kernel.org, linux-edac@vger.kernel.org,
 acpica-devel@lists.linux.dev
References: <20261130170438.323355-1-pierre.gondois@arm.com>
 <9ba6d277-d1e4-4a59-a1cb-fd35e1235fa2@arm.com>
Content-Language: en-US
In-Reply-To: <9ba6d277-d1e4-4a59-a1cb-fd35e1235fa2@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0028.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ae::20) To BESPR08MB999898.eurprd08.prod.outlook.com
 (2603:10a6:b10:109::23)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	BESPR08MB999898:EE_|GV2PR08MB119772:EE_|MI3PEPF0000855D:EE_|AS8PR08MB5991:EE_
client-request-id: 950ece2f-ab79-4618-bc8c-268dfbcc5b89
request-id: 4ff912c5-bcb0-4c51-0c4f-08df5b5fe643
X-MS-Office365-Filtering-Correlation-Id: 8add5366-ab42-49f8-c80d-08df5b5ffa98
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|23010399003|7416014|366016|1800799024|11063799006|56012099006|4143699003|6133799003|261009223027099003|18002099003|22082099003|261022105027099003|261022075727099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261022113327099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 rRdDTcrv2cb+4B6V7mxZXz2MgIGt9kd3l471TXI/E8ljRbnI4FeF+FLaCNgf1c++m9JHlmNcAuggjTbA/0BXxkppPRolE++sZ79s8T0xwcUNVDCg5W5BpUK8yPpo6s0OIF0tdBcCc3eXjchLGkUDjpB4c9gvbA12sqjUwlMP/ze7TSzRfTBcJP234IyFGkorWsMMV+KrgxYnbsY0gA6krS7tKz0ufqZIiikNH7NWTAY/G8+ZCcrh9TEzeCmq52BSwKoN2drZN77BCbButq+ggjYkoTGGW4do5nL3RO2gfeP6pCFS8lrAf0ACde7W1wpnFZZ+nurHW8RbkuURefZ6R6M+7FipOF3Dlsn3SYjG8xO6GlsImUUchwslglkTbBOkJqyp1fDPmjUd1A0MUy3ETFaIYxx6vSXPr12evkHoqc/ka28ieZXR0pKuUthRgD82rj618Fxs4woE2TzZcwxmjjGxiJA5GO2VywrRtUvX8lv+oCvotB+W7jeVE/hrSM9v6awoRIzCBGbfFphsncNW03OwSLvaw/NuVGKIE8gfFjhfF3gM5hYBoUMm/A2EAFaUsD0ilRDPNX2VCc4FRyeWLkyqgwnNvrlT3DVMDuWul7gLr7ByAt9zfTMoQNfEIOGA
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(7416014)(366016)(1800799024)(11063799006)(56012099006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022113327099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 ODLuiCgG6MfBZCgSkEGxxr+UybM8mHNWoJGo2BE4ymjN5Zo+2eP3EuiQNXSrK1r42DRzDBgaHQg/b/kZDf3Gek+QqKipSdPykLaNiBp0fvnSh7oFQr/wyltQfmu1bL5U/GrhsUsSGGq0s9QomLXkkFxVJo24tHp3eIPgNSi4iHrHKwH1sCDnRRVcFh3BRahXSsC4YKSp8nlcuGkFmKQkkxtc436KOk4QPpPuGiv3PwDOM1mvhB14tYijw2DMAXO8kfy2CmKESsa/J0D/yI8NYKJ3b06/xIMAqfTgT6tR826LnYe6D308wp0xaC6pUB2SyeqwdZOu9qggYkxTzxNkhg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB119772
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	4ff912c5-bcb0-4c51-0c4f-08df5b5fe643
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|14060799003|82310400026|23010399003|1800799024|36860700016|35042699022|376014|7416014|11063799006|56012099006|4143699003|261009223027099003|6133799003|13003099007|18002099003|22082099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/fJCq2tjWyD3LTGwCHckZjUalbCK5vy3GaJAwDM9b6FGdOBvxzEr+S7/6vpSwTIaII8etoc4hYLqtCf32Qv2LeeFhH8KGwtO4ftdWCBPxJ90Kw29HvdYbK5fQIFleen6qMXevvHzF+vqda/PT0xi2QBCWSOoai1mwS5ySdHLV8VWqNM7pom+3ENaFatzP2gJnjE+5CFXMc3h7yQ5ZQWB06oN0Ih13KQqKKHO1Jb+8GmFzO/kVVn2Tv9iPheyNYA8Vfly2kNUUFNi1SJg7BY47y3NaBqEqFiyI5h5nw0pftFypV293XLDJXr2jSLZG22osynRQ5CnwzqbyFArCrer3q2xLz82h3xyILUSkaZ0wglDEo4KoqlrmogpledeE4FVFJgm/Y7j9Y3Nxmt6BRK+qlko6RegAn0Q/R8G3a4B4bNqFJzklfkJkRvJx5NilpwQ/fFJ1hRVnFpmoKsAQoCTP9SZF7Lq3GeTIamQTMADlknFHKYSbcMGLs5fgtPVKcB83gMqDgGnPmMVRB0pOB5hxsnR6ajxnRyqmSyWgtHe8KuKT/5nbQBr8PcMRqlJwhJDEdx6jM3Yg7jUj12Kof++OqaBwO0VRBjp8zOJAdpE+dXFpmURbHuu9UF8gB6WHVFLWGViKF1iYNEmaGA0bH84nMIGzEkp82ZNALvOy0navm4=
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(14060799003)(82310400026)(23010399003)(1800799024)(36860700016)(35042699022)(376014)(7416014)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(13003099007)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IA6D8sNUq4gywM2bsLSdBZM/aC0SyDxQkat4n+LRmM/4MHP1Ai4E7EzAlTUGgxbTTRImn8uOnusqv5VFOWfhNSQheJRxiljhxKhdIaYZMQlmL1YfNlFendrpZ2XQinYM5R40bTYo8YmFZy7OJy7jlli8n8XHdzKJH+TCofCfpgF+jykYGXj/qN5XpYUxSqanV4RntTZiBdkMKllJ4u9+ocIWzi9bM320clMqM8beINe17LHM1RNhkBmPNkO1hSoKyPGS3VN4MI4fSop17qvmcUAws7IoRSd0mEpvjoAHbjrnx8/EH1g/CrepNfPgi66qV4TLabT98MQ3UObiXtGayEPgY7J4nIvr5RE60opiNRqpXDJMdtgy2SoUD3t44dKVr4FrYd2cPKDP00kCwRpvZJR/TGKpe9JFOfHtOiP4d9tiqShm2191FaGdu12FwArJ
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:33:09.2278
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8add5366-ab42-49f8-c80d-08df5b5ffa98
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB5991


On 12/8/26 10:03, Pierre Gondois wrote:
> Hello Yazen and Borislav,
>
> Would it be possible to get some feedback on this newly re-ordered 
> patchset ?
>
Gentle ping

> Regards,
> Pierre
>
> On 11/30/26 18:03, Pierre Gondois wrote:
>> The CPER Memory Error Section allows to report memory related
>> hardware errors. To support:
>> - up to 64GiB DIMMs
>> - DDR4 (bank group and address) and stacked 3DS technology (Chip ID)
>> the record was introduced a short-term solution:
>> - Validation Bit18 "Extended Row Bit 16 and 17 Valid"
>> - an "Extend" field at offset 73.
>> and a long term solution: a new CPER Memory Error Section 2 record.
>> The new CPER record was introduced in UEFI 2.5 spec release
>> (February, 2015).
>>
>> This patchset aims to add support for this record for existing/future
>> platforms that might/will use it.
>>
>>
>> The support is mostly duplicated from Memory Error Section handling.
>> Other than differences coming from the content of  Memory Error
>> Section 1 and 2, differences in the support are:
>>
>> - v2 do not rely on a compact "struct cper_mem_err_compact" struct.
>> This structure was used to support older versions of the Memory
>> Error Section (1). This is not needed for the new structure.
>>
>> - The compact version is also used by the tracing framework.
>> To avoid relying and propagating a non-standard record format,
>> through trace event (cf. extlog_mem event) the new trace event
>> prints each field individually.
>>
>> The last patch of the serie was only build-tested due to the
>> absence of relevant hardware. apei_mce_report_mem_error() and
>> arch_apei_report_mem_error() implementations were also removed since
>> last version.
>>
>> It will also require a proper handling from the rasdaemon. Applying
>> this last patch without rasdaemon support will silent the reports of
>> Memory Error Section 2 error, cf. ras_userspace_consumers() check.
>>
>> Future:
>> - _OSC support (if agreed)
>> - Addition of arm64 tracepoints
>> https://lore.kernel.org/lkml/20261023170405.000060b8@oss.qualcomm.com/
>> - Emission of lossy CPER Mem error v1 tracepoints for legacy userspace
>>    tools
>> https://lore.kernel.org/lkml/at0rs4parlHFGI7k@hu-ashoraj-lv.qualcomm.com/ 
>>
>>
>>
>> RFC: 
>> https://lore.kernel.org/all/20260929074659.2587216-1-pierre.gondois@arm.com/#t
>> V1: 
>> https://lore.kernel.org/all/20261019145643.1877246-1-pierre.gondois@arm.com/
>> - Corrections from Jonathan's review
>> - New patch:
>>      [PATCH v2 4/6] EDAC/ghes: Extract error report initialization
>> - Last patch not in RFC as it has been reviewed by Jonathan@
>>      [PATCH v2 6/6] ACPI: extlog: add Memory Error Section 2 trace event
>> V2:
>> - Updated ghes_edac_init_error() to ghes_edac_init_error_desc(),
>>    which now only acts on the input "struct edac_raw_error_desc"
>>    + added lockdep_assert_held() to ghes_edac_init_error_desc()
>> - Accumulate failures with "queued |=" in ghes_do_proc()
>> - New PATCH:
>>    [PATCH v3 5/7] ACPI: APEI: Extract common memory failure handling
>>
>> V3:
>> - Added <linux/bits.h> include
>> - Used pr_warn_rate_limited()
>> - Removed one warn for smbios handle overflow
>> - Replaced __string() -> __string_len() in trace event
>>
>> Added patch to us scnprintf():
>> - cper: Return actual bytes written by DIMM location helpers
>> Added patches to increase buffer size and prevent overflows:
>> - EDAC/ghes: Small buffer fixes for mem other_detail helpers
>> - efi/cper: Pass buffer length to memory location helpers
>> - efi/cper: Pass buffer length to DIMM location helpers
>>
>> V4:
>> - Re-order patches + split patches following the suggestion at:
>> https://lore-kernel.gnuweeb.org/linux-edac/20261124151417.GB2156781%40yaz-khff2.amd.com/ 
>>
>> - Update of the commit message following the new split.
>> - No code changes once the serie is applied.
>>
>> Pierre Gondois (13):
>>    efi/cper: Prevent buffer overflows in cper_dimm_err_location()
>>    efi/cper: Prevent buffer overflows in cper_mem_err_location()
>>    EDAC/ghes: Rationalize buffer usage in for mem other_detail helper
>>    efi/cper: Use BIT_ULL() for processor and memory validation bits
>>    EDAC/ghes: Extract error report initialization
>>    ACPI: APEI: Extract common memory failure handling
>>    efi/cper: Add Memory Error Section 2 structures
>>    efi/cper: Increase memory error record buffer size
>>    efi/cper: Add helpers to handle Memory Error Section 2
>>    ACPI: APEI: Handle Memory Error Section 2 records in GHES
>>    EDAC/ghes: Increase memory error location and detail buffers
>>    EDAC/ghes: Handle Memory Error Section 2 records
>>    ACPI: extlog: Add Memory Error Section 2 trace event
>>
>>   drivers/acpi/acpi_extlog.c  |   6 +
>>   drivers/acpi/apei/ghes.c    |  58 ++++++++--
>>   drivers/edac/ghes_edac.c    | 211 ++++++++++++++++++++++++++++--------
>>   drivers/firmware/efi/cper.c | 137 ++++++++++++++++++++---
>>   drivers/ras/ras.c           |   1 +
>>   include/acpi/ghes.h         |   2 +
>>   include/linux/cper.h        | 138 ++++++++++++++++-------
>>   include/linux/edac.h        |   2 +-
>>   include/ras/ras_event.h     | 102 +++++++++++++++++
>>   9 files changed, 548 insertions(+), 109 deletions(-)
>>
>> -- 
>> 2.43.0
