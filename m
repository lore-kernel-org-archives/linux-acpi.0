Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757597;
	b=x4qvIE6cKXeYpWzHDOb2Yv6cChwr4ydM8C9Ol/MaXjjQiyy6MHlXpRdjfLU3aO7hW5JA
	 9hKGd2UxF49sN8fhQNeX2LBKvlE62UuKq+IL0/4v/lm9dZb7gXHKuzuVk7T5mh3AIhKU6
	 WFbInOLwZVGHeIqWtQFmgpQiyAzHnCzXWDbG2fJXolf80xB3V88XfbEY3Vm+3Xouio4Bu
	 kAxCZtuJvh6KOVzCPvarAVxMyfVQumhtWOY1wlNnDaL1gzYM4jojqgf/dJzXn4L9vn+21
	 UhlIW+QJn2Rr7t/9nv3j/Ae3wl+DMzGys2oDlq15kTZjo1N5BwozId6m21092lYpMnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757597;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1qPgh1Jl/TD0+twv1sQTlQtKgUlE5+kx55ITDFeplkE=;
	b=j/Q12bj4Tpd5gPwPPvNCUcWxUVI0jZn0aY8S90GQ0+ZEweqHZAmRiz9jRTnRNJu5lyBM
	 Foa8Q0JwAhN1rlbLQ8Um6PPWaowWhKMAzO4tERbyYXy/gN3yB7wO6xJLcFq253Y6YGLF+
	 HQr4C0aei4BD6CewNfuEb4S5e58QK1At/VuFkcbJ/xUipVPPiTHqugWJXRd1g0pSG88jR
	 GncR5DdwRpGD5kMAS7smIj9nboiBR4NKJ/2ZkKL3VblCMk9JyhK2hj5SA6/OT6BBRVlrz
	 8FaUFgaEBiQqT5Mb2Ey4cGN3HJkrYMHuzfN8Hlh/8p+HCHAJzUu9B6KyyonEmGRle3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvxRDhlj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D0F606A334
	for <linux-acpi@vger.kernel.org>; Tue,  8 Dec 2026 19:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvxRDhlj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1695A1F00A10
	for <linux-acpi@vger.kernel.org>; Tue,  8 Dec 2026 19:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757597;
	bh=1qPgh1Jl/TD0+twv1sQTlQtKgUlE5+kx55ITDFeplkE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UvxRDhljBtJMpDXrm1sba/rYnQ4bLKDbu/rJ8Y9dtl7FEhl0W+aynoeUjRW4c1bMQ
	 KarIWJJNZ41sGvStQUR1xPx07xPXRqg8g+M9Wezdxh0Rmo5wOwVl35gkpSud8BYFK+
	 k41zQeimjQ/YaL9M4m7gwGx/Q06U44bBvgZYUEKfc9pfCX9YRsBbdYJDNJo5hsd+IE
	 dCQmYNhMz0I2+4+fhAntqRj3NJuStxuVJzkZeu1ucFXholhkEl88PkfgpZLlqZCsEe
	 ZlSFy5utoRxtkHbwbRGShAD8B6q7CjP0DIHfygAfoB1ijrR8LKXI7k74I1j9yJYMLw
	 H1Euw9USzA17w==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so84268e87.3
        for <linux-acpi@vger.kernel.org>; Tue, 08 Dec 2026 11:19:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGSS1KISzeht9Qs2hP3B3ra4K/5SVUPxuGiDuwYSAgaDEJaCrWho36V9SIgnT53dNKypUXOABPNnaQ1@vger.kernel.org
X-Gm-Message-State: AB4q+uHY+E0S/qGeQFGbv+F8Lok/8upYQoEcDmOOTIYhZqen+9nieYb4
	YPK8KxU6qGy2BoO+oJBj1SABcPwb0ORzd4NRmjsWLMdqcdUTgcObfsj5mZnfOFvVGSPeEnSVx/6
	yQfXUGnz80E6IgUnckA36hNNbW2hQZc0=
X-Received: by 2002:a05:6512:308b:b0:5c3:a0f1:c37 with SMTP id
 2adb3069b0e04-5c3b4c7742fmr66778e87.50.1796757595454; Tue, 08 Dec 2026
 11:19:55 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207204041.9687-1-christian.poetzsch@kernkonzept.com>
 <20261207221953.212882-1-acaringi@redhat.com> <fba8404d-d967-41b3-8b11-36a6daa0b40b@kernkonzept.com>
 <CAJZ5v0gNZKoACHVHn2C-48fW-iHaSCY7brecgA=m4Z-AoahJdQ@mail.gmail.com> <88a0962f-de01-4531-ba1a-859abe13f7eb@kernkonzept.com>
