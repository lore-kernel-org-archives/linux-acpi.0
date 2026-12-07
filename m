Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669469;
	b=RKkbkgU0HubK6NK44fQ16MAJxspqhEq/KBiQUhk/twffc0Do+t8AxI0WQgOIK0R8Ekqx
	 cgDlvTpFCheklPZVyUAHjEoJBvl4ZG/ZumfM4oBmSzwt36T+gkAndvMibSFUIiyLLpta0
	 eaR6yRi3kPPtTkOGNbtJg952nNHZcDHjNfV+rxH88shx42rRYfUpQ8vFZ/Zg6efuItO/d
	 Ju1iVVgQvZcSgYFlwCgaJXvHGmqN6AEJJY88GyzhBmaSmi6pV0rRcawvtN/pnNYgzVYtD
	 ckEEJXzT79cDQaLUX53Or6eYyawXCI52dn8mCg2KVH7Nu3tGCqygVB4mwW/cEo2Ed7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669469;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QXNXQ3iQ7+9jbOtkMI2PUfNy9m7QyA7f3E3XXxaC1cw=;
	b=wnyAZscmARDdP7axK5yKo5CaWHC6V+0W+bRwt8ec0inRRXRoH0CV+q9mQ5SNJ7pdXlpL
	 8b7KwLcqL5nAe4j5gFfSxPUDW18OqWgy6uBqURzDLJIu18ZFruEi/ZvEO/Hc+45ri1ZQu
	 Tf6EFZNh3RiWpb2v8MPbYrO3Zpbw3QUPuOyMLmtXH0bmkQpFaqYjp9vjLP4EY/il1xcp4
	 baj/32/cUIiWJVOjiScmgmJGdyO8xf7cwgWwCI6bHdG6R7qFQsYY6dSAnLihVwxXTV9SA
	 CwEVg5wYT9pdrhuH1+FNbi6wZuXe7lZLUKNF3Q1f6zvOIYhWUnUlZntHyb0p6UjVrrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnjJr7hb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873BC606A333
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 18:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnjJr7hb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 219971F00A07
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 18:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669469;
	bh=QXNXQ3iQ7+9jbOtkMI2PUfNy9m7QyA7f3E3XXxaC1cw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WnjJr7hbLp2ptzF/8L2O1xDFWcADqG4NbsydjRip0IAC7vTqZObXydYHm2+oUo8YJ
	 to1+f2DTTQ60ZDyWR7ekCpAaVvL47zr/2z5+L7iTwZiHITvkGPhGpzxYIx0mwytdHn
	 fi55UMiB764PZuson7Phtx8iDNeGLNdPeKZrow09L474fHCycFZxqeXEnJq3gxyVpR
	 y+7Oy7o+D8RD+HKwTMkh6GviUIJ/gCukSHJ/9K01u674iFAPzPgEkp9u9QAb3A0Vzf
	 LAlYFdtZ5gxmpb6m9JcZRDu+t6UHuJ64MPb9M3CrEm3RRR7SUkYhDpKpH+nq73A1VN
	 tfa7hVJEf/h6A==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so866504e87.0
        for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 10:51:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEhxBPQTRc1EkQP+VLTxOgNHdflscpz4f+ldO3RRgDc6el4gX3Rc5Mnm5FWa4BVzFzMUfzD24PI3p9R@vger.kernel.org
X-Gm-Message-State: AB4q+uEGXtlWu4RKhcZkSdWoClDraKi+8ey+PK7sOY4mXvHT4xRJyBim
	U3FOz5RXqEgkM8nlq/KM3szy7DpOrxRCvL0dgWrXD3G9iUAg6TKoiM1WuCPR+lFHEQYN+Axs63K
	bWvIGHu6k3vPBq7CJLXHD6YByOf8Q1PE=
