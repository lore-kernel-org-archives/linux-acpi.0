Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797293440;
	b=fqO5v+khYXmAp2d3g2umeEVmMVDIFz344eQ25rqUmaw1GcpxMIrPCrfAC+pXaciPy6mn
	 Sii8llcCf+VxprxFhFN6WvouxHu5iXty1ElZ0UlSCwCIi5OZvflisCq1UtNDDuJwa/2SC
	 VqMuYzydDb+zOupe3UdkJPeTVB/eGFTcQb8J97G5N5e03Fu/klfK78IM3Z6gmYCS0ZbhD
	 pmIjfFjDQVFhnQCJJ63TSr0mcIR8/p/Yeb4mX4TLhCI2yNwgFU+Nobjjs93X0CFZy3nOV
	 dMgFlZtd3f66hFDkjw+XwXpYMxPgb+MRNmPMMTxV4GcDwM4PfGd7kNVYiOzPrTp1jwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293440;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=2YlvwT1j4az0RDqtK0eKaNQddIyT2RqVWVSaWDJ9xoE=;
	b=Nrfk0jgQdyqgvCbRoWytfCpyk4cnN2l21y0WrmZHJA//Kmqa0AXBnvHWJ9J27qk4z8J6
	 1xsTv/DG6BezYp43Vb78xkmTZO90sQvqKqi/hDTiqbrnU3lYDpQOnUvtnTXRSbmgqTu2a
	 9gDWnBwlKB8lf9HqaCFbLgQp31GCXT7GQJltrMaZjheUPAYOQrwz3WMdTIZrjdV6UL2m3
	 RhJTEdl4c9DezKdImeMM57PdECjc6Az46q4bGgHf9VzJMhZk+Hh/K6Xnr9X++vxi50kXZ
	 HKPWq6R66PF2WELMF/PWJo8hqAm3nfcNu7Z6LHfhMwqT07nA2kxQ9C29CkKfUXS1LoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Qp711y2/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.34
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011034.outbound.protection.outlook.com [52.101.57.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AE8606A31D;
	Tue, 15 Dec 2026 00:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Qp711y2/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hlhhm4oiw17m6/GSIgcIB0bwASqV3DYY77BSYlLrXisz44xys0J6hm7o7pzWSvCEO3gB6H26IWsYSU7nvea1xxbbMg+cGO8+VtpOZMwlRBkiJc0A+GeKlEJFWZU6e9xONmHUh0KdDtA66lfHPtRRXe5CQ57m7F2RPvt0vEgYj0JYiQDnlECNrk8j7ATZBMOenFiz+rstuUH4wbZarLWHFxsL6I0JBkqJ7S+qDwtuhQVWh6fa2XUB5TtAA4cGACzkm6oGZmb1GNO3Ru9RsddIuiPHsOO3cyy6hXLqb0eGPv3D3KAfDv6qqkaYgxBmht26OJwjJUhpkNMi9GKJaXPjCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2YlvwT1j4az0RDqtK0eKaNQddIyT2RqVWVSaWDJ9xoE=;
 b=VR5qEgnmE4jJEMz4/NVUpJj6Bi/6td+JF66qB/0+saogWgrtzjRUopzk9qTr07+7akfdlU2M+wRPye5iefTagL51Zfc6PFqIdQ5PlYc/PrB/UW/8Nn4Ee+71rR3ZBtQo1Un9fsHzgl8Id8ICy42diQ0E+feUDLCsCwdyzyVb2/Sx5ivsFh4eQ1dUGlwUs51usVeyBdN/GGhYPt1Df4xMlzBsWrKKTlKPCblKAuMPkRKJBtU/DpNiKczked8BhKAGGZaw3/KMtMgpjo7+I8Nyx7iLQHx+kaNnwUZPobMcvKEcdTHgPdQfUxxEC0+GAamBDahzk+lEL2DO13ZDpxByYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2YlvwT1j4az0RDqtK0eKaNQddIyT2RqVWVSaWDJ9xoE=;
 b=Qp711y2/z7r8+cQP3o5uJapzzKYsymZ3fQsE9UBJf0lnwYBXHjK3rc0iRqmepICqn2WMHBcSVgi5MTEVAOQJTGslegUqqlVjmj8zp1hyBLvhyNDmptdKphVXqJqcljiOEAyPPmFE0nEkgwQ08IKc4X3QsOz0Ym3swe6Jjn36KPKO3VDn0OxSrFD4FToH7qjZyLYgu07OPj4TEiMqKasvaL6HDFJ3cnRw/XgK/wButg1aPnOXKD7F82gJtaarbPP+BmWhEaGnNLf+DtHGcGN2RnIAsFhBMHr1N9shNXMjosn+esFoRR1bJHtw2wcPd5L3lj6hRL7U5pU15FFJkU3thQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB664020.namprd12.prod.outlook.com (2603:10b6:8:3e5::8)
 by CH2PR12MB9460.namprd12.prod.outlook.com (2603:10b6:610:27f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 00:10:26 +0000
Received: from DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf]) by DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf%4]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 00:10:26 +0000
Date: Mon, 14 Dec 2026 18:10:22 -0600
From: Daniel Dadap <ddadap@nvidia.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
	Denis Benato <denis.benato@linux.dev>, Armin Wolf <W_Armin@gmx.de>,
	"Luke D . Jones" <luke@ljones.dev>,
	Riccardo =?iso-8859-1?Q?Zangh=ED?= <riccardo.z.dev@gmail.com>