In-Reply-To: <88a0962f-de01-4531-ba1a-859abe13f7eb@kernkonzept.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 8 Dec 2026 20:19:43 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com>
X-Gm-Features: Aa3M54qpQxtzLOudG7rQXRaX_euVbKg9JVJlA_bBA8iQxP9qDkpIN0wsULT1fi4
Message-ID: <CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: =?UTF-8?Q?Christian_P=C3=B6tzsch?= <christian.poetzsch@kernkonzept.com>, 
	sashal@kernel.org
Cc: Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org, 
	linux-usb@vger.kernel.org, mika.westerberg@linux.intel.com, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Tue, Dec 8, 2026 at 6:11=E2=80=AFPM Christian P=C3=B6tzsch
<christian.poetzsch@kernkonzept.com> wrote:
>
> Hi Rafael,
>
> I did all 3 tests. I always booted on battery and connected the dock with=
 power after I logged into gnome.
> For mainline I used 7.4-rc6. With this kernel I also don't see any proble=
m anymore. Attaching an usb stick
> on any of the two usb ports worked just fine.

Thanks for the info and the logs.

The reason why 6.12.118 works and 6.12.121 fails on this machine is
related to the sharing of a power resource between power states (_PR0,
_PR1, _PR2) and wakeup (_PRW) because acpi_power_wakeup_list_init()
causes the power resources in the wakeup list to be turned off if they
are not otherwise reference-counted.

Namely, in 6.12.118 the initial power state of \_SB_.PCI0.XHC_ is
determined before initializing wakeup and it is D0 because the power
resource is "on" to start with.  The power resource is then
reference-counted and when acpi_power_wakeup_list_init() runs, it sees
that reference and does not turn off the power resource.

In 6.12.121, the initial power state of \_SB_.PCI0.XHC_ is determined
after initializing wakeup, so when acpi_power_wakeup_list_init() runs,
it sees that the power resource is not used (no references to it are
held) and turns it off.

In 7.4-rc6 (and the latest 6.18.y AFAICS), the power resource will be
turned back on when pci_pm_init() runs which doesn't happen in 6.12.y.

So my recommendation would be to drop

5b9a6f177d60 ACPI: PM: Avoid initializing power management for
               absent devices
               (upstream b91ad39f29ce, 6.12.121, fixes the one below)
  4c20b872f666 ACPI: scan: Stop calling acpi_bus_init_power() early
               (upstream 2f4ddf2bd1ba, 6.12.119)

from 6.12.y because they in fact depend on the mainline behavior not
present there.

Of course, the on -> off -> on changes of the power resource related
to acpi_power_wakeup_list_init() can be avoided in general, but that
would require some work which is kind of too late for the end of the
7.4 cycle, so I'd rather defer it to the next cycle.

When this is done, it should be possible to add the wakeup power
resource list handling adjustment to 6.12.y and restore the two
commits above to it on top of that.

Thanks,
Rafael