X-Received: by 2002:a05:6512:124a:b0:5bf:aa60:26ac with SMTP id
 2adb3069b0e04-5c3861e745cmr2525144e87.67.1796669467542; Mon, 07 Dec 2026
 10:51:07 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-ssd-fix-v2-1-32c91f6532e3@beagleboard.org>
 <CAJZ5v0hDfmVNPVoJ+HOpRGjTh-4_OY6+eQtmToJGuvSsT1LEcA@mail.gmail.com> <87zeuj6edz.fsf@beagleboard.org>
In-Reply-To: <87zeuj6edz.fsf@beagleboard.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 7 Dec 2026 19:50:55 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iWgKCiAiwan7S0E_Wr-SGQTfvmNoa1awMBwD9e1sv39Q@mail.gmail.com>
X-Gm-Features: Aa3M54r4UuSvyIkBel-fHcfbEf3SXXm00VsEkafp2JiRlT7V3TPMgK1V1yR1sug
Message-ID: <CAJZ5v0iWgKCiAiwan7S0E_Wr-SGQTfvmNoa1awMBwD9e1sv39Q@mail.gmail.com>
Subject: Re: [PATCH v2] ACPI: power: Evaluate power resource _ON methods exclusively
To: Ayush Singh <ayush@beagleboard.org>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 2:33=E2=80=AFPM Ayush Singh <ayush@beagleboard.org> =
wrote:
>
> "Rafael J. Wysocki (Intel)" <rafael@kernel.org> writes:
>
> > On Thu, Nov 26, 2026 at 6:21=E2=80=AFPM Ayush Singh <ayush@beagleboard.=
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
> >> Evaluate power resource _ON methods one at a time using the
> >> acpi_evaluate_object_exclusive() helper. With this, 20/20
> >> s2idle cycles succeeded, versus failure within 1-2 cycles before.
> >> Also tested in normal laptop usage for a few days.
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
> >> within 1-2 cycles without the patch. I have also done normal daily use
> >> testing outside of synthetic suspend.
> >>
> >> The IdeaPad Pro 5 14AKP10 (83JL) appears to have the same problem on
> >> the same root port [0].
> >>
> >> As suggested, we now use acpi_evaluate_object_exclusive
> >> unconditionally.
> >>
> >> [0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t
> >> ---
> >> Changes in v2:
> >> - Switch to using acpi_evaluate_object_exclusive() unconditionally
> >> - Link to v1: https://lore.kernel.org/r/20261124-ssd-fix-v1-1-ee8ef431=
90b1@beagleboard.org
> >> ---
> >>  drivers/acpi/power.c | 2 +-
> >>  1 file changed, 1 insertion(+), 1 deletion(-)
> >>
> >> diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
> >> index 23a4e207a01e..82c8af6f8c7a 100644
> >> --- a/drivers/acpi/power.c
> >> +++ b/drivers/acpi/power.c
> >> @@ -368,7 +368,7 @@ static int __acpi_power_on(struct acpi_power_resou=
rce *resource)
> >>         struct acpi_power_dependent_device *dep;
> >>         acpi_status status =3D AE_OK;
> >>
> >> -       status =3D acpi_evaluate_object(handle, "_ON", NULL, NULL);
> >> +       status =3D acpi_evaluate_object_exclusive(handle, "_ON", NULL,=
 NULL);
> >>         if (ACPI_FAILURE(status)) {
> >>                 resource->state =3D ACPI_POWER_RESOURCE_STATE_UNKNOWN;
> >>                 return -ENODEV;
> >>
> >> ---
> >
> > Unfortunately, this doesn't work for reasons explained by Sashiko:
> >
> > https://sashiko.dev/#/patchset/20261126-ssd-fix-v2-1-32c91f6532e3%40bea=
gleboard.org
> >
> > So after all, using a separate lock around _ON and _OFF evaluation is
> > a better approach.
>
> In patch v1, I was only serializing _ON. At least in my particular case,
> there was no problem related to _OFF methods. Do you want both serialized=
?

Yes, as per Sashiko's comments, it's better to serialize them both.
