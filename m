Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333557;
	b=dbL/DoiaVAsCWTXHWgpZBuitW8ugQyYc4kE64JSRK2svfzg+Zv/v3BJf0amQ4JT/HPAN
	 0X3zzYA4F+/bcc4tQk9g0NriZPwlGtoy+ocEwkNXDx1PhC1ugq3gJtKdUzgof+eKjjMwA
	 nr9I0lz+GhgHSXpLAWlsyRnDdUTuoYmeLGjNlomT17MqJ3l/0z3dEuc67h2cgNtCuIxYv
	 MGvNrYMPBN8q1nQ3ln9ikaQcYeP1mWogmPUM+plsxPeBrz5UpSUSYTSEYLaS4McgK+L3C
	 hT1kEur3dfGFERWwSQRHmZqOyUVkQ3pDtG7WmJnMc28ByLS60fxPqdBI++B3mrCNFmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333557;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=hTLs+U7kJQkmcqz6awxESmODpJT5xb5pE3tiEBPvCUc=;
	b=H+R+5vD872NdOIm9V9kuLUMQ825+lGI3dz5hfaD50DZPOo3Gitkhi6fwjaOroDHOSSAV
	 01C0NyiOzkWy0glgsS3Ibv+lpJlo465BFv8MdsSb2BmcuhtgG6zSBgdzoGG49AePeITxK
	 c3tDSUIbR+AQlJ12yXK+BJmSVQD2qzdo3j5vY5eAvkj3XqNM1Jd7V6L2DzGUWPusif1VI
	 6Acb6yxhmwO54zCAfgl9CKawpBv9tCtUMfxZkvTaPDKXkdVevBdfUoONMI/B/cqO7wCrO
	 6mA135Bxg0kZ6ZNTHBWbQ03gZfGHmeOI1THFKaqBQUcv/fb11GpACcop/x+upHXx3JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qix5lMCy;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0E1606A331;
	Tue, 15 Dec 2026 11:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0E1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qix5lMCy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797333557; x=1828869557;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=hTLs+U7kJQkmcqz6awxESmODpJT5xb5pE3tiEBPvCUc=;
  b=Qix5lMCy+/Be2gyk+mEs85fPKdZjacrEh2oxpayuTAHdOyLxPf9d98yO
   wNoRE0MgrGRjIb6TuyY9IupTbirrYaA+338Ida2aYVx1IlfXUcW07H5BF
   8Su9S+Rgs0DneaY+WrA4Ng/gln+p8A7e+56mZ/FPjDa0B+m22wB3qCgVW
   eYFexHTt6vRcn5GbTumbkxYKmabf6sJEFQFMV4u8Aa7jrh/Gb1BfqsfRO
   AfA/l4mdWZVGMMj86bOkVQE90Tn7GeYVs6fo43szmBu2IrPrBEFaExPbN
   3fs3yl0YGjRpTVHUqARZ8RBJfVLVkoF1usWy78xc3G0QSPwO7faujODKp
   w==;
X-CSE-ConnectionGUID: z0eTguxvSBWkAEUhbQ4tyg==
X-CSE-MsgGUID: hgQb94RfQK+k+xiHoMf4pQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6457888"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6457888"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 03:19:16 -0800
X-CSE-ConnectionGUID: pMswVWQiQZ6ZsMcIvQ8qdw==
X-CSE-MsgGUID: WpMyN8iUSiqkMKUxAwhlCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="8523895"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.130])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 03:19:13 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 15 Dec 2026 13:19:08 +0200 (EET)
To: Daniel Dadap <ddadap@nvidia.com>
cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, 
    Hans de Goede <hansg@kernel.org>, 
    "linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>, 
    "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, 
    Denis Benato <denis.benato@linux.dev>, Armin Wolf <W_Armin@gmx.de>, 
    "Luke D . Jones" <luke@ljones.dev>, 
    =?ISO-8859-15?Q?Riccardo_Zangh=ED?= <riccardo.z.dev@gmail.com>
Subject: Re: [PATCH] ACPI: video: Add quirk for improper dynamic backlight
 source reporting
In-Reply-To: <ayCFbrEPUpbkrXNj@ddadap-lakeline.nvidia.com>
Message-ID: <e894f087-5dbc-d7f1-ff0f-8566eee50ed4@linux.intel.com>
References: <CAMnz_-D1tuK1th52nOUDX0FCF6dpzuXAbaacmVAtviMf5-NhiA@mail.gmail.com> <20261208055336.462758-1-ddadap@nvidia.com> <CAJZ5v0gCh7Du7EHzCgJ2Nf3PwF68V4zKnvGp7uForqDnJhZ5eA@mail.gmail.com> <ayCFbrEPUpbkrXNj@ddadap-lakeline.nvidia.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1607287148-1797333548=:1170"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1607287148-1797333548=:1170
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 14 Dec 2026, Daniel Dadap wrote:

