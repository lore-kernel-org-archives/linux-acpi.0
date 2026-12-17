Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.89
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540286;
	b=kMgJUE8cw8fMtinh3x7stt2KjUH1AiUESt8zHg2Nd+0v8mU5Cb8+xyWvSsTHtguo6stq
	 /d5cGE1p0vxWW0oXsTWQ+VXZFiuom1BqK5/HP8pIfEyHHI+RQ0leerZ0o9oCXUx0/7PLF
	 6L9iSR4F/UkaPMOtUh6ZJvLt1QVuhOIt+zHzzC7D+LXvyWAcfz0rjMsjidgkDYyrXaq02
	 WbhkwxJocF52FUYnoojHaETwc5MlPDdySSU/XZB9OGquvJnVKXDVUqrVDE2HLe/jJO4h8
	 59kaQSjQeK4htd0lUkOMjS86KU4GlmT4xCrKA6EFzFLl9EVo+Uqvt7dMt4Wgt+Pd79w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540286;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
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
	bh=AgbFAN6VaxyrTdVNRkvpmWUpBdzXdJFZd7NX0rB5Txw=;
	b=TkH5FYvfOqm3ZkAUyuER4M/ylmA+VTrlY3A0mAV5ZqeCos4RUsCO2QETpS0lJMbgOoaI
	 NSA93Tdidfk/bBph9Quwh5RFg2aC39hCZf9c1OZjj9meU1InflMEP2CMfJ9Do/K2zlMtV
	 dxfgvpRhihs6offVDcuK94RvH+JJLVsC0krnRz4CXZfuJZAa1x/zr92X5/cj7jXPGgd1s
	 rHQ1MLkt4qCdN0FoIijUJ6q15cRC8/D9D8PT7ZasDXUtSRodPvGVW2ZsBD0O4oABfHq8a
	 3rC51TGlxd+NAuHoVsVUHyrqLVitoZncYSIaiFEMgBgDcYut5Me/0LutQ1rlJnUEXJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=hi1bE70D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.89
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19011089.outbound.protection.outlook.com [52.103.23.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC11606A31D;
	Thu, 17 Dec 2026 20:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=hi1bE70D
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ppn9eGq8HGx0hGmeK5PS90rgYU7DaOyW3APJXrVvRISmKYt3YjEsyc+U7Plt23GDnO6asgFMVdu0Bl7YAFj1C/GtEI+uDGkrPIdaut3lZhZQArDWe1Y8K9f/Y/Lb4s2ED7UVtpzZ9FbXGAu8RnlCs4I6h7WRzUMGQo6Jee/mnCmKcBw8xTtRa3/znyIswlqBgtvzs+azSo7RJ2e74qvZR3Ysi39CZx1xJ0Z0CW1XJgFeWt5jUVTUwc6Uv933C1UvRq8jVl/mfw0fyXepyNR0Z25YbQ8fJt2fJF7UwSTdBNmK5dmdXAftSQ0PuOpmsOcWBSoFLpUMD7hzXz9qUA9qJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AgbFAN6VaxyrTdVNRkvpmWUpBdzXdJFZd7NX0rB5Txw=;
 b=BuZTwCWfuiJulArHcJTNI3oc4IT77qhOwhg39xalLWoQyniWn4HwF1uIQqsRYwDfjwEDLwM2LVsMPs2DRJOeKNXJ3uRxd5nvNDed0PKZE2ycQioTGs/tTm6Pvt20Awol00UnTs9FkokIcAKA+IkbmFUFP5iOdxP7BtKJfA11105KdsV/iCfsxC7rVNa6FSwsIs5dd2/4BvE39h2/3cr6LYqEB/p2uWOndN4BCLyBHCDi3gAVR/+Jp/uA/xV8Tg2uINgvRpt3BBC2+7ML63SWh+SX6Ax9iKOzqf9H0UFWIzb/qM369QSyqsdsTjI1UV5V8bZUph99LKD0OFzSMqnzTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AgbFAN6VaxyrTdVNRkvpmWUpBdzXdJFZd7NX0rB5Txw=;
 b=hi1bE70D2Z9WG9SNMusQMVRggR17w6Tnd1Ymj067Iju1BJR+MsqyeGf+QlQBC2FsMcnY034/FWLiOTZJQhrVyQej8adSX5DzuFodvnwKgyOk3ev/avWsFlJyVtbmSevFtvD8qZIDAi6PvkDbivLDK77a2s4CmV4ihToJ0qoD8qQ4fVVOeig2ygRiR07Gk0HEZZsK7WK7q0XFCl6lxIeT309VTi869wCSQqRVOsKioRqZKx6jdLHVVK0ikj+oLkrq52/LDjdbDy9q9n02diVFGLsdh/EQyUH/vZcYoTa9RH8FSHf2ocRDWa4ulRYYX0i/pz0vuitETpE4zVoJHzcsog==
Received: from BY5PR12MB5511.namprd12.prod.outlook.com (2603:10b6:a03:1d8::13)
 by CH4PR12MB540976.namprd12.prod.outlook.com (2603:10b6:610:51e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 20:44:43 +0000
Received: from BY5PR12MB5511.namprd12.prod.outlook.com
 ([fe80::b06:fe0d:ab3:6983]) by BY5PR12MB5511.namprd12.prod.outlook.com
 ([fe80::b06:fe0d:ab3:6983%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 20:44:42 +0000
From: Theodore Winterbottom <TheodoreWinterbottom20661@outlook.com>
To: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>, Andy Shevchenko
	<andriy.shevchenko@intel.com>
CC: Andy Shevchenko <andy.shevchenko@gmail.com>, "linux-acpi@vger.kernel.org"
	<linux-acpi@vger.kernel.org>, "linux-gpio@vger.kernel.org"
	<linux-gpio@vger.kernel.org>, "rafael@kernel.org" <rafael@kernel.org>,
	"lenb@kernel.org" <lenb@kernel.org>, "mika.westerberg@linux.intel.com"
	<mika.westerberg@linux.intel.com>, "andy@kernel.org" <andy@kernel.org>
Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506MJ
 (Meteor Lake), two pending GPIO SCI sources
Thread-Topic: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506MJ
 (Meteor Lake), two pending GPIO SCI sources
Thread-Index:
 AQHdiuEUrAAL7KJVU0K78Yikmplfs7dbB0iAgAABRICAAUhHHoAAJPWAgAAmB+KAAVTITYADp/qAgAAgTqs=
Date: Thu, 17 Dec 2026 20:44:42 +0000
Message-ID:
 <BY5PR12MB5511761EB0252A5BE1F41448F95D2@BY5PR12MB5511.namprd12.prod.outlook.com>
References:
 <BY5PR12MB5511DCDA81590EB57E7F9F40F9512@BY5PR12MB5511.namprd12.prod.outlook.com>
				 <ax6sDfTWg6xmFj29@ashevche-desk.local>
				 <CAHp75VdUwPzTNmL7_+7JxZzuMi1WS+0RcPti0Yjm9eg75aHr7Q@mail.gmail.com>
				 <BY5PR12MB551130360898CD468C689067F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
				 <ax_ff6gjLQy88GgA@ashevche-desk.local>
				 <BY5PR12MB55111AE82D3AA69EB7ACBA72F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
				 <BY5PR12MB5511B1195A42117233A2CBAEF95F2@BY5PR12MB5511.namprd12.prod.outlook.com>
 <665a283a5516217a16ece64849aa05908e276d12.camel@linux.intel.com>
In-Reply-To: <665a283a5516217a16ece64849aa05908e276d12.camel@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY5PR12MB5511:EE_|CH4PR12MB540976:EE_
x-ms-office365-filtering-correlation-id: cbeb106c-353c-47b0-9882-08df5c7e93e5
x-microsoft-antispam:
 BCL:0;ARA:14566002|31061999003|19110799012|8060799015|8062599012|12121999013|15080799012|15030799006|24021099003|51005399006|25010399006|56899033|440099028|4302099013|3412199025|102099032|1602099012|40105399003|10035399007;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?dAcwHeCLoJby7NsGRD8MyjKP9HpUJPBHYRXyc31cUBjJKtfDyxDyQkP2MGBW?=
 =?us-ascii?Q?Xk+BfcYY7FE3aCRPGHEhteWqHjhCvX2sdHQTpyOFvuVPO5mehh/tJ0xVqC5J?=
 =?us-ascii?Q?jDHhbUKCTzB/ovPFHBENnZzH0n2kpEuHFrj8xAqg2SS7QeBEKSJqfKgNUrcK?=
 =?us-ascii?Q?otCbk0fw71n4uxnmH8kG9s7VnFtYl4AP1tbRZzBzJ8tnKcga08Y46SszEqA9?=
 =?us-ascii?Q?cGptfhNBLcWvA7C0yMSaAAQoKZajKKzS/sBz6Nrkn4Z6P/pbJcr1/ZlizKIn?=
 =?us-ascii?Q?hDJWSJXtdaNG7wCPIFd5vzdo3Si7kDLOWeuBc7ai2swNi8SKHhvmrBaT33r/?=
 =?us-ascii?Q?0Uxc0XAnR+VySEL23phJOaQHG29daVdW8HFap0pe0kT9yvJl3gQGNMl3Sr+R?=
 =?us-ascii?Q?+Ih/Rs74f0isA3lzgV3qj0bLu+2fQxN+Qd/PgTHdcNiU69POmfdHVtNqXLDt?=
 =?us-ascii?Q?1CznGzudaPCLvmF8toO7zUbPN6IOCSac5fCr/b0cRoCXq9IFWtRlljtbHycB?=
 =?us-ascii?Q?/1Tw1TD9XmyRZuNj7U4uNKZA+/YL8SQuXs7g0W/ijIcHa+jr1zgtgiE4Is4a?=
 =?us-ascii?Q?mF661ywEn1W0DEXgB1XVFtx7+2D4xW/xYRDsRYddfMEq/En282zt2Vq3ErV9?=
 =?us-ascii?Q?s7Fxan1YgCmeSAKnhC37YI7ytyX85nHpYcWaFZrbbGd08RRT8sm3wThRS+Q0?=
 =?us-ascii?Q?3YbPTDkMXpuiaJqPedfT+pnw1hPeknKsQmNj01uz7j4eOOhCn+fzCZBpkmOW?=
 =?us-ascii?Q?mEoLUVO1VDdsi/4jkImQVjlzg6YSVlY9uZD2M+h74CXWGlJa0jKzHY/movT+?=
 =?us-ascii?Q?gHqzwCrR9yGGc3NiZlVf54BpCxyznInAAfazWZ+n7W/dolLVNx9vEH53GN8K?=
 =?us-ascii?Q?yZPM6byz6lohBVzySRAZ++ielmEF78r/qEpd6x+WrCz6Qf//4DrTdAtAQibb?=
 =?us-ascii?Q?4Zo9jtYqrbl03c3iDL9jK3fankypYsDDIXiDyOB1yfS4rmcwKcLfCkLEfV5D?=
 =?us-ascii?Q?zLVhWE7xGC/8HKulWfaqF9UXrO4y6MiaASRJM4yHZaFWf4A=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?ErzA1HNA3Htmej6f2a0hD4TxQ9p2CKK5x/vgy8gQqCZhCsRZe0JCwevsQYlm?=
 =?us-ascii?Q?5WkqpnMHulF6r9uJjwLYbG3owjTBR6Y0iOYYZQepTwVwf6GFcQ3FbavhYCcf?=
 =?us-ascii?Q?t8ux8my46lQbKi3v1UsMk7AZIDlNepBQoeMIvDZsVvZRAsHIJLfcvFu7Ob8u?=
 =?us-ascii?Q?0x2WNkPKrwvMCS+TpmGLRYS7N0lA7D7HGjlyrRZcQ48HhesdQvpn5j8pEkBP?=
 =?us-ascii?Q?KQIhaW9wZFTxS2BkSQaODBAygN5+Y9iJaRbX89TR/YZUEI01UB34DF6iK5cP?=
 =?us-ascii?Q?7ZxUcEPT1IaftG+WsC+ANoLDm9etyw+gyM224WOiTWzC0nmTH9Z9W3g+u5WH?=
 =?us-ascii?Q?WAatmzdRgDbEVtfBm3HXfMGwnjv3AvIMpDTq2QrB5BDL1A/YIbRC1aRcGRkX?=
 =?us-ascii?Q?uaIV8uGAT633Plsft+0mW2sSc0KS0sOt5WebfrevKgQ3j8cqOvzgA4Th0ZW8?=
 =?us-ascii?Q?r/KU35C7lBI+SkQXvQOR6h+pvoBJHxDLbOr0bM2y3K+o9UTw86EPIylc1Arq?=
 =?us-ascii?Q?B6yXjfjG5Si8ff+lbEG0yl747RJ30FjI5hNv06cUzDWvfFhd7wTkNbvoFAeY?=
 =?us-ascii?Q?uWRgb12vfUR9zO3rWTrA4WwbZG6Mbnwlx9hKut20f/l1aBd6n9UTZAO4naIO?=
 =?us-ascii?Q?BYx6ykfKlco7OFBm2BMvHqBzhCpOuOFljqp6hm4JAr03fYUHlG51D1VwRXGp?=
 =?us-ascii?Q?uL9VKxQC7ce1sWiAQcPYxYyhnV65WLaQ+xDVkCMgpppfhQXoIzpuy9RAVwH0?=
 =?us-ascii?Q?e9oQ0Z6tod1/l23C7we0ST+UDfQgUeII0o4kDK24GGfoPQKK3H9iHD2omqQ5?=
 =?us-ascii?Q?pbSEhjDHWBE2z7F38nn8GOJNv3nPgls8qSPdQmQDEk9wezHAeth1FYR6Hei0?=
 =?us-ascii?Q?R6P4uZ/x1+L/Kp4rLRaXudBcBWidDGPZGQzZqGaQhQWqMB01YTQ+LvvoeN+Q?=
 =?us-ascii?Q?Ck4Vx4ZGTrheQUOk6FY3HXGF4SPFo2Goz6rTCcvnURzr8a9T0wlEx/rLNyEB?=
 =?us-ascii?Q?YYgZO0rO4HNzlig6wd1hpf5x2dZTWCdtgiqXVtP46jEDl1nE2Kk2cfYQfSJX?=
 =?us-ascii?Q?6ndKPE/i21pxX/NIb5F9ZKk/6TEzXhDfiIWPxtWlHZMPhSVi/8bwnWDfQNcu?=
 =?us-ascii?Q?Fre3uE2+A1FEqsT5X3xnIQ8JT+m7986dM1AnB7xUZVxWBkO29JNLh2jaXekT?=
 =?us-ascii?Q?v/TtbdUr+GyoO7o3uilYFLL1jQ1gKZqX6YjxZMMzYrHlOi7xqBeOkaVl2uvE?=
 =?us-ascii?Q?CNyTB9RDbmdq+JayY/j91ireFwElXLjdJTDnvW/1oiZ43bv80Pcr0nty9svZ?=
 =?us-ascii?Q?+Hpt9A2TN3VJGC+xJNNUlvCbmCGYbc5aXQPTqvP4C5UdYLg+XdvCCxgxhVG3?=
 =?us-ascii?Q?B3l4kf441y3Dxh1jTAw5mXrdhMLHPAvTKxSe3iuerI/Onn7eoA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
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
X-MS-Exchange-CrossTenant-Network-Message-Id: cbeb106c-353c-47b0-9882-08df5c7e93e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 20:44:42.6289
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB540976

Hi Alan,

Thank you for reviewing the findings and providing your interpretation.

Your explanation regarding the underlying GPIO sources remaining pending wh=
ile the aggregate GPE status is cleared is consistent with my experimental =
observations.

I have uploaded the requested ACPI dump to the openSUSE Bugzilla report:

https://bugzilla.suse.com/show_bug.cgi?id=3D1295382

The dump contains 48 tables, including the DSDT and all 25 collected SSDTs.=
 Only the MSDM table was excluded for privacy. All applicable table checksu=
ms have been verified.

ASUS Executive Care has also agreed to consult its R&D team regarding the p=
hysical GPIO assignments and intended firmware configuration. I have submit=
ted the relevant technical questions.

Thank you for pointing me toward NVIDIA issue #905. I would be happy to tes=
t any relevant patches or perform additional diagnostics following your rev=
iew of the ACPI tables.

Best regards,
Theodore Winterbottom

________________________________________
From: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
Sent: Thursday, December 17, 2026 13:48
To: Theodore Winterbottom; Andy Shevchenko
Cc: Andy Shevchenko; linux-acpi@vger.kernel.org; linux-gpio@vger.kernel.org=
; rafael@kernel.org; lenb@kernel.org; mika.westerberg@linux.intel.com; andy=
@kernel.org
Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506M=
J (Meteor Lake), two pending GPIO SCI sources

Hi Theodore,

Thank you for the extensive report, this really helps in diagnosing
issues.

Based on your evidence, it looks like wrong firmware configuration, at
least for Linux. The GPP_B_20, GPP_D_23 pads are always pending and
look like they belong in tier-2 GPEs, so they end up triggering SCI
once the 0x6F GPE is enabled but firmware offers essentially empty
control method (_L06F). This causes interrupt storm because pads are
not really serviced and OS only clears the 'aggregate' GPE status.

The runtime-suspend of RP12 only triggers this storm because kernel
enables specified 0x6F GPE during transition.

This begs the question if 0x6F GPE should be enabled at all, or is the
proper control method missing. Checking Windows behavior would give us
another perspective, although I'm inclined to think its not an issue
there.

Also I found related issue but on Lenovo laptops. Might be worth a
look:
https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905

Regardless of the cause, I would like to look into ACPI tables. Can you
provide full ACPI dump?


On Tue, 2026-12-15 at 10:59 +0000, Theodore Winterbottom wrote:
> Hi Andy and Alan,
>
> I have some additional experimental results to share following Andy's
> suggestions.

[...]

>
> **5. Questions and further investigation**
>
> Alan, I would particularly appreciate your perspective on the
> following:
>
> - What would be the preferred method of directly identifying the GPE
> responsible for the non-EC ACPI wakeup during s2idle?

Usually checking /sys/firmware/acpi/interrupts is enough. But I think
your test already proves its 0x6F. If I understand correctly, disabling
RP12 wakeup makes 0x6F GPE EN bit not set during suspend which prevents
instant resume, regardless of pads config.

> - Could the shared GPE mapping between GPP_B_20, GPP_D_22 and
> GPP_D_23 explain why enabling RP12 system wakeup results in immediate
> resume?

yes as above

> - Given that selectively disabling the GPE routing of GPP_B_20 and
> GPP_D_23 eliminates the runtime interrupt storm while retaining
> GPP_D_22, would a platform-specific workaround be appropriate, or
> should this be handled differently?

I would check with ASUS folks first. And check behavior on Windows.

> - Are there additional ACPI or PMC diagnostics that would help
> distinguish the remaining S0ix failure from the GPE-related problems?

The S0ix issue you mention is unrelated IMO. I would investigate it
separately.

[...]
>

Thanks,
Alan
