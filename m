Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798499842;
	b=rd1we6GcfOYTjX8uH5eopG53qnXXOJKLzRa1x4DaoJ2ZtDT2U/nK/Cl/ikfMol3TwWwH
	 FFI5iUtP7ctB44W0gDQHOrNbV86m+LVlpdtt0PELn0KwmJvfmnTQAMgS7mncH3xsFGAKn
	 UX3uoNSvmNVWY8HFiUp6VK6QxeOtf13iFP7Nf2uqEtc7qnXlm0hI02n+yiYQuGDImrYsb
	 1W282Q8lGcpJI0b0N5HmVag4YVuMVAGZygSD/ZRMzold5G2oHFevJF3vVcopky6vz06pB
	 hEdkdQMZMxYIEsEXqDfWElMcQX1gEt8p86yf7UZZY3sP6KEprMy5ZzJ019bn+d8QyvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499842;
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
	bh=pV+m5V5i5F581apccBui8rzYl57Q71w2aM3wvtmAlOs=;
	b=yNlsy2C7KaJV07uV4BJiv6x+kXIpkumc9o4+SBlqKVTHNzhBU1yDwG0J+b7VnnUV3ilC
	 ntA6roxq/ccw9rf5NoC+5ZcAgHaMGTCa62Hm1ouGe+ry+4qKXEHs2Pyru6J5IB9y0vpKa
	 5uawD4Su9eA0HvIyaqpcMTkN4EHwqGeIQtTvHj8Sl7yXnqovb3d/Hi99Lgj1LcXzkvut7
	 jef2tCyZbSz71Ur4xSgDBZjMXUVhMDf+hpddr+xY8XBsQL/8JRqkOBK/fyFeGDBRdE8at
	 ymnQIrh4NgPXqFe2dukSSnKuZqAaRmA5/DOETFwj6j54vg+2sjLI6mWqQnEJUauoFLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JnTBgzzS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.15
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F02A606A31F;
	Mon, 28 Dec 2026 23:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F02A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JnTBgzzS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SDxyDsv0Cw3jo9fTbUZ8z+9hIdm95kjEctPwO1k0i78WIZj+sidg84XZ0oAvKSIpJN5FlHucJH1tCAXfD2U7vBXbbwc0cN4XZZwanr2Uk4gD/fURftBRYolBJZyS2R6YK8F4VQhEaM0t7kqtFqDHaOHl+mvZEXmGcF6c3NK3+H8bsiqiIDVaX0+2WUc/KOlmX478ITfHIvxdTDOMzw1w/1/I1+ni3VGbXkEKQKWQL1JPicUsspbeZ/OiXjMK1hV6kiDdm3t98nD6GPf2cC5SqWZlBhfxm149cysAXx6HAjsgLW/ELcpoLZvk4obO+CDAA06MkCFOcDjk+p+xAWlpdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pV+m5V5i5F581apccBui8rzYl57Q71w2aM3wvtmAlOs=;
 b=YbN9hHGM5uuod4JcWLtZbvtV2n3Qh8onbN/eD7aoe3Y7WlHcJTpElWv9qwmT4m7UfotoGQ6ynIEIKxBTN1V/jRW8r6QzE0CEXN+zvnoQ1tM503ll1kN9gGsBt5LwvWFQUlyAf/UagxFxVFyvCBRH8sJqtvNFahCu7cOrWimbepkXJKYjt+Rb9hxHIF+PWvBWavsfTap97BiD6vJpgrq7JpmO5vglefoHfcj0XObF3wHuSxWHYQfGCLZu+gmyAYzLWkBN3yE6SAKVQImNfINTgQYNEMZnlHhludBtoyZKpfH3j8FuCvZhGb3nj3HBKveJHxbRg/ACH4sLjbroHnjBrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pV+m5V5i5F581apccBui8rzYl57Q71w2aM3wvtmAlOs=;
 b=JnTBgzzSiLwph3UxUUWL+BGzz35Rph74kl/7WhHsdw4eNAj4NoOz5NvpgjqxqqOv7P+uRP+n+j86lKWoSbLGaMUlrVjVQ+RjQU5mFrn/jch1VF7By3Pn7F5Y27ZZctkq6HCfmoEJn5ilHNNN8bSxqGqQaw4+JazYLQm1DgGLDkzOcoZnhXIQkTlY9cdjB+vn6vU3ap56AznH+w663PRXoIdR69gnb3GupM1HehjUTMTZ4DjclFQzie1kT6vaoBqLeeyxmtp2gpAXsAvgv6VNc1ujDNV6nJaahlx/UP0l7icSg879UIhtUnyRRHELPL3yWNN+fQx4LotfDT507/H3Pw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB664020.namprd12.prod.outlook.com (2603:10b6:8:3e5::8)
 by MW4PR12MB6851.namprd12.prod.outlook.com (2603:10b6:303:20b::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Mon, 28 Dec
 2026 23:17:17 +0000
Received: from DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf]) by DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 23:17:17 +0000
Date: Mon, 28 Dec 2026 17:17:13 -0600
From: Daniel Dadap <ddadap@nvidia.com>
To: Alex <alexknoptech@protonmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] ACPI: video: Fix dark panel after cold boot on Razer
 Blade 15 (2022)
