Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796015173;
	b=1FTE0IHE+utoIb5pGvr0MnzWQVEjCrDI6I+q7CITLRfN0qzga2XbI2317wLOJcoIK1iN
	 07Pfx3T65IU9qGjvDx8Q3pAKA7cdfSkUSwEEY1UC0ekjmlbd3h+HHfN77QHtYuLfeYCXn
	 n2RnUtDl3NzYV2s2m7rj+PQZtIJoUeiPkxwlS8ofs4GM5i4GT4uGbcTjU1OVfdBG+jIMF
	 cGEIJiAcIqrvTxJw93SIctz+6271U3FbMn5S567TVaHxZNT7F8Xl4XL2/qcEzWW29rbwp
	 FCqelMmJXzcKSgpKB7+7WcEm77Qo4PU9hmzNmSXj0RBlq5Neuc8mCwqXk3o/LhVd7xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015173;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UApgKpg4FbecB4fTrhCfjCVVw1iPcVodojdMjuiIYIM=;
	b=Q/PSP7iv8TmnRmkxfA9TaThjQxBNBGZEgAcjZFzAm4C/6CzqOoSYH21u9G7kR7b5requ
	 E98olLqWPUANrgWvVzhEz99Cznlzy/38Y2uWPizuv7xAFEzpVr1zWMOeLNvFAA4qyHFkf
	 FJ1ozJ9CGnCVlwCGnO6jWW4Fuj8Lo5MAP5VNiqHHCkjjXkA+YjUQdXlU159R78AKU2Yrp
	 puXPt6/VNWqZ8xMzgT76CiEBMN4ZMa/W146tsre669lig/l+0+pfSufkS3OCAa8mFuky6
	 Jg8yhF/E04i0u5CNSdd7M3PPiR7r5qmB1ZWxhbBhoeqg0kIVf6MRdQGYd1aNCyHSCcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wifvddb0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A39606A31C;
	Mon, 30 Nov 2026 05:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wifvddb0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796015172;
	b=Upy2eGELAjKINGRlrkkj5qUDyk7BFYDPyMLp+A9dqhoHeyvC7Ht53/hwkIS+q0PQ9iwv
	 d2bBqA5QmgSZYMGUocGntJQrkxMWCMqwXXrUEb7KdbaVIopj+TKw2UJh88PPr92Mpw3yD
	 8KtdPdbMYw45f9rQECOBz/jSiVbcXuhyxWTiLaiWa++lTeDoHt1qHKpgJEceZ4Aq4yXFz
	 STe5iC+bdWmcBaYP3qpen0UdwXtfKmXP2TDqO0+w7+/lEfptfZZTGpDlcKJpHpVfR1dne
	 Rjr/p6i8QwyOH++2dAPCHtCvDCJ+9Sco/0dwACah2TUXWMXmn7NJkyeG10m9Jx4soWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796015172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UApgKpg4FbecB4fTrhCfjCVVw1iPcVodojdMjuiIYIM=;
	b=2uMposHAeLVirz/qhrQU4Ff/LRYjMtv4LAQRp6QrJPkIGtxWSo8ZWOugbjrQ74Tj2ibV
	 C4pkQ794Wz5j64TqC2rEK1ZFRat1H9SW3t/eZ98t6aFQ8IgZCaYiGQuFfcM47kBDi1FfD
	 cL7Rzre536bSM0QjUn+mRG5YhDe5JBPuzzt4GY8BDb1xdutaXvwQahk0kq4SHE1phtp5v
	 /BUjE9n5qtgv7bFRrMgXvk8xTjyrfh57Hq66Kk1y1jAUR4lp7+YAZND92OjTKwHbYh0xo
	 qRTaUSlZjTfYIluRKV8zsXygBgxQbt5FYKNx3Ib5MZnwOHobEWH6W/iccgSLtZEwpJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B51071F000C1;
	Mon, 30 Nov 2026 05:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796015172;
	bh=UApgKpg4FbecB4fTrhCfjCVVw1iPcVodojdMjuiIYIM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Wifvddb0/Ariqa1aMo9tih7hIUpXata6BNA9cx3J3b31Q/6ypy6bXLtoMQGnxdVs3
	 omwSZlzqUhexd1saGvREpN07NJ7IDEv9sujyy+A/rfXQCdRnW8aEB5X6bcaUvRH/Cr
	 h6MWVEePzfs4O8vIS5q85+LvgEx2aL+fFqMP7crTp3r/HEYWkyKf1iSivdp2ZUQl/v
	 64UMSnVlL+oVAV7847X6vuHQVBIBHsQeVFHoMJvFkRIxeDSEisna2aK6Mo5XYK/v61
	 TwMiZawHw3AKvhWztiVa0G59olLAtAW/KLf9axzO0spCc58ROy+eLPGg+DAT55/GYj
	 96RF8aTw8iFQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4483A4E69B;
	Mon, 30 Nov 2026 05:06:08 +0000 (UTC)
