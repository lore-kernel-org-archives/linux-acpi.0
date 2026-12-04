Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401233;
	b=Q4iUXM/+rRIM1J+ieNKOlNqaPRT50uUVw2VUZA08h1YOfN7eFYKuwOxrhgMr7aNyX8jX
	 IcQchMNkSCYeFbXeo46LqXafof61SIQBi0iXl/BZ3mf5Xbm2NucoSX2ir0VpbWlK5oYo5
	 PpYTyLy5RIfsAairoTQXhv9j1gZPpSval1fViQZlQbgg8QbXgRcg7FaA4wll3NMuahJTX
	 OAtLMTZNMmi88VzyC0uPIBDive52Qv2WgEskcbidR0gPh27sgW6Ar0nFynaGbtrirGi6F
	 lpXMLD1nxQiJswjFSs7OYJRt5KLHE8wmxqApfsdOr8Sdk8kD29EIh+wqajWKtnumw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401233;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=NLByPIghWXraD4gZd+OghgdvkTGG2xG4zLabxCsHc/c=;
	b=vy8jHBNJu/vZ9JlOcHiz+3shieFKpdQVTdrH0F+7bsGnO6B1qSm4w4TgWBn56EWeQDUW
	 FGvV5mQhRTjeriAgxvppQEaesveX7yd6fYxYjtfhLdDQCWYM72uNX8htepcW7vlGBWcIA
	 GyQX27FKof7RtPlbBCS65LnRDS0K0GrWN60U9dKZgjzmlRbEmXv43QO1E4Flc6TyC869Z
	 CRn50PAbET80G6uIuBRy2dq1yzMtfzRNHP5MEmHFG+au3kvskjt9pCyuXlQp5H+X0wAW+
	 2MOC4sjP9iQsihUfiiI8cj2HwTEzF8/bBgLx0G48xmEboL6E2gXn2udwjBAhbPornPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXxu0lzg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E040E606A322
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 16:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXxu0lzg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A79B51F000CE;
	Fri,  4 Dec 2026 16:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796401232;
	bh=NLByPIghWXraD4gZd+OghgdvkTGG2xG4zLabxCsHc/c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aXxu0lzgQSUhQknaxt15KU4SJTvOkRHqGryo7tiM//SgaoRIPalaXEF3IQS6yBkOZ
	 iVXN0xbriDHKmk86oQn9B9/4u+UQoCcu8TktLZ8YgXp+fservTaqHRGEIPB7fwBisQ
	 JzT7LoUTE/mUvv737zZcQmgSN0/bunELDTvT0bSiEwEna1KZ3tw0MkNoEhw3RiGPoY
	 L/ikm9QrSA0MOCtGNOLqhfzZqex8MWzA2XtOgzxnzBfuKhPoELz6M0Vs7/x7iD0I+l
	 udGxBxlCxsSQHzswqSbVQF0FZBDMc8JVnraShC0pKgpHQXEjxLXbWZPJeTNlj4/ka4
	 hQrzoT7FCZdRQ==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Zhang Rui <rui.zhang@intel.com>, Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: [PATCH v1 1/2] ACPI: sysfs: Fix acpi_object_path() return value
Date: Fri, 04 Dec 2026 17:18:22 +0100
Message-ID: <3078664.e9J7NaK4W3@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
In-Reply-To: <2290486.irdbgypaU6@rafael.j.wysocki>
References: <2290486.irdbgypaU6@rafael.j.wysocki>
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

Since acpi_get_name() returns an acpi_status which is a positive
number on failure, its return value should not be returned to the
caller by acpi_object_path().

Make acpi_object_path() return -ENODATA if acpi_get_name() fails.

Fixes: e49bd2dd5a50 ("ACPI: use PNPID:instance_no as bus_id of ACPI device")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/device_sysfs.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/drivers/acpi/device_sysfs.c
+++ b/drivers/acpi/device_sysfs.c
@@ -23,9 +23,8 @@ static ssize_t acpi_object_path(acpi_han
 	struct acpi_buffer path = {ACPI_ALLOCATE_BUFFER, NULL};
 	int result;
 
-	result = acpi_get_name(handle, ACPI_FULL_PATHNAME, &path);
-	if (result)
-		return result;
+	if (ACPI_FAILURE(acpi_get_name(handle, ACPI_FULL_PATHNAME, &path)))
+		return -ENODATA;
 
 	result = sysfs_emit(buf, "%s\n", (char *)path.pointer);
 	kfree(path.pointer);