Subject: Re: [PATCH] ACPI: video: Add quirk for improper dynamic backlight
 source reporting
Message-ID: <ayCFbrEPUpbkrXNj@ddadap-lakeline.nvidia.com>
References: <CAMnz_-D1tuK1th52nOUDX0FCF6dpzuXAbaacmVAtviMf5-NhiA@mail.gmail.com>
 <20261208055336.462758-1-ddadap@nvidia.com>
 <CAJZ5v0gCh7Du7EHzCgJ2Nf3PwF68V4zKnvGp7uForqDnJhZ5eA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJZ5v0gCh7Du7EHzCgJ2Nf3PwF68V4zKnvGp7uForqDnJhZ5eA@mail.gmail.com>
X-ClientProxiedBy: BY3PR05CA0018.namprd05.prod.outlook.com
 (2603:10b6:a03:254::23) To DSVPR12MB664020.namprd12.prod.outlook.com
 (2603:10b6:8:3e5::8)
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
X-MS-TrafficTypeDiagnostic: DSVPR12MB664020:EE_|CH2PR12MB9460:EE_
X-MS-Office365-Filtering-Correlation-Id: 34989725-cd13-4d9a-4042-08df5a3fd1eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|4143699003|56012099006|18002099003|22082099003|3023799007|10067099003|261009223027099003|261021123027099003|261022075727099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	8PbHq0d1v3F6RRRdgQPI+YUz2hP2BtTbuS8ufFSe8JD53LWp1kUJMkBcUn3/Hf1fu+7P2qkkO8RQrgX1ZxBf/MdZojv5aELwl3Hqv2HlqHoAeibAjGGjNzZgs6vFQysFTy2dGD43BuDsn/qq1KccQE8uuisDsNgI+frSuTJEj7CvINpE5YwKa6t8u//MIFfWB71tq91wwxT7KM9D0YaM6xrH9Bc2S6j9sstuWMgOGiy4R0OB2HVaKAjQwPC8LBPi2Y0JWIXHZm/Xuu4MKSxkZBb9zibWMGRMzC+/uj6mFhy13a7JnUmvT3zMlHTzhNOcRu20KX8a0G1q2LgrD03uF/hPojTMeCsttqRAVNlShuFpSgDPR+TztuR8gvRNVrWrA5v21+/fhyT39n27POCXqqWU6bJ6VcOrTxnja19Yc/I9jbirWleaKvqv3a9WDMT44nQCi/Xx31DyjCS7k2cA3KRJKv0JZ93c7QuiSe8NuP/VChIDZvD3VSSCd+phZk30EeAQNPsVzSa640i5t4HJYoyRbyW2OPNAkoFSy+XJUexmmPJjZWvDTefzK/Uy/zrADjfPTYmoPPFYkLVIg1HylhxWduAyCrfkOB0jAGDRDSYY4KKCVjRmGzyBBJS3SWyLPj2VCcydEQlI0SzUSW0ZejbdNxQgxtQLEK3KuHomLhs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB664020.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(3023799007)(10067099003)(261009223027099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U3l5VEZrallqWnhzVEFnLzdYdUlFUjNYeU4zTmEvY0hnREwvKzQ4Y1h2cWVE?=
 =?utf-8?B?L3ZkVlJVdW91NHJ1RVFXMUVkc0FzbmIweHdTZTloc3NQN1RWaTNCVWNzaVlz?=
 =?utf-8?B?eHpzRVM4c3VMWkdXVVlGWThJY2JRVVlxVTRMWms0a2g0OGxwbmFNUzF5ZWVD?=
 =?utf-8?B?eDdGTWh2N2s5a3FvL01SWjA5dWcxT3oyK2pyWmVqdE5acUJoQU9XK25UVFJU?=
 =?utf-8?B?MjBNYlNLMys5dGxiVG9venU1ZlNha255bHY4Y2dzRFRzcXZzZ1htNnd5ZEV3?=
 =?utf-8?B?dHFObE0xeFlWK1oxZXNHYmZuMDU5Qm1ZeUJJYTZ0YzZMQWl3SjZsajQxOWU2?=
 =?utf-8?B?UUUxWGV3YWo1Z3Jxd1N6eFJTR3dRVmltQkMwSmlab0w0Z2doNVNjbjFUcEZm?=
 =?utf-8?B?TlIrVmlTeUFTTlFGSVE5eEl6MEJ3VEZMOFRHZ2Y2ei90NVlWSkJmOTFBL1lU?=
 =?utf-8?B?OU1IWEd0MWN3R1U3NVV5VWtHYXptRUl2ZDBrS2hwK1NvdjByOHRITnZHSGhB?=
 =?utf-8?B?VEVHN1dTUWpESGJTUEtxQWdLQ0c2alZDUVZvaXg3UGxQL3AyM1BsNEhubzdk?=
 =?utf-8?B?bzV3em5sc21iYTRRbzVySjVhZnpuZUplUmFVUzlOaWEwcDZBVVpGVkpsUjQz?=
 =?utf-8?B?U3hYNHZ6bmtQM1lid3ZJTlo5RC95VGYvVGFDOU1KQXIxUmdYVE5vNXpsWjky?=
 =?utf-8?B?c0RkcmI4UWtHYXp0SllteEZDa256VDNBZ28vcGtWWHBjd0pNSEp3OHV5Qm9S?=
 =?utf-8?B?OTlwVzRFRkdxMGFkVzZTNUFQbkxTZEgyUktwMmVoclE3TGNjU0d0VFplcEZB?=
 =?utf-8?B?Z2tERHQ0dnRvc09YbGFBdWJacEJjNnNRK2QzakFXUGtjU0dUQUExNjAwelll?=
 =?utf-8?B?RFZENEphck43U256aitZWU9EMXJZb0RMb1Z3NHFBeVhhQ3ZaTVJPalNFekdv?=
 =?utf-8?B?WFl3ay9nNENMT0dKbUtjYlpQaEFMS1pFdjh5UlcwOVU0ZHFCYWpucTBmREVH?=
 =?utf-8?B?RkJNSm1BRzZYSUhFT0ZKK2lxeEpBVVNzYXpXaWJGNW5Cdnc1MUk1d1UwVmMr?=
 =?utf-8?B?YlZaNm1scm5uaWdiaFR1NjNUdkJ6MDVNaERwaXpRVU04aklKWmc5dTc4Z1J1?=
 =?utf-8?B?K2FIb0hlRFE1THZQTTJiZTh5NFlSMzgyUTlvaGNyWi9RcDU5YWIwNTJHSVhT?=
 =?utf-8?B?bjFDN3pNTVdxVmZCUjRaYnJabmpXTDltbDNWS0tXc3c4bXdCSmVVcjRBSDFk?=
 =?utf-8?B?ZllxcDNlWFgxak5vb0tQVkNsZTBuOW8vNm1uVWhxUXY1OHl0V1VSTVo5V2Js?=
 =?utf-8?B?M202RllBb3B4OEFaVHk2ak1ZSHRZbHUrRUcrSm5GajYvSEp5ZmNaeGFmckIw?=
 =?utf-8?B?V0FVYUo4OUVDZTV3SVRUTXFKZVpQWGRIRnJKU0NwNzdGZ3J6YVFYNVF1WEEz?=
 =?utf-8?B?cEVvWUpFd1YxWUlwTC8xL2xva2J0TFEyamJncXlGd0kzTlkwVHlHdVoxcGJF?=
 =?utf-8?B?eUJOV2dRYVNBQ2ZVWWcxUXA3R3Vla2JBdkZEZ244UVh5M0QvYWNYc2l2a0hD?=
 =?utf-8?B?aXZPaWs2Z0xYbHBNblpkYWhVTmRqZXo4STdxTExBaG4xRkkrYlFpcHhOOURM?=
 =?utf-8?B?bnZIcFg4WVdQVnc3TmdqSjFWR3NvcnV5bG0zM3RIOVJ1Q2tGKzdycHQ4WHEx?=
 =?utf-8?B?RWtwcU1MN0ZiV2VpcCt5b1RBdExCdkdWT1lNZVVLMlA4eG9iOW5USGNvOWNP?=
 =?utf-8?B?QUZBZFBNMW03V0JSWTNUWDhvRlgvS041QXMyd0RtbUN0bEliUGo2eVdMTTgw?=
 =?utf-8?B?cno0MGNkUjl3L09NamRDNDRnU1E4Zm10UFZ0ckZ1WGxEVVJxUjhYRkcvRWZ4?=
 =?utf-8?B?RzBHYVp2b2VaQ2lkN0crWnZGM09jTUlMMFJhY1NvU09ZNjFrU0RyNmgvRVpW?=
 =?utf-8?B?NUlTQmZ2emEvamJ0UVhlR1piVFFncS9Ba0JZTkZXb3VTN2hkeVpyZnR0UTdI?=
 =?utf-8?B?ZnU1Y1NoZ3VuK2NaRlBRc2hBbWR4cFlQc3VoVkIzUFoxdVk4RmhxRDRvS0lm?=
 =?utf-8?B?aVNDaExTZFhDWUc0dExEdWZKR1E4NU9ZN1JjbjFwaTl5emt3cVZKeGlydk1r?=
 =?utf-8?B?VG9mREdrVUw4anhTdFJpUDVXamVacThybWtDQnZHK2NJc3RKd1ZKdVFSd1pM?=
 =?utf-8?B?ZVliTnE0Vmt4b2Q5Q2VaU1h0TU5PaEQ0ejAzekFwZ2htdkl2NmRZK01TTE40?=
 =?utf-8?B?UkxFcFMwSnkvOENLZmNqV3lZOTJYTkFydHljVmhtTWdTMTE5T1V0RlJDS2o5?=
 =?utf-8?Q?VMYcLbTE4AGRJmKBbI?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34989725-cd13-4d9a-4042-08df5a3fd1eb
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB664020.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:10:26.2283
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e0q1qgXtVs6fmWk+j3Eb5pWhvjktnmkOFq0YIGxDujwrqCPeC5di/TIrbYNRo732boWGG9DFe/NP8EvvX4/Rcw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB9460

