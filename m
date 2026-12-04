Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401235;
	b=D15UGwIJ96h1TYbN1hY3ohDLp0Frn0q1DnhS1KDG6H1q/cerWnf7DuwPBu9vgkMGGsoK
	 S+18Gd6vz9i9GN3sodf8XchdM1wVmawjMhZM6IpXJljVTo177HY2cbh8PYwNDgeQ1pP4T
	 07ODrG8tfxga1Gbp6SvxmQGO6cl4Fq7PtUfsqFSyLwABOuD0rN2DzKnn+vgWrS36ea4Xn
	 x/UkmimvafIrl+TFoBgrE46Mjyz4d7kJZzF0e/rjnL/MXuZWRQWZbyVY+1sa/NU9TM6Dv
	 kVphwx7uPrEv/LUjM4HvGHr+Sah8YiAiqA5wuMXr6Yas1d9BHCcp8llJ8XuTVC2j6Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=TEKaHhodLKSxIyLmhbXSNsGFigD/B+pTVD81i3ohqKg=;
	b=sRLwSCXt1WLNaNA13FSxfBnUTNsomol88PtD9Y5ozkIBSKc54uzfQKPK75yfmVM4MD5j
	 W/t6iTQefktfL9/TZEW6mXy6BdxYToqwh3jFBMboYUQBcadSD85HB5BI/tkQXyHUKETqf
	 m0ZkXL27mrIjKYVs2gfAgHPK27Z8Ow0fZ3ALND8qRrs49MpS6XKG3GJ5nCpBKF8tgcvVI
	 jeMs40s7Pb5O2iWuvo/Its+wPCJArSRlLXKRUjFMJH7TAGT70fw0p2lfArc6SALxOjKsI
	 Pq6BeGUWJEgCgW0asaCUJ062Q3UOkY0v8IqDaJz/PLLw29ZDuOkdtWa9lrRrLhsMpCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIUOmzYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2016606A322
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 16:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIUOmzYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0031F000C2;
	Fri,  4 Dec 2026 16:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796401235;
	bh=TEKaHhodLKSxIyLmhbXSNsGFigD/B+pTVD81i3ohqKg=;
	h=From:To:Cc:Subject:Date;
	b=lIUOmzYQ3LilmpVPOmOUgBDr+idsX20mrIl8hqEjhcqk5fV4Nr8SeR8TN037VMzww
	 rr89Cb+wfkvPqPLL1W9cGnAt5LY8R91Ncpo5Bmc6qqfquJJfxiBNsM6XmSuMZXnvAV
	 uUGk4fqw43zlZSobdTOde9ZUyURCCmjze9LNltPRi0uqJWZrOt6aED9ZtpyDygKPFM
	 3mLQdD+YO+eanPVCA0/HMYIxfIaMYEKtFOTDApS+JrzhOKg8Sur9OebwewjdDhVH0e
	 mmJPGOPayTufeH+FmrSaJfniFYo1clnIiAfl6o+wIG74tQWNiUUlMOTao0J3ZTabz0
	 xqSz8E1i+3Eig==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Zhang Rui <rui.zhang@intel.com>, Sakari Ailus <sakari.ailus@linux.intel.com>
Subject:
 [PATCH v1 0/2] ACPI: sysfs/utils: Fix and simplification related to object
 paths
Date: Fri, 04 Dec 2026 17:17:15 +0100
Message-ID: <2290486.irdbgypaU6@rafael.j.wysocki>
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

Hi All,

This fixes a possible issue with returning an acpi_status value to
sysfs callers on errors which would then take it mistakenly as the
number of bytes written into the buffer (patch [1/2]) and introduces
a __free for ACPI object paths and uses it to simplify code in a few
places (patch [2/2]).

Thanks!



