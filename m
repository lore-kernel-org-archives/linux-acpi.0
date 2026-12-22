Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797948724;
	b=hK74XVULCYaIwL1g8IB81ULZ0cA1/hkn0ezB34WRKZuMNtTZhWTLL0nncOmW3dZclbmY
	 q0ftf+V/VxsqGkxDB0vA+zxPf/s5d3tiQMAyeHuf6WJHJPAtbFYb1kSNykce6mW4ur1ts
	 6/pYVQapaYCTZjyRox5I2EM43h5qEVPKVq7qDVmiRgqQ4fba8cExCULKE90actOjpzYKc
	 J7Jf8Xl3b23lZKFb8EspZF1NqScGmWzpdoEIIT07ANneo+ifBPdTNKSusmYAVBgQaQnto
	 r9LVr04EvZ0xMVkNW4jxUG47O7NamNVhrK307/qTHcHMXla92IkM5Te1zxbRaFeHwpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948724;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=N2gyZm6q+aMXOl+OuD++ZGSdGqDNfEZK9SIIlrBzoPc=;
	b=W8XmAhOiN6YSVN+77gec7v53qHJTkNN8QarCYmidtg2XMs9Be/vatclgyqpwwgJpI6PQ
	 2Y9Lm9jqHjgiqZl+V4IYYbyihVi7hkFaAMbX87rd4PH1n9eVcgMppRZiGRYcilatCHyM1
	 T6+HFbQ3kGEUOE9LmHfPJGjLp5xWyiUwcgU8KW/He2HRuEfgVOvwxvJpFD8axJDEXyuwL
	 kS705wBqDrfv8tK3IzlxRE3YM/otBFm035ikJKLjUwcZB/3PPTzrf8bLIfiBWYupC2cmz
	 BU93wSgn2hl3P0B7MKDRo1TDE4wAu22pLaoNr0hpbDBeso26Y/9K7rFdgWV7DF4HSYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N31FIjOo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.65
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010065.outbound.protection.outlook.com [52.101.46.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA734606A336;
	Tue, 22 Dec 2026 14:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA734606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N31FIjOo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k9PNezgpICCyhO4OdYsfaZYCZhr/y2p+9NrooqvYkXqHBk8RfwP7833rAJi621VL6BNrO1iIiNEcr2zl92sknfvys6QqZroclK/xYExH3l+45LX8YoEoDUlT7X5GES4Ym15FdauPBRzu1q8YnD3xOE4Ge5Cd5X0QZaMhiz+FdIUY9ws46Jci/C0kILAHT9JeECCWzdi4a3iZJ+O7EcrUhJ+wWVb04NAl5Pb4/Q2BeuMjSD+PCweGCXZlF2sIVLHZ070iprW8ftP9ZuNBpG14D7YEejUdKDJj8nCmOefMrhT89SApeZjqbhxsx00jKC3jJmjp5TeJuij8LGaz0Wb96g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N2gyZm6q+aMXOl+OuD++ZGSdGqDNfEZK9SIIlrBzoPc=;
 b=uVbGSYE0V58VCmPgk99mrV+f7yIUz5mzqYkQmSPledEcyOaCSduKWuzttUZE30IUm8v0voJkhBGXGygWe1kRq1WDBJgC2XjMjunpPn+UojngTRCr+M1xhvrXV0zgfZQ1yVDaBLCnoaeM0Xw6m1k1rMUssum9+a7MSQPSsp5Ki2mOZnLONsLcfqtYI2h9paBHnYvDV5+Uc/XFxvJbHhIL4Sura7yPbH2zj2EANPipmNqi26AHvLB620veODIorOvRp6uY9BUtV2xk9bWUujIX+YikVFabd0rC8o+3bSqFaJ04kne7/eHVJqtOrZTB6O/nmz0MJSnFRgC7Mxg6jiTXgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N2gyZm6q+aMXOl+OuD++ZGSdGqDNfEZK9SIIlrBzoPc=;
 b=N31FIjOomhodv3CIgs0f5au91tSVqSzeAij/AKDz54X7+3sUyjQ8HY19A6qxJPWJ+1VRLdIptFPaMShWMuvtp7shEaQ/L+/syK842k9KAPpWQr/JjSiKTmdyHvGjBBgRxHvrEjPMGknFihvWoAQyGwrxA+oJH7126haeCwQ/Y/Ln8Sw6C5DDlkGQp3Db0dgfHJHR+1mUoG2uyFGwY7s1RbKsdFS/CrEQiiU9VMbqnHHXbeK2Q76vyEnwzzCxut+OrDhKIt3hq6yl4IdCojYJ/zj+UZOmtdcGExEGEUmh9OkicgZWa+XD7WVrQ7Ze9VtDLVVIJYJ7Pliwx0Mb7/FTXA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB664020.namprd12.prod.outlook.com (2603:10b6:8:3e5::8)
 by DS0PR12MB6414.namprd12.prod.outlook.com (2603:10b6:8:cd::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 14:11:59 +0000
Received: from DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf]) by DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf%4]) with mapi id 15.21.0731.005; Tue, 22 Dec 2026
 14:11:58 +0000
