Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798602820;
	b=J8KvfZ536mz/wAs6r3Yhz8wKTppZ66wGs0v5jOHLy89nGq9vqa9c1Cg2AJrt0CxBlWVC
	 i6fqPx3CsFW773hZFREXtOhIBC3GIqvu5l0tNhn3w5JZlS0q0A4jpHWXZFIWec6oBt0hy
	 fDIRKVJYCROVsyI0sVvJgXbh/H5Wd06jrTjHNoow2OQmvXNXYadEPWfiFe1BkteDEmAiD
	 lQLpLoy0NfS4VoCMYxz/xz5YRu5TgM3c3yMfZkjVHYrzQCWGKu3VstAg0aEK20aic17di
	 KBIztL+t/09oUUd9jttPbEp5cc5EmPP03LfCxrO6gGfTd8jhAhtuheW4KGAn5xfnZYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602820;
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
	bh=5/j13ivSNqzHtYk5aTiTeAg11658ddYInE8FYMUenjQ=;
	b=MwuFN1TYQ+vJa42wn9kLjmP/pVIVVq4Hiz2ZVJ+qZhj8yKju7+wANZrMv/6100fM7q2B
	 IL0KvQGfO8lRxhX4NkgwNJfJTeJv8NkADDOmXg1/VUb7rViYAZtklD2IQz5VlQiNTMDvk
	 sj4Ftmx5ewBmslbZgpbWNbky98v6w6e/76Rz2Tw9pWbWe/mRyqlKYnuvpXtRWODK9szls
	 fCAUgKYV41hamCAysdJ20W73iy/Zgw4mZ6VDCSjAe0eI7qwFoUKeCt/ST2tQ2dU61Krxr
	 SkREyGnfsBi4EBXFzjg5b6BWdHaLfte17fht0tiVeB7xTV4zOtwrqkxB27H4Z/2utLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YpwJF4wH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.9
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011009.outbound.protection.outlook.com [40.93.194.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AE1606A31F;
	Wed, 30 Dec 2026 03:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2AE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YpwJF4wH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C3zz0HRPhY/SRPb7cEUeTH2lk5JxTuX7aacW9Lxz5CoPWS0tZPHqRuR2+T7vfMMojoCUp5PFvmLxxGs4nbt4Pe1BBg5PjobiepnNFbCBBtcefjwl5qipVaB/J4yFs2n3rHgZRX2ZesXMLzJdo8lqCOG3YNP7ws9frRHir3/l/bk8lK7+y6r7y8nciJBLyCARlI39OJhWcFUtgTBDMUWyqN5XKoLeyedEeWRTPwu3uakeiLRPFeU6rX/zB35PZ7EE7YFfrrhpxa17hcxBmMV6TZ7IF/Gpgdd3jyQn3QO0wtMoMDOsxKyoc44WTQp+AwkNgv5SzmRCO01JUHazerZw+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5/j13ivSNqzHtYk5aTiTeAg11658ddYInE8FYMUenjQ=;
 b=AP1xK/XULQHrHwwsmi8iqFH3QgVKdf/RAYuocoV2hAK72QX2ETFUzvSBDj/ivM0Sysv7OVHUuhZMv/8EgVi+o61q9GlRMHSg6URwXK7JfNJYrBVTjy+/2XHPkpiSy7K10GFolMZfUVEhKsMFAeWLKknQ+YAn5BBJmSozUVD5RRbKd0XuMdL8aPIawEuJ1IkN39Lz4dR/jKneZc+y0OO9iv/IpMtZ6Yj/+kAzzeFiqRGiU1T7cCp4t6YAp77Zp6+ay6rtyjh01hFcQIIH6yRsqzyWWWlimEiRyY1Pj7P91Qs1QrF1vXmbYzmNFIkOoUwvZVQcNhWFVJ7HaW8fD0Aa5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5/j13ivSNqzHtYk5aTiTeAg11658ddYInE8FYMUenjQ=;
 b=YpwJF4wHWTXWNHRRecdtzBlCrKVUK0XAeXPmF+wKtwAxN4IRN9MgPY6cH+dmf0IxMj8Nku1vteMzvMIg97MR5UssqHjhuNORLui7x7hVxZgIOC+r77zxY0O8RAtJ7wZ10KJYmBtmaT+ULT/FHZsT0/uKDudS8suwVLjxQFoZAAFnW/qVml9AarCaVh5z18GlpQthhYAvhDdHYmrrwsOrtubksJSX8DbRpTWKHwwELpDwvK7tq3Rypv5OBvsjF5PPwb8shD31fUnmm6P/h1RyK/RO4vi57ku7RPcPvsELA+21cy/CSz5WjkjhCQ1YmIUeNnQNIwLi7G3RSdzFQr+osg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB664020.namprd12.prod.outlook.com (2603:10b6:8:3e5::8)
 by IA1PR12MB6162.namprd12.prod.outlook.com (2603:10b6:208:3ea::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 03:53:31 +0000
Received: from DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf]) by DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 03:53:31 +0000
Date: Tue, 29 Dec 2026 21:53:28 -0600
From: Daniel Dadap <ddadap@nvidia.com>
To: alexknoptech@protonmail.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org, linux-acpi@vger.kernel.org
Subject: Re: [PATCH v2] ACPI: video: Use native backlight on Razer Blade 15
 (2022)
