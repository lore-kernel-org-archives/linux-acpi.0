Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631325;
	b=ToTF4pE3B+mjX2WqrnLkN+5jDF3joFbpbB8Plffx2VoVwhhhA/3nbzpaf/n2obTHAaSj
	 2HiuU4+k9RI64TC6oOwae0rbwWfhtihNtPW/MnOmoZQaOCAFtakUuGLWeBqB50eyATu6X
	 m4YO43FuO/ZBDsF/6xEKT1Uu2AlERBMDXrZV+gAnADrCM4QqGNIUgT1NAKIpY4KX9G6xH
	 w+pOmRTV7M9qPBkz1AAGUBamzJmUu+cFWtIBjbKeX6iQD6o/g53LBp/2c6WGxJYugqWmJ
	 couG1eWK8YdtR8Q6+YjJ3lJcY97q0CNiVOS0JdVdfnU1Fq2nSlgCKGTb97FN48bmHXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631325;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=S6RKmHhCmscQUcHT7zpHE/Dzvc68oTp51o271QO/kCY=;
	b=wULYMKsb4vjsAt+h/o+lf6Vre+c5mt7qbM3lUoeyCXVWB1XP6cM0E5/Ef1L/qSj5YTUb
	 NyjLnUIYBInqdKLCoTrjYUrsgU4sSj1UNMHa3ZORWSkBlYSNdW80yktc1skeG6ac2Tbjl
	 tNy92NTJaDnucw7Kr7Xc4dtCyC88XPuu+EKxJhse2aPcqcbHK3JajGSiUcCsNJNdBCQ8Y
	 nfxnz71sllyziksNPLQ6ljDw54ZIIGwDjBQA3OytVPO9dE/ShKl2OfsfhyJRfXnBrzlwf
	 gXDQ5NXpStvRxTkHXWzeRaUfTWCw5uBz4qM3axSSkK8FtQDfNdWzhC/sCc42xXZutTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ns2pvVHN;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D750606A31F;
	Wed, 30 Dec 2026 11:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D750606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ns2pvVHN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798631325; x=1830167325;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=S6RKmHhCmscQUcHT7zpHE/Dzvc68oTp51o271QO/kCY=;
  b=Ns2pvVHNhsNsmpbGlIu3IwJ46yssxHsIkPiXCbZWN3PDlP5sZJ2x0RWd
   /IeHbzbCGzDslbS5NhR9jXjkGE8u299TsAo0EmYf5ZQOxEEVvvGp6oDeH
   1myUbaPJA8ewnP7jUSClTGnoxBc5+8m7fsd/3WOXHCWg9JftZHkumfQTH
   L6zJLoiSB0l1U7ZBn5EgV/C4yrzJ64ESAWkWpNJvsoardu+My4ZE0huLI
   ki7kRqZH6FGgJCg8wXgP0rW9DtXLB6C7u/L3eqYqUtJQxbKt75RMyX4nt
   ivnyDliXwVfMVBhlRqOhW0HAAOE3ngQr2om9OjVCdvivmdFEN1hgrlQVW
   Q==;
X-CSE-ConnectionGUID: JgtZk8/kRcKWjJjGgq9Hqg==
X-CSE-MsgGUID: VkRZxNRuQ8u7tqBDLul8IA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7558325"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7558325"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 03:48:44 -0800
X-CSE-ConnectionGUID: /6J7/3iMSKeh0TbNhJMFew==
X-CSE-MsgGUID: 35qFKECET1KFqpn7mHEgGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20720612"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.90])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 03:48:39 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 30 Dec 2026 13:48:36 +0200 (EET)
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
cc: Hans de Goede <hansg@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
    linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
    lenb@kernel.org, i@rong.moe, dmitry.torokhov@gmail.com, jekhor@gmail.com, 
    Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
    bartosz.golaszewski@oss.qualcomm.com, dakr@kernel.org
Subject: Re: [PATCH v9 2/3] ACPI: x86: Skip DRV2604 enumeration on Lenovo
 Yoga Book X91
In-Reply-To: <CAO7O_xiCNcSV_2xtG=SLiEp8a-wWjs=oMcX7=9_yDPruGdaiew@mail.gmail.com>
Message-ID: <0b677f26-f7da-bad2-c9a3-338224486054@linux.intel.com>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com> <20261229231729.1593026-7-mauriziocasciano7@gmail.com> <a1cefdbb-e569-8a53-59d6-033046a884f6@linux.intel.com> <CAO7O_xiCNcSV_2xtG=SLiEp8a-wWjs=oMcX7=9_yDPruGdaiew@mail.gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-970048683-1798631316=:1073"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-970048683-1798631316=:1073
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Wed, 30 Dec 2026, Maurizio Casciano wrote:

> Hi Ilpo,
>=20
> > Hardcoding these into an if condition doesn't seem the greatest idea.
>=20
> Agreed. I propose using a dedicated DMI table with exact matches for
> the X91F and X91L, storing the HID to skip in driver_data.
>=20
> That would keep the model names and HID out of the helper and skip
> only DRV2604 on those two models, leaving all other ACPI I2C clients
> alone.
>=20
> Would that address your concern?

Sounds better.

--
 i.

> With Best Regards,
> Maurizio Casciano
>=20
> On Wed, 30 Dec 2026 13:24:37 +0200, Ilpo J=C3=A4rvinen
> <ilpo.jarvinen@linux.intel.com> wrote:
> > On Wed, 30 Dec 2026, Maurizio Casciano wrote:
> >
> > > The two keyboard actuators on the Yoga Book YB1-X91F/L lack the
> > > properties needed by drv260x. The driver fails to probe the ACPI
> > > clients because the mode is missing.
> > >
> > > Leave the I2C addresses free for x86-android-tablets to register
> > > clients with the board properties. Skip only DRV2604 I2C enumeration
> > > on these two models when tablet support is enabled. The X91L firmware
> > > has empty _PS0 and _PS3 methods and no actuator power resources.
> > >
> > > Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> > > Link: https://lore.kernel.org/r/aae33d9b86ed44c6147cc178167e2459@gmai=
l.com/
> > > Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> > > ---
> > >
> > > I asked OpenAI Codex to simplify the board changes following review,
> > > verify firmware assumptions and test in KVM and on an X91L. It
> > > helped write the code, tests and descriptions and analyze traces.
> > >
> > >  drivers/acpi/x86/utils.c | 6 ++++++
> > >  1 file changed, 6 insertions(+)
> > >
> > > diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
> > > index b6ef5dfb662a6..183028a657851 100644
> > > --- a/drivers/acpi/x86/utils.c
> > > +++ b/drivers/acpi/x86/utils.c
> > > @@ -478,6 +478,12 @@ bool acpi_quirk_skip_i2c_client_enumeration(stru=
ct acpi_device *adev)
> > >  =09const struct dmi_system_id *dmi_id;
> > >  =09long quirks;
> > >
> > > +=09/* x86-android-tablets supplies the missing actuator properties. =
*/
> > > +=09if (acpi_dev_hid_match(adev, "DRV2604") &&
> > > +=09    (dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91F") ||
> > > +=09     dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91L")))
> > > +=09=09return true;
> > > +
> >
> > Hardcoding these into an if condition doesn't seem the greatest idea.
> >
> > >  =09dmi_id =3D dmi_first_match(acpi_quirk_skip_dmi_ids);
> > >  =09if (!dmi_id)
> > >  =09=09return false;
> > >
> >
> > --
> >  i.
>=20

--8323328-970048683-1798631316=:1073--
