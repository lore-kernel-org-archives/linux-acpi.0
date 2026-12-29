Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798543497;
	b=f3QDjUoecuEi9qlpv60Rw/nZaaW+KYnyRfsGBZBthaEEhcQ1Q90Ir3N1azdxWOxgCtN6
	 74lXHiyHRPthN6oc68mKm22kfnuAvwxR+MCYAdAZfQ8/IYB/jMNVffYCw/Dd3jgyBRDEX
	 Gdt3p9ZTFgG15xA/A9Rw1Kwj5phaOLvEx1dd5lzaAgVSagnMoBIZFRzv+j0oY7bVQ9ivm
	 VGl3fhg41BgLgFA+2PcreJZfyuryyHJUV+5p43iflCqT2BIWiUTKGS8tYQtS05hsU60xi
	 ewlc5mS1zo6CyRVPIqumrM2bvZ4fYEqmjlkM6kN8uZYaLafVdyao50XJvQdcd77/H3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543497;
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
	bh=q0dP4xbUDwgDBH269e3STamg/k2dt5RkOr48FXeN1wc=;
	b=mj+GS5hhj3xlLFvydf0WgmqfPtfcmeXoV4asZ76t5SjCksaV8ju4gmwoumwu+yiCVF5/
	 hq6VjzXdJzgneSP/C7AmN0LxJ/E8xYl/lMmMuBwarttoVbDmE/XcMbqZX7sxT9yiHhUia
	 qArtLCjTe1O5+weyMX3OOhOcFa4KTPnpSCfOaUOm1t5sDj5vlXm4lDiPKYQgSbMmmKSEx
	 5hHY7OGtvJw+aQ757+A1QVyEOA/caW5997BqDDla93Zud4yZhlM7vrt3PGRZzrcaxRJ/z
	 eWv+CH9thYjrxIEr4NDs7Fxn2XvotBQ2qW9puvBgsL6qUFc9kzr+VhDrJ4nDkOGbtVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=t6cNcpyi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.22
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011022.outbound.protection.outlook.com [40.93.194.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253B3606A69A;
	Tue, 29 Dec 2026 11:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253B3606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=t6cNcpyi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=weVHaoxiUXHjWyWmS9FevfAwEZpgZYJ2+Ooz5pfkbzWru+92NGdxuazd+ces8E9DDUbOJid9/1fRvbTxqkHTrHNLC6X3aEiIyWO71SZeMPdtFv3W/9jU7yZ84i1nF/dKEc6E4Op2BnmdHasH4P9VlnOR+FXHTMRB65kUTP6TvXQmnWkwiMSrx1rIYoSIFFA7KkaS5zhGr9ml7V/TJIqEAj10RGF+imhCNdGDKwGAtWrrhw7f73zkoElC05x/9Zi8HmNdC1Vx/wF9+zDXDAZgRO99BSmPMbznhx74xF9qpViSIipsBQMchglTVE7oYW5TeZaRWV2GuKjXiKUDOi99iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q0dP4xbUDwgDBH269e3STamg/k2dt5RkOr48FXeN1wc=;
 b=YiKPuBnGNQ5lbH1jAtd3KWiA/NsnGTp/k5LDi/Y7t3pnfnPttTZ3IRsBXbY5hLi1dB6AZip0Q1IRIvJxNqlOm6f7X67VEipNiOp3KxPyEPVDFIlW3T+r5zvTFRGYq4/Qemad9N7eQd1lRwJpp9mW+yn5cmv0GCRtbLo4OkWSM4pBRLWr4DdxV+iVxdP3eTrQpQVBH2RX1tZnlhiVkxh8tBec2Bj7eh/b+AavHh8AonGnWcrneZmRHwNMTs5sTcNP3hhZMhNWqxIKdJcY+tjMSW3yjX5xTcfesEMW4ocJ39TOX9kxyQ26RD95bXF+3tyP3RnhBFcZlBSEpUaGamUzCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q0dP4xbUDwgDBH269e3STamg/k2dt5RkOr48FXeN1wc=;
 b=t6cNcpyiYzeZ4UfKRzoRC4J5jo1PlKSsbHaFExK3B098ALE4Hz6GjKkKBRO5QOA3qPL8W9Vdnjz5xz6sAKCX/k6VJ22SXri7bmBraUqmvzYyjh+RX/e9BbGlG3HCdl195IYQYzWjs75aqPa4mubnVr7m9IiJahTcsciQFNbu51wupjemkcQXBm0KFUlw70WAiYfAAxNzCu4Naias1BoIZvu1I3YioemLcHfVginOlywnc8smajUTP61KSWGO7BRCxUxSpO9dANAqNxCeoB+52BBiQ3DPcU2xbr85YlGFfQMtkagYExWTXy29eQstFjxuDfh9LxTpvdGb/1r9LzuNdg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by MW3PR12MB4363.namprd12.prod.outlook.com
 (2603:10b6:303:56::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 11:24:51 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 11:24:51 +0000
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
Subject: [PATCH v4 3/4] ACPI: APEI: GHES: Separate Grace CPER decoding from reporting
Date: Tue, 29 Dec 2026 19:24:25 +0800
Message-ID: <20261229112426.76726-4-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229112426.76726-1-kaihengf@nvidia.com>
References: <20261229112426.76726-1-kaihengf@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0013.apcprd06.prod.outlook.com
 (2603:1096:4:186::18) To CHAPR12MB999224.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: be0d90c4-2bba-4075-725a-08df659e5ad2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261026135527099003|261022113327099003|261022075727099003|261009223027099003|261022105027099003|261022115727099003|261021121427099003|261021133027099003|261021123027099003|261021130227099003|261021135927099003|261102123227099003|261026140227099003|261026121527099003|261026130827099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	PsjMtfFun+t58eDzAZ7bMSqfISaUS4AHC09m6Ijweqf5aooPMiTa3o/9CM7wmjaHjCFoS90SniBVaYndsvp/EqOubi8fY+N7vIKSVmqp15YYIXrvG/tj+jSvQ/Nv1K0H36sdQMNYdqgx9GPrWNHzCa0tLjruLde7L/BKFojp0fsRRyb66KBMYlgSPSubT8s9OyDBX3knESA/rg7Se4pq5dbdzWQ5xPBpn5hoTZaWJp08BNgF7DTWka0rH/8X9D1/Qk3nIWNOspsmtv5InZYNwp8p5MqFeTEE8hiZucn8GTgdPM3KSEHlibFyiW8Xj3J/G6Mk17yW5PROnokP8Fen4DB6wY6Ss/zo4OqcMSfm+Ka86Hds7iscdn4yCHRLyGe5cx6GxZCsrE1qjLrLFdKf9SSOxd1USCXRiCSKmTXhERbs7Ew4jn4RAe+wRaTN7sFgEmBd+br9tdYShZydtjCVb4i2KLpKVAXndAru7gbW0Idaxghn6/qKC8LAFncERmUecWoPqKDu1SL/gkGrSYSy8r71G+BRHilPIYxPMVBxx9AKaP9z+Moas6n1BiOFXA/0flr0z04CRAkhrT5qJmggpIeWcH/dNdlW6kBdTEXM0pM8QMRyklpiW+Au/P3j+M94Ki3ZC1V3xdNs0HILX2blU8btpSxWYXDgbq0GBJwBm0o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261026135527099003)(261022113327099003)(261022075727099003)(261009223027099003)(261022105027099003)(261022115727099003)(261021121427099003)(261021133027099003)(261021123027099003)(261021130227099003)(261021135927099003)(261102123227099003)(261026140227099003)(261026121527099003)(261026130827099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ey4lujBMbLN5XvGguv45UsArkPuZfOR6NsFiRhIWe8mvWQ3JjT2nGFDHgHH9?=
 =?us-ascii?Q?/uIZzvJe6hPmqpmDsCZVAhfvlz6tp50NJu5IWOFv8P6DSKAF/cwyO4Y7iREG?=
 =?us-ascii?Q?FzmeEygJ2ZQ1r9Bwp5YcG5EoZF4lZyjFTE88tDIa7X6X5y9klBdP1nIPa6zj?=
 =?us-ascii?Q?FPPGDPjKLzH8WXiNQRzozRyJ55MR+wlL19AukHRHoxL4X8axJLoNM7rnoQ3v?=
 =?us-ascii?Q?rpaIuNVmbjkUhKO1J2V90XoX2cV5/99gLWMmD8Z0Vk6lgyIqK7hG43cxaX2S?=
 =?us-ascii?Q?S25/yD9PLOB3bHvOLgykGemPeh+5lqf7NWPJM93xMmHAwDgyOAn3Aq4JHruG?=
 =?us-ascii?Q?qxwbXASxNQbZqig2ci0XvE4WOqh7sF37NqciIQNS7nzEmfvmGtcfnmROhrpw?=
 =?us-ascii?Q?YqgvX8F5cwOXI9rqF642KXR018aJbc8WasSfy+J2ZZ1mNDuOSFURtraqKIkw?=
 =?us-ascii?Q?v04ploUOO4W5z7KcY15n9nvaDFIFCV2DvGFXksQlQEenbvH12x07kg410VBJ?=
 =?us-ascii?Q?U8PgOde/VB10D5rYKjyc4+z0LS6OKTxohOZGzFTVrL3fKZxQPxu6vp7/ITv3?=
 =?us-ascii?Q?1vE8c5qo9xGWBT5NLM6tssKyUgAvPRW58+7JSLswQn8SnwORJA807KCh2EuU?=
 =?us-ascii?Q?ScEcYrBycnkVbZ1OcuisK9Jou7V8S8hvC7jf5pyXDzAHlztz0CnOOvx2CWqc?=
 =?us-ascii?Q?bRzUCPJFBtelkLNKhtjcucm7kuQk4LJbO1GUeS+kPlrBYcLSWVVbTPAcDztq?=
 =?us-ascii?Q?vM5exc8auDEYXkdPhc8Unt0yFb0dPnmEB/Ok6YoqNnu6ge0pNGlu2qEqWBgK?=
 =?us-ascii?Q?cCgjVRexHxJAIUo+8QDXv7IdHYsqmUdkIQ9/APdOT1q/JlbYKQ0ctbsm5xxT?=
 =?us-ascii?Q?oglYyKCX6w+kqRHyT5qiRVkhZdJJtNSkZhSo6d6fqAF/gM4AO+2GB17IQExz?=
 =?us-ascii?Q?sVIjb5D9oxTCv+Q++hoA59WapD8aMiU5K6XJtQ41EM1wqSBLTAy27Zfl4Zhx?=
 =?us-ascii?Q?XV59rIXwDxbQejSMMhb/D3WP4r6N37uNaA4iGfc1LbI7MEOTZ2udoN4uhkVP?=
 =?us-ascii?Q?zXJrfcSpchMttugLNlqNVMi5IgaClf6yTIElQzJREmFDQWgXq2OYkix1SaEI?=
 =?us-ascii?Q?jDvfFDOYK9wd2FBj5sEZ3VdhXdRH/6Ale8DypZ4lhNLiCxpZYUrM0gX2wPp+?=
 =?us-ascii?Q?9wEa8qdmhXH+HnK0Zr8pLroDV8iS5LMIoDuPMPatbubKorzC0C2vdgoFqPjY?=
 =?us-ascii?Q?ABin9w+Kv1K120MWmkzm2lvC7c3l+KTdmJf+tNEtE7wdmiblLQS0FvGjRsXE?=
 =?us-ascii?Q?Ue2j5768RudDjmCOhsS16S1Qe40yOViyphdmunyHdLHwU0VLV1/p4bQuEnc9?=
 =?us-ascii?Q?XzXHlHAXyTwwfOhH9p1qtu18bhlPWQdlSoKz4WSFW+Zddtw2V0AJRgjlngK1?=
 =?us-ascii?Q?O8DcdCcZVE8rOjrOgKaGQyrhGe5AhEJZcLZa6+Ek9u1kci9BoboTCWFL97Xm?=
 =?us-ascii?Q?Saz+/EICx5kyzt5LlmixWzPBXRl2qScYWLjEhNHhuxCYyHS/TF5Mcb5uU+SG?=
 =?us-ascii?Q?0RZRDYUib4Mvv0kAcOONk94Ya7danIs7j0x53QVE9L/wqXU7cUSGRrnCRn3u?=
 =?us-ascii?Q?R9MSVnnsjGuGhPZOKo98IAcE3CtoqkC4p2NeYnaUQmiYxR4TddB3OqqrRtoy?=
 =?us-ascii?Q?1cKNOwPgrDhYfl4J8BzgGlOQQWh6GDb6j6C6ULRw9+v4t4Fyqk8gviUdijd9?=
 =?us-ascii?Q?2qCH2CYWbA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be0d90c4-2bba-4075-725a-08df659e5ad2
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 11:24:51.5646
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b5uYG6gpsftbWke8mnPBGCu1CaAzKnwIMmCq244rvFY0cqvsxlvCkngBN9fPVU2/UZ5sryfJIlvi7n5K+cONHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4363

Identify the section format by GUID and decode Grace sections
independently of the ACPI device. Read packed fields with
get_unaligned_le*() and validate the entire register array before
exposing any register pair. Keep the header available for diagnostics
if the array is truncated.

Escape non-printable signature bytes. Rate-limit each malformed
report as a unit only for corrected and informational sections.
Another section can make the whole record recoverable, so use the
section severity for throttling and keep the existing record-based
log priority.

Signed-off-by: Kai-Heng Feng <kaihengf@nvidia.com>
---
v4:
 - Keep the existing "NVIDIA CPER section" banner for Grace.
 - Report the header even when the register array is truncated.
 - Rate-limit each malformed report as a unit using section severity.
 - Keep the decoder and its types in ghes-nvidia.c after dropping
   the KUnit patch.

v3:
 - Use __packed + get_unaligned_le*() for Grace multi-byte fields,
   including register pairs (Shuai Xue).
 - Keep __counted_by / struct_size; reject NULL grace_regs when
   number_regs != 0; document the helper contract.
 - Rate-limit Grace decoder and notify error messages.
v2:
 - No change.

Sashiko found lost header diagnostics and a rate limit bypass in
mixed records. OpenAI Codex helped fix them, keep the decoder
private to the driver and verify the changes with QEMU.

 drivers/acpi/apei/ghes-nvidia.c | 213 +++++++++++++++++++++++---------
 1 file changed, 156 insertions(+), 57 deletions(-)

diff --git a/drivers/acpi/apei/ghes-nvidia.c b/drivers/acpi/apei/ghes-nvidia.c
index 098845895fbc..1a45b3067a63 100644
--- a/drivers/acpi/apei/ghes-nvidia.c
+++ b/drivers/acpi/apei/ghes-nvidia.c
@@ -6,16 +6,47 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/build_bug.h>
+#include <linux/cper.h>
 #include <linux/module.h>
+#include <linux/overflow.h>
 #include <linux/platform_device.h>
+#include <linux/ratelimit.h>
 #include <linux/types.h>
+#include <linux/unaligned.h>
 #include <linux/uuid.h>
 #include <acpi/ghes.h>
 
-static const guid_t nvidia_sec_guid =
+enum nvidia_ghes_format {
+	NVIDIA_GHES_FORMAT_UNKNOWN,
+	NVIDIA_GHES_FORMAT_GRACE,
+};
+
+struct nvidia_ghes_grace_reg {
+	__le64 addr;
+	__le64 val;
+} __packed;
+
+struct nvidia_ghes_decoded {
+	enum nvidia_ghes_format format;
+	char signature[17];
+	u16 error_type;
+	u16 error_instance;
+	u8 severity;
+	u8 socket;
+	u8 number_regs;
+	u64 instance_base;
+	const struct nvidia_ghes_grace_reg *grace_regs;
+};
+
+/* Bound the notifier stack frame. */
+static_assert(sizeof(struct nvidia_ghes_decoded) <= 128);
+
+static const guid_t nvidia_grace_sec_guid =
 	GUID_INIT(0x6d5244f2, 0x2712, 0x11ec,
 		  0xbe, 0xa7, 0xcb, 0x3f, 0xdb, 0x95, 0xc7, 0x86);
 
+/* Grace CPER section wire layout (header without flexible register array). */
 struct cper_sec_nvidia {
 	char	signature[16];
 	__le16	error_type;
@@ -25,86 +56,154 @@ struct cper_sec_nvidia {
 	u8	number_regs;
 	u8	reserved;
 	__le64	instance_base;
-	struct {
-		__le64	addr;
-		__le64	val;
-	} regs[] __counted_by(number_regs);
-};
+	struct nvidia_ghes_grace_reg regs[] __counted_by(number_regs);
+} __packed;
+
+static_assert(sizeof(struct cper_sec_nvidia) == 32);
 
 struct nvidia_ghes_private {
 	struct notifier_block	nb;
 	struct device		*dev;
 };
 
-static void nvidia_ghes_print_error(struct device *dev,
-				    const struct cper_sec_nvidia *nvidia_err,
-				    size_t error_data_length, bool fatal)
+static int nvidia_ghes_decode_grace(const void *buf, size_t len,
+				    struct nvidia_ghes_decoded *decoded)
+{
+	const struct cper_sec_nvidia *nvidia_err = buf;
+
+	if (!buf || !decoded)
+		return -EINVAL;
+	if (len < sizeof(*nvidia_err))
+		return -ENODATA;
+
+	memset(decoded, 0, sizeof(*decoded));
+	decoded->format = NVIDIA_GHES_FORMAT_GRACE;
+	memcpy(decoded->signature, nvidia_err->signature, sizeof(nvidia_err->signature));
+	decoded->signature[sizeof(nvidia_err->signature)] = '\0';
+	decoded->error_type = get_unaligned_le16(&nvidia_err->error_type);
+	decoded->error_instance = get_unaligned_le16(&nvidia_err->error_instance);
+	decoded->severity = nvidia_err->severity;
+	decoded->socket = nvidia_err->socket;
+	decoded->number_regs = nvidia_err->number_regs;
+	decoded->instance_base = get_unaligned_le64(&nvidia_err->instance_base);
+
+	if (len < struct_size(nvidia_err, regs, decoded->number_regs))
+		return -ENODATA;
+	if (decoded->number_regs)
+		decoded->grace_regs = nvidia_err->regs;
+
+	return 0;
+}
+
+static int nvidia_ghes_grace_reg_pair(const struct nvidia_ghes_decoded *decoded,
+				      unsigned int index, u64 *addr, u64 *val)
 {
-	const char *level = fatal ? KERN_ERR : KERN_INFO;
-	size_t min_size;
-
-	dev_printk(level, dev, "signature: %.16s\n", nvidia_err->signature);
-	dev_printk(level, dev, "error_type: %u\n", le16_to_cpu(nvidia_err->error_type));
-	dev_printk(level, dev, "error_instance: %u\n", le16_to_cpu(nvidia_err->error_instance));
-	dev_printk(level, dev, "severity: %u\n", nvidia_err->severity);
-	dev_printk(level, dev, "socket: %u\n", nvidia_err->socket);
-	dev_printk(level, dev, "number_regs: %u\n", nvidia_err->number_regs);
+	const struct nvidia_ghes_grace_reg *regs;
+
+	if (!decoded || decoded->format != NVIDIA_GHES_FORMAT_GRACE || !addr || !val)
+		return -EINVAL;
+	if (decoded->number_regs && !decoded->grace_regs)
+		return -EINVAL;
+	if (index >= decoded->number_regs)
+		return -ERANGE;
+
+	regs = decoded->grace_regs;
+	*addr = get_unaligned_le64(&regs[index].addr);
+	*val = get_unaligned_le64(&regs[index].val);
+
+	return 0;
+}
+
+static enum nvidia_ghes_format nvidia_ghes_format_from_guid(const guid_t *guid)
+{
+	if (guid_equal(guid, &nvidia_grace_sec_guid))
+		return NVIDIA_GHES_FORMAT_GRACE;
+	return NVIDIA_GHES_FORMAT_UNKNOWN;
+}
+
+static void nvidia_ghes_print_grace(struct device *dev,
+				    const struct nvidia_ghes_decoded *decoded,
+				    bool recoverable)
+{
+	const char *level = recoverable ? KERN_ERR : KERN_INFO;
+	u64 addr, val;
+
+	dev_printk(level, dev, "signature: %*pE\n",
+		   (int)strnlen(decoded->signature, sizeof(decoded->signature)),
+		   decoded->signature);
+	dev_printk(level, dev, "error_type: %u\n", decoded->error_type);
+	dev_printk(level, dev, "error_instance: %u\n", decoded->error_instance);
+	dev_printk(level, dev, "severity: %u\n", decoded->severity);
+	dev_printk(level, dev, "socket: %u\n", decoded->socket);
+	dev_printk(level, dev, "number_regs: %u\n", decoded->number_regs);
 	dev_printk(level, dev, "instance_base: 0x%016llx\n",
-		   le64_to_cpu(nvidia_err->instance_base));
-
-	if (nvidia_err->number_regs == 0)
-		return;
-
-	/*
-	 * Validate that all registers fit within error_data_length.
-	 * Each register pair is two little-endian u64s.
-	 */
-	min_size = struct_size(nvidia_err, regs, nvidia_err->number_regs);
-	if (error_data_length < min_size) {
-		dev_err(dev, "Invalid number_regs %u (section size %zu, need %zu)\n",
-			nvidia_err->number_regs, error_data_length, min_size);
-		return;
-	}
+		   decoded->instance_base);
 
-	for (int i = 0; i < nvidia_err->number_regs; i++)
+	for (int i = 0; i < decoded->number_regs; i++) {
+		if (nvidia_ghes_grace_reg_pair(decoded, i, &addr, &val))
+			break;
 		dev_printk(level, dev, "register[%d]: address=0x%016llx value=0x%016llx\n",
-			   i, le64_to_cpu(nvidia_err->regs[i].addr),
-			   le64_to_cpu(nvidia_err->regs[i].val));
+			   i, addr, val);
+	}
+}
+
+static bool nvidia_ghes_low_severity(u32 severity)
+{
+	return severity == CPER_SEV_CORRECTED || severity == CPER_SEV_INFORMATIONAL;
+}
+
+static int nvidia_ghes_notify_grace(struct device *dev,
+				    struct acpi_hest_generic_data *gdata,
+				    bool recoverable,
+				    struct nvidia_ghes_decoded *decoded)
+{
+	static DEFINE_RATELIMIT_STATE(failure_rs, DEFAULT_RATELIMIT_INTERVAL,
+				     DEFAULT_RATELIMIT_BURST);
+	u32 len = acpi_hest_get_error_length(gdata);
+	int ret;
+
+	ret = nvidia_ghes_decode_grace(acpi_hest_get_payload(gdata), len, decoded);
+	if (ret && nvidia_ghes_low_severity(gdata->error_severity) &&
+	    !__ratelimit(&failure_rs))
+		return NOTIFY_OK;
+
+	if (decoded->format != NVIDIA_GHES_FORMAT_GRACE) {
+		dev_err(dev, "Section too small (%u < %zu)\n",
+			len, sizeof(struct cper_sec_nvidia));
+		return NOTIFY_OK;
+	}
+
+	dev_printk(recoverable ? KERN_ERR : KERN_INFO, dev,
+		   "NVIDIA CPER section, error_data_length: %u\n", len);
+	nvidia_ghes_print_grace(dev, decoded, recoverable);
+	if (ret) {
+		size_t min_size = struct_size_t(struct cper_sec_nvidia, regs,
+					       decoded->number_regs);
+
+		dev_err(dev, "Invalid number_regs %u (section size %u, need %zu)\n",
+			decoded->number_regs, len, min_size);
+	}
+
+	return NOTIFY_OK;
 }
 
 static int nvidia_ghes_notify(struct notifier_block *nb,
 			      unsigned long event, void *data)
 {
 	struct acpi_hest_generic_data *gdata = data;
+	struct nvidia_ghes_decoded decoded = {};
 	struct nvidia_ghes_private *priv;
-	const struct cper_sec_nvidia *nvidia_err;
 	guid_t sec_guid;
 
 	import_guid(&sec_guid, gdata->section_type);
-	if (!guid_equal(&sec_guid, &nvidia_sec_guid))
+	if (nvidia_ghes_format_from_guid(&sec_guid) == NVIDIA_GHES_FORMAT_UNKNOWN)
 		return NOTIFY_DONE;
 
 	priv = container_of(nb, struct nvidia_ghes_private, nb);
 
-	if (acpi_hest_get_error_length(gdata) < sizeof(*nvidia_err)) {
-		dev_err(priv->dev, "Section too small (%d < %zu)\n",
-			acpi_hest_get_error_length(gdata), sizeof(*nvidia_err));
-		return NOTIFY_OK;
-	}
-
-	nvidia_err = acpi_hest_get_payload(gdata);
-
-	if (event >= GHES_SEV_RECOVERABLE)
-		dev_err(priv->dev, "NVIDIA CPER section, error_data_length: %u\n",
-			acpi_hest_get_error_length(gdata));
-	else
-		dev_info(priv->dev, "NVIDIA CPER section, error_data_length: %u\n",
-			 acpi_hest_get_error_length(gdata));
-
-	nvidia_ghes_print_error(priv->dev, nvidia_err, acpi_hest_get_error_length(gdata),
-				event >= GHES_SEV_RECOVERABLE);
-
-	return NOTIFY_OK;
+	return nvidia_ghes_notify_grace(priv->dev, gdata,
+				       event >= GHES_SEV_RECOVERABLE,
+				       &decoded);
 }
 
 static int nvidia_ghes_probe(struct platform_device *pdev)
-- 
2.54.0 (Apple Git-157)

