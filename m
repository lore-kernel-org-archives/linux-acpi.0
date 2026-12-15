Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364093;
	b=2E4JQrog5kJdFDsBJi7UY/Gu98o/M0hRijrXrsQxVakvp1tvK72z3pKD7jAZMQlUQ8u5
	 MNoSRzV+rm3a1JFMdi/4JcaENLdsmZtdc3GBk+ug+QLlGd8HCSyoTFinJaDpsnCRbz4IW
	 38Z83srxODk/KWDnNopmWDtpVA3+/cXvwPRoSOQmm5K1L1Xq8eeXJcsa2n1IEfyHmVE24
	 jbWfTtk1A+CTKODGZivmx3cpdwjHc6CIoZ4dc8fuZ2xGKPLX/96wfAE38k2jHJHyQHwoB
	 /pd8yp/NLzfGV/4eczkuvl5JO8avRDNcD024eZZzvEqf4Vt9eOLPm/IU3uwgexfUQ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364093;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=3rIi7f/eCHr3kQeN3t2a0i54U5VoT0Au2dS57pHuHZA=;
	b=p6Q6yrhwL8EMcTEBJIkbYlM6sU8uiop0/FWuRUhfY/q0I/GQj33h6plZ8gGeIIR9oRD0
	 1NUmYURH2zZiZmaOFY5VpJYlykOXVN4ij1O2Dd94NC7OtOAbFq8+HWKMz/TXVGfzgV7C2
	 0bb3UQnbeca4IG1e12dGRmMF4YwcPE8AT77SHuVVqjlwz94+x67I5DRRenJlskgLg/seK
	 WFoUzTdINzaIH7aWfO3/x3dywj4RXDxVJBi8axJP7ZHbJMT5WlF08ZXPZ5N2wtcQ5hNdL
	 gVaT3TS/vfPRIJc40thzZsjKWAjrccWWW6aNaoZdBwxXrK3fuYojjR3wTo3tHd9CdBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHK2q4dq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FE4606A31D
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 19:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHK2q4dq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 764101F01567;
	Tue, 15 Dec 2026 19:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364093;
	bh=3rIi7f/eCHr3kQeN3t2a0i54U5VoT0Au2dS57pHuHZA=;
	h=From:To:Cc:Subject:Date;
	b=gHK2q4dq+RhIskgLikB8y0eYTukQhc32zvv6ZI3FL5XBOqADiu5+NW5CcwfaeLmv+
	 2z+CyDTgCFLLXvwuf8nXKZOlFwpBPyFI5XkltUwREx7GzLAia0twIEH8NvJf/CijQE
	 ErSFC0IWrk5Cl31W4YJ8nSDImGY+umdvsrUQIYDRq/4RGEUI+SIcb0OCX2/+4pWgIR
	 Y1Ld2txcdg8p0ci8us3oAGm1hwRSYI5ZYIRN+ycAkKm4wuUDMBBhpa8NNP6Riay5ip
	 XJmrKdltYmxmI+hUjmSDWUGw0FtP50DnsQwIiSnyb6Vpl+yACWbanozQGzSooAEYMl
	 hFqXKtqbvlF9A==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>
Subject:
 [PATCH v1] ACPI: property: Only extract _DSD properties for device objects
Date: Tue, 15 Dec 2026 20:48:10 +0100
Message-ID: <1952499.atdPhlSkOF@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

_DSD properties are only meaningful for ACPI namespace objects that
represent devices, but they are currently also extracted for power
resource objects, for example, in which case they may be leaked
because acpi_release_power_resource() does not free them.

Add a device_type check to acpi_init_properties() to prevent it from
extracting _DSD properties for objects that do not represent devices.

Fixes: ffdcd955c307 ("ACPI: Add support for device specific properties")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/property.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/acpi/property.c
+++ b/drivers/acpi/property.c
@@ -597,7 +597,7 @@ void acpi_init_properties(struct acpi_de
 	INIT_LIST_HEAD(&adev->data.properties);
 	INIT_LIST_HEAD(&adev->data.subnodes);
 
-	if (!adev->handle)
+	if (!adev->handle || adev->device_type != ACPI_BUS_TYPE_DEVICE)
 		return;
 
 	/*



