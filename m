Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042950;
	b=vjGDeepA91wi+kkMdkN80WPVNh9zoBKAPE+xzrhD9MENzh1ZdJkGa96W3CFbITDnUIS5
	 zhhACSm8ee9OJ59kwGHQYvRo95bVSrC76KMncK6eIVxFgu/YVHEc9zH7XwQTPFCksifU+
	 aR1atc6M2sSeeLIkup9X+4pyAgRRAoltE8qTEr4+PGVksXarGyoHI/GWelB7Q8rtO1nzT
	 BrKe/Mi/lg6E079beSw0/v/M23YWbLkbiXqKInslNI9IvXDFt9E0VNWb9IDMGu3j65T+l
	 EP5JAmHymHRMhVOXGwyM/0eRk2vPHqRQ+8yOBByif2xy260y5yb4f7k54gEAiUJ+ihA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042950;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=U6tZns9LhSk4d/aiXFKZ/S6PZb6o+qstUxHzm0DwtdQ=;
	b=OQIB6vF8snd88nj4TQo/EvUAOgVnL+3Iy9IeahdB7ySERVLKzVu+2vDM9vmf5OZIWTxE
	 5OfZ2yhK/fMzMBWFvMq+qqiMRXBWFPorm2M7zHcG+HER6w/I7zeIoucrQMms0zkskcR7x
	 Xe20W7jlgalSdXpe1WfTbOE+zHmVDymWnNnczlfGxdOcvHpvYLU6qhztYBkiAsfXe9MYV
	 gbrx3b5RcHfvG0JWUyLVkv4R6qIbEn184GY3ahgppO/wpxeLgbOSrGfZnItGSiKlwxKQH
	 /xlhPIPxR57+266trN25e6GTPIkypsCgU3e2nhvpW4PJH13kaqO2+pKddiPKCV1xjvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ub1uGQcI;
	arc=none smtp.remote-ip=109.224.244.25
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch [109.224.244.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660A9606A33A;
	Wed, 23 Dec 2026 16:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 660A9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ub1uGQcI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798042937; x=1798302137;
	bh=U6tZns9LhSk4d/aiXFKZ/S6PZb6o+qstUxHzm0DwtdQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ub1uGQcI276D4Ppp2aSXp83kMNaWyS8mIxe3C4Xp3YDVSQbRUpoFooWcsmzF0WG/V
	 94AlG7S5+ajtlxHjWXD3qim6T6m85u1hXQegSRLnZs4XQWdf4v3p4CQyE6y8jYwoHc
	 Unsn+AMXQZuV4Hq0Bv1rq4FC5vXzRCkZl4LuDxfK2V0vvUpeiKY14rSXtseUTurOBj
	 TsdSIROVyoKHLdgK+SHl0kshDUrwUn6sRMSowoJDJYGUDewT0QZFcudccyh+dBUFp6
	 Boxr0dP1VUhCtLfRI5MV8vhIenDmuqqUxSCbX5qMDkwh0QSFNsWnt+9HnVKc8tsCcC
	 wcy/710XJ7YJw==
Date: Wed, 23 Dec 2026 16:22:13 +0000
To: Daniel Dadap <ddadap@nvidia.com>
From: Alex <alexknoptech@protonmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] ACPI: video: Fix dark panel after cold boot on Razer Blade 15 (2022)
Message-ID: <FCLAPaHmbVhR024WvSyu_3ePmVAOCAvQ95ZoBGC2KiU5TSBzgiUAg7rjjLVq-e4xujtm_3L_YKV-XMTOailvsRcWDTNC4WembFA6YI02jtE=@protonmail.com>
In-Reply-To: <ayqFLMuAPEXCjFPB@ddadap-lakeline.nvidia.com>
References: <20261220-master-v1-1-211a0831e907@protonmail.com> <ayqFLMuAPEXCjFPB@ddadap-lakeline.nvidia.com>
Feedback-ID: 41135899:user:proton
X-Pm-Message-ID: 0a84a43c73957c6d4f8e24d2f042996e7b2b0cbb
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Daniel,

