Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797462251;
	b=A+OMmYOOxlEdHRe5bnNasE6lO/xgCRkM7LRlXoG4nKfKvLjudUsyWhfztV99K4vyhoYo
	 J11Iw756TNsczpNBpBuCCm4HCLGT+GI5OTsNNitqYw8vP52kesniWtkdqLeud6ffkapGg
	 B/EDCN+d+hK8eec2CMZRQAO8vddn7Omfas9hpqr4YdXEGZFhN60tctG8V8+y7NvS8CIDF
	 xZAfgs1iTIYS7KCNv9DQoH4RT2KyTC13tt7GAcDDF5J/1RKzZJKUku2QRHRxapFcPZbNi
	 vJaAs9xsMvZDiVpFg6pKj1+5J8BEzynYWw3OajQmmuWEZPKf7IJ+ngmCKRGxJBJXooA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462251;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=SXdU63vCY9scNyfnHiIAS8Y+tLx/VFtPJ49uLn7v7LY=;
	b=kkCi69BIdhv0nEfo5UskRN/6tCBfJ+TGwS/6y8zVwglg5I0vRV7WuI66pPW/3SD/Jb+h
	 Ga0KDg7FfZoASqQiYUc+3d/sDJjMGCcwgoY5KNbRSQECQpS2ViA8pB3E+/rdFifu5F51r
	 jG4xp1GTxvRfna7EJHCTeVLF1r0dSqzcWfM7TGeB4NP2tOuo4ZUbnoRDvQECMmmbIqyjX
	 D4lgFocNUjg3T3ohFKyoOozX6RGTXvsNTKR3PnTx+Ifv5oeIS0VIb0I+PWkUpJ+eGl+tV
	 q0q6BMSW/HLlV9LygY5MqfFwbWgUuBX9qx2cYzcgn7yW6EGUsW7zp9ENHxRVn1CE7+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Qj9FVCOj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.17
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013017.outbound.protection.outlook.com [40.93.196.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41537606A320;
	Wed, 16 Dec 2026 23:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41537606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Qj9FVCOj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ewlQsEp4tRX3si1yVrAmr01j05j2FIaT/lvJuflBXTxx4RnIogwX/Kf6CiufJUS8e4MT3EUIoBTGcFtcdOOfsw6FJ0QvsuDXmQH079qNzK7k9kZZGK6ndXuJkNns7fbce7eXTvDdZyF9+3Z8V2xHIa6E5Q6G8FvDrWnvYk9ZziyJVVEXU6nHCVvwY/ZLPVL1YFGkCuuTWo8Utn5nSI2j8q62HjQwhV641/bbCgNZeZ/BDg5j/yCBFrz6usAJAPIsnVwsBq+Za1PTVSwGOrlqNdRYncbc3Hd0PYS/6XHdjkyuJaR1hERa4eenZlpVJjVNnPFp+GnekGo2NVNc5gmxmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SXdU63vCY9scNyfnHiIAS8Y+tLx/VFtPJ49uLn7v7LY=;
 b=TmAAAgda8cZpVgkpbx/vdcQGlrn3uX//NNDzHkwdmSmLuh8d69XEedDUnxuEPsM7B32OMn6RwmRFrKRamk+7e/n1DnncLhCGYPG5OsqNtSo9+NFHPEKoysd5p9nvFEv3YtEpwqUgP/nun2btQhHrOZZGZIqmuEzh4Orj87wHU745FgBF/3c1CBKRW375Y08JCCCzIwtbhM5+53l3d2lD2DZuWgWKRikSoPaudKH3b2SS2XEW/rdrMhoNZFgrEYtO4i+M2D29nGqVVx4nf+V9xKp9KDGeWkcImPFXTeMjG7yH2EQpPKe+VzsxKEJPZGbW4+oDEvTl+jybFkvIirhe3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SXdU63vCY9scNyfnHiIAS8Y+tLx/VFtPJ49uLn7v7LY=;
 b=Qj9FVCOjrlL+6Fl2VgeBf3u/Mm1kJtPCYw8tjNRRD7umJaFfhv+wBu4nqwj64ZJI9dZOCTnPqBLKUuje8skGBUzPXqz1H48eNpliMHNiUXxVomYQezXNNCRO5JGrAswI7EXydYKbSg8jws1n/pTRBaoJk0pkyRosUz6tzCcEGTpzJS7PmGN08f5GRCD9P2mkhbtFMJ3ySLvZAFMOCZ6tIP4ixdWOsi+sQ0UALtrHfIRrboP8Mvf4AFqQJGzW+oWJErsMpd8aIqZPcxXveA1E8wlftASdHGoeo2Rp5L3ERysU39YKAAk7QtuA9si+z/1DENYfxZhuu19l4cZJ70Y/pg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by SJ2PR12MB8034.namprd12.prod.outlook.com
 (2603:10b6:a03:4cb::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 23:04:06 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 23:04:06 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 07:03:56 +0800
Message-Id: <DNMJ6O0MFON4.325I7Q723VELZ@nvidia.com>
Subject: Re: [PATCH v3 0/3] ACPI: APEI: GHES: Add NVIDIA Vera CPER decoding
Cc: <tony.luck@intel.com>, <bp@alien8.de>, <guohanjun@huawei.com>,
 <mchehab@kernel.org>, <xueshuai@linux.alibaba.com>, <lenb@kernel.org>,
 <kees@kernel.org>, <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 "Kai-Heng Feng" <kaihengf@nvidia.com>, <ashok.raj@oss.qualcomm.com>
From: "Kai-Heng Feng" <kaihengf@nvidia.com>
To: <rafael@kernel.org>, <linux-acpi@vger.kernel.org>
X-Mailer: aerc 0.22.1
References: <20260724122054.36162-1-kaihengf@nvidia.com>
 <20260804122318.88193-1-kaihengf@nvidia.com>
 <DLTA3UZV3REO.38GIFKJFC8B58@nvidia.com>
In-Reply-To: <DLTA3UZV3REO.38GIFKJFC8B58@nvidia.com>
X-ClientProxiedBy: SI1PR02CA0001.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::15) To CHAPR12MB999224.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999224:EE_|SJ2PR12MB8034:EE_
X-MS-Office365-Filtering-Correlation-Id: fd3f8e1e-4a8e-499a-38da-08df5bc8e263
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|4143699003|11063799006|5023799004|56012099006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261026121527099003|261102123227099003|261028144727099003|261102124527099003|261026140227099003|261022115727099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	NSt3hKr6MtYYEeOEjGOJs9vbAYOQ5EJazBNrlEOnIFUnTmYihQnirebWn0RgBuyeo3exJYoSZb68ItOLhkAsHdWKqKTTKmYV5CJFiUHaWtAeR2YV340K4q92r74QCW6DFNSiy49Lx4+Agj66TlP+SwxQsHQwrwsfUMj2vadOZNSgdbFM0dtfsac5xlVfNhU2t+RvuzKmuPv3jTvuiX0dd/YnZNCaQgbJOVhcl7rwn2omqRudXwaaQ2EOB9GaIpXG59izcawTZDPs0XQ97s6V/EJLS/QvBy/mS2Y+slbTB5bMhkOCDyKim9x++zPRaWNgb6W7RURYst2bGg70gdbq3akTEe1Iazxh52wSyLCKCVpWW0pyy5EdtII1OyTwvZJglQzx628r2lwyH1VrH+TZbHD6KEWrvVAsJhpOF53l+u3PzZI+lL98KSbHIn1TgypJw0v30jMAQq1CIOV+DlCKlaUIks/zJ1M8JUQRXp916PsW2fxv8pKc53gFVKmb3oNKlDBaiQEyuTyZ4bQwHVbM0GSy634BzSDjB/ND04vXVYzzTvkatl4c5izmYgnbK0vjFQ7rR7qgJMrUXcJ6Jd4nDDDRIUG4leUNOeDmRz8AyDpxp2wYdfNiqcOyCO3xOwC+czqdREblVaj2bSUdXl+kqKzDO/JJQKwXQ7JHLlgCoNk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(5023799004)(56012099006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261028144727099003)(261102124527099003)(261026140227099003)(261022115727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K2ZpREtZZFdCc0N4T3VpejNzaEdWMEpnS3pZaVhEUjZ3Zno4VnpackxCTUdk?=
 =?utf-8?B?anVyQ29Iblkvd3YzVDA0U2V5U0RoNmpVZ05yOXdmc0NpWGQ1OXUzalN4WVcz?=
 =?utf-8?B?TzJQM1JRWFFIWTFTUHdndHQvWHR1V0E1N2JIV2NlODlJajZTek1YcDV3SkhX?=
 =?utf-8?B?RFZhRy9hUzQ5eVNiRW1obFdDSGRFNWFnQk1PUU9WaXBKSkxpSmVyMnZRQ0dV?=
 =?utf-8?B?SXY2dUdaOEtqMWNrVW11djd4L1JiU0QzOG1jcndsc2RROVBHQlhOOHJnczJn?=
 =?utf-8?B?ei9oUFFmZjU0SzdOZEswdi81YVhTVEx2K0RhbzZST1duWWdlTFNVT2VHem10?=
 =?utf-8?B?MGVCdU5FdWlCc3FPOG11LzJ1alN0amIvVjlTN2gxdEdSUU1XeW04RWVTZDc5?=
 =?utf-8?B?bEwwUVErQUFpMDhIWUpPU1dhK1Bmb2N6U3Y3bU1pa0ZFclQ3L3Z1UXhkVlVp?=
 =?utf-8?B?NGlOMkswRG5Bemlub09uSmx0VXhocWVkRFVYRmw3a05zZ3JaaE5kOTl4UVhM?=
 =?utf-8?B?ZmgrdEF5RWY0cEZnTDNxcUMxQWpIR3dkVXBtVXpMYUgzN1J0U2dTVXNXRC9X?=
 =?utf-8?B?MGw1WjNCNlIvYlZtNkYvL1pOdzF4V3EwYm04Qkw3NlpaV3NwcWk4TWdqTVNU?=
 =?utf-8?B?NVNuR0hiNFVPcE4wdkJaT1lxV3hCSW9qVSt1UzhtclVCcTMzQytiOVBGSWdW?=
 =?utf-8?B?WXQ2VWRLOWlJQUN2KzM3cEg0My81dEVCSm0ydk1rYlJ0Q0ttWkxkaWdjNStR?=
 =?utf-8?B?aUxBWklRTXJTSHVUSm9hV3hKM1lVZFdJMGVGWHJrYlRuSlV0MlAzQ0JyTWQy?=
 =?utf-8?B?OGU1SGhMU081cU5JY3kyc3lkZUxRK0NaQ3M1S2hGektiVytVRERhVFZiOWpt?=
 =?utf-8?B?RjRaTS9uUlRJODJ0UTJlUnEreE9DQ0FBTkNrZWZ1cUlPSDN0a2V0dHhXWW1r?=
 =?utf-8?B?N0s5UG5xMGJiajFzVVduRUxFYS9QK0VYdi9iRjlheE43OERscG9Kd3I1WDY2?=
 =?utf-8?B?YVdjbGpoNnBXZ3A0RmRLbmVnYnBtbVJGOG5QMWRWdjVUcFJLT2JPUzhWNWt6?=
 =?utf-8?B?dTUySHdyeHZwMmdWNVREMjlFYysrRlVCWHVxZ0tLLzF6dDNNTEZFTlpNVkNG?=
 =?utf-8?B?WUhoVWJGNTllbmZ5c3Vydm91QTJ1L0pkRjN6ZUlDRHA2dCtRNDF4bUV1SHpp?=
 =?utf-8?B?MUNRY0FreEppcndGZXJkZWxCczRJK3pVZXlaQ2x3TVlraHpnVUowVHBObEFa?=
 =?utf-8?B?ek8xZ2lFcXdDZkJWRlJIdTEyVWpOQkJXRnp5dU5yL3BOSFRKcXRveFI0MHZm?=
 =?utf-8?B?RE5PMEdXd1NESkY2eEJTdms2SjNlQlpEaDg0R2JiaTVxTEtKNHNDakplenhv?=
 =?utf-8?B?UjNueHJseTBDcUVOM3pIaHVwQkw1ZlE1eEFCc2NXK0E2dW1WMldXRVZySWFU?=
 =?utf-8?B?Q1ZlK2FiVm9xKzhZWnVwMTRJNFhrWGg4cis5b0E3bXd4VHlaSllhOUtBRGlx?=
 =?utf-8?B?NG9BQ0VDb0xUZFdxSzlQM1JubWdUQXZYN29NQ0ZQL2dVbGowU0U1VkFRWTM0?=
 =?utf-8?B?R2NhM2I3S1VjL1V5dExFTXBReHBxb0hwdk91YVdTWnNsN3ppejBOSWlTeVho?=
 =?utf-8?B?YlljYVdQK1pKdHovanpFV3lMRXFuaXJqLzNtS3diT2pqVTJVWncxb2NNYzky?=
 =?utf-8?B?eFFjTGpIT2NNNldEemFIZ0NkNTQyY2sxQlFiak0zZm9RaE0xRTJ3L0hzdWFW?=
 =?utf-8?B?cXZiNzhNcFBUV3ZDZ282SGtYRjBXNVg4bXRDdzlTZWc0eC8yZitJMk82aCta?=
 =?utf-8?B?OEhHU1c2cldTVDQ0MEV0QXpuKzN6R2R6eGxnbmc5KzlOa0ZXVm5FUFJSSS8x?=
 =?utf-8?B?LzV0MmNjQW9PSVhHTlJRSUxKTTduK2ZXeGlINmJkTlBwekVSbzUvRUFZYkEz?=
 =?utf-8?B?U0hFVWFmTmRnU1dWc3ZLZTZuRGFZNTB1VDNEd2ljRlpyUlcrTGRmdDZWMmtn?=
 =?utf-8?B?TktJMFY2bUIxTTJOS1RyMmF5NTVaQkhLL0lrVkZmdVp0VXJSZVlqcG0wNm1M?=
 =?utf-8?B?bzg4RUsyaHpYMzFRNkVoWTRmMDFmcmlJRHpIUk9ZNzdDYThGczltUVNwTDly?=
 =?utf-8?B?ZTdYZVZBSmJRWEZQZU13Ylg2R2lGazRhYnVrdUFYQXl3K3ZnS3V0RWpHcEpD?=
 =?utf-8?B?T2xaNnZJZGRLTUdVeER4ZEZoTDNPT3I2OTFkaytBcldESkIrdTUzRXdGTWpK?=
 =?utf-8?B?dDh5dENUaDBKOEpkUkVHSGlvUTZaYXRXU1V2Yk9kdE9GMk9FVVhLb01JZDJ4?=
 =?utf-8?B?VzBTVzArb0UwalcrdGVTK2s2K2JPTjN3bWNIeFBwZGcyRWd0R0VtQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd3f8e1e-4a8e-499a-38da-08df5bc8e263
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:04:06.0840
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5zOvetsnEJDKmMifl7M0/b745MA+bwTtW8ZaiBGvDD1iIMgm1bxAdDBwNVqbyfvsCa7LaQ8S1VQkOluj6XUlJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8034

On Thu Oct 1, 2026 at 2:13 PM CST, Kai-Heng Feng wrote:
> On Tue Aug 4, 2026 at 8:23 PM CST, Kai-Heng Feng wrote:
>> The NVIDIA GHES driver currently decodes the vendor CPER section used by
>> Grace systems. Vera uses a different section GUID and event layout.
>>
>> Refactor the Grace path into testable decode and print helpers, add the =
Vera
>> event decoder, and cover both formats with KUnit. The Vera parser follow=
s
>> the extensible CPU information and event-context wire contracts: it acce=
pts
>> new minor versions and extended information headers, validates every one=
 of
>> the wire format's 0 to 255 contexts without allocation, and retains a va=
lid
>> prefix when a later context is malformed.
>>
>> Printing walks the validated raw context span a second time. It limits
>> verbose output to 16 contexts and 32 key/value entries per section while
>> still validating the complete record. Existing one-context output remain=
s
>> unchanged.
>>
>> The companion ras-tools series adds a fail-closed NVIDIA EINJ validator =
for
>> the non-fatal Grace CMET-INFO and Vera CMET-NULL samples.
>>
>> Changes since v2:
>>  - Move EINJ tooling out of the kernel series and into ras-tools.
>>  - Follow the Vera CtxSize padding and alignment contract while retainin=
g
>>    the legacy opaque-context encoding.
>>  - Accept compatible CPU information extensions and validate the complet=
e
>>    8-bit context count with an allocation-free cursor.
>>  - Bound verbose context and entry output independently, while reporting
>>    omitted contexts and entries.
>>  - Add wire-layout assertions, partial-context handling, severity-aware
>>    diagnostics, and 52 Grace/Vera KUnit cases.
>>
>> Verification:
>>  - x86_64 KUnit: 52/52 passed.
>>  - ARM64 KASAN+UBSAN KUnit under QEMU/HVF: 52/52 passed.
>>  - ARM64 GCC and Clang, built-in and module configurations, W=3D1: passe=
d.
>>  - ARM64 GCC full Image link: passed.
>>  - ARM64 sparse C=3D2 with __CHECK_ENDIAN__: passed (one unrelated exist=
ing
>>    arm64 vDSO declaration warning).
>>  - Strict source checkpatch and git diff --check: passed.
>>  - The raw live sections were decoded independently by libcper at commit
>>    b83878a4aca9: Vera as an 80-byte CPU CMET-NULL event with one empty
>>    type-1 context, and Grace as a 544-byte CMET-INFO section with 32
>>    registers.
>>  - Vera live EINJ: a real 80-byte CMET-NULL CPER from GHES source 8193,
>>    event type/subtype 0, one 16-byte context, and zero entries (not the
>>    firmware-rejection record seen with the old selector).
>>  - Grace live EINJ: a real 544-byte CMET-INFO CPER from GHES source 896,
>>    severity 3, with all 32 register addresses decoded in order.
>>  - Both live runs reached the runner's PASS gate with empty tool stderr,
>>    captured the raw tracepoint record, and restored every EINJ control
>>    byte-for-byte.
>>
>> Kai-Heng Feng (3):
>>   ACPI: APEI: GHES: Refactor Grace decoder helpers
>>   ACPI: APEI: GHES: Add NVIDIA Vera decoder
>>   ACPI: APEI: GHES: Add Grace and Vera KUnit coverage
>
> A gentle ping on this series...

Another gentle ping. I hope this can get into v7.5...

>
> Thanks,
> Kai-Heng
>
>>
>>  MAINTAINERS                                   |    2 +-
>>  drivers/acpi/apei/Kconfig                     |   24 +-
>>  drivers/acpi/apei/Makefile                    |    1 +
>>  drivers/acpi/apei/ghes-nvidia-test-fixtures.h |  233 +++
>>  drivers/acpi/apei/ghes-nvidia-test.c          | 1274 +++++++++++++++++
>>  drivers/acpi/apei/ghes-nvidia.c               |  767 +++++++++-
>>  drivers/acpi/apei/ghes-nvidia.h               |  109 ++
>>  7 files changed, 2364 insertions(+), 46 deletions(-)
>>  create mode 100644 drivers/acpi/apei/ghes-nvidia-test-fixtures.h
>>  create mode 100644 drivers/acpi/apei/ghes-nvidia-test.c
>>  create mode 100644 drivers/acpi/apei/ghes-nvidia.h
>>
>>
>> base-commit: 848acc8ffe1b7cd5f1bf427b93069becfebc2c9d


