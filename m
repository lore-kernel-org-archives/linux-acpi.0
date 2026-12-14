Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797264440;
	b=lR3k8H5IgcQRCChtnwYDysJechJ5xHa6fau3/7kLSHGObjusnyZB+lFLhuDFpBeQBMlI
	 W43pkD93tjhJHUpFSyOTroLft6KHBGlrDkilBjv3qTDyv0qZD98PtxLDBiT2D9ztiGVbs
	 VhrcCnrADqJjFe6efWzy3Lop7TXaFt3Hh4giReO1s+UXgEgilQEcCJF1P9qRqP47EbIIf
	 8ulevwK9S4bR07ESDUNgpHOszxYDc/WNoEMp6z0fDil5bQ838MEt8ft1F8nlCvtQtV2Vn
	 c3lKKHBXqTOxS3XOxsOsvb7r9T+ivjqfCVspHIZsMBI+VyKKqvF6im66JX9XUL+eqIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264440;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Lkigdg1az0iZbcweZ7Xqrbc8vx68/dfv/Cn/wmrKLyU=;
	b=eqfHhe5LRTQDoKyX88wJSIp23mBP/MCZ6GYzIULZGpsIBOm1zmHEpfNyGUcSXh/xc5xh
	 kCc2F/bMrv0GZ1twEV2leIz9N5iRKTiCUiOQ8tVptpx4AQaZiGBvP7lsl6OXpablO1jwR
	 IzVsbiFum2XYKF0YjJvPmj+ttkiZ/cc7F6I509ZX4055vNnkyUQXtjUGS57eqUQMByzA0
	 +hHrtlpYRz3yneRu/m/HDX11r/sqpgYDAiijjvliZTHaTDfqNGG/YCl9q32y6blN53Vv5
	 WBubqt1nOSr84Vg5fvW5kYbd2tywWh43mLHGBpONppruJ5bOiEOg31sePgObSuaOKKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=os.amperecomputing.com;
	spf=pass smtp.mailfrom=os.amperecomputing.com;
	dkim=pass header.d=os.amperecomputing.com header.i=@os.amperecomputing.com header.a=rsa-sha256 header.s=selector2 header.b=TgjTvo4z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.139
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11022139.outbound.protection.outlook.com [40.107.209.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F48606A327;
	Mon, 14 Dec 2026 16:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F48606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=os.amperecomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=os.amperecomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=os.amperecomputing.com header.i=@os.amperecomputing.com header.a=rsa-sha256 header.s=selector2 header.b=TgjTvo4z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MIXoe/1HuEKrMZ5HkIoYIvn9F4Z1PnufbKdcysdJXsMUKu1nkCYWJ78uMxFhYMqd4CeGKnDzokxdJCyKdpp5Hshdopb72+sIoh2ENqar25/FCp8cucgmHJw3QlcUN3LjFMFtjF75MskXjTz0QmkPr1jnGWjjyOlXJBt4tLbjIhzPSR/UWmQD6cTDqMCyYBQ9Sek2a6P/kiGUwEr+8RQy7ZV7lKERSwkKWg7TD30rACw9vPkNHUxpjvBeqnXXz7Ko7L6wsbvQosuWA1sZRjWg7d7t/y9vy6jYspmcuHb5GgLjAuQqRjHK9/GdhvhLcESFfFnnZTdSlge4WzeDrqUx5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lkigdg1az0iZbcweZ7Xqrbc8vx68/dfv/Cn/wmrKLyU=;
 b=fvn2XunN4Ll0DHr6Dp6RIdIyh7Chi7pwO75oaEQJyXi2WeyhKh7ZS2XS/sAgTgY40a4oQErmn6Mo4vqNy5O90tgceg5i8dMsdFzM4L32lYgUbtcDEK1PnU4/9sxrxNW9fXtuLyps833pZc4Mj+EZHzOffA7m7LDcHUnVnQ0b/tjpyFg7PmP+wSvWZrtJ6IwundnSwPmSW3qIF3iUPoIogtjcs5wLJRLSaxfkcVHpwqowk3GFavRAJ6vcH4LD4zA8Swn6UWbTkkm/+3cb4bkJZoifsZ5PEa9AZhee7iryLLh7l7nN7iiwTIuZ+9TyCTZsMIelZN+dCdp+ytJI7ctZ3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=os.amperecomputing.com; dmarc=pass action=none
 header.from=os.amperecomputing.com; dkim=pass
 header.d=os.amperecomputing.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=os.amperecomputing.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lkigdg1az0iZbcweZ7Xqrbc8vx68/dfv/Cn/wmrKLyU=;
 b=TgjTvo4zQdYEVzSkAQ5TJSYOE+5dLqg1CjTLOrj5Sl4P3TBLs6x+UPOrJpeB0QL7yzBz+egt5Q1upcGsk2KXI2/19+NES3/6O7xUL6yzV1u8k+13a/trK3ecBFCMbvhT/TMGrMSTBujSa5f8qVqjItg1p34K8SqgWag7nj/Kd48=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=os.amperecomputing.com;
Received: from LY0PR01MB165754.prod.exchangelabs.com (2603:10b6:404:212::11)
 by DM4PR01MB7596.prod.exchangelabs.com (2603:10b6:8:60::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6; Mon, 14 Dec 2026 16:07:13 +0000
Received: from LY0PR01MB165754.prod.exchangelabs.com
 ([fe80::76a1:3b69:a2fb:3b2b]) by LY0PR01MB165754.prod.exchangelabs.com
 ([fe80::76a1:3b69:a2fb:3b2b%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 16:07:13 +0000
From: Adam Young <admiyo@os.amperecomputing.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org,
	Andi Shyti <andi.shyti@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Huisong Li <lihuisong@huawei.com>,
	MyungJoo Ham <myungjoo.ham@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3] mailbox/pcc.c: ignore errors on type 4 channels.
Date: Mon, 14 Dec 2026 11:07:09 -0500
Message-ID: <20261214160709.1203742-1-admiyo@os.amperecomputing.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH2PR18CA0012.namprd18.prod.outlook.com
 (2603:10b6:610:4f::22) To LY0PR01MB165754.prod.exchangelabs.com
 (2603:10b6:404:212::11)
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
X-MS-TrafficTypeDiagnostic: LY0PR01MB165754:EE_|DM4PR01MB7596:EE_
X-MS-Office365-Filtering-Correlation-Id: 759cc59e-c5f5-4aa2-b770-08df59fc510b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|7416014|366016|23010399003|1800799024|11063799006|261009223027099003|55112099003|18002099003|56012099006|261028144727099003|261102123227099003|261021135927099003|261021121427099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	LONUTEd5ZsK3NbcQXKp55RM7iLF6DNQyy7+cTElMJyS5DOh+daduE2pk/dQeBS2rgZuzCGraBHqVGNxLskstWg2lUStQlKakrCOqN0RszWA3zm2corTfcoNus+TfX/5X6CqyjOGADvlcPULYmXzpQgizjn0Vfd5QD3mERFS9t3wpa8dPBRuczRle8SKO9OW28u0IScq2ILRU4qGAR8054DtlYQgzu8aagOYnt+/S5vW8eeYf5jhXQ0SJYOzjSJcvMuBqHEaFOHQ7VrNCc0l3/YC5q5sLFuJ2szwQxXKoTPSTzZP8U/IdqorJb1yNFyHfsrVCFEoAi8+SYERq3Kbzp4pukSEG2bIjy050wvn/1HSgwK6Kpw7Ircot27yDcaATmfnGIfwFHs4xPgIBbBT/TuYN8fPzi4b3QD3ljnSdkOTWUWPO90g3KCouJjlZJjzgN0UsG7yWXsktbkimjv9xZ0dxlQ/3zJCV7U2+a3u7LYyEU9KwUy9kexzYAVUoaKl3G/tLy25v2rat2JKCHB4bmYkldT8yo6QwoukKXvhjM61OXARoLcH2w+KIN11wf3X92FRxHJbdDAZIdtkidwrghYiE+mskeHdLYP0GmSWDg0fIxprSugXbyTufAKRwF5UE
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR01MB165754.prod.exchangelabs.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(55112099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261021135927099003)(261021121427099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vU6py445tPhG2W9nQpVLr005yQtXCkQfPpfTRwF1burprOrCm8EtWnC0QUfl?=
 =?us-ascii?Q?wdwLMjxTLc+9NDeysJcMmbXFQteQdvS7MiYBF6wC04Zl/YQ1Gj6+FNeWSIVO?=
 =?us-ascii?Q?VYKThhPnPAiMLwrz95gjwWjFP7h9Nzxd2ufUKL5DCvdsEInH70Virj3Dfk2p?=
 =?us-ascii?Q?XuNgk7rAL60l9IQpRIfbOjPdxd7dTljZgXnPy8KIer2zUTi/4yuhgsxTChII?=
 =?us-ascii?Q?5DtyJdVHfLbKgaDKaJLK6cn2ZeNINDvu0NsWYmoqBqXc4YpVAbVziN1SDqrY?=
 =?us-ascii?Q?wEBkDVxHdzn4zhqlnuHnr0gR9+jiUt2PVc0a0B6WVUybKOvwSE0ewWDqSjzX?=
 =?us-ascii?Q?TI2QXs5wRWyUiDRyB+8jBF0A3rH6n+YSzkfwsoyxAOBvF0wf1ZY80KB40VeC?=
 =?us-ascii?Q?L8sR9LGvhT82gYlIBjo8ylHf72WYMlY+EsEIk9hWzhMz7Dj8Ci5Ihqy4c1s/?=
 =?us-ascii?Q?hdljvx3Hm6nLF8p1M3K5izmW45uPOyaJSCgtuvgis8hwP9LBeeBCnuN2DBrE?=
 =?us-ascii?Q?ZqIiMGKACwpF6gmXyKBiiv93TdnHGj7Jq0Juh4udI3Aef/YOiXx22DV/Gjd0?=
 =?us-ascii?Q?NQMoYYELXHi1N3X/XQGzibMHEeq3tky3AJ2CwF4JLhy5eiITYERbSKLB34iq?=
 =?us-ascii?Q?65oXPA6tuxEuXESJYABMsbOotl9ScOQEpML8k/OZd0DgOxtNM0rHug6854xp?=
 =?us-ascii?Q?5F/NCYLDSRxbb7OHWaxBjbYmeQhmj1dJLEMIi9v/PNzzWciCX1j2gd4fGjPe?=
 =?us-ascii?Q?dejb6z/O2ykiA7I3YjSyVrLHabmCOzG6afbNkWmKO16oBoPFoOx7y31SbNgs?=
 =?us-ascii?Q?uf0fXX4tid8rYnhoXoFHu/SYs3dWaj2a7ZpC8y/LYVLkySzW6mjEBy61EjHy?=
 =?us-ascii?Q?QjurfwO98ebBWSEIvCroDbqk0MCVT5mdw1QlN40PxwKAXavrNkw+oMBytmSD?=
 =?us-ascii?Q?ImUQObN5KNCvFCrAMr3Lz9qAh3qXxz8R8dYfUVbLrSUu+phTZn74T4rauezb?=
 =?us-ascii?Q?YiKoX5cU4wesVSJSBMx/qMLFILLoQcuzW6Va879o9tSvMnVWNf2MdkvfGA7P?=
 =?us-ascii?Q?5aP5POAwJRk6g8LAZOUFcmQ1qfh4ObGJ/UvGz5isvTSPFBJxC2/35VIewvDN?=
 =?us-ascii?Q?OzSWdNwJeJMYNxfPBzcmbeCu3Ddsrarmx0plTV/RFv77G4ikK2Y0KQgu4cdj?=
 =?us-ascii?Q?1yhahUM9JBB48G4wgGFNRHYZkPCPAiyJVNg3h5M5tt2BV3PF3oyBpGMdZvlV?=
 =?us-ascii?Q?1SLSh4Cm9gfBVzrh0vNxLuTGZfSHG2qEcGJ2klBtC9PjEw/5I2xXTH2q4xzE?=
 =?us-ascii?Q?0xHcyFnVRX7SjzePoYhbzj9wFfCdFWzvbAXpo7ZglGPJl0l2TqJK/tCX9aHm?=
 =?us-ascii?Q?l/++G+sHduJuM3nH91KJSCtY2ml8VBd5qElUapbYrr2gI42Sv1QR3A3OprRI?=
 =?us-ascii?Q?3z3zFHN0HFXY27GT9ayelRtUEWPK0XlFH5THCCaQRezIPFtAnDVQwcJ8OSxY?=
 =?us-ascii?Q?lEmYtdn8W260b6QCBm4NneSebGNPhwjgAfSgveFmA7SrPxUZLttGG5lnkMvh?=
 =?us-ascii?Q?sCxhNn4w+ByNIcaYn7OlqrXlutkVzMv69swIjxqqE8MHtDV97Uq6d3bNfjYF?=
 =?us-ascii?Q?u2Z6l8f1o4cmjOnpjKS6rrP9C+d0y6xxVjfkxS8cDCzhkcF6hH3REE+snO7M?=
 =?us-ascii?Q?JejXWLqjoJ56sBLeqHGhyKp5SMu3eahdoyuC5MwU7CuSX6iA5Uwkeu2s8EBx?=
 =?us-ascii?Q?Lvp0DBaUduItRFWVQywmtljbYSkieMh+cfApTfnWJ7O3Dod7J3eB0UQprNSs?=
X-MS-Exchange-AntiSpam-MessageData-1:
	4lRmaHVYwLHwCG5alBbPmqrEBSEdNLnraYY+7S4aGQapw6GLMiRsOIwQ
X-OriginatorOrg: os.amperecomputing.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 759cc59e-c5f5-4aa2-b770-08df59fc510b
X-MS-Exchange-CrossTenant-AuthSource: LY0PR01MB165754.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:07:13.6705
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3bc2b170-fd94-476d-b0ce-4229bdc904a7
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8+MBvrnIrE54HxTj2AbumquoVgahchv5aHHM/oPWZG8w10ETZKN9Hlbk2CdcJzfnRoOVnnJAKycnGmg51Ja7RO24zZVs2mlgwRJTTbPXh+mWL8nxJuiBvL8z/5FiuIKJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR01MB7596

THE ACPI spec states:

"[The Error status register] Contains the processor relative address,
represented in Generic Address Structure (GAS) format, of the Error status
register. This field is ignored by the OSPM on slave channels"

Referring to type 4 channels.

https://uefi.org/htmlspecs/ACPI_Spec_6_4_html/14_Platform_Communications_Channel/Platform_Comm_Channel.html#hw-registers-based-communications-subspace-structure-type-5

Signed-off-by: Adam Young <admiyo@os.amperecomputing.com>
---
 drivers/mailbox/pcc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mailbox/pcc.c b/drivers/mailbox/pcc.c
index 14dc4a187bfc6..28e0918a17445 100644
--- a/drivers/mailbox/pcc.c
+++ b/drivers/mailbox/pcc.c
@@ -271,6 +271,9 @@ static int pcc_mbox_error_check_and_clear(struct pcc_chan_info *pchan)
 	u64 val;
 	int ret;
 
+	if (pchan->type == ACPI_PCCT_TYPE_EXT_PCC_SLAVE_SUBSPACE)
+		return 0;
+
 	ret = pcc_chan_reg_read(&pchan->error, &val);
 	if (ret)
 		return ret;
-- 
2.53.0