Message-ID: <azLt-eG7aiEA3Rw2@ddadap-lakeline.nvidia.com>
References: <20261220-master-v1-1-211a0831e907@protonmail.com>
 <ayqFLMuAPEXCjFPB@ddadap-lakeline.nvidia.com>
 <FCLAPaHmbVhR024WvSyu_3ePmVAOCAvQ95ZoBGC2KiU5TSBzgiUAg7rjjLVq-e4xujtm_3L_YKV-XMTOailvsRcWDTNC4WembFA6YI02jtE=@protonmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <FCLAPaHmbVhR024WvSyu_3ePmVAOCAvQ95ZoBGC2KiU5TSBzgiUAg7rjjLVq-e4xujtm_3L_YKV-XMTOailvsRcWDTNC4WembFA6YI02jtE=@protonmail.com>
X-ClientProxiedBy: BYAPR05CA0022.namprd05.prod.outlook.com
 (2603:10b6:a03:74::21) To DSVPR12MB664020.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DSVPR12MB664020:EE_|MW4PR12MB6851:EE_
X-MS-Office365-Filtering-Correlation-Id: a30844d7-ea95-4cc8-fffd-08df6538b6cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|18002099003|22082099003|10067099003|261022075727099003|261021135927099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|6133799003|4143699003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Qq65GRYayVDhklYrpat009YVV5rdui08ytKNfxTMizsXHh9zRqp+0XBKPrBN3zK0B3Ar+l7vVrcP/OHt2tIZaIhC/Mg7qOd3qZ/KeJuww/UZbwckbR9vLu3hbvQQnWMl2w+LTAJkrIrbRGxPUas1yMcgC9cREjkffO6DEc/K9gIvixt92z5fwShUbtAnEV8Ub0oamIqktZeuFeuhBtiBJk0OYDV1tE56eHC++dCeSSFEUkd3jIpimAGUqLWzP0ojaakTZqNQiJXp2l0AOe8A17nKwFd7AKZWuksm6HjXg43lVD7mCE2vGwZuxWWvXpN6xv2pb7OCdxW6AzB16J0FNfSQh5ujfSQZp/Sr0u/r+RXRH4tbi94CpBZdEIvUdl+ITmzzdi/ygzQpNFuakOMJ1FxTeOnsY6+gLPC2QKn2550gD90gpl8IdI/okTI2IgYTsUVu073IxEjArCx5OnEySCqfCCOdyHqgLva5gn8jAlfCwgm/64nPo5sCCqz08xVizj3OlfekscLmu033vYlDvGVqOk4osDgGuTZNSGbU/mFWOBaGQTKFMIIxAUblqhgywxhkyDEna0HA5ASW8tDhgb+yqLkUwZsJ5AHEY+vSd6XgKVAVHcAFBLNs7jDzIV5Ot9ZgaLVPaYkeWzg2irwfXIiyopnmhgx29TbSTOxw3Hc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB664020.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021135927099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(6133799003)(4143699003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lI6VmVhjLUYC8KL86xDSOI2rEfKXvNtBjonKBs2qvwEGZCpWuDas3Gufbk26?=
 =?us-ascii?Q?xATttv6m/D6dsqGwUUVxdytlp5G6eOt+HIS3+adOl/4WH6ZicsQq1pRsvZtc?=
 =?us-ascii?Q?RrzgdQzZyJwVo/GKiGKebKU8GOHJQ6ZfVvuX9jVFKNCL8/89EIJH01C9rkdD?=
 =?us-ascii?Q?k3WDvcWIuLAGBVSZ37aacjM64fdj8oyCevBZdiBt3/g5/EBqWZTaToRr41QU?=
 =?us-ascii?Q?1Y7BtEhcEjr5Gne1S17kPV3d1hAU/FEFs4SiwbEYwasFCPtNqM5z8KDk9FZx?=
 =?us-ascii?Q?bwGaK4xUOMLy1Em8FPOKXrDswAN7eajIcq/cIuat4TlCUosKem5QknPhtPW6?=
 =?us-ascii?Q?phK/ZdDb+ZqfSZu7dbavHFclm3DRnKnx2wWFL6E8fcO2GNEopCbZpwblk0Gc?=
 =?us-ascii?Q?ne/rSyiK9rzgGRYgF1H86VGseC2syjiTrR+jT3TsSUSdnBiBBIbyQbUF3EDr?=
 =?us-ascii?Q?dHXOmxCLFv6EXVGKUcKhOjzmQv/kfhnZ76E8HK9n9ItLKfpDcNyfxVx58Xp8?=
 =?us-ascii?Q?be2KTJCKTcA3MUuSo7vNM+yUxmWs1x7AmAAVCHTRsJETGcNm/tJam+7+GwmQ?=
 =?us-ascii?Q?sLS7eYCx073IktfFrhw/IHp/tbwrAEXdtCoUSWqM4ECtE8a/fvcYUZ6P+Oc3?=
 =?us-ascii?Q?EDZg4AJxvAXNqGV1AwwAFgijhpkQUFRJTJ8V8Akb06au6yAbBSSxuu7+H3Od?=
 =?us-ascii?Q?FNSQMXMxBLlp7QYe480qRSRcEB79SfAmN0ruWNtDg2CyPat++MSbNbh6V3uj?=
 =?us-ascii?Q?TqMZsK6s/o7HZBFvSEI25WnEbwHWzclRwvLf4lzxXpHBtPLb2UseGTHgBabT?=
 =?us-ascii?Q?CymJNBLxVtr013sTp6nKOa7uoMhYKXc2PiDs6MthjJy55B/xj2Jebufrvjcb?=
 =?us-ascii?Q?UHIjLer1hS+Di/7lv9jXCdFR7lblsYd6h+NG1fisuAEiGfOXc3wfq9qrJRse?=
 =?us-ascii?Q?CwDIL0wuNz+XNmZcObsO/I0D+qcc0CGTQH0Go7Nk18Yt6Bg0glB8BgA5sd2g?=
 =?us-ascii?Q?zsrmcM7vBoIVK/w9E1x3b75NBJMT7dDDNWUgWKJwXfniGEW42NvYSACMtIqn?=
 =?us-ascii?Q?hN0CAeNVo5zZcvGM20hotnzOdfKHuIYRZy/QybGyPkxyfHMEnew739RPWHgc?=
 =?us-ascii?Q?jmo6OGD+Q7hWnFtyA3rWY90UZ9mNQ4/RUpG2EHAqyBkpkJyn1gCWq7TweegO?=
 =?us-ascii?Q?YGrh87kj1EiPj713EXx7nQCrzM87rgSpvb8J01faML7gBV+OtAT2TiqOWXdW?=
 =?us-ascii?Q?0xdbP2S2jV9rgKft3s8OtmWbhiKud+DW/f3A+tWdVA2xwBEtYfhKADHtjjB8?=
 =?us-ascii?Q?4Z7+YStorT6csdrn1AbNcBcvE1qvdzRlPo24jGZrDVQ6O7pvFa6dISSMfpD/?=
 =?us-ascii?Q?L4XOPirgx+qjb2DFxauVq6Iu4MewBiQ/iDlqHH7AX8tH/0CXH5WosJkguR15?=
 =?us-ascii?Q?fa+AezqF7r81ut/waw8bL/cg8qDMjkpFn7MnTpLHnir0Gs0pAYHc55YI7rdw?=
 =?us-ascii?Q?jXqNVvlVRaLIByK9fJh/enzwAPp7EGDuedeCJ2QGhLsvGIhR3Ib3+Hr+0ZWf?=
 =?us-ascii?Q?3WhTFNSgKnZ0u+rJ+QCdr4zR+wr3zvO1YBpCntn0+vwM8tKgG9Ro5r6JVPsC?=
 =?us-ascii?Q?8J0KRsuUmQc/Yh8e8FranR9nP/+GtjuOTnlOXTWKGScosoB5LI8asNG4sGQ3?=
 =?us-ascii?Q?fKTeyadx3ihcX9t7heGc5IVPwlqxQHwXvzeLCKTxZX5rnGRX?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a30844d7-ea95-4cc8-fffd-08df6538b6cc
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB664020.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 23:17:17.0666
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K59heFZBH8qxqDrWHwqCUOE/2f0sRaKcW+GAnuBIl/KeDwPZ9+elZ3BKBZuc09FlXF47U6Z1vgCrTs4W+DFP+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6851

On Wed, Dec 23, 2026 at 04:22:13PM +0000, Alex wrote:
> Hi Daniel,
> 
> Thanks for the review.
> 
> > Is maximum the best default? Is that what the iGPU sets the brightness to
> > when cold booting? If there's some brightness state retained in hardware/
> > firmware, independently from what systemd-backlight manages, ideally it'd
> > be nice to try to honor that, if possible.
> 
> The EC itself doesn't seem to retain anything: PWMV reads back as 0
> immediately after the source query on a cold boot. The firmware does keep
> a separate level in GNVS (BRTL, 0-100), which is what the GFX0 output
> device's _BQC returns and _BCM updates. I checked it with a small
> read-only module: BRTL (and _BQC) read 100 after a cold boot, after
> changing the brightness, and after a warm reboot, while the EC level
> (PWMV) was 66 and 217 in those runs. So it is a static firmware default
> that doesn't track the actual brightness. Honouring it would give the
> maximum on this machine anyway, which is presumably also what the
> firmware drives the panel at before the switch to EC control.

Alright, if the level is maximum for the (working before backlight source
query) iGPU native handler on a cold boot, then it remains sensible as an
initial default value. Thanks for checking.

> 
> So for v2 I'd keep the maximum as the quirk's default, overridable with
> the new parameter you suggest below.
> 
> > It could make sense to add a command line parameter [...] initialized to a
> > negative value, meaning "leave the level as-is" [...] and the quirk can
> > set the new property if the user hasn't already set it themselves.
> 
> Agreed, I'll do that for v2.
> 
> > I'd accept either the ACPI video driver or the EC backlight driver as
> > appropriate places for this quirk, but I think the EC backlight driver
> > makes a little more sense.
> 
> One concern with moving it. The backlight goes dark at the source query,
> i.e. when the GPU driver probes, which on this machine happens in the
> initramfs. video.ko is always pulled in along with i915, but
> nvidia-wmi-ec-backlight is not: dracut's drm module currently only adds
> drivers/video/backlight and privacy screen providers from
> drivers/platform/x86. With the quirk in the EC backlight driver, the
> passphrase prompt would stay dark on a stock setup until the module is
> also added to the initramfs.
> 
> I see two options:
>  1) keep the quirk in video_detect.c, but move the shared WMI wrappers
>     into include/linux/platform_data/x86/nvidia-wmi-ec-backlight.h so
>     nothing is duplicated, with the parameter living there; or
>  2) move it into nvidia-wmi-ec-backlight as you suggest, and send a
>     dracut change to include the module when the WMI GUID is present.
> 
> Do you have a preference? I lean towards 1) since it works without
> initramfs changes, but I'm happy to go with 2).
> 

