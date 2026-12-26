Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798327960;
	b=jYQH2mpx2QcoXwRgyBp9O5IRYTiZg4TwLPOmJ7shu4gVKDecVLc2KI6tlHVCzSxnhV+K
	 QvnAzL+RS9G+rJPBAuyRvMSQvO4QlHcGFoi3SrYVs9uumGq8sSqUi8TCVKR4UwBT9p7PW
	 yDtjWa+/tiewi7PXkmji8743Mp3dP+r/oa5IgVSEZBxl56dyEO52GXFy18dp6ZrkHtx0J
	 nMD/IioqkDIIbK+yjBPFHms9yQ11Son3+8gKw46Cy6PjS/MMa9txyEJcdWAEsKNzjoYMJ
	 R/IJEHCvpa46w3pLxpyWZGI3mVBpUZyYbaK/9phWuoMDQJfXlkjydZtoSlUxmZkrITg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327960;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BfXww8JFb8GDbqsR/OEhBdx06sv96julbnfj54qa5hM=;
	b=vJrrQHw/AJ1jfPMeEUyy+OJae5Sgecv552Z94TQn/BroEfL+G6A4LN2pKv5AS+ryzB3o
	 fbm1IM0gTkDnF746NGtNrpqPAnbMs8yMUmZbv6GczavQXEhSK/Ypx42fCPma/3i8CA9p5
	 bBFTrYvejcZ5a5S5+anbgOTp54iEJpuShkLpb5GSQQ77KPq9ZKfwpoMt7T8Nfo62p+Zd8
	 jsCRVtv1STdI3GiSgPegVhHW7K5YMdmT0//KlPOPorpadYLTded06nQWegSNnQPVPP7mo
	 rZDhOtc+luZQA4wDQMGT5Bft4Jkuap8N74mSL3rdjxt1nw0/7KXghy0UHdjIEFDZT0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vt.edu;
	spf=pass smtp.mailfrom=vt.edu;
	dkim=pass header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=gqrCVpy2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.90