Thanks for the review.

> Is maximum the best default? Is that what the iGPU sets the brightness to
> when cold booting? If there's some brightness state retained in hardware/
> firmware, independently from what systemd-backlight manages, ideally it'd
> be nice to try to honor that, if possible.

The EC itself doesn't seem to retain anything: PWMV reads back as 0
immediately after the source query on a cold boot. The firmware does keep
a separate level in GNVS (BRTL, 0-100), which is what the GFX0 output
device's _BQC returns and _BCM updates. I checked it with a small
read-only module: BRTL (and _BQC) read 100 after a cold boot, after
changing the brightness, and after a warm reboot, while the EC level
(PWMV) was 66 and 217 in those runs. So it is a static firmware default
that doesn't track the actual brightness. Honouring it would give the
maximum on this machine anyway, which is presumably also what the
firmware drives the panel at before the switch to EC control.

So for v2 I'd keep the maximum as the quirk's default, overridable with
the new parameter you suggest below.

> It could make sense to add a command line parameter [...] initialized to =
a
> negative value, meaning "leave the level as-is" [...] and the quirk can
> set the new property if the user hasn't already set it themselves.

Agreed, I'll do that for v2.

> I'd accept either the ACPI video driver or the EC backlight driver as
> appropriate places for this quirk, but I think the EC backlight driver
> makes a little more sense.

One concern with moving it. The backlight goes dark at the source query,
i.e. when the GPU driver probes, which on this machine happens in the
initramfs. video.ko is always pulled in along with i915, but
nvidia-wmi-ec-backlight is not: dracut's drm module currently only adds
drivers/video/backlight and privacy screen providers from
drivers/platform/x86. With the quirk in the EC backlight driver, the
passphrase prompt would stay dark on a stock setup until the module is
also added to the initramfs.

I see two options:
 1) keep the quirk in video_detect.c, but move the shared WMI wrappers
    into include/linux/platform_data/x86/nvidia-wmi-ec-backlight.h so
    nothing is duplicated, with the parameter living there; or
 2) move it into nvidia-wmi-ec-backlight as you suggest, and send a
    dracut change to include the module when the WMI GUID is present.

Do you have a preference? I lean towards 1) since it works without
initramfs changes, but I'm happy to go with 2).

> "ACPI: video: " should be defined in the pr_fmt macro.

Will do.

Thanks,
Alex


On Tuesday, December 22nd, 2026 at 9:12 AM, Daniel Dadap <ddadap@nvidia.com=
> wrote:

