Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268381;
	b=i0RHlPtRknKLuYRADMJUfCIC/ubK5p7K9Kj4cNSn1DKjrz4oVh5AY8LKqZuBJptRVLmj
	 TPfU4jcMVuSUGBoyL5efZ1RXdipLcpm3GoXZxIj+jXOWn6J3WMWRxa7paNn5PFRhZF93N
	 /Nj+IJmzff5jleqx9LgBSbri/9lrTq6lDc8bFNVlPFIhk0s8/9NNwCLWCBMNjE4wnXODD
	 xaS1lkYPhILkF3zdQKrQCyjb1A/C2Sw//hZZS6VKuWXgspjvVjiRzYbawQTlHVbSPE0JZ
	 7GDBJR1NGOvC9DX1Hp3TtE8HaShRFscPoxpsdSbXq81oT2lgSzlNaoSZwQVGefHSffQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268381;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gSOJ4L7jOp3ADnN4MkvIvxxiacCLSCdnhoRJEuRdAeQ=;
	b=frNO5/oWH8sJE9VnjyHPvvO7+nVqipMm9rgPiC/1AEEgY3ATti1z3Wlhr+D3nY/5/YZn
	 NOyOIf0hvcFdWzEK3wuc68NfEUV6aFLDzVPDcwyqKzvTJg/oNn+2pRhdNCvLOiMTbsIrD
	 l6LurjMHFFkkkwCa4NxtF8yn021O143XR34CreYWT9MgMrpnQrt1Cnq1L9+wID8egXx1C
	 t2/e8lAxtqRFctdTSyjrsSxWfXOXSk579LwCHBFUOz4YW+DAUNwTICnY3ej6ez5XUynoB
	 kShsNuEDIkOGJi/U2s0VSdV8nmFW74xfp6xx/HYRV7cUmyqdSaCMFj0UPuBlSetdhqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCT+iG6J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4031606A327
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 17:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCT+iG6J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92B701F01565
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 17:13:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268380;
	bh=gSOJ4L7jOp3ADnN4MkvIvxxiacCLSCdnhoRJEuRdAeQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WCT+iG6J22ReQAZgIsOVIRr8OPugJeC0+Vx/HzEBP6IbHn2YsYiFCFC0YAWgQm9sZ
	 vzud5iCkkEQ3Nt+ig1E75qz7PNiNiDeu/WAxqf4KqQpkZXUitdsCTODjol1xXI7XHP
	 RDmwSDEsPzu7bN1yQst0d2JomAcdkYu0L5OewUKlvMtY5/p086MYl1AUDUWLtMrZw1
	 3xcHdblfmYCdkiaOGM99DrSCEiBS0/HcuY3H9QH56EJ9+LYCmjHnwYMfxZr3ThyzmE
	 rfmq836cbTmS1kyVeQx71xzbRiiwa+oBKTi+RVgu6EYHCoyp9Jba6A1ohGm9BNYfwH
	 wOaPJjoYbMfnQ==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c37939f91fso256996e87.0
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 09:13:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFAu20JEHRuqUxTHV4N9PktNcXluVL5rU4sEgm/+YC0QjXP/Y+T0zbYfqSa/nkxny5uxxOGIYqhkyO9@vger.kernel.org
X-Gm-Message-State: AB4q+uHYfT763HxWpi2BCTtiDtn/G+y9ZpJL1iiIotWbeH2Oia5fphDm
	FqQAiipMLj11QkRiS0sdT09JGQFqwUirdYPwkqvsyIH/ALGznu1m+rvpgogSBn5d06hsI20CZ6t
	gH0APV+a6hPJcpgvLcT+2GtwTqJCRtTc=
X-Received: by 2002:a05:6512:694:b0:5c3:9ef7:7531 with SMTP id
 2adb3069b0e04-5c53b9981b2mr203312e87.13.1797268379028; Mon, 14 Dec 2026
 09:12:59 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-ssd-fix-v3-1-3cf8d2ec9ff8@beagleboard.org>
 <CAJZ5v0gTXqaXkeB45zsjVpsFobf5+ue9Lnp=5c=x-RP-MeGh+Q@mail.gmail.com> <87qzfj4xce.fsf@beagleboard.org>
In-Reply-To: <87qzfj4xce.fsf@beagleboard.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 14 Dec 2026 18:12:46 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0g3ta=+TpijRGXH=RGCBug249v1ybb8+s9mjxekfz4cug@mail.gmail.com>
X-Gm-Features: Aa3M54q87hEj4GtWex-1YRD5SH9Kltsh8DIEYmPglcdfRalnA_Ff6QVZT20pV_4
Message-ID: <CAJZ5v0g3ta=+TpijRGXH=RGCBug249v1ybb8+s9mjxekfz4cug@mail.gmail.com>
Subject: Re: [PATCH v3] ACPI: power: Serialize power resource _ON and _OFF methods
To: Ayush Singh <ayush@beagleboard.org>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:54=E2=80=AFPM Ayush Singh <ayush@beagleboard.org>=
 wrote:
