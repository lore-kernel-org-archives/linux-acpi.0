Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797294085;
	b=wotWLFVBpy6lIkZO+qpafmlJfYSbM+uhLM791WITHgKXBwUkIHzbgNjYCASHKxQ+tGTO
	 Iu2v0wqpqQMAorDbDlMkuJ1ljj3OQ0eJrEj2JljGJv8Nza7J4yeRnrVdIRvk29qDMo3MK
	 DuwOOavfd3LDOhpW0cQt6wzhVB2dJ5up/e7zP39XXQ20wyQiQ4Aarkxkh6xEH7Q+FPFvq
	 9Xe2SGW393vJkFRLDNpT+t5RpHjY/v8ZsohLMFD4djd6ythYpsGH5Luokba0M6vFMQSOk
	 9bWtDw35ksEa8kxRlfES9GJlbyceu3Mzt6oixrWtZe5bezLN9obP90y5o/7BWmiVq5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294085;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-mailer:x-ms-publictraffictype:x-ms-traffictypediagnostic:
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
	bh=ANQOh7tJFs+ww/NeGG0VZ8NvA1jeIf1TmFQPS7DnWh8=;
	b=DKXAOwEfXUXekVakA5ayGKtC8sYS8WSOp0qa8P8i7Ikl2kzzlapBXzi/bt/e9CT5Tu0B
	 x9/onw+qQbpDEn7A954sFVAk79qHbagfZv6Ub2gWiq2AlosKV4XgfXqvG/rUGJCIN6yDX
	 VueXSvY05u+4ehf4xqx2V/h+3yerzJbnitKPVoOuBHxcTldM42EfMTdDR7NVEpi68QnIn
	 n7lyIlI8MlMd0jjTee836e6Cl8DiMKmDmPxTBHkOYRimV16aXdVV+xQun8qMMBFruUMTE
	 PnRDtbzvK0eSj21Xqjjy6wgaKGkLfNJwmYZM9esgy0rWNiyG3Uu7nPE0NWwtQTFbdjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pZiNOmgL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.39
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012039.outbound.protection.outlook.com [52.101.48.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD85D606A31D;
	Tue, 15 Dec 2026 00:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD85D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pZiNOmgL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YuMf22uSVvK7PNFS0mU7S1ls0m+W0/VcekNOTk1YFOnnv51IBpb3lLF9aW6xR8Yl0LWFJWjiaB0dJRze1cZL2n0lv9RjLU1YkhB+hYx7JjAnQ+QswxjASkTYGCwcK+JSDC8h9lVcWw3xDrIf8ksnPSuBfSLGVmFEHHMfydvhDToH88w83apdJldA4vREfAAoMNUjLU7B90OI93tfTgdL4ogXbShH8nFFAaIFi21ci92ytcvol1j/WGu1Z6MlXI2ooajnBy3WDY5cofl3DwmQ06rl3MGyG/kYqDdt53QYirwGubJmkI8ILfLYANqpklGrOgmTg8Q3NepbCyRiqx6tTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ANQOh7tJFs+ww/NeGG0VZ8NvA1jeIf1TmFQPS7DnWh8=;
 b=PwANc/Vu2tP4d0qtEwO8HcN3STsO5HtvZyswDZmyxJ8XPPp8lNB/C/zfImDen8DQYpiaeTWVmLowm+dAF0CIiVV5f6MensJHVBPVrc66UWvcVqxB73sSOrnM9GllmCiImLgvCp32uZPMzbMoa/tj6WQ6dYIlukBLetV+hvrMfmAsxNe+VUMdEIjccsE+5Q6/ZviLttLoV/r8+02lBQBypMSKUslxTFUf79uS8xHuIM2fwTnLQZesU2yI1nrCf/vCEgdPv4z6ldFfI4c8SW1AVxP0EpqLQczK6wiZJoBPglkEWqlbyj25Y8f0l8ss6w/N84z+v3wDCfHLY6ReO/ijMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ANQOh7tJFs+ww/NeGG0VZ8NvA1jeIf1TmFQPS7DnWh8=;
 b=pZiNOmgLOQhlUBq8rXSb7nR/WpAYaPUbi5b8dQ8FwWtXFNTcNTYfI93zo9h8l8mCWG+MJUHvNFrtBx+N09v/4ZREIHgEfoX9uUXtxDM0r+Ols2N9S/VbI1ki/shlrdaQgw1XjLvA4o1rL06+4tMU1ipSCl6tAnlrhdA8KG0Ik4MTbj9GvL+nL+3W9qQw97a/ksU7rxpfpbweiHut9PWjisFEWYHqB5LkNS20W2qv3d9PrFE9nE3S5e8Aj3HdoGLKHEGmtkMhGFcXBp03TXrAY8w0A1X7fcBpZIz3nvb9RKPTdBX4Phr6Fv4C8lo/ZqN2mdllAPo8W23SVdOjK494sQ==
Received: from DSVPR12MB664020.namprd12.prod.outlook.com (2603:10b6:8:3e5::8)
 by IA0PR12MB7506.namprd12.prod.outlook.com (2603:10b6:208:442::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 00:21:18 +0000
Received: from DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf]) by DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf%4]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 00:21:17 +0000
From: Daniel Dadap <ddadap@nvidia.com>
To: "rafael@kernel.org" <rafael@kernel.org>
CC: "hansg@kernel.org" <hansg@kernel.org>, "ilpo.jarvinen@linux.intel.com"
	<ilpo.jarvinen@linux.intel.com>, "linux-acpi@vger.kernel.org"
	<linux-acpi@vger.kernel.org>, "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "denis.benato@linux.dev"
	<denis.benato@linux.dev>, "W_Armin@gmx.de" <W_Armin@gmx.de>,
	"luke@ljones.dev" <luke@ljones.dev>, "riccardo.z.dev@gmail.com"
	<riccardo.z.dev@gmail.com>, Daniel Dadap <ddadap@nvidia.com>
