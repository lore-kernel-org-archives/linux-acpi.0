Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571601;
	b=tKx9u+QtU/Y/0CsffEFLamdoL7jxEOxvnnD/8751pVETR3b+G/phw1cEOGeDFZ9E3lQr
	 OPr5FgK+K8KPCNk2KaHHaWGhOKWx5ixflNIljin1GS3xYHZSEjEg03FpMAg77bAtPW7vf
	 nyCbGYuneVxkayghr9pXh9USotGst4PLTl9hRmR3kDFgf9r7mxsFZR/Fq4/SvEugTRaXa
	 QS4GbAEDgVIVxGeTxh6i+7kbcsYc6uTafPAZtpqjlfTZBMtaQDh+pZM0L9iiUF9bEYIrM
	 OugL4FgwDGZW2X7PRbMhi2Nrq6mTWzzzYr7Om/cfx7Xdyy2hhHGCDInb/v8h4jUltFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571601;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xSLHCsOfJ6IEWPcB84BHGB1eYywzBZwa7Im1chOo7MQ=;
	b=otayhmuSFttasc0175ULzoIYEP8v6hyVIKxrazLlMNUAvc+6Lpr2fXcysfwVrSDDJlD2
	 HuDFCjFUL2w47SFOv0ORQRMSBrUTJkJOEFHV/1xUujcdnzGrEOMjwSdDlLFAaNTAjjJtX
	 6q/XhwKgcu/hIxvpo8bzrRGvKkQCrVC93GOBhF4uMZu2Aqi4OPj00PiZVWHae0m8Daqka
	 Hhw14pIzNkcYbmBmotraO/uuMnUBAJTlzcJV/YXJutxgi88GfPcxJlSLbd3YXZfoZqkTD
	 9KOVuZfcc9l4bG2KMqJ8RlcAzkULrt6FHwHaSK4vJsAsfEFalcYiLivlVHQYZ0ts1uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DKYAIWOb;
	arc=none smtp.remote-ip=79.135.106.99