Message-ID: <azSAOB7M1p09i4p6@ddadap-lakeline.nvidia.com>
References: <20261229-master-v2-1-b9c4c4f0c6a9@protonmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229-master-v2-1-b9c4c4f0c6a9@protonmail.com>
X-ClientProxiedBy: BY5PR04CA0003.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::13) To DSVPR12MB664020.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DSVPR12MB664020:EE_|IA1PR12MB6162:EE_
X-MS-Office365-Filtering-Correlation-Id: 11b62c07-5be8-478e-e047-08df66287889
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|366016|1800799024|23010399003|11063799006|56012099006|6133799003|22082099003|18002099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261028144727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+G4oK2rY6Cok/Hp5TlSJjgsP/CdM2YDyqVcLdVftUkabqrDuckdZXOkx/A19mn2u14EJg1xV1bbsDYNcvnOXRmvNmpAbLaCEupdIbX9nQGobwmZhqD1rMotx37YybsdB6m6k8UfSfH9IfvRBsBVjS0pHAUwx4QEJ6+kPkg5gR3YWxvqktLf+pYWNdfHS18y7Ff7GEaIod3nDbbre7k5mzmSaGW1c2uQRsAaanIk4CRttAN0VRlIRkO30g0TqIdwtVZebERlPFMCX5U7kR4YVfDXSuQSFkHZ8T8q0kNyfBcvnsyMfVYC5+Wxw5tGCI8pIn5HoQgcJEc0WOoP2iDD/rr6XvkhF8bGliJVAHW256DeBRcsv1HOuIaGkysKBLxjX59B0YhYF49ogss//Czmox3jqy0pdnEQYV7i0qk6l98fVmBxX1tHebByCq+zfH+bU6TrbP0Bo4Yt2iBo3Uh0nlJU0JHCkNSR8PF69WOyRtgx/WgoyH71Dig7zniljhJAwZX5z1Oq/1AhwHUpIpq0sQXgl08osTXaqNlubooMM81Zh5PQr5Ennagm6PNvaqVFTwDIcKjVO+1YTF1PH8aA054893o35jHYc4URECZPTCemmgfTORx5bJufNsyGDgbDMCNiOW7Htmp94Bf/26fW9XtknrlhFqkgChS8NQza33No=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB664020.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(1800799024)(23010399003)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?i/g93tsnUc084lQA7BJrnWBLK0gHtUp2UZ4grrlY4tyiMvb/ESaBHdYw8JEl?=
 =?us-ascii?Q?FeQEmcvdbA1a5YESBr9Vl4+iBeZTq9kUeTr4qI+7uN5sDO9tojclCoeSpZWp?=
 =?us-ascii?Q?bIfofqtNHryoamV9EKcb5MZFE/cl9YY6uDxxvokLRvcfYYrxGDA9c9MkoyGJ?=
 =?us-ascii?Q?iCku11nZmyU27Oxcb52SRbvHGslPrAQBUke5/z9mGRmi5RMAqKqwW5gkYQNM?=
 =?us-ascii?Q?bEjW1HF8nJPQUFk6F0JN9eAhpHmlj2QxABGw5lbIcBicjYK2nkT0/nJtDQFl?=
 =?us-ascii?Q?U9/9C6oOFRCg3Mei4Ivnl88lUUJ3tcM3M/r0X4qBycLf7hwEUnpLda6zBbDo?=
 =?us-ascii?Q?O/mOjfsf8plKfEVnYSpA3Co3um8EOoAVii8r6JkoyAO7p99Q0J2kqxA4w692?=
 =?us-ascii?Q?mGnoj7C1+Ai+4pco10vGUp2VWH1XaOcGDcfKoqwu1AtdxkFPF6Yzb0KC4ROP?=
 =?us-ascii?Q?dNeXJYjsO7fCBjZABGpHcgCjZC2L/V1cZgkJlSCOKzz2Yq79vw42nZ+4+Nt2?=
 =?us-ascii?Q?zXTtGnuGqHtyXsqNWZESL2V/yqUMFOrrMzeuF4Kt8A2r7uxPPnAsHvAz7eTP?=
 =?us-ascii?Q?A8V/eqc8SXdQlZABTvnfhcEIebvtv9tPXJIs3L2pZfjAj+ogrWAE9Mx33xzV?=
 =?us-ascii?Q?/peNYZNdAjVTiw47R1o2hflW+nhg9eOoZMjFVzEsJ6y50/kscG2Eh2juRbT3?=
 =?us-ascii?Q?mFVhx2pOA0WY489429gD3x+1FTmP0zxp75uvB5Gm51Xww22kapHFa/D5AVhV?=
 =?us-ascii?Q?IrATk9+peHyLo4geBhQhHuHQCAMuufWGWoLlpQ2eOiJHMozZ7FFctoYWe3dL?=
 =?us-ascii?Q?bU6LFMzFMYN2WOWE292hDf+NGxXdbJ2GJcuJxhTOsreZqXWZDknCeIDmI1N9?=
 =?us-ascii?Q?ifcw3UtzY3OE9UQJcG0gOSVFzmLsm3ITBmBjrAHEXsiTgbaSw2kYSuHaRlbf?=
 =?us-ascii?Q?+B/hrMy2UT6h98xyTLUDhq8s9fCZTruAOrZ9mgIMuSpdFTA6P4mQeJ2Et7Ds?=
 =?us-ascii?Q?qtNe/lnI6tb6bkSteXNBYZr1R7Y+DsoxaQpFbbK89u8Ok8j354I60htDPaPl?=
 =?us-ascii?Q?Yybdgq4xvenlPIvHYmpD6HXcW1dNtHSUCKxAK88kl3LMq6+SjW9VIsXPdftI?=
 =?us-ascii?Q?wjNXIskyb9gYg6nLaIJDw9uJuteG86f9MD5O48cmMSH2GTuL/jSiOK2Ej0A2?=
 =?us-ascii?Q?oe/wPjoYA5cuR8aL9976/wwyW4bipsd+583fP2016yt6t3xzObIjgLKc8u8D?=
 =?us-ascii?Q?5l14E+4VGfGy2ULmJmCwpT00yrg1/FM7LTMoWySbYRT1bqpZyTmBQrDliO3o?=
 =?us-ascii?Q?3yMTHG4Bc0SlcIsRwKEPl7ONLzC3Q8ysTQMtlsb3XmdcogLXwkCbH02jWr+T?=
 =?us-ascii?Q?ehSPDK5Fv5fkVb1OqUuX5AhQVf+dYs+qPdaAZd6afJ2D6UxXDk51bv6T3ogU?=
 =?us-ascii?Q?QNWWAfndnmrwWi5PL9YStpU5CNTV0C8LSl8pdi8UyJJo58PLl538LpIPFZH5?=
 =?us-ascii?Q?sk/CNamNl4dvzIEghF/lSaH0tSMUUX3Ksz0MUieN16uE/7Sdqbdzw/3gzL+T?=
 =?us-ascii?Q?9ZEmW22c9Q8bKBkLusrBcEn6IgfLOvgiD2hEjdsGa1PfZ+CbP8YWkXkqJofT?=
 =?us-ascii?Q?Y+wW5PhdkkN5XFW4HhGqPu4u64zVQoVwoDjayF23JgQW+7/8W0zUQqyumIV7?=
 =?us-ascii?Q?awrFmYfzLzFIguF6NlEQCqqYWu8AtuJWePFAmrFh6NbgRRxr6KvdEexByxCe?=
 =?us-ascii?Q?4GCuNusI7Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11b62c07-5be8-478e-e047-08df66287889
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB664020.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 03:53:31.7717
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S4Y2/OlDPvPfwYAbzhZ1olzXRUYYHoKz/O/rwPIeF9F5ZHYZLSvPGNxU+Zsv9KgdEZf4QgFYb/4SoD8SAsCChw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6162