Subject: [PATCH v2 1/2] ACPI: video: Add shared header between constituents of
 video.o
Thread-Topic: [PATCH v2 1/2] ACPI: video: Add shared header between
 constituents of video.o
Thread-Index: AQHdjCozIBqJTQsicEOFWIscQLoVwQ==
Date: Tue, 15 Dec 2026 00:21:17 +0000
Message-ID: <20261215002052.212854-1-ddadap@nvidia.com>
References: <ayCFbrEPUpbkrXNj@ddadap-lakeline.nvidia.com>
In-Reply-To: <ayCFbrEPUpbkrXNj@ddadap-lakeline.nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: git-send-email 2.55.0
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DSVPR12MB664020:EE_|IA0PR12MB7506:EE_
x-ms-office365-filtering-correlation-id: aed2e2b5-9750-41b4-4114-08df5a415662
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|38070700021|10067099003|260925021311599003|260925022911599003|56012099006|260925021911599003|261102123227099003|261009223027099003|261022075727099003|261021123027099003|261021121427099003|261022113327099003|261026121527099003|11063799006;
x-microsoft-antispam-message-info:
 ezRNED10Gpddg1E3O+jA92pODlFJ8vMFzE/Aew//SiQcEZ3/tA7+dZ1B3q6ve0urFvlWpbgaR/0mpjHQ56ggROIJgMM/d/t5L6Lt6skRm43B6P6ncNffazs4BEaczZNay5qvcjFxSSEDfumOr45L1nZw7PQNvyCtn0TnUHNA9NreMBurvUvqI6KTMq92hedoJT5XBSEV455c7jPOwsoQfmTZEhuZxuAfIOSmnhVuLHBWMsYmUQX8moQt5s0/2uzkRgCTY3ZvDk03p8fr+n5IQ680dJHa2azecfd1vqMU17azzNmsMyRR/h7BiBulHMl3h6du2TSDiHvLTgy3GlzloAY3IiJuEGjvEugPwzNGwfHnizhaAJiZ9Bxe2KmNFyo/6y0fNvTjNwhLR1NmsKAvxG5Rl+bLIgUO5jTWAJtU10KjzJExuumteoCtMbgb0o436b61Rn48y4S/CpEKXG9why11ga8OgKZk8r/P9jG1GZJV2lgkBgRzLvx3C8Imn9I6Wt6+AWT31HioaqU1zma8IEXsrkZaTDHNf4vUcCAyuvbR6D65y7ogSJtftnhD5/205A8EpF5k2ns4OGNh4zrPUhbWarUokDUXVUbW4R83kKTMjF7Tt1J9xpRFJt0N2d/GIrggRWzHFRIIpyPSTygFxWB4ER84KhuEUoFK0aJXoeogJtN3wkiMC93B9VebICS2/v4xBtcjSG8T9Kp89rSMPg==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB664020.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(260925021311599003)(260925022911599003)(56012099006)(260925021911599003)(261102123227099003)(261009223027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022113327099003)(261026121527099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?70g1ryThRQmRyCrqSqauRsD3msT572Vj2lPFGm/gykr5tr1QgBPV0ApNhu?=
 =?iso-8859-1?Q?K8E2wo3kd3Wl6RH94MYhudVN9gTlmdTLj5wulCUvOj1RLR4bvZez/Sa35w?=
 =?iso-8859-1?Q?PGq/AUMaOEC5/tpbFGD20IlAgsxiPGkUTKMREhqj1Jfv626YVIH5MEDsc7?=
 =?iso-8859-1?Q?hdSu8yZ3yV/1dXbf9bQuR0qeBRbA3ZflAha4e6T4gKxAgIp+2fzPqKvUwX?=
 =?iso-8859-1?Q?hDwEdbz9CnMZpzNerDeNlx7uT6+BkKcSY4/hHIonYkLxdK5PcwoWz0b6QS?=
 =?iso-8859-1?Q?tL/nAA3Tm1bwHb6kVV1/4Z+1wpgdM7cb9lc8mPb22ep1lcl0bjVPJV6N+o?=
 =?iso-8859-1?Q?ri1Vbqr12Tb3ojVXdJoVcPgU1dak8IsW1oqcH23AUBS1FYta+wPiJqS1bF?=
 =?iso-8859-1?Q?PZsSq0H/5ZcqlLYzQxxXo0cYgYcGINqwov96B4Lz9Cji6wRRiEuDe8lC5c?=
 =?iso-8859-1?Q?x+Wd3ydgmDey2cxAkHCVQLgfxIu0mX2m0oXXZtPFakyb+VAv9Eu+9E0mt+?=
 =?iso-8859-1?Q?+1a35dtV07TyobDYEzzrNomfRDBi2+AhDdIR0bhwYVJup9nOczzULlphj7?=
 =?iso-8859-1?Q?olhVLwGPO9V302YVImauiUzBS3zlVFlnFXgTfy+0CgoWf5jA4EOwZo+AHi?=
 =?iso-8859-1?Q?xDmf+Z3RopTYGm4I6AH0vGdU6iwc8cTlbJ3sfO0WoziTCXdgW3RldZ8d3s?=
 =?iso-8859-1?Q?zqGkxz7pJeBJErCWmdwFzaSio7eBKIbOADf4nzVVvRFCaYOOiTOLgmAVf+?=
 =?iso-8859-1?Q?w6CEQSS2Zhah6FJDiF5qdFQ6dN5izxqQHDaK1UcFseUQVbwbUIjLN5gdtZ?=
 =?iso-8859-1?Q?ao1aQ+ekYP1Ud/JFN+ynZ0cgyuHICb3dKcp1kX1GCwxvMwF8AlNWZBxhc4?=
 =?iso-8859-1?Q?ybjAfC46agdNScSZtJk8sL0latpGZWsWW7diYjts/kVRvzn9o4nRgPzQHq?=
 =?iso-8859-1?Q?ri+RxE1igHiEcawacOTBBLrcKYZUqjwdnsz0MvkKjdQYHe4cY9qNPUEtV5?=
 =?iso-8859-1?Q?cmHdo+Gp+3V+LjFbM9UdekWQA606lEBcepGxVvY80FJCaBnm/W7842qV85?=
 =?iso-8859-1?Q?2NgkR/kJXTlLkqOTCQsW3xTAoa1bt3nwZw2j6nJxDI9a9HUCnfua4S0VAT?=
 =?iso-8859-1?Q?+JlRJVaGLPGTyuTYxxr2a1KDAhT4laBzjuJI1rof4sBDh6QnH9lgT5syu1?=
 =?iso-8859-1?Q?2S86ByqTUSZMSmt/bvvyBeh7cS64QiktXEAGPyIMpJze8o6lbgoVi1Qfj1?=
 =?iso-8859-1?Q?03OPOYlXDXFFgFK8cZEy5avcX65m5v7pmtycVvyWl/P90PXvvEVvYdd+WZ?=
 =?iso-8859-1?Q?VW3fysghfs7iJKDUsA8wm9dZAL52kGuDj1q9DZxMOMotDwt8r0JFit6fiw?=
 =?iso-8859-1?Q?kGjmKmQzPg5TFMz5wUGtbZce9oXMknV6iWTo6pNd5jBEjfoB/UQQStqoBA?=
 =?iso-8859-1?Q?kq4eecdSnabHeBNy+2oV5lLnOHNXzB6b+tLVElFWeA0lh5SVzf8Sa81DUD?=
 =?iso-8859-1?Q?Cls6cr4FkkB/cdbMQ2iaikvtcco5AUxylVhaFYffjwNrpsWUDoyBUfIdxk?=
 =?iso-8859-1?Q?9HBKMGeWGGrb1OjW55FgKa49XpppdHsvtd84nZEWkkFnsKmCJFNV45ZW/9?=
 =?iso-8859-1?Q?Xj6/EG9Iggz5ARC8MISu6S8Kii3qVnjeXeLHkiXLq900qtxmsw1fo+FFFm?=
 =?iso-8859-1?Q?jBKJQub+NL/mOQAAe7lAT3hwCiN/X7bIzyKlzH5hwz8QvJbeIJelICcYjl?=
 =?iso-8859-1?Q?nwkMNlmIEp9uKCuxLwkWdliyYSsEPkxpW3xtZrrgt0z20Q?=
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB664020.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aed2e2b5-9750-41b4-4114-08df5a415662
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 00:21:17.8376
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7l7EqXMPlQkcpH0wp0k4bPNWLGkTiXX9ZLSJMMw3gER0aOeZGnCUAO1SdeyRds0lSfiFXJqLPBtRUsPo0zRVNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7506

