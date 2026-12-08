Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765804;
	b=F8xtzirK9z32IQYeL3vBnJbtsumQ4BnTNm3I9ZuttAvz5M+P7JYnmzPPQR5krBWhKwAA
	 iKqO7otFYwEAGtD61YYzeUeHpaP99GMK9QtyeYvj5oKv7JYfKc3Dp4FzQOlN8dgqrzgjo
	 ZfVHDd5uSQq+xTQVQzyc59UzzaZ1IVolIk6whAN5dcjKO5i3TTh2medbX7Ecl1njLF97M
	 k60NGfaX/TGeAXy7IrvT814u4S1C4/eYflGEnMT0CGmDZ755Qt0tmjZ723TKn0/u83znU
	 X9PcRpJ/Sop1JU/VMbH84Ad/SYvJQEXTvQ7BnIWCNbbwg1sWQXAUPSyG4PqBUjDXGpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765804;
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
	bh=OonRsTs9ddaIGAIGGQ37eQHWg/I9fPRWx2pgq8CwM3Y=;
	b=iHofMhznAFw2TZIw0UBkAiBuipuzELWR06Z8YNZVoPgHLpRy918NQnUD+qo8SVdgfOOH
	 yzdfKlMlAkDpxL0UJ2myDQhizIkznzyFZgVTmfyjdrgre9rHz2IOIzGE2sR5MeB276wvg
	 eG8RHT2cUpUPthDt+/b4uH4LtSKQVUKxyv1QlKFUTdIMmxVDeZJEyiB4QfFN/zn6Orb9F
	 E/2QIU1aOiYR9EPCFK86DtJfg9EmWCXYuXY6JFYPRl28tXT8Mj4n1FUUinNKa04FEPjr2
	 dnvxCKKTo4t/x6F7uulpIzUngSYcHhz1gZ6uEUm3ndvixBqKRPODFRbf/ZEZUpKCjqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eV0ItJ8y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.14
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013014.outbound.protection.outlook.com [40.93.196.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5850C606A685;
	Tue,  8 Dec 2026 21:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5850C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eV0ItJ8y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tOzsXU06U+I7BAOaC+SugxL1BuGqRMXJDQ7DCFpY5vXnOLUwpv6wENaaJxMrvHmGV4wroNmYJbLr9BE9DREGhxEzVp7r38nS7E8dVhZ2WT6hHveeceLm2YxK15Mm8tAznHuu7eINppuxaVY/956FEAT717j7sWxS4ZC5Ak2Op+zBnUGhs7jccJJcN5EhrBpxdSBxKEbDf6JCAkQLUzaNJaKzBxydUC2+9ppgVDAW7Pb+KX3eW1AQrip4vgVd/kSheMthezhe2MKXGIqpxoFvGCIOW9qm/uVikVWIgyKbN8C28OtyA/8Zp1zAB44uhacLREf4CVkoR+3YWudGklGWUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OonRsTs9ddaIGAIGGQ37eQHWg/I9fPRWx2pgq8CwM3Y=;
 b=FRi/zCzEg3BFzGrCUJdOrpQOfs3GnJameieLERiL3fQx7GjRZVCRY0mWtAk9uOK4C2MDYATyn9BqdaVGnsksFNxgyjXt1bAjNu4EdaniR1im1uytO1pbLuVfWOpXv15DJEf8NOIq1YF7IsdlCRQv4N5OoXZFtvptIYp0kAXF7xlkY1SQLUDAWyDRBgKfvMcxIqnOrF4V0FLbMiFtBkdehosEZEy01R2Uh7bzHLvNImROljWrBGCpsWP0F29AS37wfu7n7hAZwPaEg1A81bgTStarAl0AEAh1IaaSRb044fwmjEuLpaS62+enxOQP4AtUBEdW3/x9ErF+HUrY4DLSRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OonRsTs9ddaIGAIGGQ37eQHWg/I9fPRWx2pgq8CwM3Y=;
 b=eV0ItJ8yFz7kRIRG6dRXoMgEilvDwtlp2cYCZDHSSQEy6otWCXgkklXS5hkgs/h8EDts+SxbkyxZtylIw2cXuqJcirBJMUxsgzsYFR41mErhZpG0UTYWFZIQPxk6DvPlhyAPP3dEIsBm4N2YI6NbRDXJfUPCQN25tN8H831qNtllW9MGYvJllcCFUBwnTIoGDfElo5Je/vnEhnLYrvc9jHhH+7tC8P+hKi0/I5WRtr74S4NKn/Bu9b/Kkho1m6v4IwFg+gr/ZB7y70mzMWFvGwYBkqK0ZCrsYzumhofzsEl+VDImS7j+jLqTIsZeEiobOJyNqxIgaGPWxxIEO1My1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by DS2PR12MB9800.namprd12.prod.outlook.com (2603:10b6:8:2b5::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 21:36:41 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 21:36:41 +0000
From: David Cemin <dcemin@nvidia.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ACPI: TAD: Check for a missing _GRT return object
Date: Tue,  8 Dec 2026 13:36:37 -0800
Message-ID: <20261208213637.147503-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR16CA0003.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::28) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|DS2PR12MB9800:EE_
X-MS-Office365-Filtering-Correlation-Id: 468ce599-c502-4822-d81d-08df557358c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	bBy90goL+2jrvcST5nm1hwuEC6pBVIL1fDYjcADD3ceSINd3pJDGJ0DHKjYNoDlcCr68tBNDc95628LWRd92RZInA17JMmi0U/xWkrKDYbVCwB6+TdnJgpSFEQWLgq3QGt0q/bgh8vZj4/9cHbOJknQZknTBixS8NIu3JpUwAuuh19tF5SeMrtieNpObzEkhxcCbHP84zWVOEjecCJycmmRHAMcfdtNq5m3lIIe77leO1B6jQVIBU9N75I1RzgUk8Pv0nCfcwhvltNJgqDDAZuMWJ1FTVKki0M9MyUKIJ/PjIqjpfPgv+SUWY40zw6wtQJLlT7XNeYLMLUsfqUoRjo0EGuRndNAzAlh5BCQEKV89y/Cg93C9T6Z/FHyv48WE/q6+Hx1KdAjmLZVE2QhICZntVo/B48F/3ItYFKh3riE59Ch6RPmpFxhJaZivq/QGng1Z3pxfjUAU79YgeS6fOtAOsxyO+B4OQHusNIYpLuUk7V+HDfbJm+3L0khPSy5Ka2wwGwYFaQD+8D+BTVDcfPNp9WlLXeRglcZrn7vtux+VqoZKsnA1SJ2l/w+Ffj8KeINA1b0sszWy5h7o7bgyZ1u7ex27QzXrxNtVN5wwvWC4NIrbF2Fr7BDBZ7Q0HdKRp4sYhnhSapKkr2Vl268uaEleiLsU2ejkYYs2REi+Q0E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AnduMX54xjky0JWTOLWKBlH9newXmgZWN5ghME9Bu9Ob3o+dZIOqZ6Br87xO?=
 =?us-ascii?Q?dkKUfvwjQDlq54xy0f0JgG5Xt0ULvhaa9g+Mp/pezDO8H96CG//oC29kwsoj?=
 =?us-ascii?Q?QSQ3GkzAZV2Yi6J6hZr/zPzMtxNfNpTy9J4yZYFEKWQzhnTaZr5w+VCgFYcF?=
 =?us-ascii?Q?Wi6UemceDykFkxe+zois53ihGlB0ysHF7ERXhxg8Yp+0Zup4CXQyLH7gACb6?=
 =?us-ascii?Q?TNJA6e/fyY00UuvVIjXX2i5mNUS41UPsCbHqypD9kIcV+cQ1DtTCwdr36C4H?=
 =?us-ascii?Q?J+xrRMz4poscGpiuSy1757EHWHq5F/X97xZV/E0oVQ3duy4SkPSYqU1Zp/hk?=
 =?us-ascii?Q?a0PG+qJyVjiwCjS49Z2IFyw808Mgk44GZEI+hRhcyt4jubDB2FEU544WWbnj?=
 =?us-ascii?Q?mhQur83kC/aBAB9bQutIMpSwsvAv7z6PFPzD/CSj0RU0zDtRq+GOCBO5mZ8a?=
 =?us-ascii?Q?H0Wv6jG+b+8ZRUSybj3QoxopRrcqjkTEc7HtqRIe9q27swhoczt9c76+okKa?=
 =?us-ascii?Q?CnykYB+Oo5ZH6xQky8N4024dOx7/UQUM/5fuiRFG3OUlJD7raa9vh1LtuPsX?=
 =?us-ascii?Q?T+kZdp3OYqGin57kI9Y7QfcYNgrqDccuwMjr4HX2IsIQd1an0CwiRlEZauqq?=
 =?us-ascii?Q?Pf0qunJ1rW/TwIcjQpBnSFM9/HZ/TRxUylEwm9+5iPM2PLeJn2a1NBdG97rR?=
 =?us-ascii?Q?mMMkDWhcDrtE7jND1+uOx+xNdWrTQahP9BXMSzvFK/uvVAAjRUdzvjWjk6bx?=
 =?us-ascii?Q?gZ9m1ie88P+C6AO0zDG1GtBJrPGDN2AMnzeN245LQyHDC3alhnxEOJ6sNceL?=
 =?us-ascii?Q?umhNzRadYq44/jqtj2i19f/olr/+xlmRwvcxtoWuT+LNqUqKl/hMLS+IVGpt?=
 =?us-ascii?Q?jfFBoEaKtBVTm1OhvaY2yRkZWCamKmDOcxtVh2WmT1YqwbX59qnSHiH++0EV?=
 =?us-ascii?Q?m3RMwOE5y2J3hcl6EMqao855qDURV3QwdVZ68PL/uqfy6cm/EGvRoTwtjo4e?=
 =?us-ascii?Q?gcUAgjhBQmtK3pUssZmFyE3hwHE6KK0OcvapwxGT3+Yr/5F+jDXDhTr1sZKM?=
 =?us-ascii?Q?VKOP6/GJxKEvGiZF7apZMjhoj1KC6mwROonEZq+4+QbPe5ftqqsFWF/93gpO?=
 =?us-ascii?Q?DhLznAlirafD4w0dF4JjGWTpGA2MLhm7bJTdoTaH9NHjg8qa0MyNWPz5cg+7?=
 =?us-ascii?Q?tG9py98nNb1SFDlyqkQEzfWnSQJXcblbq942xE4kwfBzxIZC3fp9ImccteK5?=
 =?us-ascii?Q?15nwm9tfNtYQq6ikwdsKzzKMWGV0QopVKx9LW23UgmqmTcFEZmGm3t6UreAx?=
 =?us-ascii?Q?Jj883zd4LUWEVI4M2Y31yMQMebM3JfByijznTyyEv7OaLpY1bvbBbz+VM5uz?=
 =?us-ascii?Q?BxhL8uSJCq+8fqtb8yYOOC927OfGfYd8g7Rhxfe0kKUMtPpa6TUNgXgQLx0G?=
 =?us-ascii?Q?XQNuwGtlsI5mmV5xQP+FBjYaZJkUCjdqs0TPUN0iRNChPe8yEO3Ggmop5/s7?=
 =?us-ascii?Q?xdqkHJ5y5Q2wKQVNF1UhLRypwvTwnMq3D641ehu+EcO1yvxV3c52jCuznoxp?=
 =?us-ascii?Q?u1N7j+jhrxhMQPDClHnkySnIU9c/R/+QScq4Bj0Y3cq2b6WJ1CHsxz8oR9U1?=
 =?us-ascii?Q?+xRgoSShbD7Zoy3ueAG6r4litMn5vyjoK16kJ/vuIL3IZVL9P7u1kZdudJYI?=
 =?us-ascii?Q?War/6ZdjHYOszSrB+Eotj4enypfud8XVZHS+/+RioLiFwOrEEuFldLUnAt06?=
 =?us-ascii?Q?AWxcpe66Ig=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 468ce599-c502-4822-d81d-08df557358c4
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:36:41.1478
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TiL1b0zwr8eZxswy+umHitKwVkLzzoYf47ZYj0iPINyif5koh1o6+Mz3eB9QxJHHsIfnNaF7am6J8YBWs85RjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9800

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

Fixes: 3230b2b3c1ab ("ACPI: TAD: Add low-level support for real time capability")
Cc: stable@vger.kernel.org
Signed-off-by: David Cemin <dcemin@nvidia.com>
---
v2: correct the Fixes tag. _GRT evaluation was added by 3230b2b3c1ab, not
    by the initial driver commit. No code change.
v1: https://lore.kernel.org/r/20261208000205.1191421-1-dcemin@nvidia.com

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