> On Fri, Dec 11, 2026 at 08:24:51PM +0100, Rafael J. Wysocki (Intel) wrote=
:
> > On Tue, Dec 8, 2026 at 6:55=E2=80=AFAM Daniel Dadap <ddadap@nvidia.com>=
 wrote:
> > >
> > > Some notebooks, such as the ASUS TUF Gaming A16, require a different
> > > backlight source depending on GPU mode (e.g. iGPU/Hybrid vs dGPU-only=
),
> > > but incorrectly request the same backlight source regardless of the
> > > current GPU mode. As a result, the backlight control only works when
> > > the GPU mode happens to align with the reported backlight handler.
> > >
> > > Inspection of the ACPI tables for an affected system revealed that th=
e
> > > implementation of the WMI-wrapped ACPI method for reporting the activ=
e
> > > backlight handler had a conditional which tested the value of an EC
> > > register mapped to a named ACPI field, but returned the same backligh=
t
> > > handler ID regardless of the outcome of that conditional. Experiments=
 on
> > > the same system revealed that the value stored at that field correlat=
ed
> > > with the GPU mode, strongly supporting a hypothesis that the field wa=
s
> > > meant to reflect the current GPU mode, to help select the correct GPU
> > > mode dependent backlight handler.
> > >
> > > Add a new quirk handler callback that can evaluate a named ACPI field=
,
> > > and then select a different backlight handler based on the truthiness=
 of
> > > the field's evaluated value, and plumb this quirk handler up in the D=
MI
> > > quirks table for the affected notebook model. This allows the correct
> > > backlight handler to be selected regardless of GPU operation mode.
> > >
> > > The issue has been observed on at least the two following notebook SK=
Us
> > > identified with these DMI product_name strings (both with the sys_ven=
dor
> > > string of "ASUSTeK COMPUTER INC."):
> > >
> > > "ASUS TUF Gaming A16 FA608UM_FA608UM"
> > > "ASUS TUF Gaming A16 FA608WI_FA608WI"
> > >
> > > There appear to be six different models of "ASUS TUF Gaming A16 FA608=
*"
> > > notebooks, including the two listed above. All are hybrid systems wit=
h
> > > AMD iGPU and NVIDIA dGPU, and the NVIDIA Advanced Optimus feature whi=
ch
> > > is associated with the EC backlight interface that is controlled by t=
he
> > > nvidia-wmi-ec-backlight driver: It seems likely that these models are
> > > sufficiently related to each other that they would exhibit the same b=
ug.
> > > It also seems likely that other TUF Gaming models besides the A16 mig=
ht
> > > have the bug as well, but I haven't seen reports of that, yet.
> > >
> > > SKU      | Year | CPU               | GPU      | Tested?
> > > =3D=3D=3D=3D=3D=3D=3D=3D=3D|=3D=3D=3D=3D=3D=3D|=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D|=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D|=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
> > > FA608WV  | 2024 | Ryzen AI 9 HX 370 | RTX 4060 | No
> > > FA608WI  | 2024 | Ryzen AI 9 HX 370 | RTX 4070 | Partially
> > > FA608UMI | 2025 | Ryzen 7 260       | RTX 5060 | No
> > > FA608UM  | 2025 | Ryzen 7 260       | RTX 5060 | Yes
> > > FA608PM  | 2025 | Ryzen 9 8940HX    | RTX 5060 | No
> > > FA608UP  | 2025 | Ryzen 9 270       | RTX 5070 | No
> > >
> > > Information collected from the ASUS spec sheets published at:
> > >
> > > https://www.asus.com/us/laptops/for-gaming/tuf-gaming/asus-tuf-gaming=
-a16-2024-fa608/techspec/
> > > https://www.asus.com/us/laptops/for-gaming/tuf-gaming/asus-tuf-gaming=
-a16-2025/techspec/
> > >
> > > Add the partial product_id string "ASUS TUF Gaming A16 FA608" for now=
;
> > > this can be tightened to individual model entries later if it is foun=
d
> > > that other TUF Gaming A16 FA608 SKUs besides FA608WI and FA608UM do n=
ot
> > > exhibit the same bug, and additional quirk entries can be added if it=
 is