>
> "Rafael J. Wysocki (Intel)" <rafael@kernel.org> writes:
>
> > On Thu, Dec 10, 2026 at 6:10=E2=80=AFAM Ayush Singh <ayush@beagleboard.=
org> wrote:
> >>
> >> On the Lenovo Yoga Pro 7 14AKP10 (83KG, AMD Krackan), the NVMe drive i=
n
> >> the second M.2 slot is frequently lost after resuming from s2idle:
> >>
> >>   pcieport 0000:00:02.1: broken device, retraining non-functional down=
stream link at 2.5GT/s
> >>   pcieport 0000:00:02.1: retraining failed
> >>   pcieport 0000:00:02.1: Data Link Layer Link Active not set in 100 ms=
ec
> >>   nvme nvme1: Disabling device after reset failure: -19
> >>
> >> The _ON methods of the two M.2 slots' power resources update a clock
> >> control register shared by both slots without any locking, and sleep i=
n
> >> the middle of the update. Since the root ports are resumed
> >> asynchronously, the two methods can run concurrently, and one of them
> >> can undo the other's change, leaving that slot's reference clock
> >> disabled. Its link then never trains.
> >>
> >> The same symptom has been reported on the closely related IdeaPad Pro =
5
> >> 14AKP10 (83JL) [0], which likely has the same problem and should be
> >> fixed by this as well.
> >>
> >> Evaluate power resource _ON and _OFF methods under a dedicated mutex,
> >> so that they cannot interleave with each other. A separate lock is use=
d
> >> rather than acpi_evaluate_object_exclusive(), because the latter is
> >> shared with unrelated methods and held across OperationRegion handlers=
,
> >> which may runtime-resume devices and so evaluate _ON themselves.
> >>
> >> With this, 20/20 s2idle cycles succeeded, versus failure within 1-2
> >> cycles before.
> >>
> >> [0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t
> >>
> >> Suggested-by: Rafael J. Wysocki <rafael@kernel.org>
> >> Assisted-by: claude-opus-5-5
> >> Signed-off-by: Ayush Singh <ayush@beagleboard.org>
> >> ---
> >> On the Lenovo Yoga Pro 7 14AKP10 (83KG, AMD Krackan, BIOS QFCN29WW),
> >> the NVMe drive behind root port 00:02.1 (ACPI GPP3) is lost on nearly
> >> every s2idle resume, while the drive in the other M.2 slot (GP10) alwa=
ys
> >> comes back. Updating to the latest BIOS did not help, and neither did
> >> disabling SSD power management via kernel parameters or recovering the
> >> device from userspace.
> >>
> >> The "broken device, retraining non-functional downstream link at
> >> 2.5GT/s" / "retraining failed" messages come from the Target Speed qui=
rk
> >> reacting to a link that cannot train at all. The actual cause is a rac=
e
> >> between the two slots' power resource _ON methods in firmware, which
> >> can leave one slot's reference clock disabled, as described in the
> >> patch. I can share the relevant AML and debug logs if useful.
> >>
> >> Testing: 20/20 s2idle cycles with real S0i3 residency, versus failure
> >> within 1-2 cycles without the patch. Earlier versions of this fix were
> >> also used normally for a few days.
> >>
> >> The IdeaPad Pro 5 14AKP10 (83JL) appears to have the same problem on
> >> the same root port [0].
> >>
> >> As suggested, v3 serializes both _ON and _OFF with a dedicated mutex i=
n
> >> drivers/acpi/power.c, unconditionally. Since the lock is only shared b=
y
> >> power resource methods, the deadlocks through battery/thermal methods =
and
> >> I2C bus locks pointed out for v2 no longer apply. The lock is still no=
t
> >> recursive, so firmware whose _ON or _OFF accesses an OperationRegion t=
hat
> >> requires turning on another power resource would deadlock. I am not aw=
are
> >> of any such firmware, but if that is a concern this can be limited to =
the
> >> affected machines with a DMI quirk again.
> >>
> >> [0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t
> >> ---
> >> Changes in v3:
> >> - Use a dedicated mutex around both _ON and _OFF instead of
> >>   acpi_evaluate_object_exclusive(), which could deadlock through
> >>   OperationRegion handlers and left _OFF unserialized (Sashiko review)
> >> - Link to v2: https://lore.kernel.org/r/20261126-ssd-fix-v2-1-32c91f65=
32e3@beagleboard.org
> >
> > Sashiko still complains and appears to have a point though:
> >
> > https://sashiko.dev/#/patchset/20261210-ssd-fix-v3-1-3cf8d2ec9ff8%40bea=
gleboard.org
> >
> > I guess we'll just need to do a quirk as you originally proposed
> > because those serializing locks cannot be used in all cases.
> >
> > I'll look for your original patch.
> >
>
> Do you require me to resend patch v1 with changes to serialize both ON an=
d
> OFF (I was only doing ON at that time)? Also, if the patch is going to be
> machine specific, should we just switch back to using
> `acpi_evaluate_object_exclusive`? After all, it did not cause any problem=
s
> on my machine.

Not yet.

An alternative might be to add a tweak to ACPICA to allow it to sleep
without leaving the interpreter on quirky systems.  We'll see how this
goes first, I think.