The ACPI 'video' driver (CONFIG_ACPI_VIDEO) is linked from two objects,=0A=
see below line from drivers/acpi/Makefile:=0A=
=0A=
video-objs			+=3D acpi_video.o video_detect.o=0A=
=0A=
The corresponding source files are:=0A=
=0A=
drivers/acpi/acpi_video.c=0A=
drivers/acpi/video_detect.c=0A=
=0A=
Add a header file which can be included by both files, for anything that=0A=
may need to be shared between them. Initially populate it with a macro=0A=
definition for pr_fmt(), and include it before all other headers (due to=0A=
the pr_fmt() definition).=0A=
=0A=
Signed-off-by: Daniel Dadap <ddadap@nvidia.com>=0A=
---=0A=
 drivers/acpi/acpi_video.c     |  2 +-=0A=
 drivers/acpi/video_detect.c   |  2 ++=0A=
 drivers/acpi/video_internal.h | 14 ++++++++++++++=0A=
 3 files changed, 17 insertions(+), 1 deletion(-)=0A=
 create mode 100644 drivers/acpi/video_internal.h=0A=
=0A=
diff --git a/drivers/acpi/acpi_video.c b/drivers/acpi/acpi_video.c=0A=
index 2a2822516665..2cd1f031bd28 100644=0A=
--- a/drivers/acpi/acpi_video.c=0A=
+++ b/drivers/acpi/acpi_video.c=0A=
@@ -7,7 +7,7 @@=0A=
  *  Copyright (C) 2006 Thomas Tuttle <linux-kernel@ttuttle.net>=0A=
  */=0A=
 =0A=
