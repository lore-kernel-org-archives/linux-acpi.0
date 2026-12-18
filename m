Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797595727;
	b=bb5Gq7+xgQn6wLbATLgkglOjy11QA/QiqNxZ/BLcXzxza6uZRspXuerodntXHcfZ2LHb
	 dmyZTXLEAt70QwNYZmA7bPyCUx03ZJhYlL2cL9NuF5uIxp4GxwZxrdHlZGShdBzhJ625M
	 WecWVjFe/ljrbk05VTMFvaxAqyqGnX3B4hQ7YESUYkqaibYW9JjMJg2boIvyyGKhT+Htb
	 L2kEvQtYjW7FDyFfS/PJCYfLTt8HM3668m/9xxTA/MXPxL/TPIEG3qamHF2FG/6zwnQ+u
	 JXV2E6g9sc0EwD3hHE0twH/bXcONSZZiu1AdcwupFRb1r0Un27VIl1DcQDO0jpgQUHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595727;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=R77eG3KBWdjBdTQTdi1hRkviLOEMkpJSyIR9mu4+v+Y=;
	b=RoL9PTEh1EZqUBh1vnlnrrI15yvtanpw6TZzRMFRO6eqvuR1WqZuGbmxzLBW6DZPM7No
	 s34SmVh9QpiVEex0C+sIXST1BBXpKUZvB7nRsn2crbPN2OB5YkxWq0NUM2Voei5jkKA/2
	 jl7b8jUpLc2PNGmqkUL3aFcBZfJEdTzfJkuLS7fJJ06uiQtyZk4vSIpvYVUOAD6ktlQpD
	 i/40dG/WxkfPpDdmN4kuie0dxJk3d4hfYmUe/fwkq1J5gvd7Af9WpG2RENWGkdg2wMPw0
	 +SPbjPww5Ws7bluJZzFIjf1zai9mn7jcCZMISwj2K5N/K5wmuVCp0IMazW+COFrB52g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="K+/tIVa/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.84
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013084.outbound.protection.outlook.com [52.103.14.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AF2606A32D;
	Fri, 18 Dec 2026 12:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36AF2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=K+/tIVa/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dWNxo04x/eY9kzhlv7z/2S5pZv+ygGRLfWHgtnnk4uqiSxLSG5H/6d8XCnqr0F7XLJYrVf21q8a7pnYeC8rvg//UOCJkSMOQ+ep3kJ3/dYvZMWKXp7zhP8BQn7PXF8NMhmg5qiXarWyVYhD5lbVhm7MnR53cQ2DsnccGMn5NYe5yjePbJOCDkQfsMxarz9Yj/brZ3A7/uNPq6r6zteJCrLYMzmWNFMSLbM13YuppY6xf4kjFXPSoCu2LI/VZJtGxWDG/Kut82I8DaMsVZSehwnVMSiClwN/f1VIfIwz0fc9Ke4m3km7ZFX9SXJ32BkmP7zqvCILb1UYynzxVwGF5JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R77eG3KBWdjBdTQTdi1hRkviLOEMkpJSyIR9mu4+v+Y=;
 b=YDtfT9IMJiRdXWcuG4nvPDCFEXXRwvI3CXPj4L3K7rYETLR0l4jcBosQaJCTy3f36JAVUc4h0uB38UgpBOhubx61hAoGUOPToK3A6W7NKVuKGfKh+TlDOLOkcyWXQ9zvWLs7CNtIoP9w8Aui3DmEweoiJrm3if4wiWBPRU5aYl5JZknrc1lVwuXWafyvO6d3tEzIZ/7TOL7wui7/s1salsf6NIpQvJdJ/KGz3d1ro8Br9U8WTytlVMAaxLpte1X9id51WdXRmyN8CCWRbcucqHOMB/j4bqVxjwHrub11UuLAN9MIfDcWm6cZ7iAFMaya9p+tMx0Uy2svnt7A8WRh+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R77eG3KBWdjBdTQTdi1hRkviLOEMkpJSyIR9mu4+v+Y=;
 b=K+/tIVa/dFoxfaVYDFUhQH1Vs48AM+b3qYjP2dZA8Bq7fwfkmJefHbBxqbRcEOYQBfmvXw2s8hhEz66R2SdJx2ERKrXmcSbtIj8pb+AviC890O11GVIIn2sNHOByyVWrhISh4yUzNXfcvnOvC837HcSqAXpz0hzQN/eq30Aoz6MfQg4uZQOBPkrXGVV9D+XnJontJp55qalrWRyhjluWctJ5eEGZkOjJ8YyLELOEWuOw53s4afJZ1Se/Cap+ZXeTIFjKq2ouIlZ1TH3rArzHVXWAclgpKmze8LtyssqeaLzV0cm9JSeB4oYJbUaTQrMR0v7ywpwnEpnDaRPEnhyqvQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by PH7PR12MB7305.namprd12.prod.outlook.com (2603:10b6:510:209::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 12:08:43 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 12:08:43 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>
Cc: linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	devicetree@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH] module: make MODULE_DEVICE_TABLE({of,acpi}, ...) a no-op when CONFIG_{OF,ACPI}=n
Date: Fri, 18 Dec 2026 06:08:32 -0600
Message-ID:
 <SN1PR12MB25280156A5E882AD220B9E63A55C2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR13CA0033.namprd13.prod.outlook.com
 (2603:10b6:610:b2::8) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261218120833.47228-1-chernyakin.victor.j@outlook.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|PH7PR12MB7305:EE_
X-MS-Office365-Filtering-Correlation-Id: dd567b6f-30c1-41b6-7aa4-08df5cffa883
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|39105399006|24021099003|22091999003|25010399006|24121999003|5072599009|260925184616899003|8060799015|5062599005|4140399003|15080799012|23021999003|19110799012|40105399003|41105399003|26121999007|18071099003|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?3lLDTZjtCGfgOZs77iAN1m+bkzaXQJ+BbZ8SoXPekMKN5gNs/gV656OHz4sO?=
 =?us-ascii?Q?Dgbj3unNs65/9xOaxQfrYUdNJ7yFf27GUy4yZDl028l6pKT31UYuGCbqnpeW?=
 =?us-ascii?Q?zAz3IHHs6E6jSyq1A9+A8Zr5pImEGN6IadoqjH9nqR81EwlT+t1Z1Hb6U376?=
 =?us-ascii?Q?n/nl/RBc5jMklny6/HmPE7iJYrwLiwIwRkP7sWEtVvVC2f424lpqXQqckjAZ?=
 =?us-ascii?Q?OKBgcjOkBY47xk8Ej5MqxsFXYsuwhEtQu7CqirQ9+eLuH+WpN44mTZB8ef42?=
 =?us-ascii?Q?/BhaOYhSN7RCTiQ0q1kOoCulbxSmLKOGnzXdDbw76+XBvSrQHMCVlaAldiKf?=
 =?us-ascii?Q?yfhn/Y72jXNtcMPJW1CAPNkhhMoHYpGLSxuN4bfB0pxAMxYUtOm+eKvqYoXL?=
 =?us-ascii?Q?zB3Yf63LQWsU57ED0JGRZKvghO+m6uhiaWO4z397CaxKe4TX5B+DbyEs+94e?=
 =?us-ascii?Q?dI4BCWuHxiW4lKuMi8AVvSNqsp5FsnuCDcIrcICgrLWOCYAAIKe+/0/axvv7?=
 =?us-ascii?Q?PlZcAD7X4WYEpoNiW6a7pG2pdBuHFnekylYcBa0cQCxII1A/T9IMpxXusH4y?=
 =?us-ascii?Q?T9umk6NIDmp+MCczE7v5R9FY66wXcbw3DHBp4ja4ELL09Z0lb391SYrDybAE?=
 =?us-ascii?Q?Viu3J7fLEtD0QJhb737Cbwu0W3I0FHkewV7fD5+RLJBK1R/agu4XRvl2F/lP?=
 =?us-ascii?Q?b9zQTIcLo2q5dcZOvaIGtR8AMt1plo5WxbxzGsqgHzBslioJ+NvQJvJ2MSB1?=
 =?us-ascii?Q?MuNeRqHohPOjwYdSaUo0aynojfv68hr6T5Q7O1+30twIujGc7JHmfaxNf497?=
 =?us-ascii?Q?MEycOsbkpJkbiJ013pMGnpFeYI8wggMzPWF6ZDJaXUnebQaHk99gnMPNg2Iq?=
 =?us-ascii?Q?ZnShGUh/cEPZcYKs2ieNOWwyUHEqhUlItmpxqlBl82z3hm/UV4npvjT6aqnf?=
 =?us-ascii?Q?ZdNMXY2QXJQpwmNAdQeum/xEwDfIOaARYmVl5kseUxTgJsdvo7q0sckNU5aF?=
 =?us-ascii?Q?pABd7AQPN6qPb3EUQUSHdhx3OE3fJv2okS2ReWa9g/gf0rniH8CcCFyw1axO?=
 =?us-ascii?Q?HE9vf4v4pev4LShLjonAr5+7BrqEnhur42DolUNpGCyRnHgNWi74V82FCFVN?=
 =?us-ascii?Q?sHqUb37sswbrSo5FPnvOgc7Ow/gJjHq5nQ=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Mk8MNDRKe7f1gTZiLyxsOq72wmCb/H5OeC4jYW3k+rRwMUBrOMkRHnr53pZG?=
 =?us-ascii?Q?LbbyJf+5g6jNpoi+i4HVQDQneroZT/sB3m6fhj25eoEC5w6kAUaw3l9eTpzv?=
 =?us-ascii?Q?LzW/w/K471zxFfPtsmjeDsOIl26SoIlMGCEuGLaoWMtLB2Rl8fd1DTrKWTr/?=
 =?us-ascii?Q?520hyOe7TD/z8apSJuVi4UVvzyuM1P0pAMxsUyWTnrEJN3K/mO5jIsn59hie?=
 =?us-ascii?Q?3guVFBdZAj/jPOPpD/ORXFTloTQdUsUbzYuuAzhvYFnA4td/WUQun/+sMwpk?=
 =?us-ascii?Q?9mayUBjTMnHO9Xja6QnIRtcGb8lRwB9SzLXj923SGDr7dQ2RbbvB/wFN3JGi?=
 =?us-ascii?Q?cDnoXpUsCtBU26ovY/yVlkwQKazcENsLBq3e6n6TBpU07XXYrpbzidGPRM9x?=
 =?us-ascii?Q?Khaa9bwJ+g3MXvCLc+7Xrpl6vm4D5rpQYqps7Vu7TOh/MfxuYHLLl4rUxAqi?=
 =?us-ascii?Q?cZAn37W7ovXxCxRbya4ZRfn91qOx6uPWuEMUzEMwWHKYOYOuz5gsi19t3fH+?=
 =?us-ascii?Q?XOdkKHMBEsWEishgbkj23Poj+GyOztX0zpNIi30wmyuy1xrmEdE4H0hMn68w?=
 =?us-ascii?Q?Ne1IaeSp736DHQW26Jkz/pB63QpUNXqHMmgu5ols79I9sfEveL6DTYuJlQwf?=
 =?us-ascii?Q?WzpuTmJb+mkna4uhwnMpdv5KGNYkQBrABFRCvtiMXMkJs+JeC4+XD4rdu2uG?=
 =?us-ascii?Q?y/lnx/UyNIUnaIN4dYR3b/e3p85cToUTjuDMQbuyMZJfpJEQG2nukJUWi5z4?=
 =?us-ascii?Q?/FcQLaZE7egEmIq9vxF4a5QHgME+1bcQurdH9dC0v7dwi5a+u8RRpnHH9vI1?=
 =?us-ascii?Q?Gs79qwssQYTVHBO8vud1HEemsT1LdzvivSbnv2HipHS2uYO/qNzeI6SXwRab?=
 =?us-ascii?Q?MbSNzeeLUxY7C8LaudYU8JKzAj6E4QH4PA2s1oYqjzTCd6H5Si5n2C3bNkeT?=
 =?us-ascii?Q?f/WpvPLgOttrrm59xaPuZM/hRRcs5ALYxxPA7lVtI0/O5qQDWbTw4H5BU3Fe?=
 =?us-ascii?Q?VwMtIsZMSxk9+bzrgbyAM1ADesrpVZY5t5Y2bWCWJJrTDs7Op7uPKZZYbwc7?=
 =?us-ascii?Q?3TBK95Nd6sJn7r7Y/6958iJw1KlpAQWQBqK7FheZ574ifXqQvIa3k+CQ7KM7?=
 =?us-ascii?Q?Wd4ZSNo+OsvGUMsKWno24bsriz//EathGIyXiBNICpPnbZnSACsOwTopLHag?=
 =?us-ascii?Q?jIOiBPopPc9jWZ5T93rn62ixgrdjU0Ub4LZomWv5hpWjqJqzBV347Dzw0HOg?=
 =?us-ascii?Q?FcwQSHFf7D/m6fVxPnFZl+WuZVp6ZduuknsUcElTbuJzKxvg05wcFHhmxPKy?=
 =?us-ascii?Q?/3EqmcSkWmsPmcHmnzNMgVD8hWjzooE5ALVUrGIs7MHmh2vPDQoW8DYurp3N?=
 =?us-ascii?Q?GH1R30ymVPjPHbSzF2JwTLLRc5tL4y9PU85+EVkp8TyBwtcmBw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd567b6f-30c1-41b6-7aa4-08df5cffa883
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:08:43.3134
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7305

MODULE_DEVICE_TABLE is currently not a zero-overhead abstraction;
it emits a device table into the compiled object even when the
config option necessary for using that device table is not set.
Drivers are forced to either accept this overhead, or go out of
their way to guard their device tables with #ifdef's. This
patch makes making this choice unnecessary.

This patch limits itself to OF and ACPI tables because those two
seem to be by far the most common types that drivers want to
only conditionally compile. If there are other table types
that could benefit, they can be easily added in a future patch.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---
To test, I set CONFIG_OF=n, compiled a driver that uses
MODULE_DEVICE_TABLE(of, ...), and saw "alias: of:..." in
its modinfo and "__mod_device_table__..._of_..." in its symbol table.
Then I applied this patch, recompiled, and both were gone.

---
 include/linux/module.h | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/include/linux/module.h b/include/linux/module.h
index 96cc98568eea..83d2426f163b 100644
--- a/include/linux/module.h
+++ b/include/linux/module.h
@@ -251,10 +251,20 @@ struct module_kobject *lookup_or_create_module_kobject(const char *name);
 	__PASTE(type,			\
 	__PASTE(__, name))))))
 
+/* Evaluates to __maybe_unused if cond evaluates to 0, __always_used otherwise.
+ * Modelled after the implementation of macros like __and() in kconfig.h.
+ */
+#define __used_if_placeholder_0 0,
+#define __used_if(cond) ___used_if(__PASTE(__used_if_placeholder_, cond))
+#define ___used_if(cond) __take_second_arg(cond __maybe_unused, __always_used)
+
+#define __is_device_table_enabled_acpi	IS_ENABLED(CONFIG_ACPI)
+#define __is_device_table_enabled_of	IS_ENABLED(CONFIG_OF)
+
 /* Creates an alias so file2alias.c can find device table. */
 #define MODULE_DEVICE_TABLE(type, name)					\
 static typeof(name) __mod_device_table(type, name)			\
-  __attribute__ ((used, alias(__stringify(name))))
+	__used_if(__PASTE(__is_device_table_enabled_, type)) __alias(name)
 
 /* Version of form [<epoch>:]<version>[-<extra-version>].
  * Or for CVS/RCS ID version, everything but the number is stripped.
-- 
2.53.0

