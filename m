Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798543483;
	b=dooDZbZi99nbKFtPkJFGnfXgJ6HZCIg8o4SH1EIgKAJviIDIVTAfosgfvT2wmFIX05NI
	 EZaJcRi9SZEzOyjcMYaE0cnqmkTJSIIrmM5ez49wxwOjd8F5ifVtncnu7vOf/rz7eS9zo
	 QDVrqYW4mWf0WtcFkIl9wrO5ic/Dfk4HU6l5usYh4GJnVytw30asUvowI+nrLqQuL67dI
	 YgKVp5k1TVub4/WMei7e+JlfCSQbwUoPeGPNP91YpvaiGNotXkmTYPU95C6WqqAUtZBrD
	 U9xpm4vo+8bfdiM48TN1AuyHreyPrs2qcYlZn7noTCGsKycwjHsh2s3BO48wsIhI2sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543483;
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
	bh=o2NkmnHFxVQvjwU/Cz7t399OGFuPKyxuwODkzCj8+OA=;
	b=Uq7wlmXswUf0XSwiQoD2Z/hLHDNM+1TYcE25HxynIVonvqUVLCwivLbVXKDQQ0+njGmb
	 TQIMY52SyK/JxyrFzinozD+D6+OkIIKT9EwbZAG3M+3ZpYQkSuSO1BZCTWwgEO6Z/PpFh
	 Zl5EOi7Nh70r3VNYnE/8zIu6gcVz7uedkd8TWL5zub1xrmt7t4obJ65AOO5P+9/jxLoD4
	 pJo+/9iQitVtZBS/qCTWXMRqKPouZJXxe0nXCQaYP/Bzhp/qjOZyIvalu8myUDclnlFUW
	 nrKdT92jAZ5HtBEiP1dM0zC9IiczQjWvyBcnUQr5poVzuj6GAdVKSLijQ9z2vfZALeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZwdQJdtQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.16
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011016.outbound.protection.outlook.com [40.93.194.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55000606A698;
	Tue, 29 Dec 2026 11:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55000606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZwdQJdtQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FXIdvrhw8dl2OmXJdf9YHWLA3Y7jJwi8vSivbrDtiSjBOAcuAnAf3e/lNdwRPMVGXTSqFVc6/JLdrIqzGi1zJI374/5mVq+X3KWiqPii40kAGdEPwGSI99dJHm3qS9gWmYDZPjcCjXgBGTMTXSWC+eYoR1cKb8Bsvr4frsfbXWgN7MgX8S4A5fF+pCRn8wd93YM8LWOrok7Nw00FFt4vNIYj9RXD59gBZ/Zd2ZwTqy2BjmDrtqNTUgZ2Hat66BsODO0kGvNgnTkiRgBMrWvV/1fO+zh8rZFbNzAPtCQ+1zVTgUGbGvCKlxWZ0rg2KlLawDWW113DzuvsJJwuFMqwRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o2NkmnHFxVQvjwU/Cz7t399OGFuPKyxuwODkzCj8+OA=;
 b=j69IH2dlKU2murahsWJ0U7idzcX584bEACRCChC2OLR25jN/4jnlcg0SUlapf9Sxw3kukmjuwJqo4FMCIht3LIjie7GE8Ghm2oJVgL0F/W78PLU4omeofg6oBkuHGSBNw4tQVew/vFatMmMedz4rQp3mzobzcxtdh4mpweCMDUoFHw78PzPcMQxLdzIMRNWK1ItGRqQCBilPlAtTwXdjgBuRauVwQEyFz3HBFvecLM9Gb9tSh/UIr8JPbWW98BsGLB6IxSlRh50yH8a8ni7j/ALYmtNK0w1sSifqJibFzICcV5wsjpHiR62bZ8YrP3KLSkgG1HZqw481Nw0Yp62TdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o2NkmnHFxVQvjwU/Cz7t399OGFuPKyxuwODkzCj8+OA=;
 b=ZwdQJdtQ762HpkhbhmHTHNbrlmWwrbtDpY4DCtIkXiK4ZPm2GM3sFie/ygvc+I4OgqVOCBwoR4UsURpRie+gFr+tqhMAYY8NqQ7tVkXaPTfEC9Y6c17XheLaJ4Ok+1CNo0JZjSdVLzGMrgPMhw3E+HRLj5lE8DtI0EHTu4VhHa5y3WEc1hXMtSkthNk8q8menku7pVmh7jnb9FYO2hZh9QXQaA4WkBlc9V4rmvHHHWtAFF/u6Vj+YZZuaPZ25XAVVhN4ZuVElKZzwO/B1PT1FcU+SiW54cX/wuEnDCTOu+K6h7wUfhoYJGmyp2w75e3/Wr5QGtoU3Edj9dmmoo0DTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by MW3PR12MB4363.namprd12.prod.outlook.com
 (2603:10b6:303:56::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 11:24:39 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 11:24:39 +0000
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
Subject: [PATCH v4 1/4] ACPI: APEI: GHES: Reject changes in error status block length
Date: Tue, 29 Dec 2026 19:24:23 +0800
Message-ID: <20261229112426.76726-2-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229112426.76726-1-kaihengf@nvidia.com>
References: <20261229112426.76726-1-kaihengf@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0016.apcprd04.prod.outlook.com
 (2603:1096:4:197::7) To CHAPR12MB999224.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 70ea1982-a876-4e8b-0a09-08df659e5368
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261022113327099003|261022075727099003|261009223027099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	nRy/R1TMWkUpsGwik2byJ7WjYlOJfhDya7sWzPj+2yElK6zAmGGaoadOqINfMue7hfZi8euoaNzQ56CZ9x0Ue3K8mapPgXMk+5VswLfLoYFNuZoVtTdWlz+N2Ff7a0SBQ/9qgfhwCz3JN1D7qEHR/0GY1UcvdtIoix4Z317JujLrLBjLyjIkOHzzkK5+hBOOOMk3Hnx43W3rkXZ89fch9iENTAriC2E3cXW13e0aU1FikCZR0i5X7tQrZCkwaerQq+nqcBr2pWbHriy/QC+7Ccwq+w/1Ohg7vbH727kmcT9KpzMd8O8DZ9kCZ38FwCZKCHO2gohb9ZF0F1Te35VKoddttE2jrrYebP0hiH22g59xy3K5kbIIKVwHnAssLP2Lk68Bx2KlxHafo3ZClviYwggmHKDqFaZSDMEX5gh4ceqlFNksRdPK6BQ3TjRVSkJANJePTq/EJhf2f7+RXCCmAWv1++timPOauMFoUcmG0W6tKlrYyAEhju/4wfgzSdLKdCJbekD/Z7ZA3RYnrW0LzquKIXL8v8JXSh2b8QtqkJymRsrOntmQCRrlqIU8zhzWWax6WADem/bugZ9PPvjiBO+CBqUTj3UJN1ZseniLO2/ne8htymtMUviAd2UizNIqFxc2dane6kojMnGYWygQ4YbTVdSz2YkA9WLMh2se2GE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022113327099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?H4BtndpF3JIX394vhTxxPkR4BqVtQLxHHz9u1ubqAgKWMK0N0KbkAFrtHkZt?=
 =?us-ascii?Q?GgL2fSM8hqEZvIZHXUrQbcwpRTThhwgopJtPcUINp4wk8/JJX+ojDLaTXxuC?=
 =?us-ascii?Q?gSWc7g5jnKP+sjzoTv4uaudW6kMYq/bb1Kvlj6dM0PmC/0dtMQ2ZhQiEsNtm?=
 =?us-ascii?Q?y2kEsQAgmhJG2rGDDbBXQEeHbufFNpQzHav/ED5BEBoZxux9pHUTiCwPNLKT?=
 =?us-ascii?Q?v8ocn3fFdcI6JtvTut9qjjEhXYg+HCDDASy1Mjsof47psYf0u93uP9CEYYs8?=
 =?us-ascii?Q?kJoiWFg/Lr18ADLkX0TLUpPqINIRnNjeltUjFdY1N461bMdcCt5sko6Gk/VK?=
 =?us-ascii?Q?EYOWQTIqb5styuTBTQ/nA8jHQ8GTsS7TFH6E+zdzRti9VzlL+deYOH6QB9WA?=
 =?us-ascii?Q?Gc7X4SIRObq91bFis2n+hNDqUY/uJdMdImSgx8p4YXSDn+R4RhxWJXvkVcxv?=
 =?us-ascii?Q?NWbmU7ncnY3OjytdiOLV90hZf3SjnhQZBBkvbyEAXXD3XqGQpvUc124QYDYT?=
 =?us-ascii?Q?HQ0SlfFJPminn9yP3+8QUwJq4tfGii2h/+mCl6ub2eVY883x9zpwQMwhvhWJ?=
 =?us-ascii?Q?cGRT4qfsBXDreLPWZGGWTCG2XCLpGk1aEhDEycOqokqhR7nYnTlcTvV/WpKx?=
 =?us-ascii?Q?mO80lcsuzgi76A1hJlR+C8JG/JzEyxjvZ8xcgg5XyONN+nCdBexzfy+13aeQ?=
 =?us-ascii?Q?GOStP9S2LlGKHoW8x9AAxdNUS8a86QDPzMAyc+eTR+vdqFNSJD85wYquK2qL?=
 =?us-ascii?Q?7EC///Uk0S63YZ7b4TXGWRMCLOMijS3rbUABd69ezumt0d6gwI4d2mjhEKWJ?=
 =?us-ascii?Q?Lkh1TfPNNyqTFw2kb4AIHiCn/aH4ct571I+ZhUd0MYxboCrTID+cLnkBvF3k?=
 =?us-ascii?Q?oQonk9L3BTiD3JEAsTDI6BHQog3Dnvfb2zADI/Majt9aFnfzC1VvwhZhL3Dh?=
 =?us-ascii?Q?5xMFtfIDzde4smtVJ8SJwLFSBqv2lKl2XEf1ufMFgYwQSWFby+j6b60/h1aA?=
 =?us-ascii?Q?m31X+ux+H/AtqA2wlUERgr01hvv5uvP9de7iZn0TXc/UXaxNVBQ26nLouWYc?=
 =?us-ascii?Q?YpqqkgvPiqSDGYzD25moC0V6x07y64BSooSFL7tq/mbdvQx1bCwup06Td42n?=
 =?us-ascii?Q?3hqeYxl9ryyr4W70cqPQKH/N2P/CJ0DOX6lsIkeFEUp06mSMTlS4tSWk6HiP?=
 =?us-ascii?Q?KPYmOp3Ym/eUQwRrGA4GitgotmODnB5dZugVMFH1zxPu0UxNRiPADsoDfBpL?=
 =?us-ascii?Q?GzCvSrq3D8LnPuXAF7P1AoMCYNYKaAfkQDmi9xXJSNdE/XUPA+DeRA6bmRnv?=
 =?us-ascii?Q?DDen/IDddy08ZDEos65cfkLWfsHlZhB3HiRA6gbRBhwGIm/NjlCZGfJP5pB/?=
 =?us-ascii?Q?Zdl8LY2erlryNO7X38+7kdoTzWtFGy86AlOdWCz3MnCvwE0HJAOR2fGgczyg?=
 =?us-ascii?Q?2m8sXsbedW+GezisAliDggltXTuAgNAiweeZCLg8lMTOIwgr3pcUbb76MGy5?=
 =?us-ascii?Q?3X9HCbMS9frzpNm6xIkb9OhlSaaHOtJntr4L6w8+tmNEj4XUJwhCGqIMvYB9?=
 =?us-ascii?Q?pOOijvyROpo4KHaBNz7ESI5AyyvU3NBPa/kmwA7PUoHmUhf3JfnA+H81pwGp?=
 =?us-ascii?Q?LZEOFe/htQ7gtzMMwgjQaEoBlAKxbYucMVbD8hoyooKrxqJDoH3U/KFoHDEs?=
 =?us-ascii?Q?eR+wuqXy/UixUYr0OKgCe7mdsZ8f8zesNC02hToScb/N4zRIfjKcqe1u1XUL?=
 =?us-ascii?Q?3N7oe+Tacg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70ea1982-a876-4e8b-0a09-08df659e5368
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 11:24:39.1222
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w7tUvCrAWvuAunfEQyUSliMcdif7UQiqcGv6QZ01lnJeBEYHgYSRzH2ryQjisIp+AaRrn9LrbPUkKBQs/OrpzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4363

GHES reads the status header to determine how many bytes to copy,
then reads the whole block, including the header. If the length grows
between reads, the section walker can read past the copy. In QEMU
this exposed a stale section from the previous error.

If the length shrinks, IRQ work can pass a smaller size to
gen_pool_free() than the NMI handler allocated.

Check that the copied header still describes the number of bytes
copied, including any raw data, before walking the sections.

Fixes: e00a6e3392cb ("ACPI / APEI: Split ghes_read_estatus() to allow a peek at the CPER length")
Cc: stable@vger.kernel.org
Signed-off-by: Kai-Heng Feng <kaihengf@nvidia.com>
---
v4:
 - New patch. Reject a change in the total length of the error status
   block between the initial header read and the full copy.

Tested growth and shrinkage between reads, including a change in the
raw data length, followed by a valid record.

Sashiko flagged the double read. OpenAI Codex helped implement the
check and used QEMU and GDB to change the header between reads.

 drivers/acpi/apei/ghes.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 92d54c6b209a..536afb151df3 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -422,7 +422,11 @@ static int __ghes_read_estatus(struct acpi_hest_generic_status *estatus,
 			       size_t buf_len)
 {
 	ghes_copy_tofrom_phys(estatus, buf_paddr, buf_len, 1, fixmap_idx);
-	if (cper_estatus_check(estatus)) {
+	/*
+	 * The second read replaces the header used to size the copy. Keep
+	 * the length consistent for parsing and freeing queued records.
+	 */
+	if (cper_estatus_len(estatus) != buf_len || cper_estatus_check(estatus)) {
 		pr_warn_ratelimited(FW_WARN GHES_PFX
 				    "Failed to read error status block!\n");
 		return -EIO;
-- 
2.54.0 (Apple Git-157)

