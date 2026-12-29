Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798543490;
	b=ymB0RHZrnMioZAM86qxVVsLBk50BlLaCZl9A+p66TJ6aWD8bXkjVb5WLt5DyrCacBXp2
	 56YFTgd2KLCJ7y4sljpjTjytRWVu0VV7WbmmCq2RS6KIKWYhPMslb+uLbNM2mbcbQbKvL
	 pyLbOcsA7/gye+u4yUMr0GcdNoWiMMuHYo9Le34j/0Lm7fJAF+MzHg5JTKZ91IK4mK7X0
	 99lp41VoCHPW/Kegw8Do00uCq1zBpUHj5jKRUnBJHSsvXLgSZ7jNahjiBG3g+Sq9sG1Tk
	 ik6SDl56tbU0u/1KZYQNmJ8nVLjR458Wn7wCBKXGKDbLmCWxvyQcBrNljsQ/uUcruIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543490;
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
	bh=/WnGgeGgik+EEllSfmxdYt/lj0b6b0N6iHOWF9xW0p4=;
	b=qWWnAQZ+HH39ZdgsE6BGof4Yuk6s6l+pMKc/y3HzS/R812AdiyONrile+KwmIFQB1MJo
	 J7wKurtiesDFQ5cR0dMaMI5WCX4zXfz/2CCBm5S0j61Gg4wUaYmbUWT/5PS0MiMJg+8Th
	 5rpqQ3O4b6DduKl6sG76va5i2OFSNn3Ls5Hk3zcfBCUizAKo5ZP8z5KTxA9xCTt8ek0Tb
	 rsoPte0fCv/9F1i51KY4r8yPcRh3AbJrn8L9fTtQRc1nBRNqP3E+uqt1QhRg3oBXdxVYw
	 qiybwEQj9ULRvjVda3xafimsBCPMnlEn4GEuTpbIXSTMRa4QklefI7R/vlbqD/qBGMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HeTKZl2f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.67
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012067.outbound.protection.outlook.com [52.101.48.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A4F606A6A2;
	Tue, 29 Dec 2026 11:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A4F606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HeTKZl2f
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wCbMeQ88zAVgoQM6n+tsEWD5dusC4Qzh1uhNnVqWMKpfwb1Ym3OWMhZdwiON9HxNfGXjYpAgnqtEj1SVYht9iY573Syl4Ffbi321seeSK6z87BT/Y757cHBQ7HOHZXG8nkDXeYp6BmkCKtPFxq6i3/jvh5eMIAw8NqmHnbJYfeLw/bHMQ+XbsgZqeVcxvSXm5nPpJT+dRIv4n0hFRngiLAky0vKQxteqXIpa0YDy2Vrewr451V8h44OuN2oMCEyR/vFq1GZB6WGnii2qe/d0jcywg9dpWHCHqTO6fHmy4//0Z2JwtZZ+q4NoksU2boekzeDxuWKskNGynfBXEXBYpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/WnGgeGgik+EEllSfmxdYt/lj0b6b0N6iHOWF9xW0p4=;
 b=ac6btctkJtWZv4kziGC9JEuy6X5eitjCZS4ON745ca71ne2d/djcvSaBP5aavQ2yZC4fnPZ02r8WIsTGX+BK2VzK0JmuqMKLeIAup4mCHbmtdv3ZHNZqsFxL6qCu9P9QiPTgPdPV443id2AhRpBH74ky2wE7K7mrnithrGcs+7oH+IqQWLVbZuOajGBywHM/m461K4BKAEC8vb5qlyyndhwS5PL+jAe7PC20oBjnFPSTnDAc3tYE04jNjFIFTDNNylecluWLFWpS62k38KFK8CaQarMjp+T9XzroLZKy6sRYdqSP6ETK1ivqfiAaiMcNaGOslwQvaIM7vGGPFNimDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/WnGgeGgik+EEllSfmxdYt/lj0b6b0N6iHOWF9xW0p4=;
 b=HeTKZl2fMTJ3ufm5cex3c98VKdyUhudcoNCR2SHWgx8/citJQHeNeSFx17sAnLpxld1Uq2McOChgPdOmoM0/WE2TpVR7N6+9axGdUGXxFbZFaMuDbLvw759OEf6wCkzb6whMKv2n+lhp0o0hqIMi2cbAg0nSo93cy229QXQ3d+1tWHidVqRoxBh03gHjwwcpZDziKwecjO+MVd7NhlVK4qE1P8TBoKg9iLbv3iiWDhuv0GMVdrMCyBWYINnYwC4JkEDXBrXTBNaybz1D6QwE1jLrJP2nLhVQ3MPuCivOqBmT37vS6y2/+Lu3ilHmNJGmRF3WWClwsehX1LTCgBxUag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by MW3PR12MB4363.namprd12.prod.outlook.com
 (2603:10b6:303:56::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 11:24:45 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 11:24:45 +0000
From: Kai-Heng Feng <kaihengf@nvidia.com>
To: rafael@kernel.org,
	xueshuai@linux.alibaba.com
Cc: linux-acpi@vger.kernel.org,
	tony.luck@intel.com,
	bp@alien8.de,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	lenb@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-hardening@vger.kernel.org,
	ashok.raj@oss.qualcomm.com,
	Matt Ochs <mochs@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Kai-Heng Feng <kaihengf@nvidia.com>
Subject: [PATCH v4 2/4] efi/cper: Reject truncated section headers before reading them
Date: Tue, 29 Dec 2026 19:24:24 +0800
Message-ID: <20261229112426.76726-3-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229112426.76726-1-kaihengf@nvidia.com>
References: <20261229112426.76726-1-kaihengf@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0049.apcprd02.prod.outlook.com
 (2603:1096:4:196::7) To CHAPR12MB999224.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999224:EE_|MW3PR12MB4363:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a7ab88f-5d3c-44fb-ffd9-08df659e5735
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261022075727099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	wC1fbPXjbKI1e4pz2ph+uzIW1I3pHBgEDZ3nfo2Zl7SbJG5OgDj/2qyi2zMKHwuCP2eSGJzLmN8mdaYEJT9cXhunzQVRCrWl2PTA25bQyyhIQXyo/9aylwBJ1/vsJ1gUV+ER2/B5ZexzInDC56INatMkOQyGHw+15oiM36/lrgheoKBmVnKQh/6sixiqBAvR+mWoz6ZOd5IhRcBjuSXbhJJUULlC+at6QsDlUOawVkM1cE3iEIXzGoL+yijY0hRA81wx4ScYBo6qMYC+pH6i/ecU3+2jhIbpxLoovb3C+exiA1LI0AXLZtCRLv5xATZpc/zY33l+mEpQpf386mfsJxS9WdzOSLh8e05PST+IMI9HdHaIh5bym9Juh74RMW93vfv2rFsekozN/QvrhYsF+iVSweL8EHjBCGcsbVTOUvggCA4UiY04ViCqJCuRJJrGHcbT2ClPxvMCcoowHZDyRdS1eFZK6wNVLM0G65SLwo8RUjGxMZXN2yoyJucJnzzzDqWC09PCsNd5Z2PCyMV++nPFPguHUFVplVcraMcmM5IZb0awNgSbMaagTffhylg2q8bE+g3ZBbZyYIv5UsCUhSu4PrPHg19xu979KpoY2qOol0Pn+gB+tCS6NJzWf+2ywgWqEI99nDOX4zx37cfkWAKvJpgp1L4MwOmd/CzY/Dc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vVYtp6cVTxrH6FkymovedWkL+DSiwKeu9gF6rsSi/2eMrWXN5B2eLVxoRl6Q?=
 =?us-ascii?Q?qMXVw20yTI0UG6O6T5QKiPHtcWImKJs2rUhAlKSOIMDeuDS4S51uKeR+secx?=
 =?us-ascii?Q?T4Jt70WnaFm/JvQgof4O2CYHGy8TcQLd5oVeJ/KuW7x2i/+8PxI3MrqOsyPD?=
 =?us-ascii?Q?Gp6D92ZCgAob2MliTy2NjxpeYKwFr/6YDqvSbvhfigUsjdML1Eul8c/bY89E?=
 =?us-ascii?Q?rOxEOfvgGH8ZPR4Mak9VGrdlFqne6M8tSu2us/eEB3XN/+7sOGQDGOSBMiQX?=
 =?us-ascii?Q?SuQwlqWq0HLLyZ73JJ6tMknM7OpHSsP22+V8ArjGjrFHwsb9nsChPUGWB0T6?=
 =?us-ascii?Q?WZI474XqPv+OiqEoeYK3TqjPKrnWNGv7OGaECt/YBq7rxTaiAewv8YOoiNzw?=
 =?us-ascii?Q?UTAaSW7n/ZtId4pI7xYDtJ1+7aZiC8V8U7aZ/8ckmJNd04OcOlrqmnOHkD5W?=
 =?us-ascii?Q?9aJKFHEZ4iYo4wgl98RK4s9PPhUgCGYJxtHL2dsX3+SNKN8jjt/bR0o2dG81?=
 =?us-ascii?Q?z2VBSOFTb2/cMJvNnTQMY3qwgKF0q+L4AHsesmxeGj6xSHVHtn6Z86M6fZjT?=
 =?us-ascii?Q?jnMAz/h4H/aMlhzsGAY2bav3H5S2JAeuVyGkpIOIbevZQJYCVygN0FBXJ2oF?=
 =?us-ascii?Q?RZGWdvRP30hHkmz8f7EE2C1kcG+sWuGnwHtP0DXnmfuHqlJZqJnHscnF3ZNk?=
 =?us-ascii?Q?2cpXfvuvOEnXQYaJk4ddm+1qq4GCIy7cGvmNma5qlhJjpXnqXeOq+czlV+jo?=
 =?us-ascii?Q?OvX3WlfzaTAYA/Pa4z5UUbXpyuj+7qXDKtIRYhpertbN8oWyHrTojZX4H2yN?=
 =?us-ascii?Q?sHG6cZ+E8U4anDTwexWwqTdma4s8wI4S0gFL9KnGFLfP2bs3RIvewjFR7SsR?=
 =?us-ascii?Q?60YGUNylUGpvcEGXjaNCHNsO1GV+L8uPmwUInTq2FVEf5M2d6Li0yvZ6AK9v?=
 =?us-ascii?Q?j68Dln8USOHRI2l/BaCLYof7vuuqbZE5n557cS0X89evPPy77tfugvJfcfDb?=
 =?us-ascii?Q?/hj9x4eoEzItsGxY4OjsvYUcfIIfC46RgxNQMKeGLOf3qXaK99zr+i/We8W3?=
 =?us-ascii?Q?RyuWqangAPe9FPAHc6smTSKbYRKUgpiLRcyIK7fNDkiLKlYKQqWh1+q3WCbe?=
 =?us-ascii?Q?SecOvgD9ly1QnJT8TVNN1NKTII4il/X0B5Pwc5iHehNMs73BO70y2mLA7cLh?=
 =?us-ascii?Q?VyCMOBg3iuQdY8+O7NjtSEVNzrTrT8rVo9hLdGfHcKmXi3rjahiq1YAADVwj?=
 =?us-ascii?Q?aa0yUoWP58HyEr89IAbCUVIuJSmuifvK1q/4Q7MLEQLb48wLhhOGTgDzXIlQ?=
 =?us-ascii?Q?yCQcX6RDBwZfnhZ7uhbeWDPAkcy7J52qu9D0oLBRGMnupdptAOMP04jM6i8Z?=
 =?us-ascii?Q?0wcH4GxxW88SN39/bYi5b7nF7Leut0uL0519YeF/eiYeDD0s08SDp5WfYfIY?=
 =?us-ascii?Q?rJyrquNIaFc9PqTPTKG1D6k4PjqnLgXHAlcIZKACSpdRps26+xrt2IwFFhrl?=
 =?us-ascii?Q?CdJNuEWFzBD/Ql7bwSeAvUWnCPUDLdDVuPr1aDRTiVn7pvEwzsXvT2DnjjAv?=
 =?us-ascii?Q?0lutXF+OZWpsal9czw2Vnx7+eWRt7NZVp5mI9zderNg/aTl6/9Ymaej50jyP?=
 =?us-ascii?Q?VVw0J4jsHFf3RPSBWVBUnUwpIBjZzIuIvJNIVOVVrv6rBJQmqstCrsO47CUo?=
 =?us-ascii?Q?FeZOAWrYEJIx7eg6RyEDfI9j4ErHvv/3IkNI1380DI/uf6CqoPWQNL7kjR7N?=
 =?us-ascii?Q?iSq5MW+mZA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a7ab88f-5d3c-44fb-ffd9-08df659e5735
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 11:24:45.5083
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tbiPKAaPHiXUfYd/MAAg0+De13YsbrpbLEhdMbQJDQ5WTuG69InzixtX0uoypdIocPzoj2l3tMtrYQG68+u0oQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4363

A valid section can leave fewer bytes than the next section header
requires. The iterator checks only that the next section starts inside
the block, so cper_estatus_check() can read the revision and payload
length past the end of the record.

Check that the common header fits before reading either field. The
existing checks cover the revision-specific header and payload.

Fixes: 1be72c8e0786 ("efi: cper: check section header more appropriately")
Cc: stable@vger.kernel.org
Signed-off-by: Kai-Heng Feng <kaihengf@nvidia.com>
---
v4:
 - New patch. Check that the common CPER section header fits before
   reading its revision or payload length.

Tested a short trailing fragment, a truncated revision 3 header and
valid records before and after the malformed input.

Sashiko identified the short header. OpenAI Codex helped implement
the check and reproduced both invalid reads under KASAN in QEMU.

 drivers/firmware/efi/cper.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/firmware/efi/cper.c b/drivers/firmware/efi/cper.c
index 13b3e72c3b62..118953d41cc2 100644
--- a/drivers/firmware/efi/cper.c
+++ b/drivers/firmware/efi/cper.c
@@ -793,6 +793,9 @@ int cper_estatus_check(const struct acpi_hest_generic_status *estatus)
 	apei_estatus_for_each_section(estatus, gdata) {
 		int record_size;
 
+		if (data_len < sizeof(*gdata))
+			return -EINVAL;
+
 		/*
 		 * The <acpi/ghes.h> helpers sum these as a signed int, so a
 		 * huge error_data_length wraps small rather than large and the
-- 
2.54.0 (Apple Git-157)

