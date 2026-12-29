Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798543483;
	b=4WRfaYQ05msIgVm6SotqJar7F56cadv/OrZFXFaIOZJjAs6gmssPWYsr4CRKCCUwjkhF
	 HksPOMsCx7B+uXIBbfdhZOhDDyX/k2ey5DyUonB3s32U8T1p6A99141lW6DZI9KjtAwBY
	 yN3nZ3MbtzuxqyaVnoqg3uhXTOsJ3Dk46ig8XUssjsjOT2eM0Ylar4ZM2be3pNN770KxS
	 JWgnzrdIaTbzr7vXSYWAFDk6wH6y1FwDxhA4NVoEBQelAuc9n23YSeunQWvqXGnZ2j9Kk
	 MzTnvN/8zVwGxQCsexhe+9TTWkVm/eon0tAV7DARXZ4geCewPXUlKp7X/Q8rQsccYyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543483;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bYDDmg36aqFE7Hgg4cWKzY88G4dm6cMsna5Qzky1XEY=;
	b=M35yjhcUJNUXPUwidMVLIAcTAQ8DDhzVKDmNUPB55nlbduMVYUeq7n/RzSss09pYDs0a
	 TmEqZsnxOoiNzbgv7cpVLi68M2JPMUIO612HgWz7B+whIJBOXoT8mdf0dKxXSIICTq9jE
	 l2O3I0iWEPRNjJGm0Z8Iv6LIPkfVFTq1BZ9rmZk0tw4bHzf3iT6MJbOwwjo9yoOEHyQ4f
	 krF8N9asbCncbTQ7AXNZTTB85qYtcUfIAamrZjsDWhrNlmAsu+eKDTAgIyhsnKEVtO3mw
	 WJzQkFRa0SsJJHWeUrJtv37YbcRUQcRy53UHwOozNYslLNE40e2tGsCXkAcYcgnzpug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bU8G6TNm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.16
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011016.outbound.protection.outlook.com [40.93.194.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1CD606A699;
	Tue, 29 Dec 2026 11:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1CD606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bU8G6TNm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PqiXy8KJa0RJkiWYUG3DXWxb+wvKrnYKgrEV2IE10dZVkev5eq56vecD/L5acEnVXfbmej/o7YKvhUZUvaHzUhGkaXleN1lrIqyhH1qo8CrhGDVsNHzGfNC+TuxqdmsSP2VGzeUmeY0+gEzDNwr7WrpbPkalwInr9j6UaDY2YYbtqtzDOwkEzIv6rP8iRe8Yw+mdnjTC1u5tpUPE7Up1niA3X+XWZU05QGFy8D5Wt8bmoqLGzj15zf5shaTvj9c/tJV+TNGTGSQkbJHkoniIXMGkkw1wO6ixtEY2u2VUxZ2PPT+hAqKNQoFayViZaM3yZQdq7dIHVqXDcCT4kCGNjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bYDDmg36aqFE7Hgg4cWKzY88G4dm6cMsna5Qzky1XEY=;
 b=IfOjuk8MrMpOwiNbLjsyizZHTV8PapMluwvS5iUjt1CLEb4/lK/tWrlNxOQfTlsiGxhmYrs21UMyR6ytoMIyEf7IvWM3R8WIu/u/8P0Jt7xfVfoSjltmXPH6xWUtgZmKtXMAmVg4+0k5nfry6LsEvS73gwTW6n1IOR5jMklZ84w+8xUSBcOjZzq3a9svTEq32xT7Ez8aHS0wBCYA91udH1dajhHTRpDD+2i08oyJa3sUrK58LmQDXTBT/kEZnUEawGWp8eVifRCyfvotA4RH71vRtrX4y3jZfE9l0LUNvPRMw+e5CxY38dIJj6h3tXPjHchplOaR1tfx1celX56eQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bYDDmg36aqFE7Hgg4cWKzY88G4dm6cMsna5Qzky1XEY=;
 b=bU8G6TNm+yuMIZKhpgtyNu0nNRBg/u1c4OHT8GD1K5V2OlOiX6lQBVDC4WTmo7iteoELhb+aF3dsS1qlra8+I+XXQCSWLrmL1P8p3HqGmLrEo/rS5DRsGYttcIUpMyidM97LJ5iQB2YZ8mCK7narovYeb1PVQqChjTVRWZC4AmlOlXeI1Qm3T77/Lk9KNACmaUDFovKh1WNEQJ9EMtNry47+K/QGiDCVyuMrqIfm2zqzkdJxlryN7avx+bTUVCfLLrd6YnZgZsJFJmWY7jrQ4pYmL60bDh6PLScm5i7DNf+vrnQqFjCPFw/SFwAtz96rHCENttW6x67cR4H2aHjf1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by MW3PR12MB4363.namprd12.prod.outlook.com
 (2603:10b6:303:56::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 11:24:34 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 11:24:33 +0000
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
Subject: [PATCH v4 0/4] ACPI: APEI: GHES: Fix CPER bounds checks and add NVIDIA Vera decoding
Date: Tue, 29 Dec 2026 19:24:22 +0800
Message-ID: <20261229112426.76726-1-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0006.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::19) To CHAPR12MB999224.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 48901ea8-0e6a-4513-df3e-08df659e501a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|23010399003|1800799024|376014|7416014|18002099003|10067099003|261009223027099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	0ooLBJ/tpDVpL3qFL8HHObII4Yj4LqUxBkfz8gPmN//Ptw/L+YjWxHig74+kP+DKoXZ9xXI2ia5t65+Ee2wF065p0Lgi4iZQY0iDWR1dBomQzjRzAJCFhknAhAJY/b1dLUIAEg/hMMmpriQIt5KBN3dvqsdavgXU/JwdnMN3+7nN9UV1quI4eDoae95FF9+r286tXwbPswMej77+oC7xlJpe0L6J94peqdDe9CZKDKWvYMlEsSm2zhpRy/Ex9rDUwJDqKhqcVEj7lEyWNEUpnp5LoKD6hF24+mhbl1T6W3zUZzMTBlHHTGEQAs6XgIWtWk9/EqVY00OwvGchPVPWSwSTNuCd1Q3dWlV2Crshsdm6CciwI9uhU+2KRJMg+vmeWuwM3x8fsEWZEmZgpPqV9MmjQO1qirf2RzNk0keOKNALkcJ86Sfgmny4dtvGZwmjlGxn5zQi6JExXdOpMn9xJTPR8NLFsLhXmfnhZsa7f6nhWDYFNlS5GKYdv68UH9Yka1fa4IXtOWf+U0TMtlaBBsPfOzlwv+ii1mOdV4TmQW2fQebU9ryFJIJ9mFeZx2Y230v39B7Cv5qFJJl1yev/eOWYRk8uVrcSbLtKmcmBNC5Pev7uDWCmIbQAf3DIs54uXjv6GS3s8vH4jAtBUMieiSW4HQzOaiPvMcHKdLmOO0o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(10067099003)(261009223027099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?v4ZD7cbP5PkRZiSTppsW+v2NXT1AdjdF1dfAdzr1LfvN1+gy3VZyhqPN1ssv?=
 =?us-ascii?Q?3c17wJyfqi5G95w8LNIMYWnbgvn+2sMD554itapuCRtiLl+6GLRMLEbuVr8B?=
 =?us-ascii?Q?q+sIPEJW9xkxKmrMzJpxKh+QLOKS18ICrl6scUUqGMQj5rxMZhfjqNq0a55G?=
 =?us-ascii?Q?v464CKzG6KsUTkWMe0hSHwrCtqZP3BPbDcdXEVQzCgGKhWVL8iOapDmeDOSI?=
 =?us-ascii?Q?WUDoufRtwcUVvRtCdOZmK9m6fntMmYsgJ1BPnKSA0gv0gs+ZkDbCitlkji7/?=
 =?us-ascii?Q?3Gwkqjgp65cVgx3bWCD8ajidEa2S0di3nbWPHVRhHfYJJNR79WGJqXylqlXD?=
 =?us-ascii?Q?3Dw8OGcJ6LzjQ5HJuXPxxbH9/4ScDLpLMMA2LO/bmmut+2opbGF6DXQA8AzP?=
 =?us-ascii?Q?7W5d6n8p7EJFaU/Rdm5nhZUWkmVaN5IUpK1Q85HYFJS2Xrlg8JniE6QbAVSZ?=
 =?us-ascii?Q?gwC943706prfnPwWIDKs56UQfHnO74VP6oCZnMbpIz3uVTkk8Fe6I7is37Mg?=
 =?us-ascii?Q?+4iSu6H5AnkCgtdy41OLjdEviu1zc/+g1orKG9MY85AC50ZkW0v2mSNMfka5?=
 =?us-ascii?Q?0HZE9hMhRPflTpqFyopSo/tnEpSuJhc86p1ueQOfw8tOOukgPrhdoIfg5l8W?=
 =?us-ascii?Q?U49hrtCRGrbOda0FA5Wmw6YjVyY5xRVewVfRT0vsc46kLlIf3Rbw1jEygujV?=
 =?us-ascii?Q?w9MlGtC43Q8knpvveSm51A9eYV9uMmTBKBgl/+1af6iAwbE1AZ7VI/PisoYB?=
 =?us-ascii?Q?UMulgHQrtWnFCocVS0sGzJKWCNxZ0Vfd0tkGcDvqckJNpSLYqxVhWoc1Wv79?=
 =?us-ascii?Q?9RJj4ZpDXSMKJXWP6/ehxyjCplO8qCh0MyNSLsR+CazVFuVw4YNGKA/um5BP?=
 =?us-ascii?Q?5pmYrAwSO9ByhtBqyTRtNfIFvwLf84ov1HdxWJYX6z0iCvqUeHtiwvaIi4Vy?=
 =?us-ascii?Q?IVecvVvpeHA1C/44V6Xp+FwnOFWradK8izQg70RibwmlcJY4WJVfwgdIy0hl?=
 =?us-ascii?Q?EAI8c3d9f7tYteCx3FwNeRD6ElcgkeW6LNvgqPd9vCCzQufm+5NSTzy+qOfq?=
 =?us-ascii?Q?SvJ8mvKzNq08uttSIaFwgHDb82xe0BtwK7M9+P/UlNh9RWLNxrlBQ4HfdeXd?=
 =?us-ascii?Q?IKcFIcBcGARjtChjUVDePqSEeMFl6PjYXNpUN2ci2F/8yoG+wehYhUGQ26jU?=
 =?us-ascii?Q?Yl/8XfPVgLfu9g/AzRIPMqWXZXhSaqG/I3ocX0K4MjFRCBiJsK/nWJGrpxa9?=
 =?us-ascii?Q?QsugvpCsWfMqu67so6A1Z323BzE32cRGPwUK/RZBw0UacV7GDOUutFrPtLLJ?=
 =?us-ascii?Q?+/wlIXbTj6hDADFnDi6Gm8wFdbiifB8pQozWp/C4jO/PY2rBrglDZwR0KM1o?=
 =?us-ascii?Q?zlNaJbw+k8HLMTkSWkOBv6oeEIHMaSr4i0qA0nffx/I6qo38exLBKf9fwsWD?=
 =?us-ascii?Q?Sxx0OGnu1kreJm4zAaRKBMw0go44NIkcpu+0QnOuV4JPTqBbabQSmN2UUZ05?=
 =?us-ascii?Q?qOGgvkQTEWZd1jXKkEJ+wMNbIXBdO5WHCA4RYClPy+nWEQB8+kTIXRcUXLNt?=
 =?us-ascii?Q?G+Qa6TkvwwXLTE1Bm00+RH8IPh8Fz8FEq1zDUWqHSVqSf4emw+fABAkDjku1?=
 =?us-ascii?Q?8IjCUpSx3H2FFZcilqhsnBW89nSKgzFg0qE4Vc+jBygMfhCTdCs3QP+pl8Mo?=
 =?us-ascii?Q?YhL1IT2Z6jvyDn1gxYTIShgM5wQGy3n4Loe7fVFKN2nDWgKSpYUGxTlvclJj?=
 =?us-ascii?Q?yo0wg2tZUQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48901ea8-0e6a-4513-df3e-08df659e501a
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 11:24:33.6041
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1q++Y42bPcpR+evSn3x5eUnKoxYIAyX/vFs2E/gNND6vCry3ZTRWmPXCoaj788/Yc+mL/dlVz5PC+kXwrSKtaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4363

Hi Shuai and Rafael,

Shuai, thanks for offering to review this. The companion ras-tools
series is now on LKML [1]. It injects a CMET record on Grace or Vera
and checks the report from the bound NVIDIA GHES driver.

Grace reports register pairs. Vera uses a different section GUID and
a sequence of typed contexts. Extending the existing driver makes
Vera diagnostics available in the kernel log even when rasdaemon
isn't running. Userspace still receives the raw section through the
RAS non_standard_event tracepoint when tracing is enabled.

Patches 1 and 2 fix two independent bounds checks in the generic GHES
and CPER paths. They can be applied separately. Patches 3 and 4 keep
the decoders private to the NVIDIA driver and select one by GUID.

Changes since v3 [2]
 - Add two independent fixes for changes in GHES block length between
   reads and for truncated CPER section headers.
 - Keep the existing Grace log banner and report the header even
   when the register array is truncated.
 - Report the Vera event and CPU headers even if the first context
   is malformed or unsupported.
 - Rate-limit reports by section severity. Give successful, malformed
   and unsupported Vera reports separate rate limits.
 - Drop the KUnit patch and keep the decoder helpers private to the
   driver. Test decoding through QEMU GHES injection and CMET
   reporting with ras-tools.

I built and booted both driver patches on arm64 under QEMU. A single
Vera section with padded and legacy opaque contexts followed by all
four numeric formats verified the offsets and decoded values. I also
checked truncated sections, valid contexts before a malformed one,
output limits and mixed-severity bursts.

With simulated EINJ controls and the real GHES driver, the ras-tools
test accepted synthetic and captured CMET records on both platforms,
rejected stale and missing reports and restored the controls in all
eight cases.

[1] https://lore.kernel.org/all/20261229065722.21073-1-kaihengf@nvidia.com/
[2] https://lore.kernel.org/all/20260804122318.88193-1-kaihengf@nvidia.com/

Thanks,
Kai-Heng

Kai-Heng Feng (4):
  ACPI: APEI: GHES: Reject changes in error status block length
  efi/cper: Reject truncated section headers before reading them
  ACPI: APEI: GHES: Separate Grace CPER decoding from reporting
  ACPI: APEI: GHES: Decode NVIDIA Vera CPER sections

 drivers/acpi/apei/Kconfig       |   4 +-
 drivers/acpi/apei/ghes-nvidia.c | 790 ++++++++++++++++++++++++++++++--
 drivers/acpi/apei/ghes.c        |   6 +-
 drivers/firmware/efi/cper.c     |   3 +
 4 files changed, 755 insertions(+), 48 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)