Thanks, Alex. I appreciate your testing the different combinations and
documenting your findings. That's interesting both that the EC backlight
control might be left active after a warm boot from Windows and that it
appears to be non-functional when operating in dGPU mode. More inline:

On Tue, Dec 29, 2026 at 02:14:52PM -0500, Alex Knop via B4 Relay wrote:
> From: Alex Knop <alexknoptech@protonmail.com>
> 
> The Razer Blade 15 (2022) has a BIOS setting to drive the internal panel
> from either the Intel iGPU (hybrid mode) or the NVIDIA dGPU (discrete
> mode). Its firmware implements the nvidia-wmi-ec brightness interface,
> and the backlight type detection selects nvidia-wmi-ec-backlight in both
> modes. That causes two problems:
> 
>  - In hybrid mode the panel goes dark during early boot after a cold
>    boot, as soon as the GPU driver loads, and stays dark until userspace
>    (systemd-backlight) restores a brightness level. With i915 in the
>    initramfs this hides the LUKS passphrase prompt. Warm reboots are not
>    affected.
> 
>  - In discrete mode the EC brightness level has no effect on the panel,
>    so brightness control does not work at all.
> 
> Both come from the firmware's WMI brightness method
> (\_SB.PC00.AWMI.WMAA). Querying the brightness source, which
> nvidia_wmi_ec_supported() does on the first
> acpi_video_get_backlight_type() call, is not side-effect free and always
> reports EC control, whatever the BIOS GPU mode:
> 
>     Case (0x02)
>     {
>         If ((MODF == Zero))
>         {
>             \_SB.PC00.LPCB.EC0.SCPS |= 0x40
>             Return (0x02)
>         }
> 
> After a cold boot the EC brightness level is still 0 at this point, so
> switching to EC control turns the backlight off. The EC keeps its mode
> and level over a warm reboot, which is why only cold boots are affected.
> 
> The native backlight works in both modes: intel_backlight in hybrid mode
> and the NVIDIA driver's backlight in discrete mode. Add a DMI quirk which
> selects the native backlight and, instead of querying the brightness
> source, sets it to GPU. Setting the source also clears EC control left
> enabled by another OS before a warm reboot. Passing
> acpi_backlight=nvidia_wmi_ec still queries the source as before.
> 
> Move the WMI brightness method call into a static inline helper in the
> nvidia-wmi-ec-backlight header, shared by the source get and set calls,
> and define pr_fmt for video_detect.c.
> 
> Tested on a Razer Blade 15 (RZ09-0421, BIOS 2.06): cold boots in hybrid
> and discrete mode, and warm reboots from and to Windows in hybrid mode.
> The panel stays lit through early boot, and brightness control works in
> both modes and in Windows.
> 
> Suggested-by: Daniel Dadap <ddadap@nvidia.com>
> Signed-off-by: Alex Knop <alexknoptech@protonmail.com>
> ---
> Tested on a Razer Blade 15 (2022), BIOS 2.06, with a Fedora 7.3.11
> kernel, with cold boots in hybrid and discrete GPU mode and warm
> reboots to and from Windows. ACPI dump and boot logs available on
> request.
> ---
> Changes in v2:
> - Instead of setting the EC brightness level when it reads 0 after the
>   source query, select the native backlight and set the brightness
>   source to GPU instead of querying it (suggested by Daniel Dadap). This
>   also fixes brightness control in discrete GPU mode, where the EC level
>   has no effect.
> - Drop the video.nvidia_wmi_ec_initial_level parameter

You probably had this parameter wired up in your local tree at some point,
but AFAIK that never made it to the mailing list, so as far as the delta
between v1 and v2, I don't think it's accurate to say this was dropped.

> - Move the WMI call into a static inline helper in the
>   nvidia-wmi-ec-backlight header (Daniel Dadap)
> - Define pr_fmt as "ACPI: video: " (Daniel Dadap)
> - New subject; v1 was "ACPI: video: Fix dark panel after cold boot on
>   Razer Blade 15 (2022)"
> - Link to v1: https://lore.kernel.org/r/20261220-master-v1-1-211a0831e907@protonmail.com
> ---
>  drivers/acpi/video_detect.c                        | 64 ++++++++++++++++++----
>  .../platform_data/x86/nvidia-wmi-ec-backlight.h    | 33 +++++++++++
>  2 files changed, 86 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.c
> index 2050b8ff5..53246085a 100644
> --- a/drivers/acpi/video_detect.c
> +++ b/drivers/acpi/video_detect.c
> @@ -26,6 +26,8 @@
>   * always return acpi_backlight_vendor.
>   */
>  
> +#define pr_fmt(fmt) "ACPI: video: " fmt
> +
>  #include <linux/export.h>
>  #include <linux/acpi.h>
>  #include <linux/apple-gmux.h>
> @@ -77,26 +79,41 @@ find_video(acpi_handle handle, u32 lvl, void *context, void **rv)
>  	return AE_OK;
>  }
>  
> -static bool nvidia_wmi_ec_supported(void)
> +/*
> + * On some models the firmware's brightness source query is not side-effect
> + * free: it switches the EC to EC brightness control and reports EC control
> + * regardless of the GPU mode set in the BIOS. Instead of querying it, tell the
> + * firmware that the GPU controls the backlight, so the native GPU backlight
> + * (selected by the DMI quirk) controls the panel.
> + */
> +static bool nvidia_wmi_ec_use_gpu;

