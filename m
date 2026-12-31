Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798703837;
	b=D2A8aV7Sx5QTNSeVgwH0E/xQDqFp+XLKfrUqefpZbAJznfDUrBjAqx32CLzkEWF8XZtv
	 vU02KLDYMMAeLrI7J+OWHgOfP36d1nYks1NGLpqiUrzOGAoy8YevupUycsx0GWOkzvSw+
	 YsMxxP4z3Rwjv6WfohtBUb+x2+8PCw3L35NOaCPyNlBknsCwTI1yePuzD8ZqD0BBgSASq
	 cPv8oPALOWnl/FXILtvuifg6TO3Rt5pp16Q2BzuY/79OMNr2GSuCK4jqNYG4cMlmpysDY
	 4scx+jzUgNoWBKzGm+Lx24TrJXL9uNvYuhEWt5WryKv9qovqSKbT1Avb80pIYlbu5rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703837;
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
	bh=ID2ICcqjr1Jb0cmdkAeTn+jXBrOb6w2N9j16o0HdAz4=;
	b=4ConLAaIo8HVvuCqhkV1ImwOPcWqSWjvFPL2hS3T8Xv3M8fH7mB9RsAVbDvzu9/F9CRM
	 HF7GEQfCKXm7MFbaqfkgNYbPkVaYGxt2WDYDkyp110KgVSJK7qi7hcYRYnPic8NC9VtEQ
	 c9Wi9ZgwIAWZZgB+xfK3pC19A0uTKZi0NrNrBpM02rNofdLy+NjYURunt3Ic11aD9Si+Z
	 hao8tJCMBhtn3RcNsZAHMhCX8SMrzcIPJ/IoJakaF6/hE+1KbtdIRdR7ipEx+x4gM9pf5
	 Vfbs2I8UH9D4mE7r6VkwLDV8zbXRmVq1UQMM/5T3eCur+w0/gTveMbRelN0yv33uySQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dGm4iCWn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.49
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azolkn19012049.outbound.protection.outlook.com [52.103.10.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B63B606A31F;
	Thu, 31 Dec 2026 07:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B63B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dGm4iCWn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M0zXMlOoMwgkYM+4cF1EHIy97z3poubxAXFEJv1pD+zIfzCfkjM0G2TeM1J3reCQ36DF2SbJpph8spn79WDUX4bguXyQZB25B9yQZL0vf2pz6BDMMm34IEB/9T9e0QSGk1bZMTGrNWf+z+PObogsW8Pq6JHaw6Is5rBmeJdl4wCMJo/8A99D4uvHYPIsssJWmcwpdJEyxcM14nJidNzFcHgIZm56sqG61fe1cKm+VzZV3zskXvmtVBvHKouPMiLF0ybN0ErBTaCoeA9Ry+4/uIzdAxNerJmijcdMS09aG+YRGpHISuulL3bYzuA4jQrcF+qVDsBruSE95T66ZCWhcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ID2ICcqjr1Jb0cmdkAeTn+jXBrOb6w2N9j16o0HdAz4=;
 b=zPEi+iWEu4E7I8zHvsEY1I3bgt7qAue2ZjU34PrT/hoS3ga653XTMcoF9yBvNFwYksReIFnMqHz6SCg0Lh1Ya2v+mE/clEdSlBGbOdEMJWlANtl5eLVCJEep4XXdmyNk7h7zoFvd3tdUfoNuVNXG1Z610+3FCFasubGODyVOT3eGp7U6cB4JaoQM2JxM+bbtSfCLL1KgAwSZcBrN9mdsNUqIXcpdww8kS/k/iAs1t9ifmxiECD6S5CBFG2XjuTS90MU8ZeSjStVlUI09T/RshcQLJkzzBgpQapWxpPnFb2xRkN6n1q22aID4VploV7KZCxg0A8SXy0nA3z/uu1UO5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ID2ICcqjr1Jb0cmdkAeTn+jXBrOb6w2N9j16o0HdAz4=;
 b=dGm4iCWnVfpnBbyp2KCErPu6UY2YvbiIj6T0vwhIlh4WwhGtF55Ju+bVg8+LwwzKrnkqQSOwMX0erMaw3LKBXAb7NAReXJH9f3X4o2Jj5Hc8goxgEUwBJYGPFSJxJjRgijjOMES2UBoNc4WVuYjLLbE17ggCi1+mrFV2CXoMz2pb+WsXRlfLbaCxZhzn2Un/rBAzH9kbF9iD3otC4VuF1wvVLJGWMSgPuDYcgrZs2l4iOgm4GBoOMF+W/l89Zo8jcG139A73HWSJR2T9uOfnbwdH+RirM7K9GDDWgCkj1WujFkfLYZJiT2v9Y40s/kAxd1W9Q4wquGhAdt0/QwBctA==
Received: from BY5PR12MB5511.namprd12.prod.outlook.com (2603:10b6:a03:1d8::13)
 by LV8PR12MB9182.namprd12.prod.outlook.com (2603:10b6:408:192::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:57:15 +0000
Received: from BY5PR12MB5511.namprd12.prod.outlook.com
 ([fe80::b06:fe0d:ab3:6983]) by BY5PR12MB5511.namprd12.prod.outlook.com
 ([fe80::b06:fe0d:ab3:6983%6]) with mapi id 15.21.0755.013; Thu, 31 Dec 2026
 07:57:15 +0000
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
 AQHdiuEUrAAL7KJVU0K78Yikmplfs7dbB0iAgAABRICAAUhHHoAAJPWAgAAmB+KAAVTITYADp/qAgAAgTquABhD6gIAPGLGP
Date: Thu, 31 Dec 2026 07:57:14 +0000
Message-ID:
 <BY5PR12MB551150E97F5D5FE7DD8887B4F92FA@BY5PR12MB5511.namprd12.prod.outlook.com>
References:
 <BY5PR12MB5511DCDA81590EB57E7F9F40F9512@BY5PR12MB5511.namprd12.prod.outlook.com>
						 <ax6sDfTWg6xmFj29@ashevche-desk.local>
						 <CAHp75VdUwPzTNmL7_+7JxZzuMi1WS+0RcPti0Yjm9eg75aHr7Q@mail.gmail.com>
						 <BY5PR12MB551130360898CD468C689067F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
						 <ax_ff6gjLQy88GgA@ashevche-desk.local>
						 <BY5PR12MB55111AE82D3AA69EB7ACBA72F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
						 <BY5PR12MB5511B1195A42117233A2CBAEF95F2@BY5PR12MB5511.namprd12.prod.outlook.com>
		 <665a283a5516217a16ece64849aa05908e276d12.camel@linux.intel.com>
		 <BY5PR12MB5511761EB0252A5BE1F41448F95D2@BY5PR12MB5511.namprd12.prod.outlook.com>
 <89d15fb1644725ab1fd6d1b1dbe007ec013ae476.camel@linux.intel.com>
In-Reply-To: <89d15fb1644725ab1fd6d1b1dbe007ec013ae476.camel@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY5PR12MB5511:EE_|LV8PR12MB9182:EE_
x-ms-office365-filtering-correlation-id: 227da4c6-11a0-4553-03d1-08df6713af1d
x-microsoft-antispam:
 BCL:0;ARA:14566002|261223233016899003|12121999013|51005399006|19110799012|31061999003|8062599012|8060799015|24021099003|15030799006|15080799012|25010399006|56899033|4302099013|3412199025|440099028|10035399007|102099032|1602099012|40105399003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?bk51bBzpkVt7EjPCKhsCbJX8t6zHXcptTn5iQl7ymlEqAVQEE2Ao4r2aFsye?=
 =?us-ascii?Q?1+IlvTtpr+BrPTl3DDtwpPMxkrqLzglOW5rWJ/7gv6b+mf9WUe50SvyNocIW?=
 =?us-ascii?Q?fEwNte/XI6wYT5c3FuzgHqcmSlYUMGy4sFPeFdtIA+DBq0j4otrEJVWQFZ1R?=
 =?us-ascii?Q?2dqrgqVfnFgFGd3dSVH2MLb9vSLToDEsnUUXr91azKo/aoZsm7FEgYz/J29S?=
 =?us-ascii?Q?amWEsRYlYs3+26ELSyu368GlYUGw271CsvQTVjjYlYzmiQOTLexgYYbquiGT?=
 =?us-ascii?Q?2KiMhFhRPg1M+TeXz13SbuKnboOkumCD8kHPxjMdoq/e9nhX4ytn9dAk42pU?=
 =?us-ascii?Q?swYiJ1kTJJbUWwvIcXpOJhqcpZjb42o9ZjkuljonYBdpEa49Qe0aUbg0sh/j?=
 =?us-ascii?Q?mgwWTsJ+3F0h1Cc+zFvK9wWfCwUGiVQR+OI7Z3STkbYnu0/dUQ9IFUMtg7wX?=
 =?us-ascii?Q?LOeABcPGSspNse8amkGp+nZHdVDjKMLlKmawQer+H/hsN2Efi1sBKBv2AXmf?=
 =?us-ascii?Q?cSPDrCGJAacpKtNIsRCwwBdXSRbKvW025L1O7A08Cq8c6FFNgbialTJEBstC?=
 =?us-ascii?Q?UsYsJYvufxjQSdVijL/MjdXTsb35LzJkggeAh3+yD4y0kE5AlYg3Qh9q/4m8?=
 =?us-ascii?Q?RJTacDBAw9Tn4ynyvF3PWI0/OBqjpKClHOA6PkAp36TNu5cpSCEGxfc18PbL?=
 =?us-ascii?Q?NfSMSmHlVNmc1x0K+bElb8RreBpBourLjXSk6/THSKnrGjAqHRl16fzCMNXF?=
 =?us-ascii?Q?/9VcZcJZRPksFbXRcXv7ugdmDberFxXnyWUaUFvB/MoTbHHTQ8Dx98jKXPxi?=
 =?us-ascii?Q?oslHfbWmLQjZtYQxVQ9Lr611eocZTJcpdULlcGMIItdevHjJBKsb7uAcNve3?=
 =?us-ascii?Q?Xxb/qfhuI1TfjnThhoM7jhZ6oy/jyVTmLZkNT2L2rCPjhkXSxCHgxC8pVdse?=
 =?us-ascii?Q?qrd5oDMBh6XuFTK+c0aYVTdGAAHLtZusWMNtY6HQfuVi4FarjHcTEZVyqkoS?=
 =?us-ascii?Q?l6qm2tzJ8uHs/yuLhdJLi+p8W2BRwZIpyk0FWMLaRrOehvw=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?dYzh0CrP420Q91YrZluaDcaNPogPVCeikqlQQdC2wBl+/Fsj3A7LvNAVSwJM?=
 =?us-ascii?Q?u64SGc5CxCkdnYdAdTqIsoqenf/SrWUpP6xsr0zcn23xlAVyZZZkMW8JyS2y?=
 =?us-ascii?Q?/m3F+7suPXKl15djasAiT7X5OoTkB1HrXGMhnebTpZt1NO1FVP92keL1/9aR?=
 =?us-ascii?Q?yq8EYJghVGsLCCPczKP7ugn0DS9T6+FKuV0qxaHN9nB2h0ZLLwZrRFfkHfAD?=
 =?us-ascii?Q?44NmE34GY2cpNu9x7lGUw5Fclar96hbZ5me8EhwUUfqqYOn6RIghM5CNT2da?=
 =?us-ascii?Q?y1/x4sNWQWWmRrQzK3LYh62UUmzehP8WH1UtxCkFO6XYx3anps6FIy/Wpkjm?=
 =?us-ascii?Q?/UwRRewCu2Pa4KRylvwDDaeN4tpGvRQ28m4I0qSXp5HEvUbhMdB5vLimRrQC?=
 =?us-ascii?Q?mbfDPJq8aiJ+f/auSkbJ5x7DJGK4Vo/iQuUal3ijggZTTpfM/MK9cTr7ohUH?=
 =?us-ascii?Q?VBND6a5VJ8otgd4xh47wT4wbjRzmQ8jUWfzHmYqRtb46lKgQneaAk0a2d0rO?=
 =?us-ascii?Q?i0Sg9cQ1MNuspOU4zZ8TQ01vJKjPmMJ7+F7Ae4a6bnTrHre/TDYVw+A/XfGh?=
 =?us-ascii?Q?Q1h8zNN16BC6H+rODy47n1BxhhbwDsSaIFhTL5+OcKp8LC8ByU+vxqJuAgbb?=
 =?us-ascii?Q?t1er2Aoor3bMA2naOiSnKj1xyZAjFOd4VJ8w0IVPA8vkopb6cBjwdWdkLooT?=
 =?us-ascii?Q?2Mxc0ewbKN8aenes5WtvcSs9Qjvh0hROK5C898+gh1AsX1VbB+KeeBbLIPsx?=
 =?us-ascii?Q?X6KO3mp9EQNGst9QOVjuKX13ZTRotlBBXVCZNFgdGscOhpvjsuai40nCSOhS?=
 =?us-ascii?Q?UH8u8xi287zLJtc5/UMGJ+NkprnJQKzViHS9r98wL51x5PlnZRu76q/TOd12?=
 =?us-ascii?Q?9umOscPXD8nAplaDYib1Pxck9GJWHsjMf/S+yjD/Kf+OmhrDPvkFuXaqDEuf?=
 =?us-ascii?Q?vVgUTqMsB5x3dnVA022ihh9o2xu9Skkp+4wWBZuBmyXwZ50h6hDu6uiiv1Ia?=
 =?us-ascii?Q?WfqlzxMe7ffcKySKYpmiFOJu8YiNP2Ob7oJOXV6b2LfhkYysptwHn97JlBZj?=
 =?us-ascii?Q?f6yPIvosflGqp079OP5Owj02eHv2DD9Z6nAIX2p+sbFPFPbGhqJElMfmAXJx?=
 =?us-ascii?Q?jUnn1JvD5wyNhlFG+jKbfaKinRYyxS6oaopJWY+vXqIeXgT42jGtloJOFOnv?=
 =?us-ascii?Q?ik5pb9Oq+peymeOikaMhY1+SURwMrfq8Uh1seVd8wbw+i2RCPpX4LI4C3DUl?=
 =?us-ascii?Q?R4uBs7Y4MjYKTW95C8aiaysS6WWGZFW+CDDwuegvztH/HrxlAp7n6KEzb3PO?=
 =?us-ascii?Q?vxoxoT3PxWng5AvHw+txgSDIvPeUyMNKSwY08rcqLWvLzZ0g//hMu9z0SBKI?=
 =?us-ascii?Q?7kSkpqf2aghDhjEFznL8esqE1IX38NyeyQeyyQ+pGEfOrAAd6w=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 227da4c6-11a0-4553-03d1-08df6713af1d
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 07:57:14.9763
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9182

Hi Alan,

Thank you for reviewing the ACPI tables, independently corroborating the fi=
rmware findings, and identifying the related reports.

Both recommended workarounds have previously been validated independently. =
Masking GPE 0x6F eliminates the runtime interrupt storm, while disabling RP=
12 wakeup prevents premature s2idle resume. I have not yet validated their =
combined use.

There has also been some progress with ASUS. Their R&D team requested repro=
duction in a clean openSUSE environment without additional drivers, softwar=
e or configuration changes.

I successfully reproduced the interrupt storm using the official Tumbleweed=
 GNOME Live USB (snapshot 20261229, kernel 7.4.0-1-default) with the bundle=
d Nouveau driver and no system configuration modifications.

GPE 0x6F generated approximately 3,413 interrupts per second while both RP1=
2 and the GPU were runtime-suspended. This confirms that the proprietary NV=
IDIA driver is not necessary to reproduce the issue.

I have communicated these findings and your firmware assessment to ASUS and=
 am documenting the results in the openSUSE bug report:

https://bugzilla.suse.com/show_bug.cgi?id=3D1295382

Hopefully, ASUS R&D will now be able to investigate the underlying GPIO con=
figuration and missing ACPI event-handling logic.

I will keep this thread updated with their response.

Thank you again for your assistance.

Best regards,
Theodore Winterbottom

________________________________________
From: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
Sent: Monday, December 21, 2026 12:22
To: Theodore Winterbottom; Andy Shevchenko
Cc: Andy Shevchenko; linux-acpi@vger.kernel.org; linux-gpio@vger.kernel.org=
; rafael@kernel.org; lenb@kernel.org; mika.westerberg@linux.intel.com; andy=
@kernel.org
Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506M=
J (Meteor Lake), two pending GPIO SCI sources

Hi Theodore,

Thanks for uploading.

This dump pretty much confirms its firmware issue. To sum up:
1. RP12 (the dGPU slot) has specified GPE 0x6F in its _PRW() method,
yet this GPE has nothing to service RP12 wake - see _L6F in 'dsdt.dsl'.
2. Two pads, GPP_B_20 and GPP_D_23 linked to GPE 0x6F, are constantly
asserted but nothing can service them (_L6F method again). They cause
interrupt storm once corresponding GPE is enabled by the OS.

I found more related issues, three of them on N6506 laptop family:
https://discussion.fedoraproject.org/t/nvidia-gpu-not-detected-on-laptop-fe=
dora-42-dmesg-shows-nvrm-no-nvidia-gpu-found/154696/19
https://bugzilla.kernel.org/show_bug.cgi?id=3D221668
https://discussion.fedoraproject.org/t/vivobook-pro-15-oled-issues-with-sle=
ep-on-fedora-41-and-40/133875/9
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2126636

But, to be fair, I don't see vendor stating Linux support for these
laptops. IMO, a proper fix belongs in the firmware itself but its up to
OEM.

As a workaround, I recommend adding 'acpi_mask_gpe=3D0x6F' kernel
parameter and disabling RP12 wakeup, so interrupt storm and instant
s2idle resume respectively no longer appear.
Given your config, side-effects are unlikely but something might break.

Thanks,
Alan

On Thu, 2026-12-17 at 20:44 +0000, Theodore Winterbottom wrote:
> Hi Alan,
>
> Thank you for reviewing the findings and providing your
> interpretation.
>
> Your explanation regarding the underlying GPIO sources remaining
> pending while the aggregate GPE status is cleared is consistent with
> my experimental observations.
>
> I have uploaded the requested ACPI dump to the openSUSE Bugzilla
> report:
>
> https://bugzilla.suse.com/show_bug.cgi?id=3D1295382
>
> The dump contains 48 tables, including the DSDT and all 25 collected
> SSDTs. Only the MSDM table was excluded for privacy. All applicable
> table checksums have been verified.
>
> ASUS Executive Care has also agreed to consult its R&D team regarding
> the physical GPIO assignments and intended firmware configuration. I
> have submitted the relevant technical questions.
>
> Thank you for pointing me toward NVIDIA issue #905. I would be happy
> to test any relevant patches or perform additional diagnostics
> following your review of the ACPI tables.
>
> Best regards,
> Theodore Winterbottom
>
> ________________________________________
> From: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
> Sent: Thursday, December 17, 2026 13:48
> To: Theodore Winterbottom; Andy Shevchenko
> Cc: Andy Shevchenko; linux-acpi@vger.kernel.org;
> linux-gpio@vger.kernel.org; rafael@kernel.org; lenb@kernel.org;
> mika.westerberg@linux.intel.com; andy@kernel.org
> Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS
> N6506MJ (Meteor Lake), two pending GPIO SCI sources
>
> Hi Theodore,
>
> Thank you for the extensive report, this really helps in diagnosing
> issues.
>
> Based on your evidence, it looks like wrong firmware configuration,
> at
> least for Linux. The GPP_B_20, GPP_D_23 pads are always pending and
> look like they belong in tier-2 GPEs, so they end up triggering SCI
> once the 0x6F GPE is enabled but firmware offers essentially empty
> control method (_L06F). This causes interrupt storm because pads are
> not really serviced and OS only clears the 'aggregate' GPE status.
>
> The runtime-suspend of RP12 only triggers this storm because kernel
> enables specified 0x6F GPE during transition.
>
> This begs the question if 0x6F GPE should be enabled at all, or is
> the
> proper control method missing. Checking Windows behavior would give
> us
> another perspective, although I'm inclined to think its not an issue
> there.
>
> Also I found related issue but on Lenovo laptops. Might be worth a
> look:
> https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905
>
> Regardless of the cause, I would like to look into ACPI tables. Can
> you
> provide full ACPI dump?
>
>
> On Tue, 2026-12-15 at 10:59 +0000, Theodore Winterbottom wrote:
> > Hi Andy and Alan,
> >
> > I have some additional experimental results to share following
> > Andy's
> > suggestions.
>
> [...]
>
> >
> > **5. Questions and further investigation**
> >
> > Alan, I would particularly appreciate your perspective on the
> > following:
> >
> > - What would be the preferred method of directly identifying the
> > GPE
> > responsible for the non-EC ACPI wakeup during s2idle?
>
> Usually checking /sys/firmware/acpi/interrupts is enough. But I think
> your test already proves its 0x6F. If I understand correctly,
> disabling
> RP12 wakeup makes 0x6F GPE EN bit not set during suspend which
> prevents
> instant resume, regardless of pads config.
>
> > - Could the shared GPE mapping between GPP_B_20, GPP_D_22 and
> > GPP_D_23 explain why enabling RP12 system wakeup results in
> > immediate
> > resume?
>
> yes as above
>
> > - Given that selectively disabling the GPE routing of GPP_B_20 and
> > GPP_D_23 eliminates the runtime interrupt storm while retaining
> > GPP_D_22, would a platform-specific workaround be appropriate, or
> > should this be handled differently?
>
> I would check with ASUS folks first. And check behavior on Windows.
>
> > - Are there additional ACPI or PMC diagnostics that would help
> > distinguish the remaining S0ix failure from the GPE-related
> > problems?
>
> The S0ix issue you mention is unrelated IMO. I would investigate it
> separately.
>
> [...]
> >
>
> Thanks,
> Alan
