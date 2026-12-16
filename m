Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432603;
	b=JcEjtV2jgPtjPxyklcgcYeEjfUNg70NpUwSX5WwPKUSOxmNYWKDZE8EzJwtN/qCTEY6i
	 l12C+iG/fHCHo/lv81rnB7gl7CaTwjudVOhZTqz9lROjKIF0c8G6CQq2gjNhrDr3PKJb0
	 /9iymn7T8LE2iXa1ZfTQkbss5bgHubZ0I5MJmj5eHKx2lP2ArIu6VO3g83txWXCqE7QVR
	 8DzlfrFYWFOOYfL8ZzETPZGZyMBKGRdBuQ7FNSOahUUH7GWJ8YidFn0hpsjXZAF82mJiT
	 IPPLtKXEJ+35mpIrdlAuis/EwMFNGsVnWWohviidg6xrGCOuJy52j0stkP6jrRAT0+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432603;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fDR8kv+NJHw2kUCODfUk2VDMinJzxsqQxV03985KnzI=;
	b=rpOvnfguHxmzhmH1M6GrgZVoKsY7V9SFxK/pHpT++YVkz7EEBq9tql5BrkmxAofHnfPG
	 Afbmmd7ZZAs5PjRSryqXrr9VkzKI4wUL7BsvFKkG1qtmqUjoFZUooepWBLnR7p/wbRUat
	 2Exz+I6oT33O9X/9HxrjdBxr3XO3egPMluTe21z7aJoDhrQ72CMoJLy4+l7GXLWdIdNJS
	 VSbu4QbE49kcSHrt6PgLZOyTDP2/UaAWc4AJYT80rOH3Y12LvW934/setA9CzxMBWuZJE
	 rKmeDaGd5IG5n/v7nT8+t+nN10BTtQc/7Thy7nJt18hEgTfE0rMPzw8FodDEJRgLcMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGm5AoSB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACD3606A320
	for <linux-acpi@vger.kernel.org>; Wed, 16 Dec 2026 14:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGm5AoSB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7CF11F01565
	for <linux-acpi@vger.kernel.org>; Wed, 16 Dec 2026 14:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432602;
	bh=fDR8kv+NJHw2kUCODfUk2VDMinJzxsqQxV03985KnzI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZGm5AoSBjNtNKX71rwyluntkcoMAKxMyRB4OBKLoKaCf0+cr8eHYWg4n5RHN+0mxe
	 rAxIVTEqRdf2KBkptQcqe9vTC8heufhuEQwmMW5otk56zuS8O2LjQtD6XfzeKAZeKZ
	 2T05eOIKQjCMTGzNqR+tXKPMeZQlSFvUSeQU9dAhGju7nUbSp0T0vhAjAAVq0myvgF
	 TxhSJ7wCxr1ZlI0hL0C8a70HXUEKYWZwHgUwSHQzDc6wux3UEJ7rtRafkB7wixqW1c
	 f/L02hmoxv+tnNRCfImT2lMR6XtzV1v1BHRth0pVXtXa2I+7P/okRcbCnMGszEXRyv
	 Ddx56AQEm2bbg==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so1160511fa.0
        for <linux-acpi@vger.kernel.org>; Wed, 16 Dec 2026 06:50:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHl/2SGnpbJ8UNCcQO1f1YNG2chOIiakNZqflDuFlC87W64SqqOzwYj39MeRcsD6p38dZXlg89kxeGZ@vger.kernel.org
X-Gm-Message-State: AB4q+uExPruoDZvkgl/8hwK6TODvJMlDRVgS+Iqomgnl5inVScJw22Z4
	bpCvRGaBS4lxsuWaujVxkLkHGGPBqgtiPDAYWIGh4jcaXmIlI3IGoJz1gSqnkW9jOhTMKa+RMML
	h9ScLbD0mrlrpmpXLgZ6HTELvuNgLw3o=
