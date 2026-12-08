Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.2
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720643;
	b=XRGjlOMcUnD/R8KvNugwJ1JLUrvHwQ27327DnEf9xP1XjnQw91M/aKAMmfztDt5uYstI
	 R4oqDxJwyZqj4k17kRfG5kDplkCIYOVWtHAgA4Ha0VxWtBxYV4W+ntkAeMZTmt1P57gh3
	 IVJZN5i6wOIzlDiOTNEDKYCNslH1Z3FSKGbw3oj9H9VqAtmsXXt+pe0YVswkT7YNGPJ/Q
	 C+YB0kEc2GrsGf5hRtBKZgc4XO2BiJ1M33eAAxswVVhwYr9223Tvq2jxClKfoadozGlwF
	 EDXEOEshKMP+meibaWL0OZ65rVy7jQtjUiXFYRLQh0VMyKrdKlZVfwSbWtmX0lFOXug==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720643;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=FSP18sDcA4fFezZq7QkUiPd3UHaIpTpc6nmIa1sDfMQ=;
	b=PzdRqqRSts/bsVRjw5w0WaIyeNdfxX4HhGaUS+STi6iyceBWacnAOSc2g5Rdq9e6Tdcn
	 5vjdJ3cb2d1uh8biaXvc0mUuR9b3VkA0L0QqJ3mkvP0eUOA7Uj7vflu+AV3Nmtlvn868t
	 Uwzk0uVDYXjGwChnUJFWO7faKFiXQQLWT0u+C1sdbk0ZGivouhlVkBg4By1oH/wEw3KCV
	 4Hu0gEl/eDD+/x4gPEq56TbUv7cZlz3W4oP+j6f9HTBEbfG3S+5wrQFK1l03mAzzslbds
	 JvdsqsfcF8Hvy0pbFjCiON+SXGnGPNkNcW7hy7Wtp13qDDHL8YnFP2vjHPsMVNh0Cww==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=niJbTi87;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=niJbTi87;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.2
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010002.outbound.protection.outlook.com [52.101.84.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8035B606A32D;
	Tue,  8 Dec 2026 09:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8035B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=niJbTi87;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=niJbTi87
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=KzNDh19cO2dXcH8fZeCwCfGG7LONHb9uhHzr2nUAgCrcW7X80BAvAHvJHTQxURQxoM874CwxiEVtxodzuQ0REMJJ1wPlBHeiYl5srpjNtTUn1V5vHx/uoNYYv0NoEanJj/nBdBsPNZyorhRMsm5VEZylF/WSB0NuYXUyMPSz7rC5UlEJQhssySluCU/otwUiy/jkdUydQqczqq7VRVKpesNT5pJKfYHuMw8oTCx9LsIEJs6nT68jPpWASicnChcPNpIwlIMWk1/dBndSllCMWvGHFeHzYU/S23Co914liPZDLViH2xfJalvioqSTbLvCCWgPn3QGkxuPMcSmhKyswg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FSP18sDcA4fFezZq7QkUiPd3UHaIpTpc6nmIa1sDfMQ=;
 b=xm6sjNjh7ufdl/pypA66wOm14ErpeDUaTuZ+Vjhq4oTUOPCnI/ix5rN6vBoXwg9MQLJi5//yaZCFnvd1d9W3CTIBZa+zD1QZxAJZqVQWNIUj+xTWmdseXV2ym2nmoHLFrRJHwBzA0lroFbHHszD7KwNWW6rQUgFLLWPfS7En0E6uPDpUTAGoDqdHxA9iDq+85EWlDcc3KXOmAU2edfFzsIArC+S2OZmmImhOaYDY62uz4ogbElF/9fOUSlq47EgA2iTSn8yL2qv6MH8V7PS/yB90kpSxPYpvcZekMhs0AScadK3GBXLUU/hGBwRHvZtXMvBFfuxUvQn4TSul2VZw1Q==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FSP18sDcA4fFezZq7QkUiPd3UHaIpTpc6nmIa1sDfMQ=;
 b=niJbTi87bWC9b9E2eCUm5LJZJGea3aLPtJPaKxkfNPfaZf+fLNJJgw8FKrmpVLwEyl75woz/YFKMjTxAB8vocoQKEH4gqHBbFPluLgejSWPDoWpihuEcVliSMveJmWhmOt/MlY9ONl4jDdZLwjtWrQmjGEuZ2PIM1UltfXI/6fU=
Received: from DU2PR04CA0288.eurprd04.prod.outlook.com (2603:10a6:10:28c::23)
 by DB3PR08MB8793.eurprd08.prod.outlook.com (2603:10a6:10:429::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 8 Dec
 2026 09:03:54 +0000
Received: from MAD0EPF000008B1.eurprd04.prod.outlook.com
 (2603:10a6:10:28c:cafe::67) by DU2PR04CA0288.outlook.office365.com
 (2603:10a6:10:28c::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 09:03:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008B1.mail.protection.outlook.com (10.167.241.133) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 8 Dec 2026 09:03:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r2USlNHXupuLTHIR/NojrkTEYq75Dvhj+wbYuLyA8hwu85szHxpZRP4MHUCzpznH4YhRYbsrwCtbwi0hQp9/rVFd6PWWgB3VO+3EDssuR5xxm/r75ZL43aWw/PKZ6XSes802TnKtuIPVSp8i8qRRTnKGL27LVHmEmMTzjONEy6iCVMHxPpnHZ5EXDEZmc4I5Xh5Mk8XbroRGQifBXutUuEuWUnXVsGiMftmz93jsB+IZOQhgg1FbmbwcAAwe1EtpEWh1EausNML9is0G45eVQWaTizrFsKu2dcwLK4X2o+LIXJEuQIlTjeT45w+viSyKBuhCeHKFxKcAX0An9CmkEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FSP18sDcA4fFezZq7QkUiPd3UHaIpTpc6nmIa1sDfMQ=;
 b=FPoX8tnAtkOkrzMpsPPWAzVOSOFt9HPKQ5ujxc/b/cVZ123u1ZFb6NciQMyhlc4M6xzz9lofLbQtoN4p0il14R5GxHTtrbGS/LbniImVB4l+DLvamg3Z7119I2lfTZNuRxzbyEUnzMBW92mKFueWM2ia7PVoaCAdZ3AVplzUp2npjwPMIKJ+a8Xh8VrFuKyLmaen//Sbd+zgibVL/Sv/w4fw0kxiDjvyr3kIdeW6/8+R11OAj3+Q4TRP5d9BMrU9ZQsgo2EiCyua6HEIK0OKavDlzUFF3NxXJ7To2HI0fRUS6bqi3jQxEXh2ltowTiAUB9IcTvmX0JhuRBDeyIPKPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FSP18sDcA4fFezZq7QkUiPd3UHaIpTpc6nmIa1sDfMQ=;
 b=niJbTi87bWC9b9E2eCUm5LJZJGea3aLPtJPaKxkfNPfaZf+fLNJJgw8FKrmpVLwEyl75woz/YFKMjTxAB8vocoQKEH4gqHBbFPluLgejSWPDoWpihuEcVliSMveJmWhmOt/MlY9ONl4jDdZLwjtWrQmjGEuZ2PIM1UltfXI/6fU=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from BESPR08MB999898.eurprd08.prod.outlook.com
 (2603:10a6:b10:109::23) by AS2PR08MB8624.eurprd08.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 09:03:09 +0000
Received: from BESPR08MB999898.eurprd08.prod.outlook.com
 ([fe80::d62a:5300:bc89:9f62]) by BESPR08MB999898.eurprd08.prod.outlook.com
 ([fe80::d62a:5300:bc89:9f62%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:03:05 +0000
Message-ID: <9ba6d277-d1e4-4a59-a1cb-fd35e1235fa2@arm.com>
Date: Tue, 8 Dec 2026 10:03:02 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/13] CPER: Add Memory Error Section 2 support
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
Content-Language: en-US
From: Pierre Gondois <pierre.gondois@arm.com>
In-Reply-To: <20261130170438.323355-1-pierre.gondois@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0133.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:36e::15) To BESPR08MB999898.eurprd08.prod.outlook.com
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
	BESPR08MB999898:EE_|AS2PR08MB8624:EE_|MAD0EPF000008B1:EE_|DB3PR08MB8793:EE_
client-request-id: a6bcaa9b-6e2e-40b9-a0cc-fa75311513a6
request-id: ebaa5dc0-a5be-4e36-97c1-08df550a124e
X-MS-Office365-Filtering-Correlation-Id: 8c80c56e-1432-4e1b-9183-08df550a2f50
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261028144727099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261026121527099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info-Original:
 tlT/Xufzh1xXDSOWXXqmj9KQyDOgEzgu5JYBCc9+M7QdntavP4mZeXcXvAbA1/P8ag45IZxLP2Qfa9ra57srZcpdU7zC0WxQIfaIt2auW1DBTAqh8n4y3FqjCrNiwTKWK84hrQqXadlVBDFpz810Mp2T1nsYy6JtOLb6s1XHcmccD1rHNJHOnDB2b0WbsVB0ZJyipx/TwFWq984/HmWzqMmKPuQs56B50qFgmcCTN1CgalkEStoVkkkdvNoRjszczvdjgyjmyFa/nBukpqq/Zr0kEFYb9LoFv6n4ymNmHxore9GQ/l6vpbPDskPV6GBjw1X/sMqv8sKQKqdNTFPe5hXYqv0yqREf6nBxjNfflwkZ7zz6h0cg0uRW0afeER/Iqoi+VqBLIFrkqGC+uk0NuYbbu4JGnPsNhjtdJsECQjuw4+kZ1bjEETb56FohswCYYlTQq84RLdTaSdyXJiizXenxX52Bi+4WoNtYtnrCEl0hUNddx15bxRDZ6Gpd8uWH9KXAJrrqPrRYr7tsMqe6sOLP7OxTOlDyKXEx0QrV/Ychschu/ShT7XgNDQFoa0rKtZRsMBlVbyjmOTf7C/oNNP0SxH+ppIRXA+4BCiHjML/3/GSiFctp7TI3GtIhvIX6
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261028144727099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 JFHLjNR+zMgAhG4dBl4w1Hzv/aLfjSFPTqKHXZHxkbs6Y/PGPof632uuHTtxVgezA/YAi/4IWF01bg8o87FBTHt4Jc8DRP6lplPpSXHEUyJC7tOK4wh1f7XT3YqsWRyT6zs4Jt15/QR78XrLUlOLmay1+du+M1H/qDoZN/b+pjXD6jpG1lF35dC2cXaVB21bSxQNdlk0VAxPlFUSbwOhZ1fQfBMzxeJPxsoPaOxOtudezMYuIdVvpPlVxe2Qcz5oaDdBFnrZu4ef4OJRlkgQiRRsVZonDidd6Ij0se1B/a4QeMavamcly32ZaGrh3w3PZ+gdv7j/z6PR7X+V1NMQEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB8624
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MAD0EPF000008B1.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	ebaa5dc0-a5be-4e36-97c1-08df550a124e
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|82310400026|14060799003|35042699022|376014|7416014|261026140227099003|261021121427099003|261028144727099003|10067099003|261022105027099003|261026121527099003|261102123227099003|261022113327099003|261022075727099003|261021123027099003|56012099006|22082099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	ZROUT1N+0vcTlBHhdE8y6diWJlxfQe3W6d6b1VvXR0V40xEEHKGABtioI6FAQPH2jxe3nVyPyp1ZRj5MmpbTFcWj7Rk5Xfpso0Xl7dQu5sd2/1pbdqwKtsvTY1eNb49GbyJWi01pXNW0D/mbj+GMnmPP8mhLOeoOnqzX2RQkasSQUMzl+v6Rx+ffTK9lR2TVk4BvLVZLRcJJFbYMGst38aTiD/lMMFsnDEYKI6a7hzcat5BCWtr4QUCsLhshsZB6Nvs4f6bwFzi2J95KegPfy/IOsLE9kNuWc5Im/h4aDKwr2/ORwP89laBXoNhf9GsyLWwMsp1/KHPAWHqOhIrorFlCWEvc8qLBWyUGji7yTgNVLDJaWk8K41VrP9A9pVXoB+iYZaUskL+guKu80lGhNhdwHxaf0UNzy4FHz4HZY9woVVf8saOgOWxeE9Jhzmiu605qBG8FKDPJnE6lHaQB0cIy/bVKPZ+lxOACFS8bYCKrDtFE7Xz/nmp2DqgJwS7MfjgcZVREazBpUofkY/Ix0Pp+wDvO+SKu+xqoG8B5zJdhYc9QgBphf4hVEDZDytgxU7DOAr203UowH+BBP8b2i5j3nANM2Le+ICTMYsxQ86uKZTks8BtoPoOOiBEGRktfmyeHGZjiY41AJqud1Cgx9g==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(82310400026)(14060799003)(35042699022)(376014)(7416014)(261026140227099003)(261021121427099003)(261028144727099003)(10067099003)(261022105027099003)(261026121527099003)(261102123227099003)(261022113327099003)(261022075727099003)(261021123027099003)(56012099006)(22082099003)(261009223027099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MvCDjJnFvN0pWE9+fKJEoeFi1YaQQj3sBdntifQf0Qr/f4XgGiOwFk9qdj9HliA8UjE4SsmRscgyG67keXCPtzz3BhsxtWdRn9lUAHSoAGuceVO8ZdSbaZdePCQbZEjllQwQDK3/L74LwJ2+P/ZlPCIF37E8B0U/PWfYppVd5+475lhEY04MyNiV1t/Hjw8u1vzN1Kx5DCqjl8SB4QkbEegwndpzq1HQwU8etakFgGG+VheWUbuUi7paM5u+7BQZzPKgK4A14ZlTzflwKlRsLQ3xwswmTVLVsouqgMd3mIFyam9QTyOXXhs31LdB0I/PRkO0O+LCyYNBY13XWiAYkTYpYuFFqllqYGqvme9CRB431QXdNz59sr1AncpXyGyJ1mV/zdoweOugTWh5CV37uuXYMHbBnUssEcr2p8ogL1MlqCkRevlff61BYTvpLFpA
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:03:53.9844
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c80c56e-1432-4e1b-9183-08df550a2f50
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B1.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB3PR08MB8793

Hello Yazen and Borislav,

Would it be possible to get some feedback on this newly re-ordered 
patchset ?

Regards,
Pierre

On 11/30/26 18:03, Pierre Gondois wrote:
> The CPER Memory Error Section allows to report memory related
> hardware errors. To support:
> - up to 64GiB DIMMs
> - DDR4 (bank group and address) and stacked 3DS technology (Chip ID)
> the record was introduced a short-term solution:
> - Validation Bit18 "Extended Row Bit 16 and 17 Valid"
> - an "Extend" field at offset 73.
> and a long term solution: a new CPER Memory Error Section 2 record.
> The new CPER record was introduced in UEFI 2.5 spec release
> (February, 2015).
>
> This patchset aims to add support for this record for existing/future
> platforms that might/will use it.
>
>
> The support is mostly duplicated from Memory Error Section handling.
> Other than differences coming from the content of  Memory Error
> Section 1 and 2, differences in the support are:
>
> - v2 do not rely on a compact "struct cper_mem_err_compact" struct.
> This structure was used to support older versions of the Memory
> Error Section (1). This is not needed for the new structure.
>
> - The compact version is also used by the tracing framework.
> To avoid relying and propagating a non-standard record format,
> through trace event (cf. extlog_mem event) the new trace event
> prints each field individually.
>
> The last patch of the serie was only build-tested due to the
> absence of relevant hardware. apei_mce_report_mem_error() and
> arch_apei_report_mem_error() implementations were also removed since
> last version.
>
> It will also require a proper handling from the rasdaemon. Applying
> this last patch without rasdaemon support will silent the reports of
> Memory Error Section 2 error, cf. ras_userspace_consumers() check.
>
> Future:
> - _OSC support (if agreed)
> - Addition of arm64 tracepoints
> https://lore.kernel.org/lkml/20261023170405.000060b8@oss.qualcomm.com/
> - Emission of lossy CPER Mem error v1 tracepoints for legacy userspace
>    tools
> https://lore.kernel.org/lkml/at0rs4parlHFGI7k@hu-ashoraj-lv.qualcomm.com/
>
>
> RFC: https://lore.kernel.org/all/20260929074659.2587216-1-pierre.gondois@arm.com/#t
> V1:  https://lore.kernel.org/all/20261019145643.1877246-1-pierre.gondois@arm.com/
> - Corrections from Jonathan's review
> - New patch:
>      [PATCH v2 4/6] EDAC/ghes: Extract error report initialization
> - Last patch not in RFC as it has been reviewed by Jonathan@
>      [PATCH v2 6/6] ACPI: extlog: add Memory Error Section 2 trace event
> V2:
> - Updated ghes_edac_init_error() to ghes_edac_init_error_desc(),
>    which now only acts on the input "struct edac_raw_error_desc"
>    + added lockdep_assert_held() to ghes_edac_init_error_desc()
> - Accumulate failures with "queued |=" in ghes_do_proc()
> - New PATCH:
>    [PATCH v3 5/7] ACPI: APEI: Extract common memory failure handling
>
> V3:
> - Added <linux/bits.h> include
> - Used pr_warn_rate_limited()
> - Removed one warn for smbios handle overflow
> - Replaced __string() -> __string_len() in trace event
>
> Added patch to us scnprintf():
> - cper: Return actual bytes written by DIMM location helpers
> Added patches to increase buffer size and prevent overflows:
> - EDAC/ghes: Small buffer fixes for mem other_detail helpers
> - efi/cper: Pass buffer length to memory location helpers
> - efi/cper: Pass buffer length to DIMM location helpers
>
> V4:
> - Re-order patches + split patches following the suggestion at:
> https://lore-kernel.gnuweeb.org/linux-edac/20261124151417.GB2156781%40yaz-khff2.amd.com/
> - Update of the commit message following the new split.
> - No code changes once the serie is applied.
>
> Pierre Gondois (13):
>    efi/cper: Prevent buffer overflows in cper_dimm_err_location()
>    efi/cper: Prevent buffer overflows in cper_mem_err_location()
>    EDAC/ghes: Rationalize buffer usage in for mem other_detail helper
>    efi/cper: Use BIT_ULL() for processor and memory validation bits
>    EDAC/ghes: Extract error report initialization
>    ACPI: APEI: Extract common memory failure handling
>    efi/cper: Add Memory Error Section 2 structures
>    efi/cper: Increase memory error record buffer size
>    efi/cper: Add helpers to handle Memory Error Section 2
>    ACPI: APEI: Handle Memory Error Section 2 records in GHES
>    EDAC/ghes: Increase memory error location and detail buffers
>    EDAC/ghes: Handle Memory Error Section 2 records
>    ACPI: extlog: Add Memory Error Section 2 trace event
>
>   drivers/acpi/acpi_extlog.c  |   6 +
>   drivers/acpi/apei/ghes.c    |  58 ++++++++--
>   drivers/edac/ghes_edac.c    | 211 ++++++++++++++++++++++++++++--------
>   drivers/firmware/efi/cper.c | 137 ++++++++++++++++++++---
>   drivers/ras/ras.c           |   1 +
>   include/acpi/ghes.h         |   2 +
>   include/linux/cper.h        | 138 ++++++++++++++++-------
>   include/linux/edac.h        |   2 +-
>   include/ras/ras_event.h     | 102 +++++++++++++++++
>   9 files changed, 548 insertions(+), 109 deletions(-)
>
> --
> 2.43.0
