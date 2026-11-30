Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.55
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059415;
	b=eW6I9owbjOH4CaVP8nvN9Nv6A6hk8F1mt6ivkcVYT/M0DlYN93usxfCsuiNCjOKP5hTj
	 LKRfpUqxOyG4QgxhvDJsWFXcS380AzVihA5yR609VJTnMRDb8Y6b5d6fDpxF3SgZy0UUt
	 yVTvY49ZALq4uijYPZ1b8jgQ1cdcxIglAgEsgLw6pGrfrvlr3cAEgwuCrL0r2mc27NICR
	 A1cTil1BsPTNTOxUaAl5E/gVkSyimjRNxlYi5QEv0AegsvfSmhXwio4CdiYQ7mboGiX38
	 Y38nIFicuIoEbkt5DzpOl0/xA+LJm9WlAAWEfrGaCW3qksMne3uuYEMNeiItmrAYyIw==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059415;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=3isG9SPGqnyTa5U5Q8+Box/pRBodxT4y6Q6L+rz6dvY=;
	b=44leUW7E+F24qJdqmt6u8OLAWie1R9RpaVR5fEf1n4Db3zNvLGHFjEFwdfb1jiI1+x2t
	 bt8uOQhcmWr0+CSWMDIkpt3MX12sFkc60kVtDsLVbcdB747gV4uquh/FoAHpIVSXwV0ZD
	 AYAHaAHfhBSya28G6FkyzmYblElQOE2XVLe2bSR8cw7YlIzdCBh9bx5hEhWCMAJydS0so
	 XiX43gYSc1jfv5IxQ9J3d9rNS0QEjj/N0oAfeJOVfABH2RI69cWLHEjl98ZqEJtatlq8l
	 BiMeo7yvVcepHwEMPVmfMOPjNfVtbwis4EKdwhe8c9Zv0WX/Xt58Xa9jyjjXyqDqkeA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=G0O7GfAh;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=G0O7GfAh;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.55
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013055.outbound.protection.outlook.com [52.101.83.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63698606A329;
	Mon, 30 Nov 2026 17:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63698606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=G0O7GfAh;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=G0O7GfAh
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=Kz8T6YlkrYorWAfdtpYA8aM/8E7aWOJbt8t3kcDtZDNOwBgmcpJBkpIUNtE1vrkBny8l9PiDbtESm1SwyY6FdUbmkzv8/c230VMdOwHzLwIsXKalHDPAsl/uhZFMiTMxuc3dSSyf/KMLmItzRlJkhE3+XB+99oYnmQWwp97fuZnfp+wXo2hVu+0w8f7YCC0qjGfd/qh4W/RflOXbGJwABevX+/lgCv8pyNQ3KEpleUY0JqmbAWRqlVSW5oT4mpKNZk7M6DIWXYv++e3mqlF2e3X7axKfbeerb7jQurnUwlNhZFVZlOJTD914i2i77raRJdSmpWSXxtdR7ZgvDqLoKw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3isG9SPGqnyTa5U5Q8+Box/pRBodxT4y6Q6L+rz6dvY=;
 b=j6B+10DbB61whVZPhtR8apTOo3adcmCvSiZSQeusFQPUy5QCVZ+3pqxZAoDiiM1yTZdekuSaf98JC1n7UvEHQMF1uGV58ul04quc2eWlqbW0V3NXeVdja9OXVDv3Zb1ip4Y7Zc5npQodU2bqoLayZISK6fqRcp4bK/BtDy4qXEAC722pKNBxBZ4AFWFy98FGRdKavA4JrO72t4n5HmYkvO3ernHnCvW2zL7SfL0svtfUAyQnDMprObDWlZ7IMPeYJuBw0STv+Km5sqjMaAfbHU4ULPqqk8vhpMMM404SDfKtOxB+lda3REYFMcEDWrpxwEVxizBM2ZK4JfXJ/MpK6w==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3isG9SPGqnyTa5U5Q8+Box/pRBodxT4y6Q6L+rz6dvY=;
 b=G0O7GfAhaSM2vCbs+nflM8VeKGLqODH5zHVYUtariTjQuhjZmwOSueW3JrlJkXcfomcb7F0LWgQY16jfooVtfBzHiySyiZWxq1775vXNUX9pZtMxV10ZxhEGnDMTdaappFO23V+VRMnipc4esrJT9S56/rjPv2LlR4aY/uta7c4=
Received: from AM9P192CA0011.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:21d::16)
 by DU0PR08MB9129.eurprd08.prod.outlook.com (2603:10a6:10:470::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:23:25 +0000
Received: from AMS1EPF0000009A.eurprd02.prod.outlook.com
 (2603:10a6:20b:21d:cafe::9d) by AM9P192CA0011.outlook.office365.com
 (2603:10a6:20b:21d::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 17:23:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS1EPF0000009A.mail.protection.outlook.com (10.167.242.71) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 17:23:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uFcKNxkftqtju8d/hi5utkOGORKe6HvneDGJ3JDiILGNLonyUGk+ZHUn9/dLYblGUMKh95E95/8rtrQv54cTftVqQQ1IBwLIVL2EoYcJjVV8KbnT+b4J26m5o13RXLegVS4n3AHBFJcN1ZaYE/v7A1fCE8Kz495EQUbu/QKUHkpUenHhyNhCg9NSkWRS6NlMujg9ZUed2F2ToRVva3LOqg20BueMZy/qQuCUIPWUE8YpIL76zgRAwzJTULP0Muj9pVjzlOXerQ/tdEP3LaRrOfYBx1JGMxVwHmyGNviLFCpUfm8C1OIhp96DCuKu6xeh+iaGjOepsYV4grAsH0hGjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3isG9SPGqnyTa5U5Q8+Box/pRBodxT4y6Q6L+rz6dvY=;
 b=N+qutCgKxxdmlQu30UtIXRY1EJXa1tUtLPSzwE5ZzJvbAjSzJIy3nZDCrAugqxHNgjE0o6+6RDu+86nKd4KYdebOjqxY4PnUbCassUTdYNFtB9cE8DjI3CKKsZ5H9HVK1ddVmGYYLXKFpogIalw1SezF975sHcvusvF06vcvjvjeTy/eK6HRMiFi+FdFfQMphPYmEPQBSKraYuZtm5HhXR8mu3yQgWKqz1w9PLVPN1zUbpLvah2xe4JWh5hc+wrknfaSk2b9CRfwTNvkaXN948WrFkyixSiXH5k3GCvX1w0kajhxjBuJ/I0moDaK87qDSTHPzOzPFraRqxhhu3sKSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3isG9SPGqnyTa5U5Q8+Box/pRBodxT4y6Q6L+rz6dvY=;
 b=G0O7GfAhaSM2vCbs+nflM8VeKGLqODH5zHVYUtariTjQuhjZmwOSueW3JrlJkXcfomcb7F0LWgQY16jfooVtfBzHiySyiZWxq1775vXNUX9pZtMxV10ZxhEGnDMTdaappFO23V+VRMnipc4esrJT9S56/rjPv2LlR4aY/uta7c4=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MI9PR08MB999905.eurprd08.prod.outlook.com
 (2603:10a6:290:89::22) by CPJPR08MB620121.eurprd08.prod.outlook.com
 (2603:10a6:380:20b::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:22:52 +0000
Received: from MI9PR08MB999905.eurprd08.prod.outlook.com
 ([fe80::9ccf:1b24:914b:4248]) by MI9PR08MB999905.eurprd08.prod.outlook.com
 ([fe80::9ccf:1b24:914b:4248%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:22:51 +0000
Message-ID: <b91c861e-1e29-4366-a3f3-13e32e3e4519@arm.com>
Date: Mon, 30 Nov 2026 18:22:50 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ACPI: extlog: Report error severity using GHES bindings
 in MCE
To: linux-kernel@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>,
 Hanjun Guo <guohanjun@huawei.com>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Shuai Xue <xueshuai@linux.alibaba.com>,
 Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
 Pawel Chmielewski <pawel.chmielewski@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
 Breno Leitao <leitao@debian.org>,
 "Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>,
 Terry Bowman <terry.bowman@amd.com>, Dan Williams <djbw@kernel.org>,
 Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
 linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev
References: <20261130172112.348520-1-pierre.gondois@arm.com>
Content-Language: en-US
From: Pierre Gondois <pierre.gondois@arm.com>
In-Reply-To: <20261130172112.348520-1-pierre.gondois@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0127.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:36e::19) To MI9PR08MB999905.eurprd08.prod.outlook.com
 (2603:10a6:290:89::22)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	MI9PR08MB999905:EE_|CPJPR08MB620121:EE_|AMS1EPF0000009A:EE_|DU0PR08MB9129:EE_
X-MS-Office365-Filtering-Correlation-Id: b5868168-953a-42e7-23d7-08df4f06a3b9
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|1800799024|7416014|366016|376014|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261021123027099003|261026121527099003|261021135927099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info-Original:
 02fdIgIPJ9QlmwGrVWj5Yob8auqwUGrddB0Wzgs5RIRSTb5nxhtdktjUEQAlOFtoln3trEmasDRXGN+2ZhtoukctF+pC99TVHDJTc8Zeu8fnOtoSrPvSKfsvBaPZLW3j7pV60bh5aAizErFzdkIYKhuvOMMOImJq7A7G1f3oWCX9CFztcWzvsWHxKIPohvT48mA5htr+u+eJOoYOrJOBf0RUUIa8ErVO9QEQIdTYMU8TowrcjOrTt2/3utSUJ4iWaHUJqNrqNv5UnmAetJ5ZpQvES2MYxqvh1/isx+SL5T7eanMVU1rjT4k2QoyUC+jBR7a1GaMv6BUknveVnZ1wx2NvC6NSeRd2wmHnqBOOeMe8OvWFxFJGqjnaJRygtFrssAwRIqf2MmFbYxs7UkaBFvSmnymThjjr+yEceNhI2RQs/M25Q+wLo28fGDgDer+gyQ3hixpN6d7saijwKlMjKpmor5xf6KqCN3l/o66FKogbXFBeja4he6VrLFGqAdnmYkojjzOX1WB8eeWDpq//RsTxwHuzMNzY1F1dcB1mCLLTUvQKvYzhD+2vwsEJgyFKv9+M++aDO5VlHJMX0EOOofBe4viuADAJEoOpFeemlr/Yr8FucKFCvQ39cT59vxdI
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI9PR08MB999905.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(366016)(376014)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021123027099003)(261026121527099003)(261021135927099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 gEWwhOWqHC7PQkRwFpsJO/D4cBqSs58XwSp+FGXcj/xr5qLgkZ/y60o5w8aAd1cGarLnic5RWCfCSiCSriT5baqzs8rQoIFyw4uxopa1/FbqPGMrNTkTOiuLipJpJ+sNkUoesbg18TxJ7Ad4v2CtGYMA8qlX/aofLSc0T5rJtLNWnvJK4q4TnJ3yvvgg0IkRPvu+Kq30nqRxYul0U5ROOCgbqKVobL+ijShVYqimXQ9cJfope7A0zFlcolKGEW0iSPIO50TK4Z5EYLVtkrcCGOXOHXBTCC/B3QQocBvbRltZT/NzgdloFXlZLIaJjlreFV1uO1e0xIKUqnjJSd8hyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPJPR08MB620121
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AMS1EPF0000009A.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	52244018-8328-435f-c717-08df4f069014
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|35042699022|1800799024|14060799003|23010399003|11063799006|261009223027099003|18002099003|22082099003|13003099007|10067099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021135927099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	HEXRqr2i5MOS4osMcxfB45FVAKG1sO+Cr94N0NqcnmwsYYIN0/IRv615Or3aHDSlETqF+7xJwsTWtcFHmWDpMKS1FS66VMmZZYOWkcfkP6a013pSd3DpFLTbjJi7i8bDJUTaueSXWhNlMfSUhmi/aY/Qd5jUyCGuprbnm3VwGX2VD8noy9c2XrzjNmRI6qthQsQj+HDsPaVUfAOJbJ1ytHNMIwLb7yScj3sZmoiXRdWf+jdAVHgDxv4HGgc3VxM1AkbX7Hj9X+bhwiqpDpPw7TypSqer9ckS2svVhoQucL5aVKo28p9Tj94U9zuF43hlTxeGhKEpkXHF/KqrcWWKXiiP2KxIsKiz3HIo+Bc4HsBcXnu3tqR9unG+xJK9YQGbDLCr85gGKaLlBwKD13Sh5cFcfI6u1fA0ybv8HfMgLI/vjfcCxIA959Gy3vMZ7rbpEJR1FwlZxNVs2WI66tXugCZkdbjqIY1yNtUwHFRqjQvMIH6fnwJKBBz2FHr9x6t0btOAwknA7V9TEZmNqeuDyJfOWWeBk2FayjRc6IuMCpif4tnY0sVBI0tBX/5og5W+vD8S5tN6cgUBlhJEwoABtiQ2Jhejb9kW/IAnYpRSkFaky/Zdm5qmG6SYcj3ZwQphPs9fp1UykT0Ekr8glWItDcSP1ye8Lq+XiX/MsGuINKg=
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(35042699022)(1800799024)(14060799003)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(13003099007)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021135927099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2LmOwF95RlU0J6RIMfp2HhtyUgZOrWOUpfHXJ8kIV+FCkrav1jeIglZMvjGQ038iP2QPAjLUz2sc3ESBWuTk9GkF1//vAtO71/zeP3Sn/CNQHnrvs4cEBNaY5If2DsY6NrKa5aUI/Jsug6FxYPU0lfixE97BZuj0pS3hHlOdZfjYpF1plolvry76mCNHkDhsDGsvTZ1vOJHLq7vxm9+FYogdF/ZgkoTYz6YizX773B5aYuP+Op4w1OtpJ5JJ9zaEYlEKeIwr2K6C4wqz7q5VeAJjIZhE5V7DRiGwkP5QtYf1WAmRdT5vK/NFyYyLBOz+mRaO9XYd+35LzJJapR9A4yciqm1rXyISVwOdKLEcmvMXgtUGmz4cbE2I00Uy7k2ZJ4vezBDcMgmAtCXp20Vm7MnJT00uMVI96RmfVp0MQn0pi79jlTxHeXJjNkwYllsn
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:23:24.4170
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b5868168-953a-42e7-23d7-08df4f06a3b9
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000009A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB9129

For reference, this patch was extracted from the serie at:

https://lore.kernel.org/all/20261117111444.4185512-17-pierre.gondois@arm.com/

On 11/30/26 18:21, Pierre Gondois wrote:
> MCE extended logs report raw CPER severity values to
> log_non_standard_event(). GHES relies on the GHES bindings in
> ghes_do_proc(). The rasdaemon interprets the severity
> as a GHES_SEV_* value.
>
> Translate the CPER severity with ghes_severity() before reporting
> the event.
>
> Fixes: a2995f7dab51 ("ACPI: extlog: Trace CPER Non-standard Section Body")
> Signed-off-by: Pierre Gondois <pierre.gondois@arm.com>
> ---
>   drivers/acpi/acpi_extlog.c |  2 +-
>   drivers/acpi/apei/ghes.c   | 17 -----------------
>   include/acpi/ghes.h        | 17 +++++++++++++++++
>   3 files changed, 18 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/acpi/acpi_extlog.c b/drivers/acpi/acpi_extlog.c
> index bf5f7b1a9aea..45efc10b51fb 100644
> --- a/drivers/acpi/acpi_extlog.c
> +++ b/drivers/acpi/acpi_extlog.c
> @@ -247,7 +247,7 @@ static int extlog_print(struct notifier_block *nb, unsigned long val,
>   			void *err = acpi_hest_get_payload(gdata);
>   
>   			log_non_standard_event(sec_type, fru_id, fru_text,
> -					       gdata->error_severity, err,
> +					       ghes_severity(gdata->error_severity), err,
>   					       gdata->error_data_length);
>   		}
>   	}
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index 5d888c82efea..1d98368d9f78 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -321,23 +321,6 @@ static void ghes_fini(struct ghes *ghes)
>   		unmap_gen_v2(ghes);
>   }
>   
> -static inline int ghes_severity(int severity)
> -{
> -	switch (severity) {
> -	case CPER_SEV_INFORMATIONAL:
> -		return GHES_SEV_NO;
> -	case CPER_SEV_CORRECTED:
> -		return GHES_SEV_CORRECTED;
> -	case CPER_SEV_RECOVERABLE:
> -		return GHES_SEV_RECOVERABLE;
> -	case CPER_SEV_FATAL:
> -		return GHES_SEV_PANIC;
> -	default:
> -		/* Unknown, go panic */
> -		return GHES_SEV_PANIC;
> -	}
> -}
> -
>   static void ghes_copy_tofrom_phys(void *buffer, u64 paddr, u32 len,
>   				  int from_phys,
>   				  enum fixed_addresses fixmap_idx)
> diff --git a/include/acpi/ghes.h b/include/acpi/ghes.h
> index 7acf209061ea..dec7eaf9f651 100644
> --- a/include/acpi/ghes.h
> +++ b/include/acpi/ghes.h
> @@ -54,6 +54,23 @@ enum {
>   	GHES_SEV_PANIC = 0x3,
>   };
>   
> +static inline int ghes_severity(int severity)
> +{
> +	switch (severity) {
> +	case CPER_SEV_INFORMATIONAL:
> +		return GHES_SEV_NO;
> +	case CPER_SEV_CORRECTED:
> +		return GHES_SEV_CORRECTED;
> +	case CPER_SEV_RECOVERABLE:
> +		return GHES_SEV_RECOVERABLE;
> +	case CPER_SEV_FATAL:
> +		return GHES_SEV_PANIC;
> +	default:
> +		/* Unknown, go panic */
> +		return GHES_SEV_PANIC;
> +	}
> +}
> +
>   #ifdef CONFIG_ACPI_APEI_GHES
>   /**
>    * ghes_register_vendor_record_notifier - register a notifier for vendor