> > > later discovered that more ASUS TUF Gaming notebooks are affected als=
o.
> > >
> > > Reported-by: Riccardo Zangh=C3=AD <riccardo.z.dev@gmail.com>
> > > Closes: https://lore.kernel.org/linux-acpi/CAMnz_-Dgg2eCgZxcCaGuKPV=
=3D3-kCfg7ajd9w=3Dvs2fGL-Cb6hvw@mail.gmail.com/
> > > Tested-by: Riccardo Zangh=C3=AD <riccardo.z.dev@gmail.com>
> > > Signed-off-by: Daniel Dadap <ddadap@nvidia.com>
> >=20
> > Sashiko found a small nit in this one, see
> >=20
> > https://sashiko.dev/#/patchset/20261208055336.462758-1-ddadap%40nvidia.=
com
> >=20
> > Can you please address it?
>=20
> Thanks. Looks like acpi_video.c defines pr_fmt() - I'll move that definit=
ion
> to a header shared between acpi_video.c and video_detect.c, and include t=
hat
> change before this one in a v2 series momentarily.

I'd a header really the correct place for pr_fmt()?

--
 i.

>=20
> >=20
> > > ---
> > >  drivers/acpi/video_detect.c | 52 +++++++++++++++++++++++++++++++++++=
++
> > >  1 file changed, 52 insertions(+)
> > >
> > > diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.=
c
> > > index 2050b8ff5384..2c4f94bfae62 100644
> > > --- a/drivers/acpi/video_detect.c
> > > +++ b/drivers/acpi/video_detect.c
> > > @@ -131,6 +131,44 @@ static int video_detect_portege_r100(const struc=
t dmi_system_id *d)
> > >         return 0;
> > >  }
> > >
> > > +
> > > +/*
> > > + * Handle cases where the correct driver depends on runtime state th=
at can be
> > > + * looked up via a named ACPI field
> > > + */
> > > +struct video_detect_runtime_dependent_data {
> > > +       acpi_string acpi_path;
> > > +       enum acpi_backlight_type backlight_type_if_true;
> > > +       enum acpi_backlight_type backlight_type_if_false;
> > > +};
> > > +
> > > +static struct video_detect_runtime_dependent_data asus_fa608_dmi_drv=
data =3D {
> > > +       .acpi_path =3D "\\_SB.PCI0.SBRG.EC0.G40C",
> > > +       .backlight_type_if_true =3D acpi_backlight_native,
> > > +       .backlight_type_if_false =3D acpi_backlight_nvidia_wmi_ec,
> > > +};
> > > +
> > > +static int video_detect_runtime_dependent(const struct dmi_system_id=
 *d)
> > > +{
> > > +       const struct video_detect_runtime_dependent_data *data =3D d-=
>driver_data;
> > > +       unsigned long long val;
> > > +       acpi_status status;
> > > +
> > > +       status =3D acpi_evaluate_integer(NULL, data->acpi_path, NULL,=
 &val);
> > > +       if (ACPI_FAILURE(status)) {
> > > +               pr_warn("Unable to read %s (%s); skipping video detec=
t quirk\n",
> > > +                       data->acpi_path, acpi_format_exception(status=
));
> > > +               return 0;
> > > +       }
> > > +
> > > +       if (val)
> > > +               acpi_backlight_dmi =3D data->backlight_type_if_true;
> > > +       else
> > > +               acpi_backlight_dmi =3D data->backlight_type_if_false;
> > > +
> > > +       return 0;
> > > +}
> > > +
> > >  static const struct dmi_system_id video_detect_dmi_table[] =3D {
> > >         /*
> > >          * Models which should use the vendor backlight interface,
> > > @@ -986,6 +1024,20 @@ static const struct dmi_system_id video_detect_=
dmi_table[] =3D {
> > >                 DMI_MATCH(DMI_PRODUCT_NAME, "Mipad2"),
> > >                 },
> > >         },
> > > +
> > > +       /*
> > > +        * ASUS TUF Gaming A16 FA608 models have been observed to req=
uire different
> > > +        * backlight control devices based on the GPU mode, but reque=
st the WMI EC
> > > +        * driver regardless of which GPU mode is selected.
> > > +        */
> > > +       {
> > > +        .callback =3D video_detect_runtime_dependent,
> > > +        .matches =3D {
> > > +               DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
> > > +               DMI_MATCH(DMI_PRODUCT_NAME, "ASUS TUF Gaming A16 FA60=
8"),
> > > +               },
> > > +        .driver_data =3D &asus_fa608_dmi_drvdata,
> > > +       },
> > >         { },
> > >  };
> > >
> > > --
> > > 2.55.0
> > >
>=20
--8323328-1607287148-1797333548=:1170--