> On 12/8/26 3:52 PM, Rafael J. Wysocki (Intel) wrote:
> > On Mon, Dec 7, 2026 at 11:29=E2=80=AFPM Christian P=C3=B6tzsch
> > <christian.poetzsch@kernkonzept.com> wrote:
> >>
> >> Hi,
> >>
> >> and there is another one on a T470: https://bugs.debian.org/cgi-bin/bu=
greport.cgi?bug=3D1156709
> >
> > That's a very similar platform though and I'm starting to suspect that
> > the issue may be specific to the 6.12.y stable series.
> >
> > Would it be practical to try the newest 6.18.y kernel or the newest
> > mainline -rc on one of the affected machines?  Especially trying the
> > latest mainline -rc might speed up the investigation considerably.
> >
> > Anyway, it follows from the log that you have two XHCI controllers,
> > one corresponding to \_SB_.PCI0.XHC_ (0000:00:14.0) and one
> > corresponding to \_SB_.PCI0.RP09.PXSX.TBDU.XHC_ (0000:3c:00.0).
> >
> > The first one apparently starts in D3hot and never transitions to D0
> > at the ACPI level.  The other one starts in D0 and goes between it and
> > D3hot both ways a few times.
> >
> > What probably happens is that on the 0000:00:14.0, the PCI config
> > space reads power state D0 to start with and it never
> > runtime-suspends, so the power resource is "off" all the time.  Note
> > that the later kernels would attempt to put it into D0 during PCI PM
> > initialization which would activate the power resource, but 6.12.y
> > don't do that.
> >
> > It is unclear to me why it worked before (upstream) commit
> > 2f4ddf2bd1ba TBH.  If \_SB_.PCI0.XHC_ starts in D3hot, the power
> > resource is initially off.  Turning it on would require another user
> > that for some reason is skipped after 2f4ddf2bd1ba.
> >
> > I think it would help if you could send dmesg output with dyndbg=3D"fil=
e
> > device_pm.c +p; file scan.c +p; file power.c +p" from both the failing
> > 6.12.121 and the working 6.12.118.
> >
> >> On 12/7/26 11:19 PM, Augusto Caringi wrote:
> >>> On Mon, Dec 07, 2026 at 09:43:41PM +0100, Christian P=C3=B6tzsch wrot=
e:
> >>>> since 6.12.119 the USB-A ports of my ThinkPad T480 [...] lose their =
5V
> >>>> supply. [...] Reverting these two commits on top of 6.12.121 restore=
s
> >>>> the 6.12.118 state:
> >>>>
> >>>>     5b9a6f177d60 ACPI: PM: Avoid initializing power management for a=
bsent devices
> >>>>                  (upstream b91ad39f29ce)
> >>>>     4c20b872f666 ACPI: scan: Stop calling acpi_bus_init_power() earl=
y
> >>>>                  (upstream 2f4ddf2bd1ba)
> >>>
> >>> We have a related report in Fedora that appears to be the same class =
of
> >>> regression, but on a different subsystem and stable tree:
> >>>
> >>>     https://bugzilla.redhat.com/show_bug.cgi?id=3D2592640
> >>>
> >>> Machine:  NERPA ALOSO I342-14MB165202G (Intel Core i3-1215U, Alder La=
ke)
> >>> Device:   SYNA3602:00 (Synaptics I2C HID touchpad, 36B6:C001)
> >>> Driver:   i2c_hid_acpi + i2c_designware
> >>> Kernel:   7.3.8-300.fc45.x86_64
> >>>
> >>> The touchpad fails to probe on 3 out of 4 boots with:
> >>>
> >>>     i2c_designware i2c_designware.0: controller timed out
> >>>     i2c_hid_acpi i2c-SYNA3602:00: reading report descriptor failed
> >>>     i2c_hid_acpi i2c-SYNA3602:00: can't add hid device: -110
> >>>
> >>> The relevant power resource is \_SB_.PC00.I2C0.PXTC.  Manually
> >>> rebinding the driver via sysfs after boot restores the touchpad until
> >>> the next reboot.
> >>>
> >>> In the 7.3.y stable tree the commit that introduced the regression is=
:
> >>>
> >>>     29f3bb41bb31 ACPI: PM: Avoid initializing power management for
> >>>                  absent devices
> >>>                  [ Upstream commit b91ad39f29ce ]
> >>>
> >>> One key difference from Christian's report: 2f4ddf2bd1ba ("ACPI: scan=
:
> >>> Stop calling acpi_bus_init_power() early") has been in the 7.3.y tree
> >>> since v7.3-rc2.  Kernel 7.3.6 =E2=80=94 which carries 2f4ddf2bd1ba bu=
t not
> >>> b91ad39f29ce =E2=80=94 works correctly on the NERPA machine.
> >>>
> >>> Happy to ask the Fedora reporter to collect the dyndbg boot log you
> >>> requested (dyndbg=3D"file device_pm.c +p; file glue.c +p") if that wo=
uld
> >>> help diagnose the 7.3.y case.
> >>>
> >>
> >> --
> >> http://www.kernkonzept.com
> >> ---
> >>
> >> Kernkonzept GmbH.  Sitz: Dresden.  Amtsgericht Dresden, HRB 31129.
> >> Gesch=C3=A4ftsf=C3=BChrer: Dr.-Ing. Michael Hohmuth
> >>
> >>
>
> --
> http://www.kernkonzept.com
> ---
>
> Kernkonzept GmbH.  Sitz: Dresden.  Amtsgericht Dresden, HRB 31129.
> Gesch=C3=A4ftsf=C3=BChrer: Dr.-Ing. Michael Hohmuth