Received: from mail-10699.protonmail.ch (mail-10699.protonmail.ch [79.135.106.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349FD606A335
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 19:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 349FD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DKYAIWOb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798571597; x=1798830797;
	bh=xSLHCsOfJ6IEWPcB84BHGB1eYywzBZwa7Im1chOo7MQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=DKYAIWObWh6qF68mjGB2IHNDgfV/VpJR6x3C3qffgywobRXAy2l9ef5cgzlInNK//
	 Gi/WuN3o53fJnx1P1MQX8hml9deeDudWl5/ajWAEn1xryJi8Q2M92+MnDenhYrWS7B
	 B0cxTE8IxwAjFqFba2IAtEJZy0TfRCbv7v86knURTwTDofhZLeNJnhx+m6L39XhYgz
	 mt+ILO9zFlv65ZkT9CzyoK9oDCDnBZyHnUXbSgeN5XQwCR/9HXG5ZXdURyTmq4J9lc
	 G9eOLTa0XvbYRtMZf7QqW7z5VCKg3b7w5psSqFwQl+JooeMwQi8PiokTV9+e44WqbV
	 Y8pBCl4aDTTKw==
Date: Tue, 29 Dec 2026 19:13:12 +0000
To: Daniel Dadap <ddadap@nvidia.com>
From: Alex <alexknoptech@protonmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] ACPI: video: Fix dark panel after cold boot on Razer Blade 15 (2022)
Message-ID: <2QpLay7k3BmOXOgqUez18bNVbQJBXHStidJZkgvXCmKr-rNnSMkZY_zf-MxQ5cc17Do9DlyORrUtjT-PXCEMgqnklV4Ry9yMllYIvwDCSt4=@protonmail.com>
In-Reply-To: <azLt-eG7aiEA3Rw2@ddadap-lakeline.nvidia.com>
References: <20261220-master-v1-1-211a0831e907@protonmail.com> <ayqFLMuAPEXCjFPB@ddadap-lakeline.nvidia.com> <FCLAPaHmbVhR024WvSyu_3ePmVAOCAvQ95ZoBGC2KiU5TSBzgiUAg7rjjLVq-e4xujtm_3L_YKV-XMTOailvsRcWDTNC4WembFA6YI02jtE=@protonmail.com> <azLt-eG7aiEA3Rw2@ddadap-lakeline.nvidia.com>
Feedback-ID: 41135899:user:proton
X-Pm-Message-ID: 66383824ee193ccaac25777e402f54fe5b8dfaa4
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

On Wed, Dec 23, 2026, Daniel Dadap wrote:
> I agree that since this gets triggered by the backlight type detection
> code [...] keeping the quirk code in video_detect.c is the practical
> choice. I'm not sure that it makes sense for the parameter to live in
> the header file, but moving the helper there as a static inline would
> make sense.

> Another simpler option, if the native handler works after the system is
> fully booted, would be to simply avoid activating the EC backlight
> handler at all by making the quirk force native control [...]

I tested this, and you were right: forcing native control works better,
and it also fixes a second problem I hadn't noticed. v2 does that
instead of the EC level workaround, so the parameter is gone.

Some details:

 - The BIOS has a hybrid/discrete GPU setting. I had assumed EC control
   was the only working option in discrete mode. It is the other way
   round: in discrete mode writing the EC level has no visible effect,
   so brightness control did not work at all, while the NVIDIA driver's
   native backlight works when acpi_backlight=3Dnative is given.

 - In hybrid mode intel_backlight works, as long as the firmware is not
   left in EC mode.

 - The source query runs in the one-time init block before the cmdline
   and DMI overrides are checked, so forcing native alone still switches
   the EC to EC control and the panel still goes dark after a cold boot.
   v2 skips the query on this model and instead sets the source to GPU
   (method 2, mode 1, value 1), which the firmware implements by clearing
   the same EC bit. Setting it, rather than just not querying it, also
   covers a warm reboot from Windows: Windows leaves EC control enabled
   (I saw an EC level of 64 after a reboot from Windows, which nothing on
   the Linux side had written).

 - acpi_backlight=3Dnvidia_wmi_ec on the cmdline still queries the source a=
s
   before, so the EC backlight can still be selected by hand.

Tested on 7.3.11: the v2 code on a cold boot in hybrid mode (the LUKS
prompt stays visible, and brightness keys and the slider work via
intel_backlight), and an equivalent test build on boots in discrete mode
(nvidia_0) and on warm reboots from Linux to Windows and back in hybrid
mode, with brightness control working in both.

As for whether EC control is the intended design: as far as I can tell
it is what Windows uses in hybrid mode, so it probably is intended there.
But on this model the source query can't be used for detection: it has a
side effect, it always reports EC regardless of the BIOS GPU mode, and
the answer is wrong in discrete mode.

I'll send v2 shortly with Rafael and linux-acpi on Cc, as before.

Thanks,
Alex

On Monday, December 28th, 2026 at 6:17 PM, Daniel Dadap <ddadap@nvidia.com>=
 wrote:

> On Wed, Dec 23, 2026 at 04:22:13PM +0000, Alex wrote:
> > Hi Daniel,
> >
> > Thanks for the review.
> >
> > > Is maximum the best default? Is that what the iGPU sets the brightnes=
s to
> > > when cold booting? If there's some brightness state retained in hardw=
are/
> > > firmware, independently from what systemd-backlight manages, ideally =
it'd
> > > be nice to try to honor that, if possible.
> >
> > The EC itself doesn't seem to retain anything: PWMV reads back as 0
> > immediately after the source query on a cold boot. The firmware does ke=
ep
> > a separate level in GNVS (BRTL, 0-100), which is what the GFX0 output
> > device's _BQC returns and _BCM updates. I checked it with a small
> > read-only module: BRTL (and _BQC) read 100 after a cold boot, after
> > changing the brightness, and after a warm reboot, while the EC level
> > (PWMV) was 66 and 217 in those runs. So it is a static firmware default
> > that doesn't track the actual brightness. Honouring it would give the
> > maximum on this machine anyway, which is presumably also what the
> > firmware drives the panel at before the switch to EC control.
>=20
> Alright, if the level is maximum for the (working before backlight source
> query) iGPU native handler on a cold boot, then it remains sensible as an
> initial default value. Thanks for checking.
>=20
> >
> > So for v2 I'd keep the maximum as the quirk's default, overridable with
> > the new parameter you suggest below.
> >
> > > It could make sense to add a command line parameter [...] initialized=
 to a
> > > negative value, meaning "leave the level as-is" [...] and the quirk c=
an
> > > set the new property if the user hasn't already set it themselves.
> >
> > Agreed, I'll do that for v2.
> >
> > > I'd accept either the ACPI video driver or the EC backlight driver as
> > > appropriate places for this quirk, but I think the EC backlight drive=
r
> > > makes a little more sense.
> >
> > One concern with moving it. The backlight goes dark at the source query=
,
> > i.e. when the GPU driver probes, which on this machine happens in the
> > initramfs. video.ko is always pulled in along with i915, but
> > nvidia-wmi-ec-backlight is not: dracut's drm module currently only adds
> > drivers/video/backlight and privacy screen providers from
> > drivers/platform/x86. With the quirk in the EC backlight driver, the
> > passphrase prompt would stay dark on a stock setup until the module is
> > also added to the initramfs.
> >
> > I see two options:
> >  1) keep the quirk in video_detect.c, but move the shared WMI wrappers
> >     into include/linux/platform_data/x86/nvidia-wmi-ec-backlight.h so
> >     nothing is duplicated, with the parameter living there; or
> >  2) move it into nvidia-wmi-ec-backlight as you suggest, and send a
> >     dracut change to include the module when the WMI GUID is present.
> >
> > Do you have a preference? I lean towards 1) since it works without
> > initramfs changes, but I'm happy to go with 2).
> >
>=20
> I agree that since this gets triggered by the backlight type detection
> code, which lives in the ACPI "video" kernel module, is triggered via the
> probe process initiated by the native backlight handler, and the EC drive=
r
> is likely to be missing from the initramfs, that keeping the quirk code i=
n
> video_detect.c is the practical choice. I'm not sure that it makes sense
> for the parameter to live in the header file, but moving the helper there
> as a static inline would make sense.
>=20
> I'd defer to the ACPI video maintainers as to whether they'd rather have
> this quirk live in the EC backlight driver as I originally suggested, but
> given the constraints you mentioned I'm personally okay with having it in
> the ACPI video driver now.
>=20
> Another simpler option, if the native handler works after the system is
> fully booted, would be to simply avoid activating the EC backlight handle=
r
> at all by making the quirk force native control, bypassing the call to th=
e
> WMI-wrapped source query method which has the side effect of switching th=
e
> active backlight source to the EC backlight handler. It's not necessarily
> the "right" thing to do, if the intention is to favor EC backlight contro=
l
> on this system, and the side effect is an intentional design choice, but =
I
> think it's a lot simpler for the purposes of working around this behavior=
.
>=20
> > > "ACPI: video: " should be defined in the pr_fmt macro.
> >
> > Will do.
> >
> > Thanks,
> > Alex
> >
> >
> > On Tuesday, December 22nd, 2026 at 9:12 AM, Daniel Dadap <ddadap@nvidia=
.com> wrote:
> >
> > > On Sun, Dec 20, 2026 at 07:01:38PM -0500, Alex Knop via B4 Relay wrot=
e:
> > > > From: Alex Knop <alexknoptech@protonmail.com>
> > > >
> > > > On the Razer Blade 15 (2022) the internal panel goes dark during ea=
rly
> > > > boot after a cold boot, as soon as the GPU driver loads, and stays =
dark
> > > > until userspace (systemd-backlight) restores a brightness level. Wi=
th
> > > > i915 in the initramfs this hides the LUKS passphrase prompt. Warm
> > > > reboots are not affected.
> > > >
> > > > The cause is the firmware's WMI brightness method (\_SB.PC00.AWMI.W=
MAA).
> > > > Querying the brightness source, which nvidia_wmi_ec_supported() doe=
s on
> > > > the first acpi_video_get_backlight_type() call, is not side-effect =
free:
> > > > the GET also switches the EC to EC brightness control:
> > > >
> > > >     Case (0x02)
> > > >     {
> > > >         If ((MODF =3D=3D Zero))
> > > >         {
> > > >             \_SB.PC00.LPCB.EC0.SCPS |=3D 0x40
> > > >             Return (0x02)
> > > >         }
> > >
> > > Interesting side effect. It makes some amount of sense, I suppose (us=
e EC-
> > > driven backlight if the OS supports it, fall back to GPU-driven other=
wise),
> > > but I hate it.
> > >
> > > >
> > > > After a cold boot the EC brightness level (EC0.PWMV) is still 0 at =
this
> > > > point, so the backlight turns off. After a warm reboot the EC keeps=
 its
> > > > mode and level from the previous boot, so nothing visible happens.
> > > >
> > > > Add a DMI quirk which, once the source query has reported EC contro=
l,
> > > > sets the EC brightness level to the maximum if it reads back as 0.
> > > > Userspace still restores its saved brightness level later as before=
.
> > >
> > > Is maximum the best default? Is that what the iGPU sets the brightnes=
s to
> > > when cold booting? If there's some brightness state retained in hardw=
are/
> > > firmware, independently from what systemd-backlight manages, ideally =
it'd
> > > be nice to try to honor that, if possible.
> > >
> > > This is probably a silly concern, but I wonder whether anybody would =
want
> > > their backlight to actually stay dark until systemd-backlight sets it=
. It
> > > could make sense to add a command line parameter (most likely to the =
EC
> > > backlight driver, but it could also make generic sense in backlight c=
ore)
> > > that lets a user set a desired initial backlight level, rather than m=
aking
> > > this behavior totally unconditional on systems with the quirk applied=
.
> > >
> > > Such a parameter could be initialized to a negative value, meaning "l=
eave
> > > the level as-is", or overriden to a user-set value, which would let u=
sers
> > > set an explicit value if they do want a blank screen, or if they want=
 to
> > > avoid the blank screen but don't want maximum brightness, either. The=
n we
> > > could add the quirk to the EC backlight driver instead of the ACPI vi=
deo
> > > driver (there's another reason I think the quirk makes sense in the E=
C
> > > backlight driver, which I'll get into below) and the quirk can set th=
e new
> > > property if the user hasn't already set it themselves.
> > >
> > > >
> > > > Signed-off-by: Alex Knop <alexknoptech@protonmail.com>
> > > > ---
> > > > Tested on a Razer Blade 15 (2022), BIOS 2.06, with a Fedora 7.3.9
> > > > kernel. The LUKS prompt is visible after cold boots, and the EC lev=
el
> > > > is still restored by systemd-backlight afterwards. ACPI dump and bo=
ot
> > > > logs available on request.
> > > > ---
> > > >  drivers/acpi/video_detect.c | 71 +++++++++++++++++++++++++++++++++=
+++++++++++-
> > > >  1 file changed, 70 insertions(+), 1 deletion(-)
> > > >
> > > > diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detec=
t.c
> > > > index 2050b8ff5..6049a07d8 100644
> > > > --- a/drivers/acpi/video_detect.c
> > > > +++ b/drivers/acpi/video_detect.c
> > > > @@ -77,6 +77,49 @@ find_video(acpi_handle handle, u32 lvl, void *co=
ntext, void **rv)
> > > >  =09return AE_OK;
> > > >  }
> > > >
> > > > +static bool nvidia_wmi_ec_init_level;
> > > > +
> > > > +static acpi_status nvidia_wmi_ec_level_call(enum wmi_brightness_mo=
de mode,
> > > > +=09=09=09=09=09    u32 val, u32 *ret)
> > > > +{
> > > > +=09struct wmi_brightness_args args =3D {
> > > > +=09=09.mode =3D mode,
> > > > +=09=09.val =3D val,
> > > > +=09};
> > > > +=09struct acpi_buffer buf =3D { (acpi_size)sizeof(args), &args };
> > > > +=09acpi_status status;
> > > > +
> > > > +=09status =3D wmi_evaluate_method(WMI_BRIGHTNESS_GUID, 0,
> > > > +=09=09=09=09     WMI_BRIGHTNESS_METHOD_LEVEL, &buf, &buf);
> > > > +=09if (ACPI_SUCCESS(status) && ret)
> > > > +=09=09*ret =3D args.ret;
> > > > +
> > > > +=09return status;
> > > > +}
> > >
> > > It's a little bit unfortunate to do this here, and duplicate (an admi=
ttedly
> > > very small amount of) code from the EC backlight driver. I'd accept e=
ither
> > > the ACPI video driver or the EC backlight driver as appropriate place=
s for
> > > this quirk, but I think the EC backlight driver makes a little more s=
ense.
> > >
> > > > +
> > > > +/*
> > > > + * On some models querying the brightness source switches the EC t=
o EC
> > > > + * brightness control, while after a cold boot the EC brightness l=
evel is
> > > > + * still 0. This turns the panel backlight off until userspace res=
tores a
> > > > + * brightness level, hiding early boot output such as a disk unloc=
k prompt.
> > > > + * Set the level to the maximum when it is 0, as the backlight was=
 on before.
> > > > + */
> > > > +static void nvidia_wmi_ec_set_initial_level(void)
> > > > +{
> > > > +=09u32 level, max;
> > > > +
> > > > +=09if (ACPI_FAILURE(nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_G=
ET, 0,
> > > > +=09=09=09=09=09=09  &level)) || level)
> > > > +=09=09return;
> > > > +
> > > > +=09if (ACPI_FAILURE(nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_G=
ET_MAX_LEVEL,
> > > > +=09=09=09=09=09=09  0, &max)) || !max)
> > > > +=09=09return;
> > > > +
> > > > +=09pr_info("ACPI: video: EC backlight level is 0, setting it to %u=
\n", max);
> > >
> > > "ACPI: video: " should be defined in the pr_fmt macro. I have a patch
> > > https://lore.kernel.org/linux-acpi/20261215163526.214291-1-ddadap@nvi=
dia.com/
> > > out for review which adds:
> > >
> > > +#define pr_fmt(fmt) "ACPI: video: " fmt
> > >
> > > to video-detect.c; if the quirk stays in here, you should do the same=
, and
> > > it's a trivial resolve between the patches regardless of which lands =
when.
> > >
> > > > +=09nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_SET, max, NULL);
> > > > +}
> > > > +
> > > >  static bool nvidia_wmi_ec_supported(void)
> > > >  {
> > > >  =09struct wmi_brightness_args args =3D {
> > > > @@ -96,7 +139,13 @@ static bool nvidia_wmi_ec_supported(void)
> > > >  =09 * If brightness is handled by the EC then nvidia-wmi-ec-backli=
ght
> > > >  =09 * should be used, else the GPU driver(s) should be used.
> > > >  =09 */
> > > > -=09return args.ret =3D=3D WMI_BRIGHTNESS_SOURCE_EC;
> > > > +=09if (args.ret !=3D WMI_BRIGHTNESS_SOURCE_EC)
> > > > +=09=09return false;
> > > > +
> > > > +=09if (nvidia_wmi_ec_init_level)
> > > > +=09=09nvidia_wmi_ec_set_initial_level();
> > > > +
> > > > +=09return true;
> > > >  }
> > > >
> > > >  /* Force to use vendor driver when the ACPI device is known to be
> > > > @@ -119,6 +168,12 @@ static int video_detect_force_native(const str=
uct dmi_system_id *d)
> > > >  =09return 0;
> > > >  }
> > > >
> > > > +static int video_detect_nvidia_wmi_ec_init_level(const struct dmi_=
system_id *d)
> > > > +{
> > > > +=09nvidia_wmi_ec_init_level =3D true;
> > > > +=09return 0;
> > > > +}
> > > > +
> > > >  static int video_detect_portege_r100(const struct dmi_system_id *d=
)
> > > >  {
> > > >  =09struct pci_dev *dev;
> > > > @@ -884,6 +939,20 @@ static const struct dmi_system_id video_detect=
_dmi_table[] =3D {
> > > >  =09=09},
> > > >  =09},
> > > >
> > > > +=09/*
> > > > +=09 * Models where querying the nvidia-wmi-ec brightness source sw=
itches
> > > > +=09 * the EC to EC brightness control while the EC level is still =
0 after
> > > > +=09 * a cold boot, turning the backlight off.
> > > > +=09 */
> > > > +=09{
> > > > +=09 .callback =3D video_detect_nvidia_wmi_ec_init_level,
> > > > +=09 /* Razer Blade 15 (2022) */
> > > > +=09 .matches =3D {
> > > > +=09=09DMI_MATCH(DMI_SYS_VENDOR, "Razer"),
> > > > +=09=09DMI_MATCH(DMI_PRODUCT_NAME, "RZ09-0421"),
> > > > +=09=09},
> > > > +=09},
> > > > +
> > > >  =09/*
> > > >  =09 * Models which have nvidia-ec-wmi support, but should not use =
it.
> > > >  =09 * Note this indicates a likely firmware bug on these models an=
d should
> > > >
> > > > ---
> > > > base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> > > > change-id: 20261220-master-6edd92ac5845
> > > >
> > > > Best regards,
> > > > --
> > > > Alex Knop <alexknoptech@protonmail.com>
> > > >
> > > >
> > >
> 