From: Moncef Mechri via B4 Relay <devnull+moncef.mechri.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 02:06:05 -0300
Subject: [PATCH] ACPI: LPIT: Avoid u64 multiplication overflow in residency
 counters
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-acpi-lpit-residency-overflow-v1-1-baa9d8b085ce@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqEMAwAwK+EnA3YCrr2K4sHaVMNSFtS0V3Ev
 wvOA+bCyipc0cGFyodUyQkdmAbQr3NamCSgA7St7Y2xI82+CG1FdlKuEjj5P+WDNW75pN527dg
 Nn8BDxAawKEf5vf13uu8H5bmC+m4AAAA=
X-Change-ID: 20261129-acpi-lpit-residency-overflow-62309378de7f
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 linux-kernel@vger.kernel.org, Moncef Mechri <moncef.mechri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796015167; l=4509;
 i=moncef.mechri@gmail.com; s=20261130; h=from:subject:message-id;
 bh=/1ly5peAEJDuqD3JMt8KfYhT4WHsL06ys+TP/PJfR4s=;
 b=2HSBSAmz3Ii3ioWUAJ+Jt8aeE9xycHHgbVxx0fFUrbSTmDIcAG2nwjmv9g+THpdVXbVoFGEFZ
 rtwzeXziCwXBIOf5TMfhX90EsL9IMlx9g9z5HRCraB4Hxc5nUCiDxoO
X-Developer-Key: i=moncef.mechri@gmail.com; a=ed25519;
 pk=JBiV0QQIDgdWrPavu3mnOMkgdVrKnei/lJ8j9BxANVM=
X-Endpoint-Received: by B4 Relay for moncef.mechri@gmail.com/20261130 with
 auth_id=1692
X-Original-From: Moncef Mechri <moncef.mechri@gmail.com>
Reply-To: moncef.mechri@gmail.com
Content-Transfer-Encoding: 7bit

From: Moncef Mechri <moncef.mechri@gmail.com>

lpit_read_residency_counter_us() converts a raw residency counter to
microseconds as div64_u64(counter * 1000000ULL, frequency). The
multiplication overflows u64 once the counter exceeds U64_MAX / 1000000,
about 1.8e13 ticks, so a wide counter can wrap in the conversion long
before the hardware counter rolls over.

On a Dell XPS 13 7390 (i7-10710U), the LPIT CPU residency counter is
MSR 0x632, 64 bits wide, with a counter frequency of 0, so
lpit_update_residency() uses tsc_khz (1,599,960 kHz at that point). The
exported low_power_idle_cpu_residency_us therefore wraps after about
11,529 s (3.2 hours) of total residency. On that laptop, MSR 0x632 read
36462035739024 while the sysfs file showed 11259838786 us, which is
exactly ((36462035739024 * 1000000) mod 2^64) / 1599960000. The
correct value is 22789342070 us. Across a 20,995 s suspend-to-idle the
sysfs value went up by only 9,464 s, which made the package look as if
it had been in C10 for less than half of the suspend.