On Fri, Dec 11, 2026 at 08:24:51PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Tue, Dec 8, 2026 at 6:55 AM Daniel Dadap <ddadap@nvidia.com> wrote:
> >
> > Some notebooks, such as the ASUS TUF Gaming A16, require a different
> > backlight source depending on GPU mode (e.g. iGPU/Hybrid vs dGPU-only),
> > but incorrectly request the same backlight source regardless of the
> > current GPU mode. As a result, the backlight control only works when
> > the GPU mode happens to align with the reported backlight handler.
> >
> > Inspection of the ACPI tables for an affected system revealed that the
> > implementation of the WMI-wrapped ACPI method for reporting the active
> > backlight handler had a conditional which tested the value of an EC
> > register mapped to a named ACPI field, but returned the same backlight
> > handler ID regardless of the outcome of that conditional. Experiments on
> > the same system revealed that the value stored at that field correlated
> > with the GPU mode, strongly supporting a hypothesis that the field was
> > meant to reflect the current GPU mode, to help select the correct GPU
> > mode dependent backlight handler.
> >
> > Add a new quirk handler callback that can evaluate a named ACPI field,
> > and then select a different backlight handler based on the truthiness of
> > the field's evaluated value, and plumb this quirk handler up in the DMI
> > quirks table for the affected notebook model. This allows the correct
> > backlight handler to be selected regardless of GPU operation mode.
> >
> > The issue has been observed on at least the two following notebook SKUs
> > identified with these DMI product_name strings (both with the sys_vendor
> > string of "ASUSTeK COMPUTER INC."):
> >
> > "ASUS TUF Gaming A16 FA608UM_FA608UM"
> > "ASUS TUF Gaming A16 FA608WI_FA608WI"
> >
> > There appear to be six different models of "ASUS TUF Gaming A16 FA608*"
> > notebooks, including the two listed above. All are hybrid systems with
> > AMD iGPU and NVIDIA dGPU, and the NVIDIA Advanced Optimus feature which
> > is associated with the EC backlight interface that is controlled by the
> > nvidia-wmi-ec-backlight driver: It seems likely that these models are
> > sufficiently related to each other that they would exhibit the same bug.
> > It also seems likely that other TUF Gaming models besides the A16 might
> > have the bug as well, but I haven't seen reports of that, yet.
> >
> > SKU      | Year | CPU               | GPU      | Tested?
> > =========|======|===================|==========|==========
> > FA608WV  | 2024 | Ryzen AI 9 HX 370 | RTX 4060 | No
> > FA608WI  | 2024 | Ryzen AI 9 HX 370 | RTX 4070 | Partially
> > FA608UMI | 2025 | Ryzen 7 260       | RTX 5060 | No
> > FA608UM  | 2025 | Ryzen 7 260       | RTX 5060 | Yes
> > FA608PM  | 2025 | Ryzen 9 8940HX    | RTX 5060 | No
> > FA608UP  | 2025 | Ryzen 9 270       | RTX 5070 | No
> >
> > Information collected from the ASUS spec sheets published at:
> >
> > https://www.asus.com/us/laptops/for-gaming/tuf-gaming/asus-tuf-gaming-a16-2024-fa608/techspec/
> > https://www.asus.com/us/laptops/for-gaming/tuf-gaming/asus-tuf-gaming-a16-2025/techspec/
> >
> > Add the partial product_id string "ASUS TUF Gaming A16 FA608" for now;
> > this can be tightened to individual model entries later if it is found
> > that other TUF Gaming A16 FA608 SKUs besides FA608WI and FA608UM do not
> > exhibit the same bug, and additional quirk entries can be added if it is
> > later discovered that more ASUS TUF Gaming notebooks are affected also.
> >
> > Reported-by: Riccardo Zanghí <riccardo.z.dev@gmail.com>
> > Closes: https://lore.kernel.org/linux-acpi/CAMnz_-Dgg2eCgZxcCaGuKPV=3-kCfg7ajd9w=vs2fGL-Cb6hvw@mail.gmail.com/
> > Tested-by: Riccardo Zanghí <riccardo.z.dev@gmail.com>
> > Signed-off-by: Daniel Dadap <ddadap@nvidia.com>
> 
> Sashiko found a small nit in this one, see
> 
> https://sashiko.dev/#/patchset/20261208055336.462758-1-ddadap%40nvidia.com
> 
> Can you please address it?