-#define pr_fmt(fmt) "ACPI: video: " fmt=0A=
+#include "video_internal.h"=0A=
 =0A=
 #include <linux/auxiliary_bus.h>=0A=
 #include <linux/kernel.h>=0A=
diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.c=0A=
index 2050b8ff5384..7fd8cab06b05 100644=0A=
--- a/drivers/acpi/video_detect.c=0A=
+++ b/drivers/acpi/video_detect.c=0A=
@@ -26,6 +26,8 @@=0A=
  * always return acpi_backlight_vendor.=0A=
  */=0A=
 =0A=
+#include "video_internal.h"=0A=
+=0A=
 #include <linux/export.h>=0A=
 #include <linux/acpi.h>=0A=
 #include <linux/apple-gmux.h>=0A=
diff --git a/drivers/acpi/video_internal.h b/drivers/acpi/video_internal.h=
=0A=
new file mode 100644=0A=
index 000000000000..7968ee4f6a23=0A=
--- /dev/null=0A=
+++ b/drivers/acpi/video_internal.h=0A=
@@ -0,0 +1,14 @@=0A=
+/* SPDX-License-Identifier: GPL-2.0-only */=0A=
+/*=0A=
+ * Shared header between acpi/acpi_video.c and acpi/video_detect.c, which =
both=0A=
+ * get compiled into video.o/ko=0A=
+ *=0A=
+ * Copyright (c) 2026, NVIDIA CORPORATION.  All rights reserved.=0A=
+ */=0A=
+=0A=
+#ifndef _ACPI_VIDEO_INTERNAL_H_=0A=
+#define _ACPI_VIDEO_INTERNAL_H_=0A=
+=0A=
+#define pr_fmt(fmt) "ACPI: video: " fmt=0A=
+=0A=
+#endif=0A=
-- =0A=
2.55.0=0A=
=0A=