The memory-mapped system residency counter on this laptop is 32 bits
wide at 9580 Hz, so its conversion cannot overflow there.

Convert whole seconds and the remainder separately. The remainder is
smaller than the frequency, so mul_u64_u64_div_u64() can scale it
without overflowing, and its quotient always fits in u64. Applied to
the full counter instead, that helper would raise #DE on x86-64 when the
quotient does not fit, which the frequency = 1 fallback in
lpit_update_residency() could cause. Use the new helper for both the
FFH and the memory-mapped counters.

The result is now exact whenever it fits in u64. One that does not,
which takes a frequency below 1 MHz, still wraps modulo 2^64.

Checked in userspace against an exact 128-bit computation, including
frequencies up to U64_MAX and 2 million pseudorandom inputs. On the
same laptop, a test module containing the same helper ran it in kernel
context on boundary inputs and on the live MSR value, and matched the
expected u64 results, including the wrap when the quotient exceeded
U64_MAX. The patched file was compile-tested with W=1 against
Fedora 7.3.6 x86-64 headers; a kernel with this patch has not been
booted.

Fixes: eeb2d80d502a ("ACPI / LPIT: Add Low Power Idle Table (LPIT) support")
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Codex:gpt-6.2-sol
Signed-off-by: Moncef Mechri <moncef.mechri@gmail.com>
---
 drivers/acpi/acpi_lpit.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/acpi_lpit.c b/drivers/acpi/acpi_lpit.c
index b8d98b1b4..cab51d8dd 100644
--- a/drivers/acpi/acpi_lpit.c
+++ b/drivers/acpi/acpi_lpit.c
@@ -8,6 +8,7 @@
 
 #include <linux/cpu.h>
 #include <linux/acpi.h>
+#include <linux/math64.h>
 #include <asm/msr.h>
 #include <asm/tsc.h>
 #include "internal.h"
@@ -22,6 +23,21 @@ struct lpit_residency_info {
 static struct lpit_residency_info residency_info_mem;
 static struct lpit_residency_info residency_info_ffh;
 
+/*
+ * Convert a residency counter value to microseconds. Multiplying the full
+ * counter by 1000000 overflows u64 once it exceeds about 1.8e13 ticks
+ * (about 3.2 hours at 1.6 GHz), so convert whole seconds and the
+ * remainder separately. The remainder is below the frequency, so its
+ * scaled quotient is below 1000000 and cannot overflow.
+ */
+static u64 lpit_residency_us(u64 count, u64 frequency)
+{
+	u64 rem, sec;
+
+	sec = div64_u64_rem(count, frequency, &rem);
+	return sec * 1000000ULL + mul_u64_u64_div_u64(rem, 1000000ULL, frequency);
+}
+
 static int lpit_read_residency_counter_us(u64 *counter, bool io_mem)
 {
 	int err;
@@ -35,7 +51,7 @@ static int lpit_read_residency_counter_us(u64 *counter, bool io_mem)
 		if (error)
 			return error;
 
-		*counter = div64_u64(count * 1000000ULL, residency_info_mem.frequency);
+		*counter = lpit_residency_us(count, residency_info_mem.frequency);
 		return 0;
 	}
 
@@ -47,7 +63,7 @@ static int lpit_read_residency_counter_us(u64 *counter, bool io_mem)
 
 		*counter &= mask;
 		*counter >>= residency_info_ffh.gaddr.bit_offset;
-		*counter = div64_u64(*counter * 1000000ULL, residency_info_ffh.frequency);
+		*counter = lpit_residency_us(*counter, residency_info_ffh.frequency);
 		return 0;
 	}
 

---
base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
change-id: 20261129-acpi-lpit-residency-overflow-62309378de7f

Best regards,
-- 
Moncef Mechri <moncef.mechri@gmail.com>