Thanks. Looks like acpi_video.c defines pr_fmt() - I'll move that definition
to a header shared between acpi_video.c and video_detect.c, and include that
change before this one in a v2 series momentarily.

> 
> > ---
> >  drivers/acpi/video_detect.c | 52 +++++++++++++++++++++++++++++++++++++
> >  1 file changed, 52 insertions(+)
> >
> > diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.c
> > index 2050b8ff5384..2c4f94bfae62 100644
> > --- a/drivers/acpi/video_detect.c
> > +++ b/drivers/acpi/video_detect.c
> > @@ -131,6 +131,44 @@ static int video_detect_portege_r100(const struct dmi_system_id *d)
> >         return 0;
> >  }
> >
> > +
> > +/*
> > + * Handle cases where the correct driver depends on runtime state that can be
> > + * looked up via a named ACPI field
> > + */
> > +struct video_detect_runtime_dependent_data {
> > +       acpi_string acpi_path;
> > +       enum acpi_backlight_type backlight_type_if_true;
> > +       enum acpi_backlight_type backlight_type_if_false;
> > +};
> > +
> > +static struct video_detect_runtime_dependent_data asus_fa608_dmi_drvdata = {
> > +       .acpi_path = "\\_SB.PCI0.SBRG.EC0.G40C",
> > +       .backlight_type_if_true = acpi_backlight_native,
> > +       .backlight_type_if_false = acpi_backlight_nvidia_wmi_ec,
> > +};
> > +
> > +static int video_detect_runtime_dependent(const struct dmi_system_id *d)
> > +{
> > +       const struct video_detect_runtime_dependent_data *data = d->driver_data;
> > +       unsigned long long val;
> > +       acpi_status status;
> > +
> > +       status = acpi_evaluate_integer(NULL, data->acpi_path, NULL, &val);
> > +       if (ACPI_FAILURE(status)) {
> > +               pr_warn("Unable to read %s (%s); skipping video detect quirk\n",
> > +                       data->acpi_path, acpi_format_exception(status));
> > +               return 0;
> > +       }
> > +
> > +       if (val)
> > +               acpi_backlight_dmi = data->backlight_type_if_true;
> > +       else
> > +               acpi_backlight_dmi = data->backlight_type_if_false;
> > +
> > +       return 0;
> > +}
> > +
> >  static const struct dmi_system_id video_detect_dmi_table[] = {
> >         /*
> >          * Models which should use the vendor backlight interface,
> > @@ -986,6 +1024,20 @@ static const struct dmi_system_id video_detect_dmi_table[] = {
> >                 DMI_MATCH(DMI_PRODUCT_NAME, "Mipad2"),
> >                 },
> >         },
> > +
> > +       /*
> > +        * ASUS TUF Gaming A16 FA608 models have been observed to require different
> > +        * backlight control devices based on the GPU mode, but request the WMI EC
> > +        * driver regardless of which GPU mode is selected.
> > +        */
> > +       {
> > +        .callback = video_detect_runtime_dependent,
> > +        .matches = {
> > +               DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
> > +               DMI_MATCH(DMI_PRODUCT_NAME, "ASUS TUF Gaming A16 FA608"),
> > +               },
> > +        .driver_data = &asus_fa608_dmi_drvdata,
> > +       },
> >         { },
> >  };
> >
> > --
> > 2.55.0
> >