I agree that since this gets triggered by the backlight type detection
code, which lives in the ACPI "video" kernel module, is triggered via the
probe process initiated by the native backlight handler, and the EC driver
is likely to be missing from the initramfs, that keeping the quirk code in
video_detect.c is the practical choice. I'm not sure that it makes sense
for the parameter to live in the header file, but moving the helper there
as a static inline would make sense.

I'd defer to the ACPI video maintainers as to whether they'd rather have
this quirk live in the EC backlight driver as I originally suggested, but
given the constraints you mentioned I'm personally okay with having it in
the ACPI video driver now.

Another simpler option, if the native handler works after the system is
fully booted, would be to simply avoid activating the EC backlight handler
at all by making the quirk force native control, bypassing the call to the
WMI-wrapped source query method which has the side effect of switching the
active backlight source to the EC backlight handler. It's not necessarily
the "right" thing to do, if the intention is to favor EC backlight control
on this system, and the side effect is an intentional design choice, but I
think it's a lot simpler for the purposes of working around this behavior.

> > "ACPI: video: " should be defined in the pr_fmt macro.
> 
> Will do.
> 
> Thanks,
> Alex
> 
> 
> On Tuesday, December 22nd, 2026 at 9:12 AM, Daniel Dadap <ddadap@nvidia.com> wrote:
> 
> > On Sun, Dec 20, 2026 at 07:01:38PM -0500, Alex Knop via B4 Relay wrote:
> > > From: Alex Knop <alexknoptech@protonmail.com>
> > >
> > > On the Razer Blade 15 (2022) the internal panel goes dark during early
> > > boot after a cold boot, as soon as the GPU driver loads, and stays dark
> > > until userspace (systemd-backlight) restores a brightness level. With
> > > i915 in the initramfs this hides the LUKS passphrase prompt. Warm
> > > reboots are not affected.
> > >
> > > The cause is the firmware's WMI brightness method (\_SB.PC00.AWMI.WMAA).
> > > Querying the brightness source, which nvidia_wmi_ec_supported() does on
> > > the first acpi_video_get_backlight_type() call, is not side-effect free:
> > > the GET also switches the EC to EC brightness control:
> > >
> > >     Case (0x02)
> > >     {
> > >         If ((MODF == Zero))
> > >         {
> > >             \_SB.PC00.LPCB.EC0.SCPS |= 0x40
> > >             Return (0x02)
> > >         }
> > 
> > Interesting side effect. It makes some amount of sense, I suppose (use EC-
> > driven backlight if the OS supports it, fall back to GPU-driven otherwise),
> > but I hate it.
> > 
> > >
> > > After a cold boot the EC brightness level (EC0.PWMV) is still 0 at this
> > > point, so the backlight turns off. After a warm reboot the EC keeps its
> > > mode and level from the previous boot, so nothing visible happens.
> > >
> > > Add a DMI quirk which, once the source query has reported EC control,
> > > sets the EC brightness level to the maximum if it reads back as 0.
> > > Userspace still restores its saved brightness level later as before.
> > 
> > Is maximum the best default? Is that what the iGPU sets the brightness to
> > when cold booting? If there's some brightness state retained in hardware/
> > firmware, independently from what systemd-backlight manages, ideally it'd
> > be nice to try to honor that, if possible.
> > 
> > This is probably a silly concern, but I wonder whether anybody would want
> > their backlight to actually stay dark until systemd-backlight sets it. It
> > could make sense to add a command line parameter (most likely to the EC
> > backlight driver, but it could also make generic sense in backlight core)
> > that lets a user set a desired initial backlight level, rather than making
> > this behavior totally unconditional on systems with the quirk applied.
> > 
> > Such a parameter could be initialized to a negative value, meaning "leave
> > the level as-is", or overriden to a user-set value, which would let users
> > set an explicit value if they do want a blank screen, or if they want to
> > avoid the blank screen but don't want maximum brightness, either. Then we
> > could add the quirk to the EC backlight driver instead of the ACPI video
> > driver (there's another reason I think the quirk makes sense in the EC
> > backlight driver, which I'll get into below) and the quirk can set the new
> > property if the user hasn't already set it themselves.
> > 
> > >
> > > Signed-off-by: Alex Knop <alexknoptech@protonmail.com>
> > > ---
> > > Tested on a Razer Blade 15 (2022), BIOS 2.06, with a Fedora 7.3.9
> > > kernel. The LUKS prompt is visible after cold boots, and the EC level
> > > is still restored by systemd-backlight afterwards. ACPI dump and boot
> > > logs available on request.
> > > ---
> > >  drivers/acpi/video_detect.c | 71 ++++++++++++++++++++++++++++++++++++++++++++-
> > >  1 file changed, 70 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.c
> > > index 2050b8ff5..6049a07d8 100644
> > > --- a/drivers/acpi/video_detect.c
> > > +++ b/drivers/acpi/video_detect.c
> > > @@ -77,6 +77,49 @@ find_video(acpi_handle handle, u32 lvl, void *context, void **rv)
> > >  	return AE_OK;
> > >  }
> > >
> > > +static bool nvidia_wmi_ec_init_level;
> > > +
> > > +static acpi_status nvidia_wmi_ec_level_call(enum wmi_brightness_mode mode,
> > > +					    u32 val, u32 *ret)
> > > +{
> > > +	struct wmi_brightness_args args = {
> > > +		.mode = mode,
> > > +		.val = val,
> > > +	};
> > > +	struct acpi_buffer buf = { (acpi_size)sizeof(args), &args };
> > > +	acpi_status status;
> > > +
> > > +	status = wmi_evaluate_method(WMI_BRIGHTNESS_GUID, 0,
> > > +				     WMI_BRIGHTNESS_METHOD_LEVEL, &buf, &buf);
> > > +	if (ACPI_SUCCESS(status) && ret)
> > > +		*ret = args.ret;
> > > +
> > > +	return status;
> > > +}
> > 
> > It's a little bit unfortunate to do this here, and duplicate (an admittedly
> > very small amount of) code from the EC backlight driver. I'd accept either
> > the ACPI video driver or the EC backlight driver as appropriate places for
> > this quirk, but I think the EC backlight driver makes a little more sense.
> > 
> > > +
> > > +/*
> > > + * On some models querying the brightness source switches the EC to EC
> > > + * brightness control, while after a cold boot the EC brightness level is
> > > + * still 0. This turns the panel backlight off until userspace restores a
> > > + * brightness level, hiding early boot output such as a disk unlock prompt.
> > > + * Set the level to the maximum when it is 0, as the backlight was on before.
> > > + */
> > > +static void nvidia_wmi_ec_set_initial_level(void)
> > > +{
> > > +	u32 level, max;
> > > +
> > > +	if (ACPI_FAILURE(nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_GET, 0,
> > > +						  &level)) || level)
> > > +		return;
> > > +
> > > +	if (ACPI_FAILURE(nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_GET_MAX_LEVEL,
> > > +						  0, &max)) || !max)
> > > +		return;
> > > +
> > > +	pr_info("ACPI: video: EC backlight level is 0, setting it to %u\n", max);
> > 
> > "ACPI: video: " should be defined in the pr_fmt macro. I have a patch
> > https://lore.kernel.org/linux-acpi/20261215163526.214291-1-ddadap@nvidia.com/
> > out for review which adds:
> > 
> > +#define pr_fmt(fmt) "ACPI: video: " fmt
> > 
> > to video-detect.c; if the quirk stays in here, you should do the same, and
> > it's a trivial resolve between the patches regardless of which lands when.
> > 
> > > +	nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_SET, max, NULL);
> > > +}
> > > +
> > >  static bool nvidia_wmi_ec_supported(void)
> > >  {
> > >  	struct wmi_brightness_args args = {
> > > @@ -96,7 +139,13 @@ static bool nvidia_wmi_ec_supported(void)
> > >  	 * If brightness is handled by the EC then nvidia-wmi-ec-backlight
> > >  	 * should be used, else the GPU driver(s) should be used.
> > >  	 */
> > > -	return args.ret == WMI_BRIGHTNESS_SOURCE_EC;
> > > +	if (args.ret != WMI_BRIGHTNESS_SOURCE_EC)
> > > +		return false;
> > > +
> > > +	if (nvidia_wmi_ec_init_level)
> > > +		nvidia_wmi_ec_set_initial_level();
> > > +
> > > +	return true;
> > >  }
> > >
> > >  /* Force to use vendor driver when the ACPI device is known to be
> > > @@ -119,6 +168,12 @@ static int video_detect_force_native(const struct dmi_system_id *d)
> > >  	return 0;
> > >  }
> > >
> > > +static int video_detect_nvidia_wmi_ec_init_level(const struct dmi_system_id *d)
> > > +{
> > > +	nvidia_wmi_ec_init_level = true;
> > > +	return 0;
> > > +}
> > > +
> > >  static int video_detect_portege_r100(const struct dmi_system_id *d)
> > >  {
> > >  	struct pci_dev *dev;
> > > @@ -884,6 +939,20 @@ static const struct dmi_system_id video_detect_dmi_table[] = {
> > >  		},
> > >  	},
> > >
> > > +	/*
> > > +	 * Models where querying the nvidia-wmi-ec brightness source switches
> > > +	 * the EC to EC brightness control while the EC level is still 0 after
> > > +	 * a cold boot, turning the backlight off.
> > > +	 */
> > > +	{
> > > +	 .callback = video_detect_nvidia_wmi_ec_init_level,
> > > +	 /* Razer Blade 15 (2022) */
> > > +	 .matches = {
> > > +		DMI_MATCH(DMI_SYS_VENDOR, "Razer"),
> > > +		DMI_MATCH(DMI_PRODUCT_NAME, "RZ09-0421"),
> > > +		},
> > > +	},
> > > +
> > >  	/*
> > >  	 * Models which have nvidia-ec-wmi support, but should not use it.
> > >  	 * Note this indicates a likely firmware bug on these models and should
> > >
> > > ---
> > > base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> > > change-id: 20261220-master-6edd92ac5845
> > >
> > > Best regards,
> > > --
> > > Alex Knop <alexknoptech@protonmail.com>
> > >
> > >
> > 