Date: Tue, 22 Dec 2026 08:11:56 -0600
From: Daniel Dadap <ddadap@nvidia.com>
To: alexknoptech@protonmail.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] ACPI: video: Fix dark panel after cold boot on Razer
 Blade 15 (2022)
Message-ID: <ayqFLMuAPEXCjFPB@ddadap-lakeline.nvidia.com>
References: <20261220-master-v1-1-211a0831e907@protonmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220-master-v1-1-211a0831e907@protonmail.com>
X-ClientProxiedBy: BY3PR03CA0003.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::8) To DSVPR12MB664020.namprd12.prod.outlook.com
 (2603:10b6:8:3e5::8)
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
X-MS-TrafficTypeDiagnostic: DSVPR12MB664020:EE_|DS0PR12MB6414:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b6e4336-d076-4243-4f79-08df60358acb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|56012099006|261021135927099003|261021121427099003|261021123027099003|3023799007|261009223027099003|10067099003|5023799004|11063799006|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261102123227099003|261026121527099003|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	6alKTS9G8enLvQUl1r6yuGwOjFyQuDVavoXLS3b8Gy1oj+5JdjmUrTv9RGJXghPrzCSkVoSAxdhNlIDXpFRx4kWQw/2bwzLXGn8EdUWTLSfUELelyVYHyaojtDIkGKPqAmpG76ntwCl1qYdzlHeyYVGWvyUJtP2w7Adnk2vbCxLfZR2zA71151v7UZA2GKoVQeFdObNiO2I+emsLSBUNYgZEEz66Qc+QAfApCeChrv4iXkjjfilkTk1No41irnXh2VQNKvMBXxiWWDSY+TGZwf+rZdMlhr4ybDSkAYlOhk4KEyrre0fsiNnXou4VFQjmrqFDAsSUF8+wVtXSgACh+nU/UG7dphB4x6ptg5g09JnuLN5poD/pZy60remsUufDr2oCLbLLVvKHbmtnPb/06XNKyymNstu7zYeu0XNhANJZYE2i4R27kOORtGBslhQo6qUDjM1jiuFnVImcKjKjJYX8RvUD6o/QkWnY2SH5pDDLzYeF3LcV1Z1TSO/vMk2xZaI5Vbi3zpjcGpWOghfov4y+aEpO7gt46dHQMTRq5q5VBuXgMJW/YIbPi+u8Pkt7wsgR85rqwPRn6VO93SU7NaJwJRf9XDkI68PIzgrfWxT1MHA/lAM3J34pAfGJ6mar/t/zApX0fpnx1m56UkE6f1m1uBFYY7PumnoZVtgu7OA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB664020.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(56012099006)(261021135927099003)(261021121427099003)(261021123027099003)(3023799007)(261009223027099003)(10067099003)(5023799004)(11063799006)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261026121527099003)(6133799003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MTMnCOQ9tKlm2wVScNdxNIdjiaouZyJCNSaOiDUjLYs+x7Jb8Or+eujZGZZa?=
 =?us-ascii?Q?M4sJ4STjqxtznIDwatMs7UL9IC6EsVGcLd1crziqgVhaRshAcmq3E7LYIqzA?=
 =?us-ascii?Q?CGv367sIWCDo0lucPxbrN5s1QSn5vxw5mnEX+nYk9jzPIjYX8lwoDGkQN9CS?=
 =?us-ascii?Q?SHpGz2BnoKB6dTgtbncjfCppjPPolhj3iawkInhha2l9AGOdkkK9sVi9HEqB?=
 =?us-ascii?Q?4XwJGkfWcDYWYBHvu63oiwHWuw822VDE/wOnQc/1IV8OXXj5tO9E4XL2bYZ1?=
 =?us-ascii?Q?R0D8vC2JITIQY1nFbjRLqceeQLATJRw/Zkq8O4y15k0Vck3ir0U2i7qd72lt?=
 =?us-ascii?Q?rx6qu6hlYo1rKPxijQrjWACXDnc8X4L/Xm5Fj1E7jtSSU1iguWaM9FHAoNk1?=
 =?us-ascii?Q?+EFeXISsHRqSkFytUMXmI8gX1inXrmBhTPqoDACDsV17ipvlFFexLpOVVl07?=
 =?us-ascii?Q?vNE+ZVXQqRI/fbyT/bsCdlCeiGNAN9Rqs35+YB5zNxb+XbkTr0jFWv5qU+YF?=
 =?us-ascii?Q?B/+l/v8WITXztx7LoZ3rHWHxYfGzyKrhb88xlUeF+/eSSFL5i7ExiFa6/90d?=
 =?us-ascii?Q?SyIKhHyyr4yiDtHcm7Eaq/EQ+ivaLk7+iNE8AuXezP6HREd/0jh0catSFvcK?=
 =?us-ascii?Q?uRGFDdFYMMFvVQUOv17C32OYLCS3nnnh9XoFxIlq6UC8JFDEgukyqYt/dn0s?=
 =?us-ascii?Q?fJtKXavsE3CFmtCmp3NAtVpwSCNBk80zeEINO+Dyjgja7eVcMziE7p8h1UYk?=
 =?us-ascii?Q?TsfBfcQyH0ewjxzOHuRhDtBjcIZdjV5yJTUDshr68dJlJF44WuuN2PGxn13h?=
 =?us-ascii?Q?xntppxC0i3O5tclMLL/H5y7UL+EeXmYTg83hAijOubwwtwduW+T55UyP2gaM?=
 =?us-ascii?Q?JFAarptb998BDxIQxULjoLA+CutbGgAdz3kT/hSL9OyhfvjymuyIaznwGWX6?=
 =?us-ascii?Q?ZWwFjml25CSIZ1zbuWcBBDi5kArSavG4vSVX/Eh0LzL4PTJj/FlEAvQ1Hq50?=
 =?us-ascii?Q?lpWDVLOus6/wOQ181f1uYm/zUe569fv9pBgI3ZLoRT7VgOOzascWPMpiSZiv?=
 =?us-ascii?Q?MnF+sjYVDEv6aFYPtDjYafYzmJ4vvHtY+9vcV+lFpFKysQpZ2S/QOBv/FkaE?=
 =?us-ascii?Q?HRJs/+2CDvy4rKAUDzdqT0q2LAh0zsRHqtj47SP/STpBmdvdflB19isKHVW/?=
 =?us-ascii?Q?PB3C9YPIgvHaUNfMGEHNiaMHl2IBgFWV5+ZjhMcqyUbYgFh+JTeVHi0yXJKh?=
 =?us-ascii?Q?RwKwG7fewYecpiLBblpx0q6I5IGfIQKPQS9ctbXYCsKK51wWCE9eiubkhDWB?=
 =?us-ascii?Q?3O1jvwWIo4Pli5ICwTZOZoY1bhXaAjVW1cnqJp6qGtjViNX+v4roOYn6BAO+?=
 =?us-ascii?Q?YGfToq+A7Zfi6wB6HX0L5BHwXWvcJhGJxUa9UKNNCdj3ar9MyHJB/U7ZxZTA?=
 =?us-ascii?Q?nsSO3XqB9+b1RMAXaVIV1l8oFnhPtUkCdra8vyU7BUenuXluWjy3EwiYJ0lb?=
 =?us-ascii?Q?6Vq0cn4AQMDegop7uOnc5ck32TKwIYUYQky5TkBehvvkYg2bA3vNUDx13Irl?=
 =?us-ascii?Q?NHLH+MHr8RXexom7Mf9NkA9V6bs702Yi3+6iWz0MF9xd2ATvJaDF9Js4u4m5?=
 =?us-ascii?Q?s35iFra7Xa7DnQabzW3+Zr3DXC94CrIPv0EYGzmRbMb8TiHitS1EpUnZDOju?=
 =?us-ascii?Q?OHr+X3zlqOl357JcKdbU7QNeqJKdQQFDMZ/FxVBMMJ2Xf0/y8WkkxpYj63DN?=
 =?us-ascii?Q?Hz0S9f3z5w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b6e4336-d076-4243-4f79-08df60358acb
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB664020.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:11:58.9036
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mk4PQt+J/sNFyKis75Gk+R3uAnccRFMqPL0lfxJjWW5CB35OZ2YjUfjQaHeUb1Z8/IRLqfbDvnzrxsRXkJuCyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6414

On Sun, Dec 20, 2026 at 07:01:38PM -0500, Alex Knop via B4 Relay wrote:
> From: Alex Knop <alexknoptech@protonmail.com>
> 
> On the Razer Blade 15 (2022) the internal panel goes dark during early
> boot after a cold boot, as soon as the GPU driver loads, and stays dark
> until userspace (systemd-backlight) restores a brightness level. With
> i915 in the initramfs this hides the LUKS passphrase prompt. Warm
> reboots are not affected.
> 
> The cause is the firmware's WMI brightness method (\_SB.PC00.AWMI.WMAA).
> Querying the brightness source, which nvidia_wmi_ec_supported() does on
> the first acpi_video_get_backlight_type() call, is not side-effect free:
> the GET also switches the EC to EC brightness control:
> 
>     Case (0x02)
>     {
>         If ((MODF == Zero))
>         {
>             \_SB.PC00.LPCB.EC0.SCPS |= 0x40
>             Return (0x02)
>         }

Interesting side effect. It makes some amount of sense, I suppose (use EC-
driven backlight if the OS supports it, fall back to GPU-driven otherwise),
but I hate it.

> 
> After a cold boot the EC brightness level (EC0.PWMV) is still 0 at this
> point, so the backlight turns off. After a warm reboot the EC keeps its
> mode and level from the previous boot, so nothing visible happens.
> 
> Add a DMI quirk which, once the source query has reported EC control,
> sets the EC brightness level to the maximum if it reads back as 0.
> Userspace still restores its saved brightness level later as before.

Is maximum the best default? Is that what the iGPU sets the brightness to
when cold booting? If there's some brightness state retained in hardware/
firmware, independently from what systemd-backlight manages, ideally it'd
be nice to try to honor that, if possible.

This is probably a silly concern, but I wonder whether anybody would want
their backlight to actually stay dark until systemd-backlight sets it. It
could make sense to add a command line parameter (most likely to the EC
backlight driver, but it could also make generic sense in backlight core)
that lets a user set a desired initial backlight level, rather than making
this behavior totally unconditional on systems with the quirk applied.

Such a parameter could be initialized to a negative value, meaning "leave
the level as-is", or overriden to a user-set value, which would let users
set an explicit value if they do want a blank screen, or if they want to
avoid the blank screen but don't want maximum brightness, either. Then we
could add the quirk to the EC backlight driver instead of the ACPI video
driver (there's another reason I think the quirk makes sense in the EC
backlight driver, which I'll get into below) and the quirk can set the new
property if the user hasn't already set it themselves.

> 
> Signed-off-by: Alex Knop <alexknoptech@protonmail.com>
> ---
> Tested on a Razer Blade 15 (2022), BIOS 2.06, with a Fedora 7.3.9
> kernel. The LUKS prompt is visible after cold boots, and the EC level
> is still restored by systemd-backlight afterwards. ACPI dump and boot
> logs available on request.
> ---
>  drivers/acpi/video_detect.c | 71 ++++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 70 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.c
> index 2050b8ff5..6049a07d8 100644
> --- a/drivers/acpi/video_detect.c
> +++ b/drivers/acpi/video_detect.c
> @@ -77,6 +77,49 @@ find_video(acpi_handle handle, u32 lvl, void *context, void **rv)
>  	return AE_OK;
>  }
>  
> +static bool nvidia_wmi_ec_init_level;
> +
> +static acpi_status nvidia_wmi_ec_level_call(enum wmi_brightness_mode mode,
> +					    u32 val, u32 *ret)
> +{
> +	struct wmi_brightness_args args = {
> +		.mode = mode,
> +		.val = val,
> +	};
> +	struct acpi_buffer buf = { (acpi_size)sizeof(args), &args };
> +	acpi_status status;
> +
> +	status = wmi_evaluate_method(WMI_BRIGHTNESS_GUID, 0,
> +				     WMI_BRIGHTNESS_METHOD_LEVEL, &buf, &buf);
> +	if (ACPI_SUCCESS(status) && ret)
> +		*ret = args.ret;
> +
> +	return status;
> +}

It's a little bit unfortunate to do this here, and duplicate (an admittedly
very small amount of) code from the EC backlight driver. I'd accept either
the ACPI video driver or the EC backlight driver as appropriate places for
this quirk, but I think the EC backlight driver makes a little more sense.

> +
> +/*
> + * On some models querying the brightness source switches the EC to EC
> + * brightness control, while after a cold boot the EC brightness level is
> + * still 0. This turns the panel backlight off until userspace restores a
> + * brightness level, hiding early boot output such as a disk unlock prompt.
> + * Set the level to the maximum when it is 0, as the backlight was on before.
> + */
> +static void nvidia_wmi_ec_set_initial_level(void)
> +{
> +	u32 level, max;
> +
> +	if (ACPI_FAILURE(nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_GET, 0,
> +						  &level)) || level)
> +		return;
> +
> +	if (ACPI_FAILURE(nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_GET_MAX_LEVEL,
> +						  0, &max)) || !max)
> +		return;
> +
> +	pr_info("ACPI: video: EC backlight level is 0, setting it to %u\n", max);

