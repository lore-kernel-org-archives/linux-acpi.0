Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796688151;
	b=PjfsQ5WWpOzByYGm97hIkosVjKu/zq7HyAKkBXRjV9JUIJKvuiXRwgEdgmI6P9EGwwsz
	 2tAMuIUnbZQX3JK3w4GGEiwzi2gLmCSWa2/0KhPC/QkIbUGLsrmJxYBO22m8ifLyNsrSY
	 XsyMoopDE6JfpxO7PHer8di9pdTCWGu0mzagfz2t6S/kQLWRMb8+kKYOJIuAeOfkUb1Zo
	 QxyXr4BnwxNlYTXZEikWqpL041AUQTLEAP0hhk27iRR2YUb6eqx05HGOTk0Nv9MvWIiYh
	 safLqAX7H1akD1StH2OQNwJuED0yXyZ1zMmNYLFtN0vq6XIyNN1DnFW1H9oB/7DRdKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688151;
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
	bh=jmc+T4/548Z+mzx3gmjUG3CsY5QPG4GtlGnAMmCKeP0=;
	b=2qp5uP1SOvyZ6dthXeuMqDC3nye5OVlfZKg9pRogHA5j/4Iaz1EWhiCuM2Xrc74cdGze
	 aUPU2Q6ThkVyjOh6ZhYRjQTj04wCNT2A502lTFSxr0zhxIT9Au+Fkh7OdiHnpKN6/AhUG
	 njz79ZTVJJ9JN7zqm8WnHQaopVzkUpSNayZPh/hov5ogi+whkHxaE1Je1Fc8gnACSii0L
	 d+TMJBKc/ZNGJOhyo0E3a5X882iyInuDQipu5a5Hue86X++FfJhofEgD1T8tiZpPrUFTM
	 a4kvIMyQsd6Ss3YyA0xJwdb9a2xiD4+Bt8XPlixudnSgnryoriAnfxZymVlwg86wIKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZL3OstMS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.16
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010016.outbound.protection.outlook.com [52.101.201.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF449606A31D;
	Tue,  8 Dec 2026 00:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF449606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZL3OstMS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GN5sjbBbwk6mSKCkpzBp9BWqsMEnPNTZyjW3qzbxt9VtoMvMvvnJuwe1HvnaT0ahFlDhQw2PqmvirlxSqdr/ExV6FIe7/zaSgjdz9p/lVMSZuUEtkFgvp3WDXz6qz/uk9nE8ckEUWRRScjmgKZvuDCiN0iTcc+ioxvoDHU+NHY1frMbaFy6XtXDoLwgb78YQdYNs3Bkyr5bsZXPJRR0bPy7pKzQp3h3kZ3G9RZciEfbLDau98i3fhqybKVb2t6NBfV8WZQZcCrQOwf0yGww6VH4sRkI59mexX1EeI3H6SOB0w3JyTpShXKN1LVvgCo1byIiyHI6ARFDNQXmCNfncww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jmc+T4/548Z+mzx3gmjUG3CsY5QPG4GtlGnAMmCKeP0=;
 b=k8gfa/Zo5EEe++7du/DjoOSAOL1EIcoofKlAQxL0M/Y9bAY2Bs7T/tlinuF10OG42NtG0lwtwTuwKTFq0zxq15lEgR1BikQY8jnMfUyoWRg/Ei/Ti0uIsXdbMWfxAru2xBepjmHdTflngQYnnfFq4/KeZcApU3U1eoMATO/QCMFQCAZnbBLMErtgkYmVCdcrj1CdZdq09DdiT20/uA/OKukUeHDRSc+e5Cmbsy9x8APU5XGML7cIAn2dXo9cB5nWf96o2f4Gmfy0TD/tv5lMJGGHa7L3gBuVkaiUqhGlQSP7DRjEtsHK7d8FZCvbvC9UL5krx/mEYiySjwsqqfzp3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jmc+T4/548Z+mzx3gmjUG3CsY5QPG4GtlGnAMmCKeP0=;
 b=ZL3OstMSVhaxNJ9jZxfuEGiyMjeUS04LScq+JUEk9DqptjBDzafohl482nSJ9yvC4v82ssCmhuHX1VZ9QZYZQ57JzdFWdqU289KwiE5Ts4nsKifYNnBz17+YZeepFJMNS5Iz+TTHYRIIiTv1t/GGmsiI/BhEy6r2upX/eSXm2vPDdWD1omGu88/d3B1k/C4CXlT5yFkWqLsk8mblAiS8Aa4nFkcgwPAbPGIyE87Z/GXRbPfl09l+PMaWbNNaNygliW/eXJeFGbF3E8zDmPXw4rxxjj9r39pq8iBQUZNTRJM0t8OTpY0Kbi/t/15DJZBrOeUAccDAYW+84uydCn/Q9w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by DM4PR12MB5915.namprd12.prod.outlook.com (2603:10b6:8:68::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:02:20 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:02:20 +0000
From: David Cemin <dcemin@nvidia.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ACPI: TAD: Check for a missing _GRT return object
Date: Mon,  7 Dec 2026 16:02:05 -0800
Message-ID: <20261208000205.1191421-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR04CA0030.namprd04.prod.outlook.com
 (2603:10b6:a03:217::35) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|DM4PR12MB5915:EE_
X-MS-Office365-Filtering-Correlation-Id: 4bf0b595-7263-4fc5-e160-08df54be8754
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223027099003|3023799007|18002099003|56012099006|261021123027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	x5HsF56FtfkvecRUgjGqYGV5XptRU83vJ90ph0pyT6fnP5as61RAXpIYXfdUZ5uiJTK3tNH/JBuGPeKl/yjvs8v7sS3O/F9MxiWDWgQNgoDb3dKGzHk7/rbRcP87uZ8Z4c+ZYxZnaFXyvVoR3pWN9Tc3JVIUeXBdHHqbU1fD4gCGXa5OgXx/jOjyeIaHCjK3UhFudbsGX5PHPBHH5WlaZCS+vfasTuTWXhW8qehGr5x0UKBHUNLI+ogF8aow3tkETzmd6TC1jVRVvr2My6/2nuM0Ry6//ksA1E4AWc9OPFGuIYCbZ0N8TMHBNIHgmMDMvxeMa1RDJlvIjRpf/kLD01LhVHJaWCc+VcsGVi/BAtkqVmEUw0BwPkWgx6QDkdI+sUivRUiofSsOnOoAvMmPLDnHpzetY0FQSatIbhNnirb9Zzf4B/IopOu5kbW4KWaEhON9fN84BwbeH8XdoCXcKV6DSRiRIQKSkDt810lfoogakoZXCkXhovMEpMzzyAkRE/49C1gpcWxz6OH8SIW3H8x9F0XA9v0E48lUvK3rqKt4sL+z811fEDfk+4sOEj19h1GDfjIJBzk9tS2jcwEv8zeZxYooWja+JE/buwpZkwLpKHCHvuwRbtUtHv6hYfGFz8Qxg6zetBbBR3QLwO7nn2pF3LkJ9IKo13M3u0Tkv+o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(3023799007)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jcZnSeAGDMrEcacTfBYlWSLVJZ/GTSMlT/Y/86dufUF8/W0+zb6Ma3pSN44t?=
 =?us-ascii?Q?dbGq4ntXAk9VEEGAlj1yb7XtKg7QvwxKBMWoNnrS4lHCLYs5OhrvplPV/lms?=
 =?us-ascii?Q?puilCNPCFXmsrOXK2AV/xh3I2kqbcdZHlFzQMppI0tgK3HUDZogITDUxzsry?=
 =?us-ascii?Q?hwVtvYfCmU9jEaK89xs6wH0x1W37v/JAGnZmDG6lZAdtBuPK4HlLiiJBxyHY?=
 =?us-ascii?Q?BhwogUFQ0kqjTW5BkvTz47jjHz9Tgshhr4fwNBxpGqqBYT8pidOyaflAG11L?=
 =?us-ascii?Q?p/g8MgmCU0KgMiKovTxF/zRFA5OKPAR2cZFsW7f5Z3C7D7nhzRhXSXGg7TwZ?=
 =?us-ascii?Q?yEn03c7B5uGi+bCe+MZehdrTCeyW1wmWCA5y6Xex5tTN2SNw6HdFRf/3VQ/w?=
 =?us-ascii?Q?unlkh7GWIiKPArocEVGkhli5n7KFukI7BT3DGrN4bW6HvjPPtLemqdiObY/1?=
 =?us-ascii?Q?VUtUWX22S/5fLwA5/mtKkLK4pTydCbK7cUR/JzlGerdMJdOOrrIEEI2DdZdJ?=
 =?us-ascii?Q?oqbNNBEnBUW71dSaxLT7VlY1K8YzOl4Fp6wt1s1LQ4QZ5GZnD4Tx5m9KKMNC?=
 =?us-ascii?Q?1tbKsWCjWyNbwjr9bwSfFv8BGhGkHPIs5zsfNHizbjZasUasA6IfgY6/8zPU?=
 =?us-ascii?Q?NNStvHfynRSVbiOMtao+9UHf1SubfSMZCt3/pn2hmGcRdAP2I6FYmhi+wvaH?=
 =?us-ascii?Q?vMLKmganWROeZcJ5zcXZMvBpYCeBzoUA3zj23tmI8aYvH9KwvOw1HeEuFJMq?=
 =?us-ascii?Q?WRSdZ2EDEH+CGTPcepY1W5xanGJftHm96eW0Ru+s4OH95RvxF1wTHznY0Oy9?=
 =?us-ascii?Q?fu7yypa6QxYeW0YqW+4u/iThBueo4PtI/2YhAygnlBEhWuFCROBUolcic+MO?=
 =?us-ascii?Q?frRQRd9xkk3I/75tGOcDEsJLVAUAixAZAs65/7Jq80ZvBVWmv9Ap0vWuL6jo?=
 =?us-ascii?Q?KnS9f9rz3NN0iUXgeTIl+JdEDdMEqUEjGxY0Rrtotk2Zm/DXSvNHpmVwJDSQ?=
 =?us-ascii?Q?bxwqke8itNExh3FjiIw5E4BOggYfOvl0oqXytyfP+S1AmzD8VdSmZU46LLrh?=
 =?us-ascii?Q?YRgKmxX0RKX+/nIDowbAZfN18EsTols+rXE9OvfcGMvAQIlMb+LH7cjcUeSo?=
 =?us-ascii?Q?rp62YvEh3N5OjRX5kFTLtJOzyewoKQQ7Vdt3EUVe3u9lsuCIa5qETNelY2Uk?=
 =?us-ascii?Q?3c2c2ROUUJxDLwpDyjagAoluuGdqQiO5pqlTp2QeAMSoTzvX5wCo0ypqqQd8?=
 =?us-ascii?Q?5bdUDQEfy4HNy+V5hLpmI7bT2Adw4JXmUdSgkZewIZmX8ieVC38lVC+Dzmy5?=
 =?us-ascii?Q?D07mKzstHjMXZz/K0z8hCjgwA86vgzwawB/hXVmjOi/0wTMWSMPohz7roMFH?=
 =?us-ascii?Q?a4Q9+g5maY0ARcmjvM16YSqyNKwu5uCPmt5kv0ChfpNhScSBk2PceIL+OUne?=
 =?us-ascii?Q?UPAjR9Y+fRN+8IVB9G8dIE1dqba4ya3Cs46kmVVq/sDrdcfnwrXGbMjmjM/t?=
 =?us-ascii?Q?eKwq4fmc1uEBqEP+mgUazydXMzcRKiIWZTXcsrDNpkBUXnXY+ZxeRCDYWPWV?=
 =?us-ascii?Q?2sBnp4AuVamBb0Rm/wyWZ69MiKjBjMdAgsJRg6pXR9ugj/8xASs1clKuiq2R?=
 =?us-ascii?Q?U5QKwWgIHJCwSHCiR02eCXnTSf/w9b4zCfBnd7qqFWw10+inwy/oV3xFVko+?=
 =?us-ascii?Q?FBKQVakFZTJm5c0BsO3Qv0oaz7fAeVlcAgO3Mw6tFxNiR9Rp/cqYiHlO2seC?=
 =?us-ascii?Q?d5+KgjRUdg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bf0b595-7263-4fc5-e160-08df54be8754
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:02:20.2696
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MyKJrOjf27fMKBYlceL7jjOLR9IvLyr4qihJK3IQHUMyD13mXctB4Sb8mJ+GuAfpD/1TOJG+9ajITGw1Yndt1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5915

acpi_evaluate_object() reports success for a method that completes
without returning anything, and leaves the output pointer NULL. Firmware
in the field has a _GRT implementation with one error path that falls
off the end of the method without a Return, and acpi_tad_evaluate_grt()
dereferences the NULL object:

  ACPI Warning: \_SB.RTC._GRT: Missing expected return value
  ACPI Warning: \_SB.RTC._GRT: Expected return object of type Buffer
  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  pc : acpi_tad_evaluate_grt+0x90/0x130 [acpi_tad]
  Call trace:
   acpi_tad_evaluate_grt
   acpi_tad_get_real_time
   acpi_tad_rtc_read_time
   rtc_read_time
   rtc_initialize_alarm
   __devm_rtc_register_device
   acpi_tad_probe

Since the driver registers an RTC class device and the RTC core reads the
time at registration, this crashes at probe on every boot on such
firmware. Treat a missing return object like any other invalid result
and return -EIO.

Fixes: 95c513ec84f7 ("ACPI: Add Time and Alarm Device (TAD) driver")
Cc: stable@vger.kernel.org
Signed-off-by: David Cemin <dcemin@nvidia.com>
---
 drivers/acpi/acpi_tad.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/acpi/acpi_tad.c b/drivers/acpi/acpi_tad.c
index 5fcb0bee3710..981506df808c 100644
--- a/drivers/acpi/acpi_tad.c
+++ b/drivers/acpi/acpi_tad.c
@@ -135,7 +135,7 @@ static int acpi_tad_evaluate_grt(struct device *dev, struct acpi_tad_rt *rt)
 	guard(mutex)(&acpi_tad_aml_lock);
 
 	status = acpi_evaluate_object(handle, "_GRT", NULL, &output);
-	if (ACPI_SUCCESS(status)) {
+	if (ACPI_SUCCESS(status) && output.pointer) {
 		union acpi_object *out_obj;
 
 		out_obj = output.pointer;
-- 
2.56.1

