Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797152858;
	b=n6o/joj/5/U7xwAheC7w/eQ0mX1ODRFQWez4/1aAwKGJltst9fFdezUL84TDapzmtUC1
	 K702UOzOEO2GZiJdFXlOB7s526T+xLRBRjDPO9xMIeBBbamhTQ51nNFDL7Rv/WZ7iN+jb
	 T6J0aZ015e70hsSg4/qZMRngzZOiZ/faYhJ9iQz52xlXRrCcduejkwyu/2/kGKzSlLMW3
	 QTIbF+WW2o9e+89a9J+/2iGePKqfYnHsRxfkP5ZIEwBTBGJvDe87EyZWhW9hdV1V7g1nf
	 WWy0oiqabk7shhpXgV5XLSD+3ru3IXnlD9z18Z+UkFbVZDqju2GSC7rdxg04nWGNECQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152858;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Kdnc5M3Yxao8IGxPxTLiPvadmbq2CPt3f6c8iIU79PI=;
	b=o7HvO+SDPWOXg8LsemS3cIcziIyEupRNCtk+rErs8iR0c/VaogmfrfTvRKUj7EWCc/Kg
	 UEhir1GLhcrIyheDo203dSYPsUYjt3heNV/FalOee09hk8qHdwgZ+xThNX6F6jOzkrL8X
	 nL1novMRRnoHqTmQ45nEl/Lyef51oXAiHoKc6dlglfZKziVaUrx3XHPpxlFC9DRianxuv
	 kVnZzpsCAa+Bde/vMGo8oP6KJCRxfGL7yU0038MdjgMCz1pI+RxaPynVKLp+vhEDXookI
	 jOya9BfovLr7RS0hnOLQlg2PImiAlm8EsqsusM8YiEkQGaz5A7cVCU1PgvBf4ggVG/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=smVhPN9a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.24
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011024.outbound.protection.outlook.com [52.103.14.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FA4606A329;
	Sun, 13 Dec 2026 09:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32FA4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=smVhPN9a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eKDYYVjUhix1go1Gcf185/MBrNB7LEaau739sXmJaeaa4z8GppX8bur6aymHv2XqzjfRxAv5KNyfcASoe2nlaAbl6k+1SOWjp0eFnKLf9wSEVI/z26s7jw1y2rCK7nYQtnjWAkbnOgX+idGDRqPErbWSitetXG85wQaMrZumazA/eMqvIJpzJDr+goi43ncNEgbpuOTydtyV7+qXP4E3AsvnxNmGd7e7TEm1mS14EbP49zSvyAuoD1hnAEbSWySjjNFAVhWU1ovr/zyfoeADkH+6+4iNSAsykF80eKOWhxILVfJwh5bTNycpIlQ/7nVmT0PsVbO3rxz7Uwno+U5V7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kdnc5M3Yxao8IGxPxTLiPvadmbq2CPt3f6c8iIU79PI=;
 b=rhia6KzeGCSHk8OY7EtDUGSLkOvpUxkIkWnrCmCaGrdXwW+wb2yKNiMwAqlLGWo7//J4R4eShPhK+e+AjMNubnJc6uVlJVteqsGcXLK3Ve28KHse9jjVG9KYE4fzLrLkmPvp0WszxKEIv6VgqGQuQqPgya1uGSJSBV7+ZkaQCyJsj2Jm0u2YcCH7HYtmOfCx9lNhn+s2TmAbdM5oFAFjh9ymS+/puJO73AaQLxnBsWPmyF4pvylO53WhZ2sdBvzJcdo8mH83bjVO4KMzP64BDV8SJmo6yZi5A0JIkhWZW3srrqPiaEjuzVIHlyC6v+NweYieMjk9jTzbuY54UIcCqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kdnc5M3Yxao8IGxPxTLiPvadmbq2CPt3f6c8iIU79PI=;
 b=smVhPN9aiTXy0aWsYNsDkLtQGz0m1dOK5njm4syHyYICkibt6XJtrpultVDk0xO19bJswJsNemgFcQTmcEmHcIt1qxDRwLv6qosletFAisa1ys8aC55z+ALKUvY1bEMrinWHe5tFZtAaR5Z13gToiwvDxERXzDLsLDfDR6w2VjY2nqOAyixI/H1LpLmAsy/qBBNckJ/gEAucB60faymVBMMz1g3tIkmdycK8f0Q9e+kfOC50l1HqjqQLcGEaDJ0TzeONZLlaZaBZAOVUUOL2WQR818bp6yr/YeLoMuuUW0HYZC67JqD76c7dAGGAQ4st2saniI9kelWy7rMOlCl3FQ==
Received: from BY5PR12MB5511.namprd12.prod.outlook.com (2603:10b6:a03:1d8::13)
 by DS2PR12MB9710.namprd12.prod.outlook.com (2603:10b6:8:276::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 09:07:35 +0000
Received: from BY5PR12MB5511.namprd12.prod.outlook.com
 ([fe80::b06:fe0d:ab3:6983]) by BY5PR12MB5511.namprd12.prod.outlook.com
 ([fe80::b06:fe0d:ab3:6983%6]) with mapi id 15.21.0709.014; Sun, 13 Dec 2026
 09:07:35 +0000
From: Theodore Winterbottom <TheodoreWinterbottom20661@outlook.com>
To: "linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>
CC: "linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>,
	"rafael@kernel.org" <rafael@kernel.org>, "lenb@kernel.org" <lenb@kernel.org>,
	"mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>,
	"andy@kernel.org" <andy@kernel.org>
Subject: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506MJ
 (Meteor Lake), two pending GPIO SCI sources
Thread-Topic: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506MJ
 (Meteor Lake), two pending GPIO SCI sources
Thread-Index: AQHdiuEUrAAL7KJVU0K78Yikmplfsw==
Date: Sun, 13 Dec 2026 09:07:35 +0000
Message-ID:
 <BY5PR12MB5511DCDA81590EB57E7F9F40F9512@BY5PR12MB5511.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY5PR12MB5511:EE_|DS2PR12MB9710:EE_
x-ms-office365-filtering-correlation-id: 9d77f81f-c91a-4a07-fbd4-08df58f8872b
x-microsoft-antispam:
 BCL:0;ARA:14566002|15030799006|24021099003|41001999006|15080799012|39105399006|8060799015|8062599012|20031999006|31061999003|19110799012|4140399003|25010399006|56899033|3412199025|440099028|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?Windows-1252?Q?EmzlVooSxiT7+39qcY3h/W2Xp9gnxN2nFK78PG6siVga5jo3jVtXAxpt?=
 =?Windows-1252?Q?6xtureOkzowfPkfKtpw8OeRNsmDTp6STD0tSKMh9svS2olqcHvziEJqp?=
 =?Windows-1252?Q?LsO1q/j+0xxqGEuNWBuUOh1cy/c73rV4phLBG9kfrUxfS0WdZUEWsGPC?=
 =?Windows-1252?Q?/4v/ULEOS1LsAEkwJVWuUckWbSgKPcS4D+Rti/VDqZVeSnm3A1sZc6ie?=
 =?Windows-1252?Q?dRXxElG0zzb9nxJb1fbmkW468FEkeoBofKeDnp2KD6VGBfHJ5Bv7dW+t?=
 =?Windows-1252?Q?P86hwZf0rw9+IWid8LYk4zPh3p9M7pJFFvoijb375EoAb+d/ni3e1Von?=
 =?Windows-1252?Q?v5mgty5QhNhw3kUe9D67r6249UM2SAZyzd4C8vm6iSswtJe4CZ337ySi?=
 =?Windows-1252?Q?mY8124YapIUZZXTPUkMYZCdJBBuUyuVhTE7MP1Hn8npbrDQ639qDgKck?=
 =?Windows-1252?Q?IgGPi7VfY0pLtWsQQ4LtxBFoqfCAhpL5HTDw0HlQEPkRo7T3+EXObWoK?=
 =?Windows-1252?Q?gj2eSWXXvOSAvtkrjF9/QmudiFYG5/R7rGV2UoyICw67vkbsLHGdEoUP?=
 =?Windows-1252?Q?7GYPgu36MuaU8n4QcxaZbBHOhajsJCM91DoSK5uRj9HFA9D50Ah55TMg?=
 =?Windows-1252?Q?tU4ITq/Xw/aaSrQLgkP/ha5gtjQzhccnKKTT3T/2kJ0dr8lgcnv8y6Nb?=
 =?Windows-1252?Q?67OGd/BRDWrHC60Du0HnS0ODQcKjTo8lDeqofV0wwSkIZxw9A/90/+Qa?=
 =?Windows-1252?Q?rDkcADQLNBBfSaXNMRJlgfNqkA7lpS3yS7E849YGHtaYD3TlxrW2+tKM?=
 =?Windows-1252?Q?iZ8HWPKCsGGEM07yYGN5+w9SSfqUPwgN96okuXtgLMdTI0UwPw7UwTyy?=
 =?Windows-1252?Q?U0w+hlWoyQlYOQxPEWniQ9tuBMuYt2SLXzAEweKjX0sg42bBQwKbowQB?=
 =?Windows-1252?Q?0VtbrlObnZvFoFgBnJsJNxveDAQpebForBM51LiiY16rCD1x/A3qTdSA?=
 =?Windows-1252?Q?sjI7PIwD1oMEVv4mI7OpJPK1nkVntSTfeNQ8GwbdtfxKtDT5QFrwd9J9?=
 =?Windows-1252?Q?A+8VPSwKkdQzsqQRUu48Ym95XvezOkNuHW7XG4OJKDLnwK4KpapsEG4q?=
 =?Windows-1252?Q?Pno=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?dFqdskrC8LvWJDHwv+PKunEFwm25MSEeo9fgRvtSpYIb3k/d861swflA?=
 =?Windows-1252?Q?V4SJZrr3hob02DpVtjJvidCt85sd2NsLJIgZUHoGcOMjUgMSA6kxiJ8/?=
 =?Windows-1252?Q?AKytEFNjYLNcbvhxw2OsLCtAOywqQiW/xfvQnzE+JYRVavbjpM6yEAT0?=
 =?Windows-1252?Q?kNLUFsUbTFW5cVob0ISMAjYJq9Rsr9aw43fi5UuT7sfqigE2k7+4pn11?=
 =?Windows-1252?Q?hTigxStysi3RkKONojeDGUse+4u0KlSoq1Rtohq288YjiYdNcd4w748W?=
 =?Windows-1252?Q?P3y9+iVAv5ghSOmlhnIpViqftlREWiOVfvt9VthNqMhV0m1dAQfK7SMz?=
 =?Windows-1252?Q?wg/IsbaY9QFXWaujkZVDawnuJmMIp+LqL082uvgGzCatKgrhhI7HcI0F?=
 =?Windows-1252?Q?KHnT7EoZOj3E02wumlbGuaeTeVgowa2zlDVG+EGqZ3Jtn0uhv5d7ckoe?=
 =?Windows-1252?Q?psn9g+MMtPG/G3TKjRdx+Gxq+WzZAaYFYfdBRmhmMatVpH4WcDljgGqM?=
 =?Windows-1252?Q?jt2FqRUH9LDPs0FiQiWD7Wb2DxI7iY7BPN1b14wPc863keqbZ5U5tqsw?=
 =?Windows-1252?Q?uA2D33eRzO/SPXbX2e0zK9JBLVd505k1Wbv7/gW/4Wilv9PDt5oO3ICj?=
 =?Windows-1252?Q?6TFzlzALCRudDrEgJ1XMK6ylZUA/RpSef2JHuKx7EuL8i2fUUn5t91GT?=
 =?Windows-1252?Q?Hb/FVaAPSDfG8mMssmPPnoEoc2b23iaqehLwhqfvf71eR9cF9TJVccvu?=
 =?Windows-1252?Q?UKXpK6MevnCmklQ7S5TswvtLjAj7VuulmE2E+Slnal1fOvydl1pFwmfK?=
 =?Windows-1252?Q?/9i4tjvP6esg77ReoU8iArUjTzQcybCgt+gZDYPAX09XhXcxjaozzzxC?=
 =?Windows-1252?Q?dbnKEcGpboqcwxclM1BKrELlkijsP0s1l2K6fzrjEaiFNYyN4wnwk4g+?=
 =?Windows-1252?Q?n7ypnI/Jb0TRKQSPxu4jNwnRxCNT9Uii9nMpVAkKJqO/q7+jvrnNxPgz?=
 =?Windows-1252?Q?zx+Jy5p9w28+j03bJ485WPZR1ZpYQQpLFnhNGwDm4NPUyWDHZX1pDIob?=
 =?Windows-1252?Q?3G06tC+Qn46rGsaJ/fZzLyQt8X56IhQzUkEPO3hjf1cPXqktW/SULqDn?=
 =?Windows-1252?Q?eDxgB9/vaP+RKBqOTtqZaMwxXomPtjTr5ijWIYz872q8+KqPYtUk30sl?=
 =?Windows-1252?Q?1USJQeiIbxlnxEiDAX5xRYvLyER6Ks3gjZQW55Dr9+4N2Sh8xvtrWKPM?=
 =?Windows-1252?Q?cfhLoCP1pjI/cLgDn2RwovqnEYDaiNNXBtrLEpUQIaMhm1mrdre5B528?=
 =?Windows-1252?Q?As+nz2Oq5MCRVYUg6L1rCR8fRxmSw/QuhAioSQ6nflg17K2Z3TmyvI4D?=
 =?Windows-1252?Q?zaEdFl65G1rKPpLPlioOdiNXksZfb8svko8S+5TnczNnTpfBmkLJmpQZ?=
 =?Windows-1252?Q?ZLuWbmgmbnRkYbpTE6DZ7ryZEcNiALfhR1xG6eGFMPaorypXVCbImx0i?=
 =?Windows-1252?Q?Mfq1yWfszDvq/8m3hByHq2d7xq2Gfg=3D=3D?=
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY5PR12MB5511.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d77f81f-c91a-4a07-fbd4-08df58f8872b
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 09:07:35.1951
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9710

Hello,=0A=
I am investigating a persistent ACPI GPE 0x6F interrupt storm on an ASUS Vi=
vobook Pro 15 N6506MJ. I have narrowed the issue down to two pending and en=
abled GPIO events that the firmware's routing logic maps to GPE 0x6F.=0A=
I would appreciate assistance from the ACPI and Intel pinctrl maintainers i=
n determining the underlying cause and whether a safe kernel-level workarou=
nd is feasible.=0A=
SYSTEM INFORMATION=0A=
System: ASUS Vivobook Pro 15 N6506MJ_Q543MJ=0A=
CPU: Intel Core Ultra 9 185H (Meteor Lake-H)=0A=
BIOS: N6506MJ.313 (also reproduced on .308)=0A=
Distribution: openSUSE Tumbleweed=0A=
Kernel: 7.3.8-1-default=0A=
GPIO controller: INTC1083:00=0A=
Driver: meteorlake-pinctrl=0A=
PROBLEM AND REPRODUCTION=0A=
During otherwise idle operation, GPE 0x6F typically generates approximately=
 2,600=962,720 interrupts per second.=0A=
The issue occurs on both AC and battery power and survives cold shutdowns, =
a BIOS update, and an embedded controller reset.=0A=
Reproduction:=0A=
cat /sys/firmware/acpi/interrupts/gpe6F=0A=
sleep 5=0A=
cat /sys/firmware/acpi/interrupts/gpe6F=0A=
Most recent results, following an EC reset:=0A=
51732 =A0 =A0 STS enabled =A0 =A0 =A0unmasked=0A=
65318 =A0EN STS enabled =A0 =A0 =A0unmasked=0A=
This corresponds to 2,717.2 interrupts per second.=0A=
The interrupt storm was present before loading either of my experimental di=
agnostic modules.=0A=
POWER AND IDLE STATE IMPACT=0A=
Temporarily masking GPE 0x6F stops the interrupt storm and substantially im=
proves idle power consumption.=0A=
Comparative turbostat measurements:=0A=
Normal operation:=0A=
CPU package power: 10.215 W=0A=
CPU busy: 5.75%=0A=
Package C2 residency: 0%=0A=
GPE 0x6F temporarily masked:=0A=
CPU package power: 7.605 W=0A=
CPU busy: 1.12%=0A=
Package C2 residency: 52.36%=0A=
Battery discharge measurements also decreased from approximately 17.30 W to=
 11.62 W, although these sequential measurements were not fully controlled =
for other variables.=0A=
With the display disabled and GPE 0x6F temporarily masked, package power av=
eraged approximately 4.77 W, with approximately 93.6% package C2 residency.=
=0A=
Package C6 and deeper idle states remained unavailable, suggesting there ma=
y be additional platform power-management constraints.=0A=
The GPE was unmasked after testing.=0A=
ACPI HANDLER ANALYSIS=0A=
I disassembled and compared ACPI tables from BIOS versions 308 and 313.=0A=
The relevant methods were unchanged between both firmware versions.=0A=
DSDT:=0A=
Method (_L6F, 0, NotSerialized)=0A=
{=0A=
 =A0 =A0ADBG ("L6F Event")=0A=
 =A0 =A0If (CondRefOf (\_GPE.AL6F))=0A=
 =A0 =A0{=0A=
 =A0 =A0 =A0 =A0AL6F ()=0A=
 =A0 =A0}=0A=
 =A0 =A0SL6F ()=0A=
}=0A=
SSDT15:=0A=
Method (AL6F, 0, NotSerialized)=0A=
{=0A=
 =A0 =A0ADBG ("AL6F Start")=0A=
 =A0 =A0ADBG ("AL6F End")=0A=
}=0A=
SSDT22:=0A=
Method (SL6F, 0, NotSerialized)=0A=
{=0A=
 =A0 =A0If ((PGRT =3D=3D One)){}=0A=
}=0A=
I could not identify explicit GPIO event acknowledgement or servicing logic=
 in these handlers.=0A=
The firmware also contains GPIO helper methods, including GGPE, CAGS, IGPI,=
 GADR, and GNMB.=0A=
The CAGS and IGPI implementations helped identify the GPIO GPE status and e=
nable register layout.=0A=
LIVE GPIO REGISTER INVESTIGATION=0A=
I developed a small, out-of-tree diagnostic kernel module to inspect the GP=
IO GPE status and enable registers without explicitly writing to the hardwa=
re.=0A=
The module verifies the DMI model, BIOS version, bound driver, and MMIO res=
ource layout before accessing registers.=0A=
The GPIO controller has five 64 KiB MMIO resources beginning at:=0A=
0xe0d10000=0A=
0xe0d20000=0A=
0xe0d30000=0A=
0xe0d40000=0A=
0xe0d50000=0A=
The module samples nine documented GPIO groups.=0A=
Repeated results:=0A=
Group =A0 Status =A0 =A0Enable =A0 =A0Pending=0A=
GPP_V =A0 00000000 =A000000000 =A000000000=0A=
GPP_C =A0 00000000 =A000010000 =A000000000=0A=
GPP_A =A0 00001000 =A000000000 =A000000000=0A=
GPP_E =A0 00000000 =A000000000 =A000000000=0A=
GPP_H =A0 00000000 =A000001040 =A000000000=0A=
GPP_F =A0 00000000 =A000000000 =A000000000=0A=
GPP_S =A0 00000000 =A000000000 =A000000000=0A=
GPP_B =A0 00100000 =A000100000 =A000100000=0A=
GPP_D =A0 00800000 =A000c00000 =A000800000=0A=
Pending is calculated as status AND enable, restricted to the sampled group=
's valid bits.=0A=
The two persistent candidates are:=0A=
GPP_B_20:=0A=
Firmware GPIO identifier: 0x1014=0A=
Community MMIO base: 0xe0d50000=0A=
GPE status offset: 0x230=0A=
GPE enable offset: 0x250=0A=
Bit: 20=0A=
GPP_D_23:=0A=
Firmware GPIO identifier: 0x1097=0A=
Community MMIO base: 0xe0d50000=0A=
GPE status offset: 0x234=0A=
GPE enable offset: 0x254=0A=
Bit: 23=0A=
Alternate pad name: BPKI3C_SCL=0A=
Both pads were observed with PADCFG0 =3D 0x80080102, consistent with level-=
triggered SCI routing.=0A=
These measurements were reproduced across multiple diagnostic runs, includi=
ng following the EC reset.=0A=
FIRMWARE ROUTING VERIFICATION=0A=
A second version of the diagnostic module retrieved the following live ACPI=
 field values:=0A=
GEI0 =3D 0x05=0A=
GED0 =3D 0x00=0A=
GEI1 =3D 0x03=0A=
GED1 =3D 0x00=0A=
GEI2 =3D 0x02=0A=
GED2 =3D 0x00=0A=
Reimplementing the firmware's GGPE routing calculation using these values p=
roduced:=0A=
GPP_B_20 -> 0x6f=0A=
GPP_D_23 -> 0x6f=0A=
This suggests that both pending GPIO events are routed to the shared Tier 2=
 SCI GPE.=0A=
I have not independently cleared or disabled either GPIO event, so their in=
dividual causal contributions have not been experimentally isolated.=0A=
ADDITIONAL TROUBLESHOOTING=0A=
BIOS update from 308 to 313 did not resolve the issue.=0A=
Cold shutdown and EC reset did not resolve the issue.=0A=
Temporarily blocking Wi-Fi and Bluetooth did not materially affect the inte=
rrupt rate.=0A=
AC/battery transitions did not consistently affect the interrupt rate.=0A=
NVIDIA runtime suspension was verified.=0A=
No explicit references to the two encoded GPIO identifiers were found in th=
e disassembled AML.=0A=
Searches for corresponding Linux GPIO controller offsets and ACPI _AEI decl=
arations yielded no matches.=0A=
CURRENT HYPOTHESIS=0A=
My leading hypothesis is that firmware-configured GPIO SCI events remain pe=
nding without corresponding servicing or acknowledgement logic in the GPE 0=
x6F handler.=0A=
An alternative possibility is incorrect GPIO trigger configuration or initi=
alization.=0A=
I do not have access to the motherboard schematic or firmware source, so th=
e physical functions of the two GPIO signals remain unknown.=0A=
I have deliberately avoided writing to GPIO interrupt status, enable, or co=
nfiguration registers.=0A=
QUESTIONS FOR THE MAINTAINERS=0A=
Does this interpretation of the GPIO GPE registers and shared SCI routing a=
ppear correct?=0A=
Is there an existing mechanism for handling unserviced Tier 2 GPIO SCI even=
ts on Meteor Lake?=0A=
Are there additional registers or kernel interfaces that would help disting=
uish the individual causes?=0A=
Is there a safe diagnostic procedure for isolating these sources without in=
terfering with firmware-owned GPIO functions?=0A=
Would a DMI-specific kernel quirk be appropriate if ASUS confirms incorrect=
 firmware configuration?=0A=
Are there existing reports or patches involving similar GPE storms?=0A=
LIMITATIONS AND SUPPORTING MATERIALS=0A=
The diagnostic modules are unsigned and out-of-tree, so loading them taints=
 the running kernel. The system also uses the proprietary NVIDIA driver.=0A=
The interrupt storm predates the diagnostic module, but I have not yet repr=
oduced the issue on a clean, untainted upstream kernel.=0A=
The diagnostic modules were developed with AI assistance, and I would welco=
me independent review of their register mappings and routing calculations.=
=0A=
I can provide:=0A=
Diagnostic module source code.=0A=
Complete diagnostic output.=0A=
Relevant ACPI method excerpts.=0A=
GPIO register and pad configuration dumps.=0A=
Firmware GPIO descriptor tables.=0A=
Comparative turbostat measurements.=0A=
Additional logs or tests requested by maintainers.=0A=
I have also submitted a detailed report to ASUS requesting escalation to th=
eir firmware engineering team.=0A=
I am willing to test proposed fixes, collect additional diagnostics, or rep=
roduce the issue on an upstream kernel.=0A=
Thank you for your assistance.=0A=
Regards,=0A=
Theodore Winterbottom=0A=