X-Received: by 2002:a05:6512:31ca:b0:5c1:a96d:911e with SMTP id
 2adb3069b0e04-5c5554ffd37mr74810e87.5.1797432601203; Wed, 16 Dec 2026
 06:50:01 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6061971.DvuYhMxLoT@rafael.j.wysocki> <sashiko-outbox-273021@kernel.org>
In-Reply-To: <sashiko-outbox-273021@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 16 Dec 2026 15:49:48 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gTEVbzWRBKbWNa5sShsGO3rNntu5=gEwJUmhU4CkSv8g@mail.gmail.com>
X-Gm-Features: Aa3M54r218ns4A_HMGAGX5reBkgEcL92JUB5dgfYTJFfUeGsKDT4ZQ9JMvI350k
Message-ID: <CAJZ5v0gTEVbzWRBKbWNa5sShsGO3rNntu5=gEwJUmhU4CkSv8g@mail.gmail.com>
Subject: Re: [PATCH v2] PCI: acpiphp: Add requisite locking to acpiphp_enable_slot()
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Linux PCI <linux-pci@vger.kernel.org>, sashiko-reviews@lists.linux.dev, 
	ACPI Devel Maling List <linux-acpi@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: acpiphp: AB-BA deadlock between sysfs kn->active and
>   acpi_scan_lock
> --
>
> commit 26dd6834230f5881fbf0563a4ed5e6fb644636f3
> Author: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
>
> PCI: acpiphp: Add requisite locking to acpiphp_enable_slot()
>
> This commit acquires acpi_scan_lock around the slot enable path in
> acpiphp_enable_slot() so that acpi_bus_scan() is called with
> acpi_scan_lock held.
>
> > diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/a=
cpiphp_glue.c
> > index fc95d5814ecb0..95fb75bf576ba 100644
> > --- a/drivers/pci/hotplug/acpiphp_glue.c
> > +++ b/drivers/pci/hotplug/acpiphp_glue.c
> > @@ -978,19 +978,28 @@ void acpiphp_remove_slots(struct pci_bus *bus)
> >   */
> >  int acpiphp_enable_slot(struct acpiphp_slot *slot)
> >  {
> > +     int ret =3D 0;
> > +
> > +     /*
> > +      * Ensure proper synchronization with ACPI device enumeration and
> > +      * system suspend-resume.
> > +      */
> > +     acpi_scan_lock_acquire();
> >       pci_lock_rescan_remove();
>
> [Severity: Medium]
> Can acquiring acpi_scan_lock here cause an ABBA deadlock with sysfs
> kn->active?

It would have been too easy.

The simplest way to avoid this deadlock I can think about would be to
use mutex_trylock() on acpi_scan_lock and return -EBUSY to user space
if the lock is not available.

This should not happen very often, so maybe it is acceptable.

All of the alternatives I thought about so far look quite invasive to
me, so please let me know what you think.

> Writing to /sys/bus/pci/slots/<sun>/power invokes acpiphp_enable_slot()
> under the attribute's kernfs active reference.  In the reverse order,
> PCI root bridge hot-remove holds acpi_scan_lock across cleanup_bridge(),
> which removes the power attribute and waits in kernfs_drain():
>
> CPU0                              CPU1
> ----                              ----
> lock(kn->active)
>                                   lock(&acpi_scan_lock)
> lock(&acpi_scan_lock)
>                                   lock(kn->active)
>
>  *** DEADLOCK ***
>
> CPU0: power_write_file() -> enable_slot() -> acpiphp_enable_slot()
> CPU1: acpi_device_hotplug() -> acpi_pci_root_remove() -> ... ->
>       cleanup_bridge() -> acpiphp_unregister_hotplug_slot() ->
>       kernfs_drain()
>
> The SLOT_IS_GOING_AWAY check runs only after acpi_scan_lock_acquire(),
> so it cannot break the deadlock.  This wedges both the sysfs writer and
> acpi_scan_lock, blocking later ACPI hotplug, PCI rescan/remove, and
> system suspend/resume, and triggers a lockdep splat under CONFIG_LOCKDEP.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6061971.DvuYhMxLo=
T@rafael.j.wysocki?part=3D1