> On Sun, Dec 20, 2026 at 07:01:38PM -0500, Alex Knop via B4 Relay wrote:
> > From: Alex Knop <alexknoptech@protonmail.com>
> >
> > On the Razer Blade 15 (2022) the internal panel goes dark during early
> > boot after a cold boot, as soon as the GPU driver loads, and stays dark
> > until userspace (systemd-backlight) restores a brightness level. With
> > i915 in the initramfs this hides the LUKS passphrase prompt. Warm
> > reboots are not affected.
> >
> > The cause is the firmware's WMI brightness method (\_SB.PC00.AWMI.WMAA)=
.
> > Querying the brightness source, which nvidia_wmi_ec_supported() does on
> > the first acpi_video_get_backlight_type() call, is not side-effect free=
:
> > the GET also switches the EC to EC brightness control:
> >
> >     Case (0x02)
> >     {
> >         If ((MODF =3D=3D Zero))
> >         {
> >             \_SB.PC00.LPCB.EC0.SCPS |=3D 0x40
> >             Return (0x02)
> >         }
>=20
> Interesting side effect. It makes some amount of sense, I suppose (use EC=
-
> driven backlight if the OS supports it, fall back to GPU-driven otherwise=
),
> but I hate it.
>=20
> >
> > After a cold boot the EC brightness level (EC0.PWMV) is still 0 at this
> > point, so the backlight turns off. After a warm reboot the EC keeps its
> > mode and level from the previous boot, so nothing visible happens.
> >
> > Add a DMI quirk which, once the source query has reported EC control,
> > sets the EC brightness level to the maximum if it reads back as 0.
> > Userspace still restores its saved brightness level later as before.
>=20
> Is maximum the best default? Is that what the iGPU sets the brightness to
> when cold booting? If there's some brightness state retained in hardware/
> firmware, independently from what systemd-backlight manages, ideally it'd
> be nice to try to honor that, if possible.
>=20
> This is probably a silly concern, but I wonder whether anybody would want
> their backlight to actually stay dark until systemd-backlight sets it. It
> could make sense to add a command line parameter (most likely to the EC
> backlight driver, but it could also make generic sense in backlight core)
> that lets a user set a desired initial backlight level, rather than makin=
g
> this behavior totally unconditional on systems with the quirk applied.
>=20
> Such a parameter could be initialized to a negative value, meaning "leave
> the level as-is", or overriden to a user-set value, which would let users
> set an explicit value if they do want a blank screen, or if they want to
> avoid the blank screen but don't want maximum brightness, either. Then we
> could add the quirk to the EC backlight driver instead of the ACPI video
> driver (there's another reason I think the quirk makes sense in the EC
> backlight driver, which I'll get into below) and the quirk can set the ne=
w
> property if the user hasn't already set it themselves.
>=20
> >
> > Signed-off-by: Alex Knop <alexknoptech@protonmail.com>
> > ---
> > Tested on a Razer Blade 15 (2022), BIOS 2.06, with a Fedora 7.3.9
> > kernel. The LUKS prompt is visible after cold boots, and the EC level
> > is still restored by systemd-backlight afterwards. ACPI dump and boot
> > logs available on request.
> > ---
> >  drivers/acpi/video_detect.c | 71 +++++++++++++++++++++++++++++++++++++=
+++++++-
> >  1 file changed, 70 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.c
> > index 2050b8ff5..6049a07d8 100644
> > --- a/drivers/acpi/video_detect.c
> > +++ b/drivers/acpi/video_detect.c
> > @@ -77,6 +77,49 @@ find_video(acpi_handle handle, u32 lvl, void *contex=
t, void **rv)
> >  =09return AE_OK;
> >  }
> >
> > +static bool nvidia_wmi_ec_init_level;
> > +
> > +static acpi_status nvidia_wmi_ec_level_call(enum wmi_brightness_mode m=
ode,
> > +=09=09=09=09=09    u32 val, u32 *ret)
> > +{
> > +=09struct wmi_brightness_args args =3D {
> > +=09=09.mode =3D mode,
> > +=09=09.val =3D val,
> > +=09};
> > +=09struct acpi_buffer buf =3D { (acpi_size)sizeof(args), &args };
> > +=09acpi_status status;
> > +
> > +=09status =3D wmi_evaluate_method(WMI_BRIGHTNESS_GUID, 0,
> > +=09=09=09=09     WMI_BRIGHTNESS_METHOD_LEVEL, &buf, &buf);
> > +=09if (ACPI_SUCCESS(status) && ret)
> > +=09=09*ret =3D args.ret;
> > +
> > +=09return status;
> > +}
>=20
> It's a little bit unfortunate to do this here, and duplicate (an admitted=
ly
> very small amount of) code from the EC backlight driver. I'd accept eithe=
r
> the ACPI video driver or the EC backlight driver as appropriate places fo=
r
> this quirk, but I think the EC backlight driver makes a little more sense=
.
>=20
> > +
> > +/*
> > + * On some models querying the brightness source switches the EC to EC
> > + * brightness control, while after a cold boot the EC brightness level=
 is
> > + * still 0. This turns the panel backlight off until userspace restore=
s a
> > + * brightness level, hiding early boot output such as a disk unlock pr=
ompt.
> > + * Set the level to the maximum when it is 0, as the backlight was on =
before.
> > + */
> > +static void nvidia_wmi_ec_set_initial_level(void)
> > +{
> > +=09u32 level, max;
> > +
> > +=09if (ACPI_FAILURE(nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_GET, =
0,
> > +=09=09=09=09=09=09  &level)) || level)
> > +=09=09return;
> > +
> > +=09if (ACPI_FAILURE(nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_GET_M=
AX_LEVEL,
> > +=09=09=09=09=09=09  0, &max)) || !max)
> > +=09=09return;
> > +
> > +=09pr_info("ACPI: video: EC backlight level is 0, setting it to %u\n",=
 max);
