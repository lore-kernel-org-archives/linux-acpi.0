Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278904;
	b=nzlXh/c93qtu0gEmHNk9tICxeoyn1H//qNbr+WPmzcQ1GN9BMDE1f1ReiHjFOETzeJYQ
	 dYqdpxslU2jS7FeeMQ6PKzXkCDDVp0FZ33WxMs24sSxNfiQ6y9e7V54FONvOzdY5hieSw
	 9rYhiMWMY2aezhgoNG/qxlh50OZSm7SjPKRAs3hDkABZDsoykGQXf22BcEeaXcjHEGhtc
	 7WNd2WePhNttKNqychKwNSCTwIY4e+abrh/BS3eJv32l+AA5CSq6PFKpSCNoItrMAzlBO
	 W2T/dQpHwhV9KHAOZrygBn0Q3EUmVfSX16XSuklrsgnz8HGdwfJhhz+Wm3kzwE7JfwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278904;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=935W8HVMBpLvWv3/y8z7plQuMcR2tzdC4pXMbcOhXgQ=;
	b=gI57sxIxrP+daN5WZggIlYtVTM1gY1qRmCeriXo5M4LIrgsCJ37U8ofEHGB8FO2XoXTa
	 tFR4YgDevYDNp52RZ4ifAJzHRIvjCLpxCiDznB8p/LnqoZCJdUSVnIk0xiGRTP2aycRCg
	 RHp7OngWpCV6kekfBhhcGptUuzZFVJiE0PFoT9PbQTJSoEm41GMWFItWFfQTgWgOKSac6
	 dzV5bHEFQqDEu7C1Ifg9utfRtGLkLURRDhRMREP1LLHwZAxwcC+wtg77shaxLr2FraH/0
	 1+S8JI1kgaBg3lFoBTiKXePHmdD2Se8ckeYb1r9O/opoRdLQx+Oryqk2Jn3CbJca0ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amperemail.onmicrosoft.com;
	spf=pass smtp.mailfrom=os.amperecomputing.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.75
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11021075.outbound.protection.outlook.com [40.107.208.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C57606A322;
	Mon, 14 Dec 2026 20:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C57606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amperemail.onmicrosoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=os.amperecomputing.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yaJyoaSWYdUNgc4rEpSSHxK0B4qVNkwCtYeMk4QzziDx6ZfQT/8vauErzdsmjHAPv1MbuFGq+R5d3g6Nd6h5qjA+g2pKDq/P8hNHU1FmJLrRLk4V57pp9L1n7ZVIZfdkdX+v9qnra6ZdbBhJd+g6n2xCAOHZOkH90nZqf0fAXL1i2uxC9y8IjRuTp9b5gecBtAkhC58IzvGwtuCcHGSESWp9Yr0TXv2e7hNKAww0bR333SIxeihuLTldCfx+jNRPXj/PYSH3JJrF0jaLeUoxy2TBQ1xFCTaZ/HZQomVYyptJpixbewiabPagsWwPXwIyGv6edStMe2iHKtyOuTfYYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=935W8HVMBpLvWv3/y8z7plQuMcR2tzdC4pXMbcOhXgQ=;
 b=JdVObwZitpuRaUDFB1I7qFrBI7ksuTWzu4kc46+G+yA9dxdzmcYb6n+HyZyG1GBz/jPQ5xjBkiQ6Az/WcAujZiOi3xf5n5ZRFdbxJtoh8r4iCAzlpw4I7heu9EozeWrzKeLzuZR7yBrr3NS5KJ88Mv771eayDM/woie22xXu/MwPRj4owEv2rQnjOC0oq1hOS6J/u0hYHIMuWOallStdkmZF5kPOD51nh3cFgvIw1O66KmjBP3xiYPlCraJNY/9dS4LJgHNhtVefu24DVOeuYv9ye70dQ9N24HJEsGrVX5r9sd/6CD3I4F4fn1MwPaMhitP90WFwToZs107VQi8Nvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=os.amperecomputing.com; dmarc=pass action=none
 header.from=amperemail.onmicrosoft.com; dkim=pass
 header.d=amperemail.onmicrosoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amperemail.onmicrosoft.com; s=selector1-amperemail-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=935W8HVMBpLvWv3/y8z7plQuMcR2tzdC4pXMbcOhXgQ=;
 b=E4teNddJs311o2hiLUI2fxC6CGgNsyJbMQ321eqP4eI8vhc9z2MToBrV5VLBQdZJRmOiT0UAE7De9aKoob3ZYcMgLpTe5h5d78APpvdZKA+cfA6BnuS9DPynzeyxamzwbJHg4v5+V4NuiVhFd+id1DfoB+2WLEFoh5Cvsd3eAt8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amperemail.onmicrosoft.com;
Received: from LY0PR01MB165754.prod.exchangelabs.com (2603:10b6:404:212::11)
 by PH8PR01MB999822.prod.exchangelabs.com (2603:10b6:510:3c3::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Mon, 14 Dec
 2026 20:08:20 +0000
Received: from LY0PR01MB165754.prod.exchangelabs.com
 ([fe80::76a1:3b69:a2fb:3b2b]) by LY0PR01MB165754.prod.exchangelabs.com
 ([fe80::76a1:3b69:a2fb:3b2b%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 20:08:20 +0000
Message-ID: <c090aded-dd48-4a29-888a-e0ce6c2d3ea9@amperemail.onmicrosoft.com>
Date: Mon, 14 Dec 2026 15:08:18 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mailbox/pcc.c: ignore errors on type 4 channels.
To: Sudeep Holla <sudeep.holla@kernel.org>,
 Adam Young <admiyo@os.amperecomputing.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org,
 linux-hwmon@vger.kernel.org, "Rafael J . Wysocki" <rafael@kernel.org>,
 Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org,
 Andi Shyti <andi.shyti@kernel.org>, Guenter Roeck <linux@roeck-us.net>,
 Huisong Li <lihuisong@huawei.com>, MyungJoo Ham <myungjoo.ham@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>, linux-arm-kernel@lists.infradead.org
References: <20261214160709.1203742-1-admiyo@os.amperecomputing.com>
 <20261214-ingenious-sparrow-of-energy-ec57b2@sudeepholla>
Content-Language: en-US
From: Adam Young <admiyo@amperemail.onmicrosoft.com>
In-Reply-To: <20261214-ingenious-sparrow-of-energy-ec57b2@sudeepholla>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MN0PR04CA0020.namprd04.prod.outlook.com
 (2603:10b6:208:52d::19) To LY0PR01MB165754.prod.exchangelabs.com
 (2603:10b6:404:212::11)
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
X-MS-TrafficTypeDiagnostic: LY0PR01MB165754:EE_|PH8PR01MB999822:EE_
X-MS-Office365-Filtering-Correlation-Id: 02fb5c6b-6273-4130-da47-08df5a1dffee
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|7416014|4143699003|11063799006|56012099006|22082099003|18002099003|55112099003|261026121527099003|261022105027099003|261021135927099003|261021121427099003|261026140227099003|261028144727099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6CzY2Utx2VC5UMaNtZQ5vIy9K9yHxwAAXL1azRHErHhirAAIH0sD4+0Xq0d+XTj0nYBjGfRuvFuSBNrdULW2l8nEY2vGfQ+qr8qIvJ2iucDUlrRqEsZGNRWgSNLpJXsZwwlSurxfNZAX/JWrk13vA0Q1IbfZOSinhv+f0wuN/hbYJwLUEjTFn5uQEeAH6evkUV3gel3ygwdHlOvQlkzEiuC9YLVMzrg7AbOmt17OLEaq2361zC04yok6W24j8ahKm5O3YOX6jm0wRuctHIQZL/QcZwHLTRLTIEn9D2BHviCEWiNTZWxa5/dA8BTeo8tjOF5njI+xf8udM7dHn3K/nVGVJMvrCEKjRVJlbAGNOiUZSVotFmGkkL8H9KJwStGcy2Ld0akNbAr5CWqinscbzyliXJ75G3IYs3Z3+7n2Fmhq5E8LXoPE5rNwrzqom32CYy/cKCRBbZKb9EoGzASdqCpfs+vbQAUpggYtxzuqlXWD0BxI00lqvfLMS47W7+8ERluPL62VI1lIEwXaRLOhnIKxQN7/eh7YFEqWJ7EMCwEJG/JNCn1zPjKoF9tuBbt7Hq34bH1NNCet2e4AqsEJv1jhpfIAg0OwK24IuJ1T0ck=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR01MB165754.prod.exchangelabs.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(55112099003)(261026121527099003)(261022105027099003)(261021135927099003)(261021121427099003)(261026140227099003)(261028144727099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?czdneDlVT1RueVFRZmcyZnEwZGFMZHB3UVZ2U2hDSllTNktGajF0N1crM2c2?=
 =?utf-8?B?dkZoZnlzenJhVW9oWldOMkdsbU0vckNUZ0lzY0JPN2lRUVpvRG1zL21Yd1RN?=
 =?utf-8?B?WUl2Mko5dlRucHc3azlva0RrTXBpWlJqcWh4akl6VXFPODNJcllWWkdzNldC?=
 =?utf-8?B?L3BFS2xtSzlEcFIyZ1UwNm9maTgyZWlNL2ptRzRRc3lvRDVXTVM4TlBDaS80?=
 =?utf-8?B?ZytNdnRCMWlTQXh6cW4yaFBwQU85eDdKK1pXRXJBZ1ZUSVJyMWsrS1Q0bG1J?=
 =?utf-8?B?MU03cVNWbXFWUW9nWHZoTmorVlMwN1QwdDlVME96QTl5NmRVQVh0V1BTWUE5?=
 =?utf-8?B?Z1R5V1BJdlNUSGNjM05JTXVLcktycy9McHF1M3RmOUl3aCtBQS8rY0J4STl0?=
 =?utf-8?B?bjJ5NmxoMlRNNjVZU0xEOWc1aTM1YWJrVWxpS0V2QlFFUGJjQ05FZE05TDVW?=
 =?utf-8?B?bmpjVk5Fc3E5MGx4Mm8yeWRBSDYwZWdTL0V5Q1FPclNjMUhFTDV5blhSd29x?=
 =?utf-8?B?ZVVGTjdHaTZWWDZJY0kvRE1Gb2lpcjAwUjdncTJnbGVkYlhWNmhQYzR0dUd4?=
 =?utf-8?B?UE9lcjdMS3FCZ3pHaEZzQUpUeFhKMlpZNU5iUGZGOFNYam9JYW1VdzUzOWpF?=
 =?utf-8?B?QkdodW9BUUtJMWpVRU5oMDdHbDU2cEFSa3RlamM4M0dObXFuaEJsYkxFN2d1?=
 =?utf-8?B?bGU0ZDFscDgwYlVJdEdrckNrS3UvMUdZS25hT0ZNVmtZbDVuZXBxZk1aU1Rv?=
 =?utf-8?B?R0UySExQRWdyTTNJYS8wbnppUUduWTFjNmNaZkVHQXpGQVdMUm5oZXZ6Nk5p?=
 =?utf-8?B?VGp5T0pHYWc5WDZyNnQxRmFVcStEWnA2bGpXU3RKNHM5Ykkxa056Ry9aN0ZK?=
 =?utf-8?B?NE80cjJpNzB5YmZJNy96Y3VWcFZIODhmTG9KaEljbFVlS1JoMGVib2NIS0xa?=
 =?utf-8?B?SmlMY010MGNiekNYTWIzNmIyclNlM2ZDRFNsVmdJVWxOeDJSbWRxN3VqdXN1?=
 =?utf-8?B?b3BGSGxwcHVseHNGNldoWWhKN3V2bjNyckFwbjk1cWJxbmRpdFZ4Z3FqZHgw?=
 =?utf-8?B?U0pBVlQ0MUtlc3pVaDZna0JBZjFBUmh6Z244NGh0bVpUV0p2WEZONVJXMEtz?=
 =?utf-8?B?SkNub1hUTHlzSldpb1dhTXN5U09PUEkzM0Q5L1RJa2k0c3gxenlZd0Y0aVZB?=
 =?utf-8?B?Q0xKUzE3WTFvQ3d5VFFvRzNXWjhjODRLcTh0dVZpMmNZdmI5dXUybGlDTTNm?=
 =?utf-8?B?TVB4Uk05S1kvSXRBVjZqVFk3K3lTSFl0bFJiWTdtVGh2R1lkQkZodkZ1UWU5?=
 =?utf-8?B?bXhoZnJBNWFqRkV0LytxK1dDLzloUm1pZ0ZTdHNwRUJEVzJIWDNFRWNMZVlO?=
 =?utf-8?B?WHNnL3lTWjI1aG1UMnhBK3diYi9YTmNUNWRpR3dsbmRJUDFwZmVLNnBQa1RQ?=
 =?utf-8?B?QklRUkg2ZDVVaS92YWZVLy9RdW9yV0lzeHJvSjlXSkNyRUVKMnRDMjZxNVo5?=
 =?utf-8?B?cTlpU09BVnMwQzI5SDlVZTdTeURWSHNHRHViK01NM2NZSXdiaXBzRW03d1gr?=
 =?utf-8?B?MGlpS3A2czJVOVgxWExvSXMvT3IvaDQrcnBWQkZ1ckJQc3kzMnRaTXFndnZF?=
 =?utf-8?B?ZlVZUEU5ZStaZExRM1pmM2U3TXlsS2NRTHVMWlVUNHlLQTJJMnl4TEVvak5O?=
 =?utf-8?B?ZnVlQ2N4RHNSb2JXUHdLSW8rVFQvS2RNZ0FsNFdWZXNpbm9YZ1B2VkhHTG1t?=
 =?utf-8?B?VktpNVN0cXdSSWFrdzRvUzBKaGU5ZW9sd3grb0JyOEV3MG9PMXB4UGVHdmRu?=
 =?utf-8?B?dDZndXBhdmVIYkZrSU90MDFlQXAza093ekVzZi9nRSs3MHQ0ZnpIY1hpS3Q4?=
 =?utf-8?B?UlEvcU1GVUl3U3VvUURxVjl2NWVyZHBtY2dTQk9mc0FNNldveEpZZmpianVH?=
 =?utf-8?B?VDVQd0VrVEVSYU5jZVR4QUxCWFFIY1A1SWh2NE0xVzE3NUttREo5NTZPNktH?=
 =?utf-8?B?SVJkckdIV1FTYzlRQThPeGVGQXh6ZkE2V1o0R0UycEdsK3RTVzRodWdoZGxl?=
 =?utf-8?B?RUR2a0I0TndnK21HOUl4ZEkwZDNUSVM4V1drNHpCZmVyMGJTUm9XMGtxZk9o?=
 =?utf-8?B?SUFYdUlQRWdHVC82YlQ4WDlvYUh5czVKQjNNMC9JdysxVDdjZEFpdE9rOGR1?=
 =?utf-8?B?Z08yaDFjM0ROdDV4L2k1cHZWODUvL01wYWl5N0FHTlIvWGZLNE5SckZ3Y2dI?=
 =?utf-8?B?dUttMU5hbWtzME14RWlSWEUxK3MxZUJBcXhxbCtGTUpsUGhxZWgrUmZMSjVP?=
 =?utf-8?B?TU1DSGZGekl2MDNTeWNzdUxkRU90VFFCdzQ4ZmgyV2s3MExoZGd3TlAvQTdB?=
 =?utf-8?Q?YHiaoWRRIND9k2949ongIFl/EG9FdUINNM1Lrh4LFxjem?=
X-MS-Exchange-AntiSpam-MessageData-1:
	1IuebGdFBV49cl3mtKB+dX0mQUcwzFZGYs+Qlikht9K1P6CDLrKnZoH+
X-OriginatorOrg: amperemail.onmicrosoft.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02fb5c6b-6273-4130-da47-08df5a1dffee
X-MS-Exchange-CrossTenant-AuthSource: LY0PR01MB165754.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:08:20.4872
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3bc2b170-fd94-476d-b0ce-4229bdc904a7
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hgpiYaC/Zx4afzhnZ6bm4rtvBz6SnhlMk0lcwAZACpKSOwDg9YKzFqLLvj67Sq2m4DFZsRdmXfb0/rq+4K/kHRiDdM16nF0naoc9jq10xUWE0KiIx0QDg6iSPJXvdwMA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR01MB999822


On 12/14/26 12:59, Sudeep Holla wrote:
> Hi Adam,
>
> Please follow patch submission process.
>
> 1. Where can I find v1 and v2 as this is marked v3 ? It is better to
>     point to last 3-4 versions atleast if vN becomes too big to list all
>     N-1 versions.

Will do.  However, the change is identical to previous versions. I did 
not understand the reason for not accepting it before.   I appreciate 
this feedback, as I now know what I need to clean up.


> 2. Most of the submissions have followed "mailbox: pcc: ...."
>     Yours seem to change that pattern, not a must but good to have.

I had  not noticed that.  I will correct in V4


> You have been posting patches for a while now and you must take care of
> some of these basic things by default by now and not expect to be pointed
> out by the maintainers/reviewers.

Heh.  Obvious to you, not so obvious to someone new to this. Thanks for 
being explicit.


>
> On Mon, Dec 14, 2026 at 11:07:09AM -0500, Adam Young wrote:
>> THE ACPI spec states:
>>
>> "[The Error status register] Contains the processor relative address,
>> represented in Generic Address Structure (GAS) format, of the Error status
>> register. This field is ignored by the OSPM on slave channels"
>>
>> Referring to type 4 channels.
>>
>> https://uefi.org/htmlspecs/ACPI_Spec_6_4_html/14_Platform_Communications_Channel/Platform_Comm_Channel.html#hw-registers-based-communications-subspace-structure-type-5
>>
> Can you just refer the section by name as this seems too big and the link
> is truncated. It is wrong as well as it is pointing to type 5 which is not
> supported yet by the driver.



>
> You can add what change does, you just seem to state what specification is
> saying but not what this change does.
It is summed up in the title of the patch:  "Ignore errors on type 4 
channels."  I can try to make it more explicit.
>
>> Signed-off-by: Adam Young <admiyo@os.amperecomputing.com>
>> ---
>>   drivers/mailbox/pcc.c | 3 +++
>>   1 file changed, 3 insertions(+)
>>
>> diff --git a/drivers/mailbox/pcc.c b/drivers/mailbox/pcc.c
>> index 14dc4a187bfc6..28e0918a17445 100644
>> --- a/drivers/mailbox/pcc.c
>> +++ b/drivers/mailbox/pcc.c
>> @@ -271,6 +271,9 @@ static int pcc_mbox_error_check_and_clear(struct pcc_chan_info *pchan)
>>   	u64 val;
>>   	int ret;
>>   
>> +	if (pchan->type == ACPI_PCCT_TYPE_EXT_PCC_SLAVE_SUBSPACE)
>> +		return 0;
>> +
> The change itself looks ok.
Good to know.  I will resubmit it with the above corrections.
>
>>   	ret = pcc_chan_reg_read(&pchan->error, &val);
>>   	if (ret)
>>   		return ret;
>> -- 
>> 2.53.0
>>