I'm on the fence as to whether it's better to group this declaration here,
right before it's first used, or with the other file-scoped variables up at
the top of the file.

> +
> +static void nvidia_wmi_ec_set_gpu_source(void)
>  {
> -	struct wmi_brightness_args args = {
> -		.mode = WMI_BRIGHTNESS_MODE_GET,
> -		.val = 0,
> -		.ret = 0,
> -	};
> -	struct acpi_buffer buf = { (acpi_size)sizeof(args), &args };
>  	acpi_status status;
>  
> -	status = wmi_evaluate_method(WMI_BRIGHTNESS_GUID, 0,
> -				     WMI_BRIGHTNESS_METHOD_SOURCE, &buf, &buf);
> +	status = nvidia_wmi_ec_brightness_call(WMI_BRIGHTNESS_METHOD_SOURCE,
> +					       WMI_BRIGHTNESS_MODE_SET,
> +					       WMI_BRIGHTNESS_SOURCE_GPU, NULL);
>  	if (ACPI_FAILURE(status))
> +		pr_warn("Failed to set the EC brightness source to GPU: %s\n",
> +			acpi_format_exception(status));
> +}
> +
> +static bool nvidia_wmi_ec_supported(void)
> +{
> +	u32 source;
> +
> +	if (ACPI_FAILURE(nvidia_wmi_ec_brightness_call(WMI_BRIGHTNESS_METHOD_SOURCE,
> +						       WMI_BRIGHTNESS_MODE_GET,
> +						       0, &source)))
>  		return false;

Seeing it written out like this, it does seem like duplicating the code in
video.ko and nvidia-wmi-ec-backlight.ko might actually be the lesser evil,
after all. I vaguely remember suggesting having a helper live in the header
file that these two drivers share back when it was added, and agreeing with
an assertion that it wasn't worth the trouble, or something like that. It's
probably best to just keep the wmi_evaluate_method() call as-is, but if we
end up deciding to do this as a helper, it would be best if we could use it
in the EC backlight driver as well. Sorry for the churn.

>  
>  	/*
>  	 * If brightness is handled by the EC then nvidia-wmi-ec-backlight
>  	 * should be used, else the GPU driver(s) should be used.
>  	 */
> -	return args.ret == WMI_BRIGHTNESS_SOURCE_EC;
> +	return source == WMI_BRIGHTNESS_SOURCE_EC;
>  }
>  
>  /* Force to use vendor driver when the ACPI device is known to be
> @@ -119,6 +136,13 @@ static int video_detect_force_native(const struct dmi_system_id *d)
>  	return 0;
>  }
>  
> +static int video_detect_nvidia_wmi_ec_use_gpu(const struct dmi_system_id *d)
> +{
> +	nvidia_wmi_ec_use_gpu = true;
> +	acpi_backlight_dmi = acpi_backlight_native;
> +	return 0;
> +}
> +
>  static int video_detect_portege_r100(const struct dmi_system_id *d)
>  {
>  	struct pci_dev *dev;
> @@ -884,6 +908,20 @@ static const struct dmi_system_id video_detect_dmi_table[] = {
>  		},
>  	},
>  
> +	/*
> +	 * Models where querying the nvidia-wmi-ec brightness source switches
> +	 * the EC to EC brightness control, and reports EC control even when
> +	 * the panel is driven by a GPU whose native backlight should be used.
> +	 */
> +	{
> +	 .callback = video_detect_nvidia_wmi_ec_use_gpu,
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
> @@ -1026,7 +1064,11 @@ enum acpi_backlight_type __acpi_video_get_backlight_type(bool native, bool *auto
>  		acpi_walk_namespace(ACPI_TYPE_DEVICE, ACPI_ROOT_OBJECT,
>  				    ACPI_UINT32_MAX, find_video, NULL,
>  				    &video_caps, NULL);
> -		nvidia_wmi_ec_present = nvidia_wmi_ec_supported();
> +		if (nvidia_wmi_ec_use_gpu &&
> +		    acpi_backlight_cmdline != acpi_backlight_nvidia_wmi_ec)
> +			nvidia_wmi_ec_set_gpu_source();

I think I have a slight preference for abstracting these details away in
nvidia_wmi_ec_supported(). I understand the motivation for doing it like
this, though, so feel free to keep the more explicit approach you have
here if you strongly prefer it. (If the ACPI maintainers have a stronger
preference one way or another, that obviously takes precedence.)

> +		else
> +			nvidia_wmi_ec_present = nvidia_wmi_ec_supported();
>  		apple_gmux_present = apple_gmux_detect(NULL, NULL);
>  		dell_uart_present = acpi_dev_present("DELL0501", NULL, -1);
>  		init_done = true;
> diff --git a/include/linux/platform_data/x86/nvidia-wmi-ec-backlight.h b/include/linux/platform_data/x86/nvidia-wmi-ec-backlight.h
> index 23d601302..245cab86d 100644
> --- a/include/linux/platform_data/x86/nvidia-wmi-ec-backlight.h
> +++ b/include/linux/platform_data/x86/nvidia-wmi-ec-backlight.h
> @@ -6,6 +6,9 @@
>  #ifndef __PLATFORM_DATA_X86_NVIDIA_WMI_EC_BACKLIGHT_H
>  #define __PLATFORM_DATA_X86_NVIDIA_WMI_EC_BACKLIGHT_H
>  
> +#include <linux/acpi.h>
> +#include <linux/types.h>
> +
>  #define WMI_BRIGHTNESS_GUID "603E9613-EF25-4338-A3D0-C46177516DB7"
>  
>  /**
> @@ -73,4 +76,34 @@ struct wmi_brightness_args {
>  	u32 ignored[3];
>  };
>  
> +/**
> + * nvidia_wmi_ec_brightness_call() - evaluate a WMI brightness method
> + * @method: the WMI method to call
> + * @mode:   the operation to perform on the method
> + * @val:    the value to write, for set operations
> + * @ret:    where to store the returned value, may be NULL
> + *
> + * For callers without a struct wmi_device, such as the ACPI video backlight
> + * type detection code.
> + *
> + * Return: the ACPI status of the method evaluation.
> + */
> +static inline acpi_status
> +nvidia_wmi_ec_brightness_call(enum wmi_brightness_method method,
> +			      enum wmi_brightness_mode mode, u32 val, u32 *ret)
> +{
> +	struct wmi_brightness_args args = {
> +		.mode = mode,
> +		.val = val,
> +	};
> +	struct acpi_buffer buf = { (acpi_size)sizeof(args), &args };
> +	acpi_status status;
> +
> +	status = wmi_evaluate_method(WMI_BRIGHTNESS_GUID, 0, method, &buf, &buf);
> +	if (ACPI_SUCCESS(status) && ret)
> +		*ret = args.ret;
> +
> +	return status;
> +}
> +
>  #endif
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