Received: from BL2PR02CU003.outbound.protection.outlook.com (unknown [52.101.52.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23A1606A31A;
	Sat, 26 Dec 2026 23:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F23A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vt.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vt.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=gqrCVpy2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BYPPDkatXo5bv5EAXxqTNhxvG9JC9EsHlfOQxiA1vnUWBZEFip4tDVf7cgHGkviK1+GkpvswdOBXM6l79hDcWuoBLoBYm41zk8Swsr0CchtHeNZNpgtu59dJ1/hsa+kJgpN9NwdCbSO9xilnPxPxaLurbi3JjP6mlKOjvPjYV4lEWwHoFEMMQoycxuKfctD3Zgx5/toEHfqwyaHl+mzibLXoGaqz8hMbtyEtIiVIAXty9e30qoso8wT4g9jMUI48K5hg1e4NuYywHUUnZbLR43yfZ3DUzMwwEG7dX5O2eC62Avi0P/HFS6gfccgvLTBMGQ7jUsd3H+dLpZIpt0GypQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=BfXww8JFb8GDbqsR/OEhBdx06sv96julbnfj54qa5hM=;
 b=nC+QElTiFJn1TEyqSMa1LnoyyyWFjSqdMdPHqW4yng4We4eJta8TgDt+b61HqJWXvnCBlXapR+5Yj9coZqNPmwiDjUFhwGIbkzwNZunHHxwGUX77VPX7BgSncyiXN5/1c/YiyuNdnKXGWSEtrZxKrC+JpoeufeK5IlscCm8XfD9EjuttC66vvEw2R/W+Nni48CknEEocmXZttZC5eykkhrREOy940DkZwHrzVDR7+v/BxVxclxDS3vHDOjJ1+jp8o+oVP7lYt4B/R+IhPwGcbUsNPjI7HhxEE7VvHNkN3xW2NumHRstgUsiROqNvkk/AK6nPSGnaifUBTT1Plq3/3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vt.edu; dmarc=pass action=none header.from=vt.edu; dkim=pass
 header.d=vt.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=VirginiaTech.onmicrosoft.com; s=selector1-VirginiaTech-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BfXww8JFb8GDbqsR/OEhBdx06sv96julbnfj54qa5hM=;
 b=gqrCVpy24vxsWIhZEX80VjuELao3/4nKIazT6skuIGFLUdI0dLwWlwn2i/v4lVhmaWGW55Ep95CE5SqXFO/+SbWsiae0sK1apiPxwXUvwFv1D2jM0KQHUmrLX08hInOWCVtzVNqNn+PTZfp/uN5cAffM0+x1fMdLA1uxzDozJr8=
Received: from CO1PR05MB8380.namprd05.prod.outlook.com (2603:10b6:303:e3::20)
 by SA0PR05MB8900.namprd05.prod.outlook.com (2603:10b6:806:152::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 23:32:35 +0000
Received: from CO1PR05MB8380.namprd05.prod.outlook.com
 ([fe80::1792:e864:af63:e01]) by CO1PR05MB8380.namprd05.prod.outlook.com
 ([fe80::1792:e864:af63:e01%7]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 23:32:35 +0000
From: "Jeon, Juha" <jjuha@vt.edu>
To: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"rafael@kernel.org" <rafael@kernel.org>, "dakr@kernel.org" <dakr@kernel.org>,
	"johan@kernel.org" <johan@kernel.org>
CC: "andriy.shevchenko@linux.intel.com" <andriy.shevchenko@linux.intel.com>,
	"djrscally@gmail.com" <djrscally@gmail.com>,
	"heikki.krogerus@linux.intel.com" <heikki.krogerus@linux.intel.com>,
	"sakari.ailus@linux.intel.com" <sakari.ailus@linux.intel.com>,
	"brgl@kernel.org" <brgl@kernel.org>, "dmitry.torokhov@gmail.com"
	<dmitry.torokhov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng
	<boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, Benno Lossin
	<lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl
	<aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Daniel Almeida
	<daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>, =?iso-8859-1?Q?Onur_=D6zkan?=
	<work@onurozkan.dev>, "driver-core@lists.linux.dev"
	<driver-core@lists.linux.dev>, "linux-acpi@vger.kernel.org"
	<linux-acpi@vger.kernel.org>, "rust-for-linux@vger.kernel.org"
	<rust-for-linux@vger.kernel.org>
Subject: rust: device: use-after-free through the reference from
 Device::fwnode()
Thread-Topic: rust: device: use-after-free through the reference from
 Device::fwnode()
Thread-Index: AQHdlZErW+PoVcTVY0G+vxx5MQ2Zzg==
Date: Sat, 26 Dec 2026 23:32:35 +0000
Message-ID:
 <CO1PR05MB8380D09A2FFCCCB7A39ECA1DDE24A@CO1PR05MB8380.namprd05.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vt.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR05MB8380:EE_|SA0PR05MB8900:EE_
x-ms-office365-filtering-correlation-id: 9fb18c7f-c86c-42e6-2b74-08df63a8859c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|376014|7416014|261223233116899003|786006|366016|23010399003|1800799024|5023799004|11063799006|56012099006|261009223027099003|6133799003|38070700021|18002099003|261026121527099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 0AC+7h2mM2QdZQVAIjJbH/VlE5JvRS41lfNzMKRc8z4uA+XC1Te9xfjcIPwadCD9azUYi42hy8IWDj+GX9UZ/fkkvOYdYZS6qWE23woKIFpPX6zdPEuFj/NjKyM9upB4/3hvqJZn+qcBf4q02dsglPdowTukmpi03hkTuYmg/wHIV0gWwntsO4EbO0p6Kpp9GMoWN/FTIRJpJnScKcedzk8Y/6hmMkWnYkCvJa/2NfeD8xPbjHTgSeh5N3kPJNhm09de0an+NqGgmGwseBG7m1qJzABppKb2/flGhf5flGEFFSqQnworunZ+u+XF2b4GqiFCwpFWu99jC/DMTh51DE/dO+87GCkSbv2YVSxZkzq2bJbf8l+8wIigyEzZZnoGVyH0imeNEQs3RNF7NMjLPLPpCAXjmhBbxEmPJvojIkFysiz13ez2DRFhYC+NX+94+XlE1blYDxRXCRy9I88Y/GLmZdb4XfN6YaUgehnBkbhcTqowkNCJT1hCGoI9YPlp48NJQn7/mELDfzy5MvSfqlCYyGMWToMPjSiUIpg7KcAKqKSDVhu76TuLQiJ92Ld9QBbYedE+RcGLdlRMOa/t/pgWV8eUnI2j0PD1Tjml54+0Qketynal3lBhOHZbYBgxQZUf0tEQM0rksenbXcfDEBDJY3O6MgSdoeM8AtS50X4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR05MB8380.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(7416014)(261223233116899003)(786006)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(38070700021)(18002099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?ds8bYOLWKm15ocalGANcH1ahOhl5D5eIIXm9tM0v+jxj/QYUCJZ+ZT2DEZ?=
 =?iso-8859-1?Q?81+u0Z5T2F0w5UX8N6TYDH+y1g5/C0xqSowvaBDCkb9trjQRckld8ReSBh?=
 =?iso-8859-1?Q?7I5HQdSplRizZv4yhsv7XHDfkx0+lOJwRFcUKNkgqY/vtW+Sz4rAuIJoy7?=
 =?iso-8859-1?Q?GWIKvsPl4vbXJ/9+jhcCjgFkxl2jynA7Snh1UP9fw1golQ499qugtzhj3L?=
 =?iso-8859-1?Q?hpxSTIYw2hry9Qmez511z7bQgT6110i0ux9tIB241zLrr+l7k3rDE/UY9H?=
 =?iso-8859-1?Q?Cl+/nEZ1U5xfSqTFhWgEvzX/wWLPd5DKQnbh/9CYcC/teZhHLHjkX2thM1?=
 =?iso-8859-1?Q?TDM0rr8VckcSxkzec72nD30G+6ldByp93LPyVGHu1B8GyUvqhhImuWDrdP?=
 =?iso-8859-1?Q?xRC/jn2cJxsm238Khj3nMI/Dmfh2Wm11XtSudriU5R1JIN+YQ6xI20g344?=
 =?iso-8859-1?Q?wdWQbxV2FkY0JrzdjYV2TFMyFhgug0c6C8QrIAaiN4TXSE2QmVUJwec4rG?=
 =?iso-8859-1?Q?VxkHroGEVRYRdzocU7L4h6YSm9xJZB0X9yfY5SyEE+67ZVaFMgg2rK57yi?=
 =?iso-8859-1?Q?Ko3ODhY5PqqF7bu1Exn3g9YlQeXmnXk0Cnsqk5lZP8m7fUyc/9jwi+2spa?=
 =?iso-8859-1?Q?Dhj/hbJuXzqGZYbK7xScnmyOjaMN5enKAREgh8A+GugN0AP+VwNuLtcfwO?=
 =?iso-8859-1?Q?3FyP6jY8/qzqM4hV82jcPCZlgBNdwInw69i8APZhWFCtaKXJyw7uKiu+NV?=
 =?iso-8859-1?Q?tVREW6gMymGZ7asX8BzqBow2XFI+ZVjtmXix3lfEYmaCutdtkw6g2MLlYI?=
 =?iso-8859-1?Q?1tYcY+iEgsteWVqnjOqIP9Lby7Q1sVWlMhTZxISO4AXdKmXaf3mKA9gQe5?=
 =?iso-8859-1?Q?9IZDhdEoQceBCl/nv/raHVKCI6QGFwRPSfGQ9pZ+DAaAWoFrJgQI5CCxz1?=
 =?iso-8859-1?Q?hnTQNt/VKwRyZ37xx91ql5cjyE3kbBCNHVT/7MvlgIiDuBrHCbyTaTGMPD?=
 =?iso-8859-1?Q?+89wR0uY7SmemgEDotjL1V7Z0tL38il4Hbsy4KuvPOV4a4V3oSuuYINyRG?=
 =?iso-8859-1?Q?vDoi6xuxhesbb2hmmQwUiUAvtfoYNHJ8uPqK2+n0xbHmbQHYv78Rk1U77J?=
 =?iso-8859-1?Q?omT91tzLW3OyLQVMtGL0dL3v/H4PUmSxtl7kzxUu+GknVkYEb1sOb7cGGM?=
 =?iso-8859-1?Q?u9QzQsLWFGXvNiT2JroCPRSp+z+UklZbv1XVV2A9SM6O4QyQ27y0M/k0RF?=
 =?iso-8859-1?Q?LML8vzAQdWk9N5hsVvheC80TsTwb5QmortMAWzbXwakUs4DOO5Ae/wvDTP?=
 =?iso-8859-1?Q?1ayRRHr6JVoDn5ExaQ9cQL+tnM/CdqQ438aGMpGFZBv8ylhoySXMv8txCD?=
 =?iso-8859-1?Q?2XTLc9a/pGgZNsLjbS9g3Gyc8a4We+VZMlnWQ/FxYaN7RWrDRqsKhliZ3s?=
 =?iso-8859-1?Q?v1jhhBtNdR+G0QrTWEmh7qChLW0KfFxU4MZR1lDhTA1/8btsK4IWWbufeo?=
 =?iso-8859-1?Q?hvBDbEAlICSaHqybgyaiGC/9UCdMuASef7GYJXaTRqkld+NxfNTSMbwppU?=
 =?iso-8859-1?Q?QVsctOJKt/cGAhNY8KJ/2KD6SX3lhuaYuKU7malwM1pMDE7HeeBXp3iC3e?=
 =?iso-8859-1?Q?lyU7y9d1Us2l6+ZTKJCuNh/dtvWmpAy69aaIHXHuUUJaYw2NkpNNx8ZZyg?=
 =?iso-8859-1?Q?mVieNIIsKanLz5GQTn3cy3RAk59wJBbouXYAcpIiy2Lm29eGU1GBgXbrgw?=
 =?iso-8859-1?Q?7wHLrTBXOuouxsaopyi8PCBvwSBPsqhbNIimiRL08xI/oU?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: vt.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR05MB8380.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fb18c7f-c86c-42e6-2b74-08df63a8859c
X-MS-Exchange-CrossTenant-originalarrivaltime: 26 Dec 2026 23:32:35.6753
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 60956884-10ad-40fa-863d-4f32c1e3a37a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3QzXykeCNRjh5UWRQzjp3aZD2VWKJZArpfC5hidYzsfUFE2X5jDUXOztI3BOX5ah
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR05MB8900

Hi,=0A=
=0A=
Device::fwnode() returns a &FwNode that lives as long as the reference=0A=
to the device. For a software node this is too long. device_del() drops=0A=
the managed software node of the device, but a reference to the device=0A=
can be kept after that. So, a &FwNode taken before device_del() can=0A=
point to freed memory. Safe Rust code can get there.=0A=
=0A=
This was checked on mainline a79543c10b20 from Dec 24, after v7.4=0A=
(x86_64 QEMU, KASAN). A Rust driver with no unsafe code binds to a=0A=
platform device that a C module adds with a software node. A work item=0A=
of the driver keeps a reference to the device and uses the node after=0A=
the device is removed. The first report is this.=0A=
=0A=
  BUG: KASAN: slab-use-after-free in fwnode_property_present+0x4d/0x120=0A=
  Read of size 8=0A=
  Freed by task 92:=0A=
   kfree=0A=
   kobject_put=0A=
   device_del=0A=
   platform_device_unregister=0A=
=0A=
The test had KASAN reports in 5 of 5 boots, with 2,000 iterations per=0A=
boot. The control takes its own reference to the node first and had=0A=
reports in 0 of 5. The result on v7.4-rc5 was the same. The function has=0A=
been like this since 658f23b59251 ("rust: device: Enable accessing the=0A=
FwNode of a Device"). The swnode fixes merged for 7.5 are in that=0A=
mainline, and device_del() still frees the managed node there. No=0A=
in-tree driver was found that keeps the node that long. Only software=0A=
nodes were tested.=0A=
=0A=
Sashiko described dangling dev->fwnode pointers after device_del() in=0A=
its review of a gpio patch [1]. No report about the Rust function was=0A=
found as of Dec 26.=0A=
=0A=
1. Returning an ARef<FwNode> is not enough=0A=
=0A=
The first change that was tried makes fwnode() take a reference and=0A=
return an ARef<FwNode>, as the other functions that return a FwNode do.=0A=
The test above has no report in 5 boots with it on v7.4-rc5. But safe=0A=
Rust code can still read freed memory in three ways. All three had KASAN=0A=
reports with the change.=0A=
=0A=
- fwnode() runs at the same time as device_del(). The node can be freed=0A=
  between the read of the pointer and the new reference. This had=0A=
  reports in 5 of 5 boots on v7.4-rc5 and in 4 of 5 on mainline, with 20=0A=
  iterations per boot.=0A=
=0A=
- fwnode() is called for the first time after the device is removed.=0A=
  i2c_unregister_device() drops the reference to the node, but the=0A=
  pointer stays in the device. The test uses an i2c client that has a=0A=
  software node as its primary node, as chtwc_int33fe.c creates them. It=0A=
  had reports in 5 of 5 boots on mainline. fwnode() then also writes to=0A=
  the freed node, because it takes a reference. On v7.4-rc5 the C code=0A=
  there has a use-after-free of its own, without any fwnode() call.=0A=
=0A=
- The software node belongs to the C driver, as in txgbe_phy.c. The=0A=
  reference keeps the struct swnode, but not the properties. This had=0A=
  reports in 5 of 5 boots on mainline.=0A=
=0A=
2. Only a bound device could offer fwnode()=0A=
=0A=
If only Device<Bound> offers fwnode() and it returns an ARef<FwNode>,=0A=
the first two ways are closed, and the tests for them do not compile=0A=
anymore. The third way is about FwNode itself, so this does not change=0A=
it. Three more things are left.=0A=
=0A=
- rcpufreq_dt calls fwnode() on a CPU device, and it has no=0A=
  Device<Bound> for that.=0A=
=0A=
- The LED series [2] also calls it on a plain &Device.=0A=
=0A=
- C code can drop the node while the device is still bound, as dwc3-pci=0A=
  does, and i2c_unregister_device() for a node from=0A=
  i2c_board_info::swnode. A probe function that calls fwnode() in a loop=0A=
  during that can get a node whose count is already zero. On mainline,=0A=
  fwnode() then gave a refcount warning, and a KASAN report followed, in=0A=
  10 of 30 boots with the order of dwc3-pci and in 30 of 30 with i2c, or=0A=
  17 of 30 if the loop also reads a property. The controls had none in=0A=
  30 boots each.=0A=
=0A=
Is Device<Bound> the right direction? If so, what should rcpufreq_dt=0A=
use?=0A=
=0A=
The test modules have no unsafe code. The C modules that add the devices=0A=
are test scaffolding, because no Rust API makes a software node. The=0A=
maintainers get the first test in a separate message, and I can send all=0A=
of them to anyone who wants to run them.=0A=
=0A=
Claude Opus 5.6 was used to help find the suspected bug and to write=0A=
this report. A KASAN run confirmed the bug.=0A=
=0A=
[1] https://lore.kernel.org/all/sashiko-outbox-189723@kernel.org/=0A=
[2] https://lore.kernel.org/all/20261203-rust_leds-v29-0-dc8a8ccb96d7@poste=
o.de/=0A=
=0A=
Thanks,=0A=
Juha=