"ACPI: video: " should be defined in the pr_fmt macro. I have a patch
https://lore.kernel.org/linux-acpi/20261215163526.214291-1-ddadap@nvidia.com/
out for review which adds:

+#define pr_fmt(fmt) "ACPI: video: " fmt

to video-detect.c; if the quirk stays in here, you should do the same, and
it's a trivial resolve between the patches regardless of which lands when.

> +	nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_SET, max, NULL);
> +}
> +
>  static bool nvidia_wmi_ec_supported(void)
>  {
>  	struct wmi_brightness_args args = {
> @@ -96,7 +139,13 @@ static bool nvidia_wmi_ec_supported(void)
>  	 * If brightness is handled by the EC then nvidia-wmi-ec-backlight
>  	 * should be used, else the GPU driver(s) should be used.
>  	 */
> -	return args.ret == WMI_BRIGHTNESS_SOURCE_EC;
> +	if (args.ret != WMI_BRIGHTNESS_SOURCE_EC)
> +		return false;
> +
> +	if (nvidia_wmi_ec_init_level)
> +		nvidia_wmi_ec_set_initial_level();
> +
> +	return true;
>  }
>  
>  /* Force to use vendor driver when the ACPI device is known to be
> @@ -119,6 +168,12 @@ static int video_detect_force_native(const struct dmi_system_id *d)
>  	return 0;
>  }
>  
> +static int video_detect_nvidia_wmi_ec_init_level(const struct dmi_system_id *d)
> +{
> +	nvidia_wmi_ec_init_level = true;
> +	return 0;
> +}
> +
>  static int video_detect_portege_r100(const struct dmi_system_id *d)
>  {
>  	struct pci_dev *dev;
> @@ -884,6 +939,20 @@ static const struct dmi_system_id video_detect_dmi_table[] = {
>  		},
>  	},
>  
> +	/*
> +	 * Models where querying the nvidia-wmi-ec brightness source switches
> +	 * the EC to EC brightness control while the EC level is still 0 after
> +	 * a cold boot, turning the backlight off.
> +	 */
> +	{
> +	 .callback = video_detect_nvidia_wmi_ec_init_level,
> +	 /* Razer Blade 15 (2022) */
> +	 .matches = {
> +		DMI_MATCH(DMI_SYS_VENDOR, "Razer"),
> +		DMI_MATCH(DMI_PRODUCT_NAME, "RZ09-0421"),
> +		},
> +	},
> +
>  	/*
>  	 * Models which have nvidia-ec-wmi support, but should not use it.
>  	 * Note this indicates a likely firmware bug on these models and should
> 
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261220-master-6edd92ac5845
> 
> Best regards,
> -- 
> Alex Knop <alexknoptech@protonmail.com>
> 
> 
