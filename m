Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033772;
	b=nYTIhJYC4ZfUYnymsdQU5teWDf+eWWxhMRIzMsfhiemxNvXv5l8/0rtg9V0YAolynAsy
	 ifqQyMiPylYcKoOpzfLkwrVRIw3KSqSHyf8pliloucN4yf1/WeNI7aXbgGrQi3z4SwXMq
	 asgf7Rjky1YU7HBsJO0Ip4S5XDquQPTNKKOl18nJXXFPI8YUL6yrblRflZJedeKvywsP7
	 2miTswtLo1jvGUKkMu73nCTQ94fmKiXa9xlpqSwYbMXY3wLxtthgEhq3qbB6nRQ08R31u
	 2pxKW0G+1GSE5SRN/JuEXPShzgZ7QneN4lpXIO/6GVuYL+LTNFUb7ApzFPmY9kp0nZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033772;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=y/6vVuSWQjmsYbVXT+Vg5yVyZNLzVVI9KWXE3ONpmqI=;
	b=PEU3nX3y0JrmzAdY3b19Z+sCr/JxDupt8iVD3L10LHwar1gJOR1yso7eUNTKxSgmZcrN
	 lssdfGh2zCPU3+CtXZn/A2D/c/sXu5n1hgDeebHu+vhe3xcYWPyyt0qL4ILXpY4SjOLFs
	 PP/EHRQ85Fjz3WmC8+GwPPhbdFezVIdyOmi4Fjw2YWMpzqP5E7MMqIkb1n1ElxligRkA8
	 XYgX43nYA82DD1HsswyC4RL9RA+z32dzHr4b71HKDEnzMpSkYbTJJxreHU7o2aX+XAmmb
	 UczxllkqTXl9VTwuufA8P4FWytC7+I3mZ5bgi/cn4UjpNzQ9N2+sbhF0v/wr6N505Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ENoJB9wa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.54
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010054.outbound.protection.outlook.com [52.101.201.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9787A606A686;
	Mon, 30 Nov 2026 10:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9787A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ENoJB9wa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l1uqlRm7yqIA1+G6nuI1bafzZTvneVXT/O4CsndZ4EE0aavMa0HsgKMSyrg1g5EmNNPzKUBh1DWiMHfmtpLG341wVygHK6poTmsAX3umx6qTgay5kWw8Q0kz1K1DfrDWcxNPWc+TyvfqKESbONfTto6T7AQdNGa/v+kTbBJu6GNfWq3MDrkzw8O9UlkjZCGL+hvo5DV2OgbdDUu3s0njuC/PxCQ55vn/yipzai0L+CwlADGMzbfWSo1V8lR6SXkD6QHqIIEoz8Chx0z2buEaKHnrM7ak3LeQ1ah+1FG7fOjeLbfMCcBgDS/QZM4sUGMc0fk+y8tN+xSWTaV3Gza7Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y/6vVuSWQjmsYbVXT+Vg5yVyZNLzVVI9KWXE3ONpmqI=;
 b=vuFa7enP+fvWnKAI2SJFFNJM2q5XwF5DQqArRqPzIz6s2XPAsVhyFCoM8MtzDni0IOdZcLNyjPLkzPtzUz41KycMYUdo2nEAkPQLCfS9P/zGR4t5acQOiRtRWYpd28BgV1jYvwdFhEhgomGUzeapGDWOsJWO+VMyZZ9853jtDXlXy4saPC1oxToTEAJMyqOlGpAVzPkrFSTRrJOXAwQr51fKjgY07r9ff6SooS21D6Mpo06TBmiuHytirTZEodTUBHQ9fOzCdhUYkapJG8EynSSy1hHzjgTuGJ4MQanSzWwHj/T2cnJUVqNk+WXju9tCIXSwg6AuDk5QKKMzykbNsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y/6vVuSWQjmsYbVXT+Vg5yVyZNLzVVI9KWXE3ONpmqI=;
 b=ENoJB9waqBi8ugq2hmTRjtENKfdJr+x5jBRIci29DPSgA/KLhKJwy2WbPTLiIuKTsODjwJzMGA083ceefqq/du29W3Hg66cLWX9uF61fjd5c+V6s8WnQHV6T71TZvj0CzaF75y4mUXHu6qh+AGpxk+khPyFr7xhgFqNuVay2Q1sTOSEXmD4ypAvFZnMcm1F3R2ie6iqQDgyYCl+trQtnoimFgsUQBzMDIyBvHZtek8QGUaQZUTXN52ffPYZc1cH45geU51jlQ52aj8bLeyEwDOZ3eDXUpQ7w5NubCbZm1mXKl8w+4NhVdJEfGAckPI5FLIri/9hHUUPCL9BMK/boQw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH3PR12MB570539.namprd12.prod.outlook.com (2603:10b6:610:346::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:16:06 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:16:05 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Kent Gibson <warthog618@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Herve Codina <herve.codina@bootlin.com>,
	linux-gpio@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] gpiolib: release the chip's own lines before numbing it on removal
Date: Mon, 30 Nov 2026 12:16:00 +0200
Message-ID: <20261130101559.1362604-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <awmk-lfmMw8GG21o@ashevche-desk.local>
References: <20261127-gpiolib-ownlines-v2-0-aambrozewicz@nvidia.com> <20261127-gpiolib-ownlines-v2-2-aambrozewicz@nvidia.com> <awltlfkwFWv8O4pG@ashevche-desk.local> <20261127124429.3423977-2-aambrozewicz@nvidia.com> <awmk-lfmMw8GG21o@ashevche-desk.local>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0028.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::10) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|CH3PR12MB570539:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e7675cb-4dc6-422e-a93f-08df4ecaf13a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	xgAb0s2mLz3eOY9VnIuFj1eHlf3v7LYTDZIYNQn3k7cOUMncDBQx/rgIr9XmFimZoLpI4MbtgvDWvc/4GQdzUPZdzD1z/x9JeQGMAmKiJto9WldBewrmax5xDVN0KRgtTBC/27hv7Z+aPKidDnSdTC17FzKw2Vge+/x46DKMTstN4ZphFkf4VeMpvWaX2fM61Jzmg+pLgaSonxVEaM7lcyPJ0aPrMSngc6gBgaDd7QEu7uD2drxZYe/tVTwcUOqLDhWBmQYk0hg3ybcYwizMRz5g4aF+6tlV9E1UcP9+uO2j2YdC/eQgaElTw1ZMkYmUxu203jmFba/azwRuUyhU891V0wDWaVgxPeU0y0M/xSMJmPrNSAODixPdmyxBNbO62NFfqytIL8hQmBtrplFIOTtekMka7hklL8vXlez6g/Ix/wx0XZmA4bN46Q3LVzOJHsV0G+XXziAtFikJISiz0J+sPMDDR/KPDohvOJzPIjEWxX/kQAjWCMVBYqcqGUcKfye8uoYmg98xTUKSTT/ZrLCKq+JQzD2O0eNChkiPiAp1lC+DaEGUR+HfGnk2jWOZcb3M9+ZBTWHudaFTAvx3gPGpKUOrnE+ZSgkqG3u5NLSjHFtLN5R83QJqkAE9xrkDY63HzS4g+TnDPWl10Y19rJZw42n1Jkg0BcW2w9NDGLk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tLdZy39kldb8Ev6pOk1qTiglxJXMPqXlcYlMumB+R5ViPvnVQmxisEbPUeEu?=
 =?us-ascii?Q?ulrcXQGaxoh0wUz97IPKOUw8B64rs1xb4cn6a7epqqM9knQDkCN6BozmjthI?=
 =?us-ascii?Q?Pm1TqvqSywQebJMYdaz03JzeJoBSjYtdnX+s2SSLzR1bUddSSKsCZydPoIW7?=
 =?us-ascii?Q?3djV3N7p3GJjv8AKZVyqjZipZz0+uptT/yxJKcGtqtXTOfSytIlEurlCrWLu?=
 =?us-ascii?Q?SMRhhzsHWsxvrAXyXLM+MAkrftAz1sh0Vth98fSR0ay6F67WvMMsENHdxE1e?=
 =?us-ascii?Q?OJ2EqYinLKjQEJZknUsl4kA+GtcqHHPAfdk3HkJPKsvD1Kphu56EZUghiXLJ?=
 =?us-ascii?Q?0aO/vGgUcWoC46Bv58a/YKons+w8SZ3T4AKMsmTrEfiLBvJVLxWaX1XU0UQ/?=
 =?us-ascii?Q?VtaGi+gIrHZ58gCRXrfn522pVbZP0os4jU8VEaSERwNKtgPz0s1tSkSCWhnq?=
 =?us-ascii?Q?e4oOKzm7Z5Mken68YIK0uQbM5C490PenI8WI9hpxqEWBKmSuMMPI8yPPpkG1?=
 =?us-ascii?Q?UF5PCRj/2ICsHBTFEr/2tUX0GGw/UmfnMTz+66IFYmEpP6qqXjrb+0zGobeF?=
 =?us-ascii?Q?yhXFdTjh8+0X7U3jIiMwf6DCX4+l+3+nqf/amyAFwGov4st8AamsXuEmrWHk?=
 =?us-ascii?Q?j395SMalyce7SVNHOmYx8JuDFTBGIQISOObu45CrjcBPDg+TpcIdZt6BFK32?=
 =?us-ascii?Q?4hZyKzdaWrg2TdWnHGPnwaqTb4BzSSFNEK47lf1ljq4CgBMKGDt0Ovnk93tN?=
 =?us-ascii?Q?8yrSldJWHQdCj29jj0dA8oIivCp8cTRVurNHGNZLyPEcfLkCf3kDt8eYe+G6?=
 =?us-ascii?Q?LwYWuVLJnH44sOLryvVX5JVLbu7KcUSvkG5x3VRE6B0h/siYYQb4dRq42YdC?=
 =?us-ascii?Q?r+8oyzcDEWZe270s31tCA+FYPyyTTLpfUyF9UiRlGPgqVExZGf6Cl/UbMdRU?=
 =?us-ascii?Q?cVRYKqVeoea7K3SbZBRt8EZMjePmt+spclHGnVgSihFLQurRqjIOQ9ukq4mN?=
 =?us-ascii?Q?aduJxayTINsmSmlIfqbjdy/Tq63flhpCsbR9YgRbErYD4OOSgTj342bxB0oC?=
 =?us-ascii?Q?LDAFxrrZprluljM3El6BZjpLLUKmKpFl5PvmU2Bp3X8b5MlfBF2kNTogTDO2?=
 =?us-ascii?Q?4p+HspXdpAw6TVYIJ1Rq8H5sLzd7w0Vx0hVth62m3f5DkNVT72KAkZU+KTCY?=
 =?us-ascii?Q?taAkBM4ma2SS05Yb4fKqBWD9AEKb46nZPH8TzH2caF4kZ6A1K5XB4jFHznJT?=
 =?us-ascii?Q?jVQ6SmUR3+WpCbJwUONY1G5WSdrBXPCNgMErXqNCAkd/GuznZo2SoBUI1Fd5?=
 =?us-ascii?Q?pGexfeOMmTMiRLude3Dc6al89wb/UudaXTx0zhuvDbR5+Q9BNlA4xm+u9qrl?=
 =?us-ascii?Q?Aa98Ho55fnZt7cN74fDQ3/D4mcLGPE6goUIX1Sot7QingYbzogsfbV5IJeuX?=
 =?us-ascii?Q?k5LEpxKvAZDpPJCre4ypu6ScVyHGb8rLaBrB87dl85zscWpEO2ic9/fDIEkH?=
 =?us-ascii?Q?SyScYxKJsmXaR5W+OD7GTUCd+gkR6is/gDIrysEad7wpnWJGfchwkjq+EO0S?=
 =?us-ascii?Q?wlIP3eWDFRKfK8gtPiH+fCawCd+ThrFd/E1qhLeqULRmwEgr4zAEIVv9kS4e?=
 =?us-ascii?Q?swVkvj+Z9ulR2YTuDjWZekKt7F7HYmDlw2ct64nzeX6FXx455YlzZ5BX7p9/?=
 =?us-ascii?Q?EMWkSDKutki7bCxjWZYlvhqk53qN0rMW8p2xtvXVHyxn+bggCqdl5j2a4KSx?=
 =?us-ascii?Q?yxkjB0MOXw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e7675cb-4dc6-422e-a93f-08df4ecaf13a
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:16:05.0794
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0YsfVEeDCQPyUankfWfemYtnlCoOK28JWlkxpRD7v4mroWnh3Lu1I1FNM0twbdQj7WDAhP2uCX5ZbuhhwLuQSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB570539

On Fri, Nov 27, 2026 at 05:42:50PM +0200, Andy Shevchenko wrote:
> This sounds like something is wrong in the cleanup flow. Why double free
> appears in the first place? Is the acpi_gpiochip_free_interrupts() call
> placed at incorrect function in the tear down flow?

Yes, it runs too late. The event lines are locked as IRQs, so
gpiochip_free_remaining_irqs(), which gpiochip_remove() calls right
before gpiochip_irqchip_remove(), frees their IRQs first. The
acpi_gpiochip_free_interrupts() call in gpiochip_irqchip_remove() then
frees them again. For v3 I plan to move that call out of
gpiochip_irqchip_remove() to before the numbing, with the chip's other
lines.

> Perhaps. I can't see it clearly in my mind, maybe when v3 is out it will
> be more obvious.

None of these bugs is new in v7.4, and the series has no Cc: stable,
so I plan to base v3 on gpio/for-next once it has v7.4-rc5, for the
chip-removal series, and to redo patch 1 there on top of commit
c402fd2961dd ("gpio: shared: factor out per-entry teardown helper"),
which it conflicts with today.

Bartosz, would you rather take them through gpio/for-current now? Then
I would post v3 on it, with that conflict described in the cover letter.
