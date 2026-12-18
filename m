Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797629033;
	b=u05V1cO/nlC1aac3IWJWwjW6T6VjriJok5ct2S+EI5cdnupupo5Jfdb8QCenr8C71XiA
	 GbirhXSRATbxjl2uGJGjHeltvwevqHTJ3UxA907tKGFpwKj0Pwv9jlVhsylPbx16yW4lz
	 YJLjkrr5Bz5jfltwtnd1l0VJekHmWrhBuaJThbmk0V97Fig+/ltIX4AcRYMymVuFRmEz6
	 yvdnE7P3ZwCSUL+XM9R2MIcp9LqsafWLhaWyhOSQ23Vith9BRGvWcB4DAU7UwR3gK+QkG
	 W3E2792RnIEFjz+97mZCPdw8iId7Wxqky6P40kSIQF03uLnVr4z/mWN4A6XmGstVzOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629033;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Rud94ZyRFhtLQduRqDwSaXf3p1rQpx82l8zxaVYKpH0=;
	b=Im6dM8aDd/5+qLLPkmQdCZxsUG3K6gld/vHvjsEf7eedJafZ7r4zG1MVsRghhv0JYMbY
	 f7FrgG4JjFOJKwh4IdiJow6bTsvkIV50gU1fXh3CoB/Wx4yRR4fHJnt7x/VsPaEP1KaXZ
	 crJmrioXkSCiGA7ePTG675X55yO8f4CsdR4d1V38735K320IbBthldwUZ+3r/eAjOEn7t
	 ItkW6KVVALtD9OGrlW9u65WrH31eoVJherplgCUVETh5eUxtdyrRq8YB1qtmu+CON0IPo
	 +WxShtzFosZE/uIDpNCW6DBIismLZX+ConCKGT1uPfT/68AbzwawIeLxkywl1ZBfM8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XHoBSBIE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.65
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011065.outbound.protection.outlook.com [52.101.62.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D85D606A32D;
	Fri, 18 Dec 2026 21:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D85D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XHoBSBIE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V+sHkyeXOj2SNSoFhrlTJlO6IJSPPNp+9wSrZq6mQddQVTh3AQHtMGQob6V2RCloOoffxEGhvFPTHNIgCjRtfLcENe1flPZxH97uM1b7g9eu+t1rE8HopGRVNY7BC9Ooeh52zpYAq9fF5i6dgwEkrt97KP1ZprCJvsyRSVDYDjUszpVVvU/gKcQst/Kvc9XWqx7AqAeWnBYVbjhzEV3LY+hsEgJw7taFjMtfto8HmUAch5RDBkmNYI8FhmkIMtrfRmIKiZibfY5l1j2eO405bMrlEA6hTkQXht00ImzxhgNCb6BTl1bTUpBxre0y0LACIKa3q/AQw/EfOvIVohlK3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rud94ZyRFhtLQduRqDwSaXf3p1rQpx82l8zxaVYKpH0=;
 b=yefhFmg1E+vZmh2kgvxX/g6PpX2JZbIc2HUe4w8xTz/bDGj6OZSiK8q3BssO1SzyQEiYbPOPUmzr8MR2TwZrVFhPMujwH2dORTer7vxAhJtUa+U8B4oj6DZslLG+xh4nP6liE6BLQrmPzD82OOyJldmxVv4qgD+fTE0TGDycsnF+DUOtrSnVFP/gDa3oJzpM1gtorbfc4TGuSdUTOJwDop0hgJ3vGT8SLZm0EhmWGV6I690fw76OhB26SYzNWU0sXvlXg57wbwoQi495eyDigv35f299exqb6YGJdPkm8XKec7lAolEtD3LZgx0p3ucGcprukYNgQ7e+TR9RROjdJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rud94ZyRFhtLQduRqDwSaXf3p1rQpx82l8zxaVYKpH0=;
 b=XHoBSBIEzSjHygrU0D+Vh3OjJDrpvVvok6RoiAIbz/MRTczeSaWyezjjhucP3tfABCI1YMlvP/vEwvXSRXT027rMz5zU88dtWv7v2qjxbEPjI/hNGTvSfD9LNxesUIDI9mvDXA9qr8Qe993Ev4JjSMda1UTu0WsdJZk2Rlg509meYQfzu8r0aTDBXY5UUeKhq0qszT6HGjvREBi8pbFAsZljk+KITkSWhthW2YxFmHfyG64cs5wT5Eqp+PteCUKEXUC0CB8zIKrTv2LVTl8Nb8OVsa0kR1/74ewbwleHh99/8aBPA6HdS02uRTFYiWPvR9UfSeWMW/F1XcqneLAvsg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by CH3PR12MB8212.namprd12.prod.outlook.com (2603:10b6:610:120::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 21:23:49 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 21:23:49 +0000
From: David Cemin <dcemin@nvidia.com>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ACPI: TAD: Check for a missing _GRT return object
Date: Fri, 18 Dec 2026 13:23:43 -0800
Message-ID: <20261218212345.1998996-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182809.2255707-1-rathodpriyank@google.com>
References: <20261208000205.1191421-1-dcemin@nvidia.com> <20261218182809.2255707-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR05CA0116.namprd05.prod.outlook.com
 (2603:10b6:a03:334::31) To CH0PR12MB5089.namprd12.prod.outlook.com
 (2603:10b6:610:bc::8)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|CH3PR12MB8212:EE_
X-MS-Office365-Filtering-Correlation-Id: 69b6ff4e-077a-4c23-05d1-08df5d4d34cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|56012099006|4143699003|11063799006|18002099003|22082099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GAnbdywtniGP1eEPXvdLSoxYiUy25CwC/FVg5CVn8J64W4r72zgHO4tBXkeXPUpLnWYNA875IvDHopkWTuMOjU4xilTIHnOwh+zuT1MYZ49UTNPUvBe5rhzhqoXiOLfmSRFDXSpkAYWXnrrTtOgFZO0mDjuizJfsMZtTF7qyJ0gXpO2eI/SM0BBGjGrISZamPAOxilv8leQrvMRPxWgwidB5TarjVkJum++8JfVlGSIPAAeHUlbT0zXY4AKTtYyoCtlqaZoSqJLjHU/WICVOGikjEHCfjENN0vzILlX1o+jB+heKyh1wTeRgPKRAlV8NlSwxH3t0VuwNT+WEXUkaYpzP4xfxRSBpFLuVXyW92v+CCr0c8IojS1cXaNX+FRnavPQU/WbTwGQaiM+zL6sGkWv6/22opVhwmhHeF3MyCRozyUjayRpfZnjIGHXaWx6uJMnQssRpn2sXCghbQnM8OFWufRTrV5A4M6JmRKiBq8njlQY17dUcvcpDdXbUN2vzboscizkpc+O3RXN/xSppeTuQeu/snvdiBCRvfwWiYneCWFqLH8NQaK4UXK2A2cmYTLLUVi8vlDcxFNd8Q/siRyL14f2RgsgOXwbLad8kDWxL72nT3XzL31D6MGrj09plFJDHIlO5vnBHxchafxjwu2E8h4mszwBF8XUn7wVuUNU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZHNjaThzcHVxa01XUlNhbGlYWGg5U3pwTVgxQ1dYZFNHY1I5NDNqUlVDbXQ1?=
 =?utf-8?B?RVFHaWtTMWtFQ3N6M2F4RVhGWERobm1uTkhZUXpSRlB1TlY1NXJaTURRL0Zu?=
 =?utf-8?B?VnpXQ09iUUE2cEVZV21iOWVWcEtXRVlTQlh5TWdXNjdwZWtkOGN0MnBrL3pY?=
 =?utf-8?B?SGJRVzdNQzlzZUFoMFRnUGxDamYrY2t6OFRQSG5taW5DRWdWckY0dmdKZmZD?=
 =?utf-8?B?SkRvTXlpb3EveklNblNrOE9WOE9zZ2h4TU1SeWduUjdrRXZFVnZpUHZqeHEx?=
 =?utf-8?B?Nm9mS2pndzhtMllIVjhGVDdBZnRvNVpKMjNGdnRBWkhxVFcxMXFleTlIQm9q?=
 =?utf-8?B?ZWduRys2dmR4ZDNUSWlCbU5XalFNc1V1T1oxWGl0WFYvNERTWWNiNytqWWJO?=
 =?utf-8?B?ZFludHNVQkUvQ3VJU21KRzFpakdUdTM1NFk1NXRSdkpSTTRMR0RwSG96SGNx?=
 =?utf-8?B?ZXFpTm5DSWFhOXlsNWtOUDI1R2o2VXREZ2VJMkRGRzhMbEYwTiswNWNqTEdh?=
 =?utf-8?B?aEZxSlczVUFJNFl4MW9Ub29scWQyOWtjQ3hKU0RpaGtERkNTTnYrU0JiMXFS?=
 =?utf-8?B?OTd5Z3NQQ2tZcXoyUHJkSTdvaGQ3cWVVbFVEQU5FTXBiek5mMGdaajZDUWxw?=
 =?utf-8?B?cUJZc0QzTUZEVFZoY3g3bk0yUHpnblA1MEZaRExvVSthWExtWHZOS3grZTAr?=
 =?utf-8?B?bURUbzZBTlZkT1dOOHNnOHRJQ0UxcHZWV1I2ZTJNSzBUN2poTFJEc3VmM09Z?=
 =?utf-8?B?Vmk4Q1hOMDVhSXVrdXdMS1dwcGo2MGZZcDhMaUlUbjlsYWE1dWlLYjJSazJl?=
 =?utf-8?B?REtEQzFJTXlaR0dDSlBwNC9CU25rVVZORjA3UExPZTdtclduOXZCR0tQS3V3?=
 =?utf-8?B?WXMrZVoxU0VOYVdEcXhkVHIrQWNVcWJhVjZTMHFCNmlaN3FkTnJWM2pkSkVw?=
 =?utf-8?B?SU9yNWxsZ0RWMzlhYzgvR3ZFWER6TjE3N0kySXkrNU1RM3FFQjMvMkJUNHRp?=
 =?utf-8?B?M0xidGREV0FGRDBqSmM5REFDK3pUNit3ckkzVVVTMW1tTEIveFJVeFB1eFlM?=
 =?utf-8?B?Smt1Yko5TnNmRG43WVZ6d3FRbXFRanRyeFlpejZyVGhQMWRVMFNWeDhIdi9i?=
 =?utf-8?B?RG5JRmZGTG9DTGRiQ0loeTlsem1XaFFKSmRidU9qS1ZzNzl2Yy9WVWNsL2xJ?=
 =?utf-8?B?QTluM0tVVUIvMEF3bkdybUZoZ3Q1aGdXNzhxMkNwMm5CdkxucTM5VDdrMzhK?=
 =?utf-8?B?NmlWTTZuaWNXTUFwbi9VZUJyZTdjbGlTQU5maEY2R3VRbmtiNmljcEprTjlx?=
 =?utf-8?B?Um1Fd0U2K0pIUWE2aTZ6a0R3TnlGWGdDeUNLTnQ0Y3VmVXlhRGU4T3M3c2g4?=
 =?utf-8?B?QlFCYUxKZDdQOFc1K1ZMQTAxN1BpL2JwSVcvY0N5WmtTWkZQWFBIVzltY1E3?=
 =?utf-8?B?Slg5ZHBzelUxQzlsTkxmSTl4RWN3bFA4MWQ5Q0NQVHJqS2FQY1RjZ0R1Rm8x?=
 =?utf-8?B?dVduUllub1NqM25SVmQ5TzI4Q3hyZWhRSzM4di9nVnhMemZhekZFTDBsMWFR?=
 =?utf-8?B?emVFbTNON29LdjMrZjIyR1psU3krbFVlZVFIT041eUVvQ01QSXp6VG1YSlh2?=
 =?utf-8?B?Qm9ML0NhWTI5VzdvbmRNZ05pWitjSVdoOFdsMXIwaGRvU2xmZU4xcVNBb2k1?=
 =?utf-8?B?WHVNUzhiRWVFT3JDektkUnhHckhqN01QSGQ0MCtXOEtLZDBBTytBTm10bTQw?=
 =?utf-8?B?RVlVMk92OVBmRnVjTWU1RnBGNFMxRHo0b1lMT3VCL1J6R0sxNlhYY1N1ODlJ?=
 =?utf-8?B?MlpXNGd6a3ZXRUxYanYwNDZadGxJSEM4VThOZHdMZG02RE16Wi9XUGNWT25V?=
 =?utf-8?B?ZENGSDFrTXR6VVNnNURHdjg2K3VwcVN6MW11cTMvYTZ4ZVUrdUxzaHNNRTEz?=
 =?utf-8?B?YnNzOWw1SVI3RXFJdGY0N1pNWklqVEROdHVWeWhDdEE5MmlKb3RhMnplL3E0?=
 =?utf-8?B?K3FDdkRTYnllWS82T245SGxacWZzNElqQjYyTzliOUwycXJHTVFpUkhlSjRK?=
 =?utf-8?B?b3ozcTFkbHE4WXk1anRzQmQzYU5kNDJnSUJqbFptSWtZenZSVHF1NVFQWW8v?=
 =?utf-8?B?ejVWU0tKK0VWNi9OREZmcXlGeTlyY21yb1Qyc0JGL1RWOGZ5c3F4bWkwQnpa?=
 =?utf-8?B?RysrcWQ5VFVUaStRNXVoc3lJVWJmc3NaTEZXOUhvWEl1Q0Y0a3ZFNlFVWWdY?=
 =?utf-8?B?MXJGWVJ5eFZjQ2E3VlhER3BXZmpYdzdrdjF1L3lwUlFXVWFXcnNCR0NkYmlm?=
 =?utf-8?B?SUdsSnBDbFZ2Y3IyV2ltcVF0TDRzckxTZXQzaWxuMWpObHJvSUo1UT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69b6ff4e-077a-4c23-05d1-08df5d4d34cf
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:23:49.1744
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9fgGOEmtjg18xYRxB7zH6eWBS2cm0uJNhtu67NPth4gdWADLOqw9dv7RZMVHF8ANUqG/yKCE+aB8clzvP5t/qA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8212

Hi Priyank,

On Fri, 18 Dec 2026 18:28:09 +0000, Priyank Rathod wrote:
> The fix itself looks right to me, just one nit on the Fixes tag:
> commit 95c513ec84f7 ("ACPI: Add Time and Alarm Device (TAD) driver")
> didn't include _GRT yet — acpi_tad_evaluate_grt() was introduced in
> commit 3230b2b3c1ab ("ACPI: TAD: Add low-level support for real time
> capability").

Thanks for checking. You are right, and it is already fixed: v2 has the
corrected tag (3230b2b3c1ab) and is the version Rafael applied.

v2: https://lore.kernel.org/r/20261208213637.147503-1-dcemin@nvidia.com

Thanks,
David
