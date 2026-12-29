Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798543503;
	b=j/pUY4CrHByr+7wrjcnNywLMFepIOu8lr+M03LFmJJUH5XMK7AeI5kgrxo6eC2T+lNtz
	 IzO677G4tfc/el3wdl0FcJpoE3fdjCnYCxZLiVaUhb99L8ZFl5YTIA6uDuwCNT9NahKhX
	 iHlp1kYCkQt9DfjJs1exLdr/rHjN2cZwZegPWT3CavTvtrRa0arv162mf8dMqIPhqUq9F
	 SGua95wfjxArsRhyuvWP1gGmO6V21Sn5okQyA4uGGts3YIvERpcoFqHv3ndInFlj5GNzr
	 ovHF4Zxu0OQRPpJAqN1rA7LduHn3j/WcgnlrMUd7D3W7FXCfuhPyjNSI1AnOCk0UkeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543503;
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
	bh=JaL1jnu/6oC7Wqk1D5XPxO5fKJ6Z31TfGfGp/IgEj0Y=;
	b=swQAeDPqQS+yStvo6CqD0QPztli2oEdohKHEZD2cmo4G+98AylRpvxB5nNM7nvb7IltF
	 15IF1gbjdR7fDHvCJ9KR+PHqGUT1MvfxNEvz6g5xur4IKFYRPIeIhgCUeRlOaVKySJNnl
	 znIqDRu3f7cqOUPmO6XxSwLrUhPqG8E6GVwsQwF55xn7wzBv87rXFtIN1OFqwEkgqrVKg
	 nYsXVzxWDwb094QwmGActLD83MM1uE1ybd3b7Blg4hJacHD5QPfqc6WaB4wkCs/bOxZvh
	 Gt9FmRE/uMouy6XEOhFhBw8OEXMiwIo2vKyLg7+Mq04bZBICdSWEQ6Mb/EAbVEtX/cA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="F/qSOv4s";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.51
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012051.outbound.protection.outlook.com [52.101.53.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CB9606A31F;
	Tue, 29 Dec 2026 11:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F/qSOv4s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dGeZkXB9RkNVusOepf1/zdJtQ9UPfgMkwe2h74XHjMUx4Dds813T0CBpIWEJhXwgdZsy1+VzPct9zdG6pRebzqGoUIlaNsZv4S81Xw3WYYXXMPcJSjh6ov+W8k2yRubz2y00ojzbid3yuLjIZrWqMg5kkKNOygekYC49STbvkdoQCJZBxioXCnlMh1W24g6p/zZTWRkct1Vk0r0xoplQOvI2nKFwTlDdLiqpEzLPa43tqSH0fk76SAz9DsJOTNxnrUU0sz8nPOkIPAwnZm11gX9AkTy4ba+aqCYT6wLX06vkrzgX1dy07D31yEZZtEOvmVnole+nGQ6V91vhoJ9UOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JaL1jnu/6oC7Wqk1D5XPxO5fKJ6Z31TfGfGp/IgEj0Y=;
 b=bVFnGeffPoz0rHEHorG+3Q2mJ3g173XCvQmClmuPnWoi56lGeBgH+AjVXRBJuC2pMH1UD50RutvZkKqA32oUW+cetmbfpQzbdyvYG1mkB4ppZKKimIRsa7Ul9huNI5GB6VsndODtQIvvZz+lbkIv0xv0NOjgdYiZexf02Wu/xe+qQEhRm6QJWSQX4wKTZxdobttpTbvxMCTsrJNA1TbFtEapd7vuq+05XRzxa8XbgJGmrIvitNIhWRXvqfmodqUJAkX8mc4T7oOFXADs8w/VRGKM+VwIhGnmrSQIwxRHO4Q4f5pKXypVLNWH4DUvdneejOfqIQU+tZ60iJlRDP2UCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JaL1jnu/6oC7Wqk1D5XPxO5fKJ6Z31TfGfGp/IgEj0Y=;
 b=F/qSOv4sFnKcPVQ3W6ivWdfCVeaqZHKiPuPgB5QJH4zAjAvlz8towHXRkd8Xsc79gtlYikbh+/qoQuTJ7j6DhhleEJvsqoMF1UA1uWqKhGoYQPTFgW16vAIAVALXeEtWWtozegJvHM8TVdN4snuXtSsN1SuqSqBwgjDT/yQ4PpeErkJfsz6huGiEKCCN6aHaghVL/CF0sIo2A66zW721Pnc6VoUhowDB4L+YIp+TUZOJKwWF7r7dP8PDa9JOo2P7TRT0IOC4NEowlzf68PrlvVX1MhgFef1fuThkV5OSAW6siPSNG6YCjo59kG775DNfDl+RvrwOhoZ5hOsa58vfZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by MW3PR12MB4363.namprd12.prod.outlook.com
 (2603:10b6:303:56::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 11:24:57 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 11:24:57 +0000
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
Subject: [PATCH v4 4/4] ACPI: APEI: GHES: Decode NVIDIA Vera CPER sections
Date: Tue, 29 Dec 2026 19:24:26 +0800
Message-ID: <20261229112426.76726-5-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229112426.76726-1-kaihengf@nvidia.com>
References: <20261229112426.76726-1-kaihengf@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0028.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::6) To CHAPR12MB999224.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 7c2a1f1c-971e-41a6-26c3-08df659e5e77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261026135527099003|261022113327099003|261022075727099003|261009223027099003|261022105027099003|261022115727099003|261021121427099003|261021133027099003|261021123027099003|261021130227099003|261021135927099003|261102123227099003|261026140227099003|261026121527099003|261026130827099003|261028144727099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	r1uOGMHY4NCNhlwxgoNTmrSpZ1T5FqL2YjSXQZyU4IrweC84cCrHoLOCdKcqIrrsgTRd2HnQ1LEhAtm62GaPNKpxIub04oYg6sCHdYqagFdiPob+oKZ6VHqfcR163xY1nbhXVxzZx1v/wFY3tj5i5rqgAw3RIVBvLDUGvJXw0ZUf0hQsC89JXsXQbmtm1Ap8ET/RlOlvR/GDp5+J+dydT01w1JxajOv61HLvZenQrPlNt15kLgXkRWQSzZAzy018F3mhBarKHFlVoiSyyon7i6L1dMwIpx0GcilotxbjRuNAYvKM7sYv4QXshAWdlFKZnTUCvuSK1m2bD8I8+ZVHwSLQwUoJzoebFQXbQ48zUEDKCQe4CDcKsm57x8r7kcrKxn4U7zzy7RysQxPW4tx05j2muEaQgOPn+W2g2Z3gLRBhVWdJ2aOXFxNwOCszHMkofwFWNba1jmoYRZiTg1foIeQ5BxLez1a4Nkbf5mkwaOmbwxlCHURkzquGqX88yqk2Mgn+9oKB8IPh2uzSpp8clRbXMHd+m6hWDpeJRrI8IKZcLMSiOlOkDmeQlDWAYoGlnckAMDvhwfATDTdHinMM9MSElh5glIZ9AxKDcSGCQIB9X7q+liJVbModxZW3I5XIrnVMI/LrULNqIpd/c2niYNI7XcsxlWbASaR819KDpKI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261026135527099003)(261022113327099003)(261022075727099003)(261009223027099003)(261022105027099003)(261022115727099003)(261021121427099003)(261021133027099003)(261021123027099003)(261021130227099003)(261021135927099003)(261102123227099003)(261026140227099003)(261026121527099003)(261026130827099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6L/n149fFpTOr+h8JnYR55EtHE9GWVyPrcMWN/+4aWpsFPT8xfMJbR6jYHkH?=
 =?us-ascii?Q?iVWL13KUI0XDRhKISnpPs1gbHv0vr3LVghZNtaVgalp822XfS9WSTni6XLx7?=
 =?us-ascii?Q?kNFlAgmklAH4YoZ60LXCUkb5W9v7ooXWkX6MkU4CwZP2AjXcIoUVXsR56ha8?=
 =?us-ascii?Q?pFI97GJ7ZKb6XOQ7pQQW2jGdfBF9cPrMQ2ryl4qxWqmSQ0aMvEfJNXJ8D6ZF?=
 =?us-ascii?Q?IiTx1Q+Gi2wlDYgNpVXvBrMykIFD0/VtjZHackLFr+0uLrGPQWmPW8Zuu1rf?=
 =?us-ascii?Q?T7w0BIXaVMGBu7zrw3u8MBo1grf+9SSmYCgpPEHqPckfoCoVDJQhpqAmLFg7?=
 =?us-ascii?Q?5RcQ9fpnTo0j5T7wZXOj8C2eLMtgucdpIEat11kv58AS6rjxpN+uNP5nUfeu?=
 =?us-ascii?Q?i7jiVZ6jcCi/r6LZAveu8yVXALvU77/uwvVEQ6ZlM/0AsEvuI6d2QFQLfLns?=
 =?us-ascii?Q?73cCyqLlqV8WIMijdpVm7DAaf+dRWqZ90SW/5AOZnv14a8QCHI8N40bdRsdz?=
 =?us-ascii?Q?4RNxm1Wl9tGimwsWurRn9o2iCbsNtEVjJC86WoH7HPbz4i+8isHUteq/t4Bw?=
 =?us-ascii?Q?JBahrLHDrrCdosUjMurkYvcFL1il6L9YshoYUePa1VGKQbNlzQji6lbUx80S?=
 =?us-ascii?Q?s4WKwivCC2LKtWeGCgcdEdhkfwnEUrQXKuDSFoKh8arldO/3kaDtmY8qIlxJ?=
 =?us-ascii?Q?bMxs/4CMWHihlPHadqRx1yLn7NrIwC+0z+4dETXb7x42A2NofwCvUGjBQZ34?=
 =?us-ascii?Q?IXvFs+gEF5/T/TKHEFPWIJgVmy815mJpqFUzPFI2/EweTvsn18BYHZX5+Qlj?=
 =?us-ascii?Q?Ck8rg3R07ekg1URhxAMW7JuEjbTLHZkrje6SLbywlsEYRmDp7bpm2QvyWYa+?=
 =?us-ascii?Q?P778YMOAEazQyYRjEu6Ul9SXJxcmSHTziclJ9kxZnPF+YGBwy7XzjheOTkow?=
 =?us-ascii?Q?g0kITpqo0aCpQeOnjiXGBUROFHAbxgETHYITuH/EJklv3DBHF379/e7YTWjv?=
 =?us-ascii?Q?YAWq0+oDDezdAnI4qUzqmSmj1pSx6qmqqNwL23lUfG5Jq1uh2pvwwB6rb3G3?=
 =?us-ascii?Q?gV/LQfSXn/HpcXu67gvQCh8xMSjqyjOxiUo3bRDGqA/xDy0atnypo/lvwXQl?=
 =?us-ascii?Q?woUuO2VmpDy5v7Wa/GsggCzi2Tdoayp+ZMSeO1sopmV4s/QKIAHxLvF4ntPe?=
 =?us-ascii?Q?SFJqsaYNqx13CuGeONMNbbKwIxZOkWhk6tl/jDVMgHCI+pg1fXHziQe0FInY?=
 =?us-ascii?Q?2z5GMOLRmQ8KNnEdbbKHADAM2ymAVs3Sd8jcnnk5dL0k0SdCIrgpA8lQ06Ha?=
 =?us-ascii?Q?srRUI9dpagHp0oo4Ly4o3hZOjD+kzkM9yCaDUdxDQIRxbdaZHAhehNJUl/Ee?=
 =?us-ascii?Q?C+jrc6Osxa+uEw4fRjPS7UZEmkaWdct39ONirZu8dcQUjlaJbR0qkx/lHzGU?=
 =?us-ascii?Q?38/5lgcDuYT3ZNKVk0nQetWqvu5ojibGwo8WRJEna94OoJaUDlm6PHygzCDm?=
 =?us-ascii?Q?4IuB5YOFddqRzr8XfbT7CkSJHYurt+G+s/mLH6K1cON9CG2vqTZbAqkfbXQ9?=
 =?us-ascii?Q?b3XkKH/EDllWMcO8usPAMEcqj863Jok7MYLxHUCx/VndIF/rF6dOdUl0CO67?=
 =?us-ascii?Q?zzopgewcB9VfjFcNg8zfOzFF/7aP3kK1dph84MkNvaEn05XED2D7DNWHioxK?=
 =?us-ascii?Q?siOMD4fu05eHZGYk5Emxyk6hGKtqP+TQIAeYfy8eI+VYG5DTOlocSkuLPse4?=
 =?us-ascii?Q?95tMXcJX2Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c2a1f1c-971e-41a6-26c3-08df659e5e77
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 11:24:57.6929
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1RTNCq1FUq2xirf3ltBGf2OAML3vLPu2Jvvy8CKreDxVo8p7FLW+EF9ZRkl1Xlg4H/tCLkFpFYwSsqdUrTpRcw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4363

Vera firmware reports an event header, CPU information and a sequence
of contexts under a different GUID from Grace. Select the decoder by
section GUID.

Validate each context against the remaining section and advance by
its 16-byte aligned CtxSize, including padding. Accept the header-only
CtxSize used by older firmware for opaque data. Ignore trailing bytes
after the declared contexts. If a context fails, report the validated
headers and any preceding contexts.

Limit output to 16 contexts and 32 entries per section. Rate-limit
successful, malformed and unsupported reports independently so valid
events cannot exhaust the allowance for failures. Use section severity
for throttling because another section can make the record recoverable.
Always report recoverable Vera sections.

Signed-off-by: Kai-Heng Feng <kaihengf@nvidia.com>
---
v4:
 - Report the event and CPU headers even if the first context fails.
 - Use section severity for rate limiting in mixed records. Give
   successful, malformed and unsupported reports separate limits.
 - Use one rate-limit decision for the error, summary and any partial
   output. Drop the separate debug message for trailing bytes.
 - Keep the decoder helpers private after dropping the KUnit patch.

v3:
 - Validate and traverse CtxSize according to the firmware contract and
   libcper implementation; accept aligned padding.
 - Preserve the legacy format-0 header-only CtxSize encoding.
 - Add wire-layout assertions and use Vera key/value terminology.
 - Bound entry output to 32 entries per section and report omissions.
 - Print partial Vera contexts when decode fails mid-section.
 - Keep fatal diagnostics unratelimited and non-fatal diagnostics
   ratelimited.

Sashiko found mixed-severity and partial-reporting issues and a debug
message outside the rate limit. OpenAI Codex helped fix the diagnostics
and verify them with QEMU injection.

 drivers/acpi/apei/Kconfig       |   4 +-
 drivers/acpi/apei/ghes-nvidia.c | 609 +++++++++++++++++++++++++++++++-
 2 files changed, 607 insertions(+), 6 deletions(-)

diff --git a/drivers/acpi/apei/Kconfig b/drivers/acpi/apei/Kconfig
index 428458c623f0..c21de240b709 100644
--- a/drivers/acpi/apei/Kconfig
+++ b/drivers/acpi/apei/Kconfig
@@ -80,8 +80,8 @@ config ACPI_APEI_GHES_NVIDIA
 	help
 	  Support for decoding NVIDIA-specific CPER sections delivered via
 	  the APEI GHES vendor record notifier chain. Registers a handler
-	  for the NVIDIA section GUID and logs error signatures, severity,
-	  socket, and diagnostic register address-value pairs.
+	  for the Grace and Vera section GUIDs and logs error signatures,
+	  Grace register pairs and Vera context data.
 
 	  Enable on NVIDIA server platforms (e.g. DGX, HGX) that expose
 	  ACPI device NVDA2012 in their firmware tables.
diff --git a/drivers/acpi/apei/ghes-nvidia.c b/drivers/acpi/apei/ghes-nvidia.c
index 1a45b3067a63..25aaa7fc972f 100644
--- a/drivers/acpi/apei/ghes-nvidia.c
+++ b/drivers/acpi/apei/ghes-nvidia.c
@@ -6,8 +6,10 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/align.h>
 #include <linux/build_bug.h>
 #include <linux/cper.h>
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/overflow.h>
 #include <linux/platform_device.h>
@@ -20,6 +22,7 @@
 enum nvidia_ghes_format {
 	NVIDIA_GHES_FORMAT_UNKNOWN,
 	NVIDIA_GHES_FORMAT_GRACE,
+	NVIDIA_GHES_FORMAT_VERA,
 };
 
 struct nvidia_ghes_grace_reg {
@@ -27,25 +30,99 @@ struct nvidia_ghes_grace_reg {
 	__le64 val;
 } __packed;
 
+struct nvidia_ghes_vera_context {
+	u32 context_size;
+	u16 context_version;
+	u16 data_format_type;
+	u16 data_format_version;
+	u32 data_size;
+	const u8 *data;
+};
+
+struct nvidia_ghes_vera_cursor {
+	const u8 *pos;
+	size_t remaining;
+	u8 contexts_left;
+};
+
 struct nvidia_ghes_decoded {
 	enum nvidia_ghes_format format;
 	char signature[17];
 	u16 error_type;
 	u16 error_instance;
+	u16 event_type;
+	u16 event_sub_type;
 	u8 severity;
 	u8 socket;
 	u8 number_regs;
+	u8 event_context_count;
+	u8 valid_context_count;
+	u32 architecture;
+	u64 event_link_id;
 	u64 instance_base;
+	u8 chip_serial_number[16];
 	const struct nvidia_ghes_grace_reg *grace_regs;
+	const u8 *vera_contexts;
+	size_t vera_contexts_len;
 };
 
 /* Bound the notifier stack frame. */
 static_assert(sizeof(struct nvidia_ghes_decoded) <= 128);
 
+#define NVIDIA_GHES_VERA_VERSION	1
+#define NVIDIA_GHES_VERA_CPU_INFO_MAJOR	0
+/* Cap section-wide entry log lines so a large dump cannot flood the console. */
+#define NVIDIA_GHES_MAX_PRINT_ENTRIES	32
+#define NVIDIA_GHES_MAX_PRINT_CONTEXTS	16
+
+struct nvidia_ghes_decode_log {
+	struct device *dev;
+	bool recoverable;
+	bool report_failure;
+};
+
+static __printf(3, 4) int nvidia_ghes_decode_err(struct nvidia_ghes_decode_log *log,
+						 int ret, const char *fmt, ...)
+{
+	static DEFINE_RATELIMIT_STATE(vera_rs, DEFAULT_RATELIMIT_INTERVAL,
+				     DEFAULT_RATELIMIT_BURST);
+	static DEFINE_RATELIMIT_STATE(unsupported_rs, DEFAULT_RATELIMIT_INTERVAL,
+				     DEFAULT_RATELIMIT_BURST);
+	const char *level = KERN_ERR;
+	struct ratelimit_state *rs;
+	struct va_format vaf;
+	va_list args;
+
+	if (ret == -EOPNOTSUPP) {
+		rs = &unsupported_rs;
+		level = log->recoverable ? KERN_ERR : KERN_INFO;
+	} else {
+		rs = &vera_rs;
+	}
+
+	/* The notifier uses this same decision for the summary and partial data. */
+	log->report_failure = log->recoverable || __ratelimit(rs);
+	if (!log->report_failure || !fmt)
+		return ret;
+
+	va_start(args, fmt);
+	vaf.fmt = fmt;
+	vaf.va = &args;
+
+	dev_printk(level, log->dev, "%pV", &vaf);
+	va_end(args);
+
+	return ret;
+}
+
 static const guid_t nvidia_grace_sec_guid =
 	GUID_INIT(0x6d5244f2, 0x2712, 0x11ec,
 		  0xbe, 0xa7, 0xcb, 0x3f, 0xdb, 0x95, 0xc7, 0x86);
 
+static const guid_t nvidia_vera_sec_guid =
+	GUID_INIT(0x9068e568, 0x6ca0, 0x11f0,
+		  0xae, 0xaf, 0x15, 0x93, 0x43, 0x59, 0x1e, 0xac);
+
 /* Grace CPER section wire layout (header without flexible register array). */
 struct cper_sec_nvidia {
 	char	signature[16];
@@ -61,6 +138,41 @@ struct cper_sec_nvidia {
 
 static_assert(sizeof(struct cper_sec_nvidia) == 32);
 
+struct cper_sec_nvidia_vera_event {
+	u8	version;
+	u8	event_context_count;
+	u8	source_device_type;
+	u8	reserved;
+	__le16	event_type;
+	__le16	event_sub_type;
+	__le64	event_link_id;
+	char	source_module_signature[16];
+} __packed;
+
+static_assert(sizeof(struct cper_sec_nvidia_vera_event) == 32);
+
+struct cper_sec_nvidia_vera_cpu_info {
+	__le16	info_version;
+	u8	info_size;
+	u8	socket_number;
+	__le32	architecture;
+	u8	chip_serial_number[16];
+	__le64	instance_base;
+} __packed;
+
+static_assert(sizeof(struct cper_sec_nvidia_vera_cpu_info) == 32);
+
+struct cper_sec_nvidia_vera_context {
+	__le32	context_size;
+	__le16	context_version;
+	__le16	reserved;
+	__le16	data_format_type;
+	__le16	data_format_version;
+	__le32	data_size;
+} __packed;
+
+static_assert(sizeof(struct cper_sec_nvidia_vera_context) == 16);
+
 struct nvidia_ghes_private {
 	struct notifier_block	nb;
 	struct device		*dev;
@@ -118,9 +230,329 @@ static enum nvidia_ghes_format nvidia_ghes_format_from_guid(const guid_t *guid)
 {
 	if (guid_equal(guid, &nvidia_grace_sec_guid))
 		return NVIDIA_GHES_FORMAT_GRACE;
+	if (guid_equal(guid, &nvidia_vera_sec_guid))
+		return NVIDIA_GHES_FORMAT_VERA;
 	return NVIDIA_GHES_FORMAT_UNKNOWN;
 }
 
+static int nvidia_ghes_vera_validate_context_data(u16 data_format_type,
+						  u32 data_size)
+{
+	switch (data_format_type) {
+	case 0:
+		return 0;
+	case 1:
+		return data_size % 16 ? -EINVAL : 0;
+	case 2:
+	case 3:
+		return data_size % 8 ? -EINVAL : 0;
+	case 4:
+		return data_size % 4 ? -EINVAL : 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static void
+__nvidia_ghes_vera_cursor_init(const struct nvidia_ghes_decoded *decoded,
+			       struct nvidia_ghes_vera_cursor *cursor, u8 count)
+{
+	*cursor = (struct nvidia_ghes_vera_cursor) {
+		.pos = decoded->vera_contexts,
+		.remaining = decoded->vera_contexts_len,
+		.contexts_left = count,
+	};
+}
+
+static void nvidia_ghes_vera_cursor_init(const struct nvidia_ghes_decoded *decoded,
+					 struct nvidia_ghes_vera_cursor *cursor)
+{
+	if (!cursor)
+		return;
+
+	memset(cursor, 0, sizeof(*cursor));
+	if (!decoded || decoded->format != NVIDIA_GHES_FORMAT_VERA)
+		return;
+
+	__nvidia_ghes_vera_cursor_init(decoded, cursor,
+				       decoded->valid_context_count);
+}
+
+static int nvidia_ghes_vera_cursor_next(struct nvidia_ghes_vera_cursor *cursor,
+					struct nvidia_ghes_vera_context *ctx)
+{
+	const struct cper_sec_nvidia_vera_context *wire;
+	size_t data_end_advance;
+	size_t advance;
+	u32 context_size;
+	u32 data_size;
+	u16 data_format_type;
+	int ret;
+
+	if (!cursor || !ctx)
+		return -EINVAL;
+	if (!cursor->contexts_left)
+		return 0;
+	if (!cursor->pos || cursor->remaining < sizeof(*wire))
+		return -ENODATA;
+
+	wire = (const void *)cursor->pos;
+	context_size = get_unaligned_le32(&wire->context_size);
+	data_format_type = get_unaligned_le16(&wire->data_format_type);
+	data_size = get_unaligned_le32(&wire->data_size);
+
+	if (context_size < sizeof(*wire) || !IS_ALIGNED(context_size, 16))
+		return -EINVAL;
+
+	ret = nvidia_ghes_vera_validate_context_data(data_format_type, data_size);
+	if (ret)
+		return ret;
+	if (check_add_overflow((size_t)data_size, sizeof(*wire),
+			       &data_end_advance))
+		return -EOVERFLOW;
+	if (data_end_advance > cursor->remaining)
+		return -ENODATA;
+
+	/*
+	 * CtxSize covers the header, data, and alignment padding. Older opaque
+	 * records used a header-only CtxSize, so advance over their data directly.
+	 */
+	if (data_format_type == 0 && context_size == sizeof(*wire)) {
+		advance = data_end_advance;
+	} else {
+		if (data_end_advance > context_size)
+			return -EINVAL;
+		if (context_size > cursor->remaining)
+			return -ENODATA;
+		advance = context_size;
+	}
+
+	*ctx = (struct nvidia_ghes_vera_context) {
+		.context_size = context_size,
+		.context_version = get_unaligned_le16(&wire->context_version),
+		.data_format_type = data_format_type,
+		.data_format_version = get_unaligned_le16(&wire->data_format_version),
+		.data_size = data_size,
+		.data = cursor->pos + sizeof(*wire),
+	};
+	cursor->pos += advance;
+	cursor->remaining -= advance;
+	cursor->contexts_left--;
+
+	return 1;
+}
+
+static int nvidia_ghes_decode_vera(struct nvidia_ghes_decode_log *log,
+				   const void *buf, size_t len,
+				   struct nvidia_ghes_decoded *decoded)
+{
+	const struct cper_sec_nvidia_vera_event *event = buf;
+	const struct cper_sec_nvidia_vera_cpu_info *cpu_info;
+	struct nvidia_ghes_vera_cursor cursor;
+	struct nvidia_ghes_vera_context context;
+	const u8 *bytes = buf;
+	size_t offset;
+	u16 info_version;
+	int ret;
+
+	if (!buf || !decoded)
+		return nvidia_ghes_decode_err(log, -EINVAL, NULL);
+	if (len < sizeof(*event))
+		return nvidia_ghes_decode_err(log, -ENODATA,
+					      "Vera event header truncated (%zu < %zu)\n",
+					      len, sizeof(*event));
+	if (event->version != NVIDIA_GHES_VERA_VERSION)
+		return nvidia_ghes_decode_err(log, -EOPNOTSUPP,
+					      "Unsupported Vera event version %u\n",
+					      event->version);
+	if (event->source_device_type != 0)
+		return nvidia_ghes_decode_err(log, -EOPNOTSUPP,
+					      "Unsupported Vera source device type %u\n",
+					      event->source_device_type);
+
+	offset = sizeof(*event);
+	if (len - offset < sizeof(*cpu_info))
+		return nvidia_ghes_decode_err(log, -ENODATA,
+					      "Vera CPU info truncated (%zu < %zu)\n",
+					      len - offset, sizeof(*cpu_info));
+
+	cpu_info = (const void *)(bytes + offset);
+	info_version = get_unaligned_le16(&cpu_info->info_version);
+	if ((info_version >> 8) != NVIDIA_GHES_VERA_CPU_INFO_MAJOR)
+		return nvidia_ghes_decode_err(log, -EOPNOTSUPP,
+					      "Unsupported Vera CPU info major version %u\n",
+					      info_version >> 8);
+	if (cpu_info->info_size < sizeof(*cpu_info))
+		return nvidia_ghes_decode_err(log, -EINVAL,
+					      "Vera CPU info size %u smaller than header %zu\n",
+					      cpu_info->info_size, sizeof(*cpu_info));
+	if (len - offset < cpu_info->info_size)
+		return nvidia_ghes_decode_err(log, -ENODATA,
+					      "Vera CPU info extends past section (%u > %zu)\n",
+					      cpu_info->info_size, len - offset);
+
+	offset += cpu_info->info_size;
+
+	memset(decoded, 0, sizeof(*decoded));
+	decoded->format = NVIDIA_GHES_FORMAT_VERA;
+	memcpy(decoded->signature, event->source_module_signature,
+	       sizeof(event->source_module_signature));
+	decoded->signature[sizeof(event->source_module_signature)] = '\0';
+	decoded->event_context_count = event->event_context_count;
+	decoded->event_type = get_unaligned_le16(&event->event_type);
+	decoded->event_sub_type = get_unaligned_le16(&event->event_sub_type);
+	decoded->event_link_id = get_unaligned_le64(&event->event_link_id);
+	decoded->socket = cpu_info->socket_number;
+	decoded->architecture = get_unaligned_le32(&cpu_info->architecture);
+	memcpy(decoded->chip_serial_number, cpu_info->chip_serial_number,
+	       sizeof(cpu_info->chip_serial_number));
+	decoded->instance_base = get_unaligned_le64(&cpu_info->instance_base);
+	decoded->vera_contexts = bytes + offset;
+	decoded->vera_contexts_len = len - offset;
+	__nvidia_ghes_vera_cursor_init(decoded, &cursor,
+				       event->event_context_count);
+	while ((ret = nvidia_ghes_vera_cursor_next(&cursor, &context)) > 0)
+		decoded->valid_context_count++;
+	if (ret < 0)
+		return nvidia_ghes_decode_err(log, ret,
+					      "Vera context[%u] is %s (ret=%d)\n",
+					      decoded->valid_context_count,
+					      ret == -EOPNOTSUPP ? "unsupported" : "malformed",
+					      ret);
+
+	return 0;
+}
+
+static int nvidia_ghes_vera_context_entry_count(const struct nvidia_ghes_vera_context *ctx)
+{
+	if (!ctx)
+		return -EINVAL;
+	if (ctx->data_size && !ctx->data)
+		return -EINVAL;
+	if (ctx->data_size > INT_MAX)
+		return -EOVERFLOW;
+
+	switch (ctx->data_format_type) {
+	case 0:
+		return 0;
+	case 1:
+		return ctx->data_size / 16;
+	case 2:
+	case 3:
+		return ctx->data_size / 8;
+	case 4:
+		return ctx->data_size / 4;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int nvidia_ghes_vera_context_u64_pair(const struct nvidia_ghes_vera_context *ctx,
+					     unsigned int index, u64 *key, u64 *val)
+{
+	int count;
+
+	if (!ctx || !key || !val || ctx->data_format_type != 1)
+		return -EINVAL;
+
+	count = nvidia_ghes_vera_context_entry_count(ctx);
+	if (count < 0)
+		return count;
+	if (index >= count)
+		return -ERANGE;
+
+	*key = get_unaligned_le64(ctx->data + index * 16);
+	*val = get_unaligned_le64(ctx->data + index * 16 + 8);
+
+	return 0;
+}
+
+static int nvidia_ghes_vera_context_u32_pair(const struct nvidia_ghes_vera_context *ctx,
+					     unsigned int index, u32 *key, u32 *val)
+{
+	int count;
+
+	if (!ctx || !key || !val || ctx->data_format_type != 2)
+		return -EINVAL;
+
+	count = nvidia_ghes_vera_context_entry_count(ctx);
+	if (count < 0)
+		return count;
+	if (index >= count)
+		return -ERANGE;
+
+	*key = get_unaligned_le32(ctx->data + index * 8);
+	*val = get_unaligned_le32(ctx->data + index * 8 + 4);
+
+	return 0;
+}
+
+static int nvidia_ghes_vera_context_u64_value(const struct nvidia_ghes_vera_context *ctx,
+					      unsigned int index, u64 *val)
+{
+	int count;
+
+	if (!ctx || !val || ctx->data_format_type != 3)
+		return -EINVAL;
+
+	count = nvidia_ghes_vera_context_entry_count(ctx);
+	if (count < 0)
+		return count;
+	if (index >= count)
+		return -ERANGE;
+
+	*val = get_unaligned_le64(ctx->data + index * 8);
+
+	return 0;
+}
+
+static int nvidia_ghes_vera_context_u32_value(const struct nvidia_ghes_vera_context *ctx,
+					      unsigned int index, u32 *val)
+{
+	int count;
+
+	if (!ctx || !val || ctx->data_format_type != 4)
+		return -EINVAL;
+
+	count = nvidia_ghes_vera_context_entry_count(ctx);
+	if (count < 0)
+		return count;
+	if (index >= count)
+		return -ERANGE;
+
+	*val = get_unaligned_le32(ctx->data + index * 4);
+
+	return 0;
+}
+
+static int nvidia_ghes_vera_context_print_count(const struct nvidia_ghes_vera_context *ctx,
+						unsigned int *remaining)
+{
+	int entries;
+	int count;
+
+	if (!remaining)
+		return -EINVAL;
+
+	entries = nvidia_ghes_vera_context_entry_count(ctx);
+	if (entries < 0)
+		return entries;
+
+	count = min_t(unsigned int, entries, *remaining);
+	*remaining -= count;
+
+	return count;
+}
+
+static int nvidia_ghes_vera_print_context_count(const struct nvidia_ghes_decoded *decoded)
+{
+	if (!decoded || decoded->format != NVIDIA_GHES_FORMAT_VERA)
+		return -EINVAL;
+
+	return min_t(unsigned int, decoded->valid_context_count,
+		     NVIDIA_GHES_MAX_PRINT_CONTEXTS);
+}
+
 static void nvidia_ghes_print_grace(struct device *dev,
 				    const struct nvidia_ghes_decoded *decoded,
 				    bool recoverable)
@@ -187,23 +619,192 @@ static int nvidia_ghes_notify_grace(struct device *dev,
 	return NOTIFY_OK;
 }
 
+static void nvidia_ghes_print_vera(struct device *dev,
+				   const struct nvidia_ghes_decoded *decoded,
+				   bool recoverable, unsigned long ghes_severity)
+{
+	struct nvidia_ghes_vera_cursor cursor;
+	struct nvidia_ghes_vera_context context;
+	const char *level = recoverable ? KERN_ERR : KERN_INFO;
+	unsigned int remaining = NVIDIA_GHES_MAX_PRINT_ENTRIES;
+	unsigned int print_contexts;
+
+	dev_printk(level, dev, "signature: %*pE\n",
+		   (int)strnlen(decoded->signature, sizeof(decoded->signature)),
+		   decoded->signature);
+	dev_printk(level, dev, "event_type: %u\n", decoded->event_type);
+	dev_printk(level, dev, "event_sub_type: %u\n", decoded->event_sub_type);
+	dev_printk(level, dev, "ghes_severity: %lu\n", ghes_severity);
+	dev_printk(level, dev, "event_link_id: 0x%016llx\n",
+		   decoded->event_link_id);
+	dev_printk(level, dev, "socket: %u\n", decoded->socket);
+	dev_printk(level, dev, "architecture: 0x%x\n", decoded->architecture);
+	dev_printk(level, dev, "chip_serial_number: %*phN\n",
+		   (int)sizeof(decoded->chip_serial_number),
+		   decoded->chip_serial_number);
+	dev_printk(level, dev, "instance_base: 0x%016llx\n", decoded->instance_base);
+	dev_printk(level, dev, "event_context_count: %u\n", decoded->event_context_count);
+	if (decoded->valid_context_count != decoded->event_context_count)
+		dev_printk(level, dev, "valid_context_count: %u\n",
+			   decoded->valid_context_count);
+
+	print_contexts = nvidia_ghes_vera_print_context_count(decoded);
+	nvidia_ghes_vera_cursor_init(decoded, &cursor);
+	for (int i = 0; i < print_contexts; i++) {
+		const struct nvidia_ghes_vera_context *ctx = &context;
+		int entries;
+		int print_n;
+
+		if (nvidia_ghes_vera_cursor_next(&cursor, &context) != 1)
+			break;
+		dev_printk(level, dev,
+			   "context[%d]: version=%u format=%u format_version=%u context_size=%u data_size=%u\n",
+			   i, ctx->context_version, ctx->data_format_type,
+			   ctx->data_format_version, ctx->context_size, ctx->data_size);
+		if (ctx->data_format_type == 0) {
+			if (ctx->data_size) {
+				int prefix_len = min(ctx->data_size, 16U);
+
+				dev_printk(level, dev, "context[%d]_opaque_prefix: %*phN\n",
+					   i, prefix_len, ctx->data);
+			}
+			continue;
+		}
+		entries = nvidia_ghes_vera_context_entry_count(ctx);
+		if (entries < 0)
+			continue;
+
+		dev_printk(level, dev, "context[%d]_entries: %d\n", i, entries);
+		print_n = nvidia_ghes_vera_context_print_count(ctx, &remaining);
+		if (print_n < 0)
+			continue;
+		for (int j = 0; j < print_n; j++) {
+			u64 key64, val64;
+			u32 key32, val32;
+
+			switch (ctx->data_format_type) {
+			case 1:
+				if (nvidia_ghes_vera_context_u64_pair(ctx, j, &key64, &val64))
+					break;
+				dev_printk(level, dev,
+					   "context[%d]_entry[%d]: key=0x%016llx value=0x%016llx\n",
+					   i, j, key64, val64);
+				break;
+			case 2:
+				if (nvidia_ghes_vera_context_u32_pair(ctx, j, &key32, &val32))
+					break;
+				dev_printk(level, dev,
+					   "context[%d]_entry[%d]: key=0x%08x value=0x%08x\n",
+					   i, j, key32, val32);
+				break;
+			case 3:
+				if (nvidia_ghes_vera_context_u64_value(ctx, j, &val64))
+					break;
+				dev_printk(level, dev,
+					   "context[%d]_entry[%d]: value=0x%016llx\n",
+					   i, j, val64);
+				break;
+			case 4:
+				if (nvidia_ghes_vera_context_u32_value(ctx, j, &val32))
+					break;
+				dev_printk(level, dev,
+					   "context[%d]_entry[%d]: value=0x%08x\n",
+					   i, j, val32);
+				break;
+			default:
+				break;
+			}
+		}
+		if (entries > print_n)
+			dev_printk(level, dev,
+				   "context[%d]_entries_omitted: %d\n",
+				   i, entries - print_n);
+	}
+	if (decoded->valid_context_count > print_contexts)
+		dev_printk(level, dev, "contexts_omitted: %u\n",
+			   decoded->valid_context_count - print_contexts);
+}
+
+static void nvidia_ghes_log_decode_failure(const struct nvidia_ghes_decode_log *log,
+					   u32 len, int ret)
+{
+	const char *level = log->recoverable ? KERN_ERR : KERN_INFO;
+
+	if (ret == -EOPNOTSUPP)
+		dev_printk(level, log->dev,
+			   "Unsupported NVIDIA Vera CPER section, error_data_length: %u, ret: %d\n",
+			   len, ret);
+	else
+		dev_err(log->dev,
+			"Malformed NVIDIA Vera CPER section, error_data_length: %u, ret: %d\n",
+			len, ret);
+}
+
 static int nvidia_ghes_notify(struct notifier_block *nb,
 			      unsigned long event, void *data)
 {
+	static DEFINE_RATELIMIT_STATE(vera_success_rs, DEFAULT_RATELIMIT_INTERVAL,
+				     DEFAULT_RATELIMIT_BURST);
 	struct acpi_hest_generic_data *gdata = data;
 	struct nvidia_ghes_decoded decoded = {};
 	struct nvidia_ghes_private *priv;
+	struct nvidia_ghes_decode_log log = {};
+	enum nvidia_ghes_format format;
+	const char *level;
+	const void *payload;
 	guid_t sec_guid;
+	u32 len;
+	int ret;
 
 	import_guid(&sec_guid, gdata->section_type);
-	if (nvidia_ghes_format_from_guid(&sec_guid) == NVIDIA_GHES_FORMAT_UNKNOWN)
+	format = nvidia_ghes_format_from_guid(&sec_guid);
+	if (format == NVIDIA_GHES_FORMAT_UNKNOWN)
 		return NOTIFY_DONE;
 
 	priv = container_of(nb, struct nvidia_ghes_private, nb);
+	if (format == NVIDIA_GHES_FORMAT_GRACE)
+		return nvidia_ghes_notify_grace(priv->dev, gdata,
+					       event >= GHES_SEV_RECOVERABLE,
+					       &decoded);
+
+	len = acpi_hest_get_error_length(gdata);
+	payload = acpi_hest_get_payload(gdata);
+
+	/*
+	 * Limit corrected and informational sections independently of the
+	 * enclosing record. Preserve diagnostics for unknown severities.
+	 */
+	log.dev = priv->dev;
+	log.recoverable = !nvidia_ghes_low_severity(gdata->error_severity);
+	ret = nvidia_ghes_decode_vera(&log, payload, len, &decoded);
+
+	level = log.recoverable ? KERN_ERR : KERN_INFO;
+	if (ret) {
+		if (!log.report_failure)
+			return NOTIFY_OK;
+
+		nvidia_ghes_log_decode_failure(&log, len, ret);
+		/*
+		 * Print validated headers and any successfully decoded contexts.
+		 * Raw section bytes remain available via log_non_standard_event().
+		 */
+		if (decoded.format == NVIDIA_GHES_FORMAT_VERA) {
+			dev_printk(level, priv->dev,
+				   "NVIDIA Vera CPER section (partial), error_data_length: %u\n",
+				   len);
+			nvidia_ghes_print_vera(priv->dev, &decoded, log.recoverable, event);
+		}
+		return NOTIFY_OK;
+	}
 
-	return nvidia_ghes_notify_grace(priv->dev, gdata,
-				       event >= GHES_SEV_RECOVERABLE,
-				       &decoded);
+	if (!log.recoverable && !__ratelimit(&vera_success_rs))
+		return NOTIFY_OK;
+
+	dev_printk(level, priv->dev,
+		   "NVIDIA Vera CPER section, error_data_length: %u\n", len);
+	nvidia_ghes_print_vera(priv->dev, &decoded, log.recoverable, event);
+
+	return NOTIFY_OK;
 }
 
 static int nvidia_ghes_probe(struct platform_device *pdev)
-- 
2.54.0 (Apple Git-157)

