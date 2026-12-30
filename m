Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640870;
	b=H3gwm80S61Vs6g31VU6lQ+b0uO4BBmY/kwNnMIEgikY4yga9topf8PyYxw/LJV8kVe5r
	 dDOr4CIGKQWHrEQfGPMOkLqskzOyQ/9ykUVyO53i6DvD0nAh0YI3Pj4BOd7mY5Mbb1CDc
	 9AxUcOORQ2bfKamL/NYgb2s+JcGm8KHcWzmMKxWKayPPWoigOsjLHM78xubgoYUk5yLgh
	 2OoJcZD+BS7fU0yF+CGxlrP2DgD5VeU823ZH+Y0Oqc1cTsOmUcrql5F2vuT9enKXRWCB3
	 CN5X6n3dGaMRv3WT7SuBYQ6jMms7dtMJbupYVG/eid4WSYCFCjHEAAVHVPh06YaFCVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640870;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pVFWZ0WNNo4dOk0JsNhtY4YVPKoX5zhEbIjmsvSk3eI=;
	b=ZKrC+kTMYPDApk4l+KYqhMID0PydBumgwXbI9aaj1vOoAXrr+f/007nYjDIG4mAQxx2v
	 Kk38zFCUl3ygOJueWwGRz4Lzr2b6r1lKL6ZJLgZYzZKInDMPeSmUeSK0JnR8qIlE1Tbi+
	 URAfB5DwuLRHKLoj5vIY+F2Me0wi2CbeiJM44QBCZcClVhXgW10vnxi1lT5USBPjPpSAa
	 Jbe52CSQOAqUiI9AjHxObIXYTVwZGrA1JE4wRDgF/XodCp74mxsD9JCHy1ruEjRnq7XPh
	 3a6ss5lyHf2kCFe8Z42QakdWvcKhXVmHfA8vJKK/+aiFlEmfkn7//oaak5aE9Xi2nKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="iw/vgxYm";
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F52606A684
	for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 14:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F52606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=iw/vgxYm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798640868; x=1798900068;
	bh=pVFWZ0WNNo4dOk0JsNhtY4YVPKoX5zhEbIjmsvSk3eI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=iw/vgxYmpB26wL5WrNRys+IHyjKgTELcdxWWbYqKnO1lUExhMD8rksscP7AVEjenG
	 XeOg8qh/rZFHnoFWifp/bCItwCJtYOa1OC+nx5ZgczNuB+6LpmUFpyF88uA9xudfce
	 74paFcb4x8/C86P3eH0THpNLf6qRCkakWE5ERnLXXzCKc4a3eEhlAsZWDnqzpF+fIG
	 6LZhpuBEJzMX855EIrC41NFGP/h2LlTTZrvQXj4MWNf44NMwDlosAdfYe5uFCqIWRg
	 cWWhCZGDI9JkRE40X6sxzab+iJRG/sHu6qGiSYat45TueKvBjRaHwXDaUi4f+LUj7h
	 zqLnmwwOXfwzw==
Date: Wed, 30 Dec 2026 14:27:40 +0000
To: rafael@kernel.org
From: Andrii Kovalchuk <coderpy4@proton.me>
Cc: lenb@kernel.org, linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, Andrii Kovalchuk <coderpy4@proton.me>
Subject: [PATCH] ACPI: EC: Add quirk for the HP ENVY Laptop 13-ba0xxx
Message-ID: <20261230142652.18327-1-coderpy4@proton.me>
Feedback-ID: 45834777:user:proton
X-Pm-Message-ID: 0fcc78b37b9ca9b689cb43c5810174ec6846338c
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

On the HP ENVY Laptop 13-ba0xxx (board 8756, BIOS F.30) the ECDT and the
DSDT describe the same embedded controller (ports 0x62/0x66) but disagree
about its GPE. The ECDT says 0x17 and refers to \_SB.PCI0.LPCB.H_EC, which
does not exist in the namespace, while the EC device in the DSDT,
\_SB.PCI0.LPCB.EC0, uses 0x50.

The kernel uses the GPE from the ECDT, so EC events are not signalled. GPE
0x17 never fires and GPE 0x50 stays pending without a handler. As a result
the brightness keys, which are reported through the EC queries _Q11 and
_Q12, do nothing, and lid switch events (_Q15) are late or lost.

Add a DMI quirk to use the GPE from the DSDT, as already done for other HP
laptops with the same problem.

Signed-off-by: Andrii Kovalchuk <coderpy4@proton.me>
---
 drivers/acpi/ec.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
index f5e23e994..ad8101786 100644
--- a/drivers/acpi/ec.c
+++ b/drivers/acpi/ec.c
@@ -2018,6 +2018,16 @@ static const struct dmi_system_id ec_dmi_table[] __i=
nitconst =3D {
 =09=09=09DMI_MATCH(DMI_PRODUCT_NAME, "HP 250 G7 Notebook PC"),
 =09=09},
 =09},
+=09{
+=09=09/*
+=09=09 * HP ENVY Laptop 13-ba0xxx
+=09=09 */
+=09=09.callback =3D ec_honor_dsdt_gpe,
+=09=09.matches =3D {
+=09=09=09DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+=09=09=09DMI_MATCH(DMI_PRODUCT_NAME, "HP ENVY Laptop 13-ba0xxx"),
+=09=09},
+=09},
 =09{
 =09=09/*
 =09=09 * Lenovo Intel Ice Lake (*IIL*) laptops with broken ECDT GPE
--=20
2.98.0