>=20
> "ACPI: video: " should be defined in the pr_fmt macro. I have a patch
> https://lore.kernel.org/linux-acpi/20261215163526.214291-1-ddadap@nvidia.=
com/
> out for review which adds:
>=20
> +#define pr_fmt(fmt) "ACPI: video: " fmt
>=20
> to video-detect.c; if the quirk stays in here, you should do the same, an=
d
> it's a trivial resolve between the patches regardless of which lands when=
.
>=20
> > +=09nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_SET, max, NULL);
> > +}
> > +
> >  static bool nvidia_wmi_ec_supported(void)
> >  {
> >  =09struct wmi_brightness_args args =3D {
> > @@ -96,7 +139,13 @@ static bool nvidia_wmi_ec_supported(void)
> >  =09 * If brightness is handled by the EC then nvidia-wmi-ec-backlight
> >  =09 * should be used, else the GPU driver(s) should be used.
> >  =09 */
> > -=09return args.ret =3D=3D WMI_BRIGHTNESS_SOURCE_EC;
> > +=09if (args.ret !=3D WMI_BRIGHTNESS_SOURCE_EC)
> > +=09=09return false;
> > +
> > +=09if (nvidia_wmi_ec_init_level)
> > +=09=09nvidia_wmi_ec_set_initial_level();
> > +
> > +=09return true;
> >  }
> >
> >  /* Force to use vendor driver when the ACPI device is known to be
> > @@ -119,6 +168,12 @@ static int video_detect_force_native(const struct =
dmi_system_id *d)
> >  =09return 0;
> >  }
> >
> > +static int video_detect_nvidia_wmi_ec_init_level(const struct dmi_syst=
em_id *d)
> > +{
> > +=09nvidia_wmi_ec_init_level =3D true;
> > +=09return 0;
> > +}
> > +
> >  static int video_detect_portege_r100(const struct dmi_system_id *d)
> >  {
> >  =09struct pci_dev *dev;
> > @@ -884,6 +939,20 @@ static const struct dmi_system_id video_detect_dmi=
_table[] =3D {
> >  =09=09},
> >  =09},
> >
> > +=09/*
> > +=09 * Models where querying the nvidia-wmi-ec brightness source switch=
es
> > +=09 * the EC to EC brightness control while the EC level is still 0 af=
ter
> > +=09 * a cold boot, turning the backlight off.
> > +=09 */
> > +=09{
> > +=09 .callback =3D video_detect_nvidia_wmi_ec_init_level,
> > +=09 /* Razer Blade 15 (2022) */
> > +=09 .matches =3D {
> > +=09=09DMI_MATCH(DMI_SYS_VENDOR, "Razer"),
> > +=09=09DMI_MATCH(DMI_PRODUCT_NAME, "RZ09-0421"),
> > +=09=09},
> > +=09},
> > +
> >  =09/*
> >  =09 * Models which have nvidia-ec-wmi support, but should not use it.
> >  =09 * Note this indicates a likely firmware bug on these models and sh=
ould
> >
> > ---
> > base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> > change-id: 20261220-master-6edd92ac5845
> >
> > Best regards,
> > --
> > Alex Knop <alexknoptech@protonmail.com>
> >
> >
> 
