Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798601986;
	b=wE4vEdqqMSG7FeKXtNraRxDudRXKG2f5MlKLBqxFR2eHqZdW3hFftVvdhDbuqVd1LThj
	 IbLZ05u6R4849ytCcaKDeDxS3cQ+YY+C/2AblfFpoUwyZeLwn/TiM0blK/U096xx6+UaX
	 ZiVzY5+W3QGlhW8+CyHfeJ0keRssDk9pcaUlx12GksqEHhkGqVChtzTdRXpTEsFDYCZ1E
	 +E8yxltVl4TIyQtSyQJEu2KGNKZF+C++WvlXNStuONGnOMvt/4C4zcNZkdnM/gV3qD9OG
	 Vzow2Ah7R2qaM7ytX8qtfohVQv7qdkxBJXkgpPPDe2G9KzNK0cy3OM48w8l71mndj3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601986;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=kyoLiGU1dc7V70qfLc9C8alpH7uY9RdF6+2G1RCxE80=;
	b=GU5U5z0tluQtDfSPlL+mg8ymacJyF46wps2iGvniMbtEYPsgWPyA7rDupmVz5vYoarZ2
	 FnmUHWX+J3QlljSMoXK4ptorkjrEWYflZaROxme5J/sWIRXbWwJrltzyt/GwmzlZRYIjQ
	 0kT2qP5nUq7B1/d+CHKBJnyxkLMRkBsx66RuEwtBn7E+B8Y6d96+T9CsT4yKSxmHoVRhR
	 ayZyKpIr7gboXwqj76PoXRwdQLK6ZAXzoL4++BGPXheZfPn73CF4zSTccG5LZ1RPLUo+1
	 rN9jwjj0fKhDVphwyhcqjnvNP6pQULFWfkZoWee/3twp0frDCmSgGhFGYIeniIleORA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JACDv1B7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.67
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010067.outbound.protection.outlook.com [52.101.201.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A918606A31F;
	Wed, 30 Dec 2026 03:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A918606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JACDv1B7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mkbXQyuqYyBbDjw2aHczD1cNT+47XMf9O1Rdhwv7mmIr3NOv5x2SnlpzG4jx+I/ZatetVO9oQ7Ybn04cdRsTAwKSJM1NOFwTcQFAqZxQvtusPrJGxZhtCV6QXC0oRJ1HbmsP1Hp1nzSM4dTrosFppVGllcR6l23MA69jCKJNOQmjO/NzmVCvePJgirw5+xo85GK5A+cfNN9XeIgZ9D/K9sIxMiODLz4vfSW/U3kssLlAp1yu9ibPRStdFcHPrb8HwTHyq+J4+ddmMB1XhEXqd2QzSoBX200hqf1krAYqCsILFqR9wcn2BQJEK9otU22ybFeQM/KoyQfkJN9M4WjGzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kyoLiGU1dc7V70qfLc9C8alpH7uY9RdF6+2G1RCxE80=;
 b=LGwmaeLzMxtNY71sUXRdbYiXkyF0+J3ri+YddHEvi0098lPmZ0T3ny1Cl6nznMI4zSFqB/py467bVmmiVjEcK7vC3SH95W3ofkNWxvVTJr38psagrGr7ivMcCAGkIfw0TlJVbUsQPTcGrhswNthooxUrqDxOv1W4npyLQ+xwVpvZBJrAy6JEdn/RyBJkr2+DdZUPOhbUFG3hIDxX8un5aYByPcg5yvUXfjfYskHXaFz2JLREKY7lrkqrPO2dBtvLSvc2Z4Q8AKP4kZk6gjlDHON7DO4sfELPNjDfnM5cKQVp5JToSPdU+l6n7ISjVcjp3sLz5bjpE1CIfjKP81RwGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kyoLiGU1dc7V70qfLc9C8alpH7uY9RdF6+2G1RCxE80=;
 b=JACDv1B7SRR2qNc3eJJcVIBFbydPZ3YdM+Yyj3vmtreCHhGrW3PNdM3owkMc9+808QdieIqXHmd0/13sxvLDyq6rnb1rDtNc/M4XFNDUqvECFC7bewZk5peEifjQO4UA20JTEVzjmYUMAGULXfM8vElQH+UktvTnEb4hnkQ5/BABcjSk/BPfvZaKbz9VMyHQMrb9yR6lzTIe/0k8ZNFGdqDzx6WgF7P4nBilzZhDzZB4Pk8Dabq/HDqs/hL6d770PCD5j7jMT9a9qHCpsSvkr+VITzr+uSqb0YAV11dxLY+rE0Ksv/ePzQG5FSpnq1DHXBfviu2GSMeYvGstuS1wcQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by PH8PR12MB7134.namprd12.prod.outlook.com
 (2603:10b6:510:22d::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 03:39:38 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 03:39:38 +0000
From: Kai-Heng Feng <kaihengf@nvidia.com>
To: "Shuai Xue" <xueshuai@linux.alibaba.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, <linux-acpi@vger.kernel.org>, <tony.luck@intel.com>, <bp@alien8.de>, <guohanjun@huawei.com>, <mchehab@kernel.org>, <lenb@kernel.org>, <kees@kernel.org>, <gustavoars@kernel.org>, <linux-hardening@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/3] ACPI: APEI: GHES: Add NVIDIA Vera CPER decoding
Date: Wed, 30 Dec 2026 03:39:31 +0000
Message-ID: <1798601971103559000.3d5b050c944cb0c83f212eaa@nvidia.com>
In-Reply-To: <17765435-a573-4020-adb4-eb416b5dd28d@linux.alibaba.com>
References: <20260724122054.36162-1-kaihengf@nvidia.com> <20260804122318.88193-1-kaihengf@nvidia.com> <DLTA3UZV3REO.38GIFKJFC8B58@nvidia.com> <DNMJ6O0MFON4.325I7Q723VELZ@nvidia.com> <CAJZ5v0jYirp7AoEkdPWJNGs2bGmsuBbTUeacL7mKbu0Hj97AUQ@mail.gmail.com> <17765435-a573-4020-adb4-eb416b5dd28d@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
X-ClientProxiedBy: SI2P153CA0021.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::20) To CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999224:EE_|PH8PR12MB7134:EE_
X-MS-Office365-Filtering-Correlation-Id: a86b3f13-6c6f-421b-9f76-08df66268774
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|261223233116899003|376014|366016|23010399003|22082099003|18002099003|10067099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	NnibvXib2xYWT49buICRXrI2Cc56BXe+fxhJRgpT/RyyLW7/y/EaWAI0XnQvRWZ/2FoV5+eFpoQA7p8IuGgEz+Uy8fjHxSKy8uViNgZKRiW+iSLt1fDQp8hNsfZRCEbBc/7Vtj/A83ZQudFlyARKX+hIvRHEK5fr/7UUX5TG7MXkf+dFaMaVKP4EF7yQv0eyLxdIAnenHDg7oz64Zz6BfvEAy5MQHWvl1xIhfMkfiTm+/4DSLUPTNlhOHoDt8Q5aaa4ZFkX8Mudpew+v8NOMD0g3lsLnbpisnSFkKG9S8sg00thZBwcfW9MNx8VkAg/kAATKhFUtLdygzo4Astrn0SZVtvoUXn1OO6vB42j8oC/wJ+MKqPsGuRZ1TF867PM47soqfr9numj+O/UZlcj3AF81/SfTZtdhL+4j6g15EX6quC/bbZ0V597e1sY1bcinxvpTPTRxXfp/pTsMsEq9PshUlnA6mHYHFJFVoGRKVPwqVCBZeTgdyH3mGq69zgxmWT8wZakMaPui/9H8oF22JVgDuw5RNA5rt1zLye3Ppw9nJyIC8xf7rYFkt67iL0qZs9zlKYkzd3aMskkAS4GLOm7kUbrPGMW2EhUcKtsTYe/JhU0rU7AlfqDB3qFqmyBL0NEpXm1mOm0Tpk43K7jhdYOqHDdrpgPfJ63PaVl56GA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(261223233116899003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eXVGVTVLK25xSlAxdGFVTG93RWNXNERRdUNlbXNOMTlBb2NqckM5YmZFM2Ry?=
 =?utf-8?B?MlhjRjVwV1dMeTlpdllXRXpzR1Y5UkV1SlZzUThjS2hmS3pacnRuNzBFUlp5?=
 =?utf-8?B?Tzlmc0JGb0t1ZDg0bDlHbGZuVStrU1lHYmZzUlhseDFMYXpFTVJkQTNIOFgw?=
 =?utf-8?B?eDQ1RHZIdFl6Y1FJMyszQi9qcUtRalRxTFk3aWxnWEMwY0JCVXAwNjZmWVpu?=
 =?utf-8?B?UVpvR1RQNjJ2QVBOampzSi9SaDY3WGpHazFZQVdrZjBYSEFlakt1N2FnY1Fp?=
 =?utf-8?B?ZHdOTlFobGxoTGFSVkxZNUN0eEVwYWZiZWRMZGxWMi9sRjRDRUkrYVRxMHhl?=
 =?utf-8?B?MlBGaDdRWXR3a0F4QU5hMlJCNDRsdWNjMGp0K1Y3NFNPTTNEemV5dzg4bU9B?=
 =?utf-8?B?UDNJYUlmb2EyMUZpb3dIcFJrVWRIb3pzVzZQbCtkQnIwU1ZoQzVlSC9GNnZa?=
 =?utf-8?B?eXlUL0RVL0hkai84dWFkcm95VG81Sjg5Y1d3em1RVWtVbWNob3NIeUtkcUJ4?=
 =?utf-8?B?L2VRbjNFQTBPSWM3SjBmVzhNMytXakNZZzA4ZG1zOXRWUlVNSEJIYStFL29U?=
 =?utf-8?B?WTlrck9VemNpa1FlMFZNMUtWUGwycnNLVExOSG1Oc3hkMGdQRzhFcFBuaWp3?=
 =?utf-8?B?VEJuMTl2OG5KQ1AyN0Q0WFB1aWpWZTZraFNlSDVzRVdSTEVZbXF2TEp1ZFpW?=
 =?utf-8?B?aVFGTnhwMGNzUUVOaEN0YzhtZENDb1RaV0NNa3BGa0k2QWNLTEZWdDkwSzZL?=
 =?utf-8?B?czgyUGZTS09mMFJZWkxIMThxOXY3RDlCT2sxdXc4VGxlNStWanNpYkJjZlFD?=
 =?utf-8?B?OHpkbm1UNGI0c3ppV2NsNWFrWUdOVktZOHA0enVjdE9COEhwb3k2R0ZkSFlK?=
 =?utf-8?B?ejRDeUFJaGRiV2FrQTROVmEwRUF5NjJ0U05ESll1Q0lWcnkwRmhxaW5UcmNt?=
 =?utf-8?B?UmNhTjBvdjFmcW1IbnRUTVNzemRTelRqbkt2czArZ3NNUWkzS2dQZWQ2Ymp5?=
 =?utf-8?B?K0JPZDdRTTJHNzJiNkdVQjNsd1F4SkxIN21qclpvYzhFUWNYSHd0dVMwMWlq?=
 =?utf-8?B?ZFdGZG1KRkZ1elRHeXB5M1ZOeVo4dldhS014QlMrT3djcDREU0hQUXNaUUx6?=
 =?utf-8?B?UGdvaElOclRoOW9SYmFlVXdyM09ueS9kQVM2RG9yYUx0RUF0aXk5Nk9rbTh4?=
 =?utf-8?B?UUloMENXMW5HWW5oaGh6NTA3WitaeUpwbDJHMVUwUDZMbnJrbUcwTTIycVhU?=
 =?utf-8?B?ME5iYUhNQmcvL2lVWDB2UDRRd1JQc0dnMXlRU2FjUFM2dWJyRVcwdXJWazhS?=
 =?utf-8?B?N25iUzBLR2hZVS9abHVROGlQMFp6U3Jqald5MWJ3Vm9aUGFJbC9qYVdDOFlw?=
 =?utf-8?B?UUp6d0w2L1VjTVFTRzEyckJrYlFkMkJ2KzVxbXV2NExqMFU1aTcrTStvZTFv?=
 =?utf-8?B?RzNjY3RCaFdXTmVpSDJHL1hGTHdXUHExYjQ5a0huUjdMeldHWDJVYU05dG5r?=
 =?utf-8?B?R04wWHhZRU9JYXZua3lpQXI5VjJxN1B1Qm92ZFlJVE9zM04vWHBadDV0TUZY?=
 =?utf-8?B?NGJqSW1wU3ZLL3VLYXUzcjJCVllJai93bEV4REZ4dU42OE1DbjV5bXUxcCt5?=
 =?utf-8?B?c3ZieS9hZXgrUHJlUGcwREcrM01QUnFRT3JGODNnRFRWb0pKZ2tHUEV4eng0?=
 =?utf-8?B?aEdwUnBhYzk1MVBRVFZoQTVpRVhEdHRLcEhCT2ZxM0FmNG9mRUdyQzZ4ZXU1?=
 =?utf-8?B?NURHenI5WXgwa2o0YzhPNUY5ODJnY3pTNXFqaHgxUnJ6eUZLb3JwYjlpUi94?=
 =?utf-8?B?YkFUMkNDNzJCd0hONHBpcEZmVnJHTjgyQVBjQUUyYXNVK2N5all6ZUlSKzVN?=
 =?utf-8?B?amJpek42NHZSQzk5UFcvb2pvcjE3TkxNL3pySlczR2ZlZ3Jta1ZteVZKT3RZ?=
 =?utf-8?B?RHFkZTB2TVZvNE1uM1pvc2xyMXVEVndWZ0lyRTFya3J0MUd6OWEvU2FuNGhn?=
 =?utf-8?B?dHQ0Q2k3eHR2UVRjb29CWlpBbVcrcFJ4T25sajdhRjMvR2NIaXJZQm1FNXZv?=
 =?utf-8?B?VDMrWHc0QzdYd1ZyL0ZnMjR3dlQ4eE1lREhTRkN0SVdUR24rWUV6aG9SM0xX?=
 =?utf-8?B?OTgveVVGTXJOWHI1SHN6OFlaNU9tVDBiZ2xjRHlTeWNNaU4wNFV4cDUyNjVH?=
 =?utf-8?B?TUUzMU1DOTdRem92R0dzcWdjYkpFZy90c0RMVWNSc1FvZktMdWlDMm1RU1E1?=
 =?utf-8?B?WThpaGNyYitaaUR1Z2drSDZRZ3A5My9xMSs2Q1c2MFhNenN6VFJ0cGNqazJl?=
 =?utf-8?B?cUN5OFQ4bjFvc3hpVFU5U3JkdnE0K1ZDREQ2S1ZMYUVSRldLMlNuZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a86b3f13-6c6f-421b-9f76-08df66268774
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 03:39:38.0925
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1tMnyWcvmKfMC+N4d4ThLu1pnMOQ5PuDNgDq6sIYprNE8R8clFLLoXIyHwcChakoQqujCmeKX0ZsbqkfMErQbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7134

Hi Shuai,

On Mon, Dec 21, 2026 at 09:41:46AM +0800, Shuai Xue wrote:
> Could you please resend the patch set? I'd like to review it, but the
> original email body is no longer in my inbox.
>
> Also, could you include a link to the ras-tools patch set in the resend?

Thanks for offering to review this. I resent the series as v4 [1] and
included a link to the ras-tools series [2] in the cover letter.

[1] https://lore.kernel.org/all/20261229112426.76726-1-kaihengf@nvidia.com/
[2] https://lore.kernel.org/all/20261229065722.21073-1-kaihengf@nvidia.com/

Thanks,
Kai-Heng
