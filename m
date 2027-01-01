Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798801612;
	b=Dqlw1DK9Ek51wSAmd6vbBDHrSlvYfxKko75gX7II3dxq0lBovR3oxWHYJwLm2Nb2GAQM
	 zKDw8zoU2lDu7OC9guddxnWxMZu/TtmBzyte/VSwUqtQRjvL25tizDr6d3cbUCZmWvp2d
	 gETEfv8w8fd2yIXQ8yf1OTwjc9W0HWx3SClJ4JrpgoBBPhcRyrtbrhkAlQXf39uSMS98L
	 rVWcroDPuektXGXpQ+DsjRag/AA0XIwB0LJHfs+1E0v9FGB9ENGtMyUAeDOXKd7EW5Hkq
	 98CulsNZ9LDGYpFviLuat9zi6UMK2ZMO09wg11knb2WvW04DZbLF/0JQZ3jfVIa7FTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801612;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=McA0Cc+zBejuFyoLUUCcj0+Ccydrz28CxoOhQ4vyKRI=;
	b=ac8KF3OmWvgT2qLG70XUzaECjkx4HfjjE0VXY9JGhBAOpkvXXq+uiY+RNMFILNMnsmX2
	 W25jZIiqObMos+a9caJWE4/Or8NwKA1OQp+bAjUsc9EjedFoE8uHndNtrq6KG3StOUAVb
	 MhfAlruMp/Z2XI7B374BNQ7OY/bUBgwQ+Hx4wwcwfNGBkUkvrIjVmoFJcF38Jldxpwe93
	 Q5g2zfqbIGP5KJqL3tEDmqYkv6XC0SRzxvrLS4h5NYUn9qs1mXtRDdPo2AVn2rf/B9GkT
	 6r6lFl4D6a8MH50xNGGSldn+bEXYbbResaPWZt+pKqL+z/580dxXhoxvZNTT3LpLsqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcYKvYnN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F72F606A31F
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 11:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcYKvYnN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798801611;
	b=HbIMUqa0cYy+XOhfMTFQdmZqI2RO0HDCm1WZTLd2mgvY7Ilsd6Oa5FNJQ6Ett4zJvZRd
	 yDcRFIyLJtRFiMwRCiwpNfVw48IKHAUL3CBa57G8qfqtvYbFgeWLL76NocSWys6zI/Ct4
	 hNiyaUPuDAyjRXgWLvc5iKHbp8tn4sASBPq9lbP8i5oEtC9MgGyaYa7DNip54mTPUC6Z5
	 hhAphqTciFFQX/Ukb2/RbqzS0AbATrt40GSl4M0WFm4H33Ehhdr/t4sQKveEJdBQGBs9j
	 hF5CpEKopmOFa3FjlYf2QQrdAtRZ2sZ4Ri4zFjfcqWQdi+xP9+2x2n9iA3KcDmdk/BQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798801611;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=McA0Cc+zBejuFyoLUUCcj0+Ccydrz28CxoOhQ4vyKRI=;
	b=i3BnvMm0LlJnk3lORr/LDSSh6/1CqtU2Fd3NFtRAy1wNpvIAxMGUkfYx7+b8riR88f+I
	 9xNXTfBrqFBIbEpeTYPsmSBlbokWzuoaRYIwLx8NV+60TjZgtmo1zLI2AbcIGmD314WUo
	 P5bYi//GgWlVrJ6XzVt8rAm+RUeP0sFkLSFmGLkGFLue45yOZJwnwmGW3l6ccGk0TF8/x
	 YB2u82gifdXOa4oOsHD5LDh/5ra+TspV0R9lZDX8wNjgfd3avSRybI55j5//Ri22FXmAZ
	 kniqqZGsO/18A5AjfKXgHGobygwVhmKzkm8CLovWQBPr8b2vr5VloHBa/VwkZ5rpMLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF09F1F000CA;
	Fri,  1 Jan 2027 11:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798801611;
	bh=McA0Cc+zBejuFyoLUUCcj0+Ccydrz28CxoOhQ4vyKRI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mcYKvYnNZ5Duikdi0o0IGuwcMRblKW0FT0TnQO0ip73RdeA4VKzKeGP7EPCFL/50E
	 oHm3r7L/249LnFVi57b4o5sMXII7XsPvq2OktT3a+nwjS6aP5+5hbwBMd0mIyrhJ4h
	 n22yuxq/bRcGjW0pIHYBJ/upfr0snmp77EShxqfM4nNSWWZYCA6mC1HfLOIBoRpmwP
	 f6zdiLeXZnxNeZ5KeGmgA7h9m9OXIhqRXfGlLlDGUt1qcb1QovnTKksVO3PN8DMYmN
	 klZaHQWD9EGa+SZPQpUHxvBCmRAPS6GI6hMcvQRnLUNRrQDPSJ6Eld3NBKjAWJDSKC
	 Snfed7CAdPiNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A2BB55074;
	Fri,  1 Jan 2027 11:06:50 +0000 (UTC)
From: Chanwoo Park via B4 Relay <devnull+pcw1658.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 20:06:48 +0900
Subject: [PATCH v2] ACPI: battery: fix signed 16-bit mA*mV power rate
 overflow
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
Message-Id: <20270101-acpi-battery-s16-mw-v2-1-82858d88cc8b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf8XM2jGdQhVd+R+GRRkLjJFH2ooSw
 r8LuHd5knPPnSA4Ly7AZTeBd4ME6doF9H4HXNu2cij3hUErfVKkCC33goWN0fkRAx2xeaM5K0p
 1mRlVaFiWvXelfLbqLf9xeBUPx3FNrUYtIXZ+3G4HWr3/DwMhoWY2Ji2zhJPkWjVWngfuGsjne
 f4CvPCyR8gAAAA=
X-Change-ID: 20270101-acpi-battery-s16-mw-590142f850b2
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org, Chanwoo Park <pcw1658@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798801609; l=2982;
 i=pcw1658@gmail.com; s=20261231; h=from:subject:message-id;
 bh=xLDXXWbs+VXSHzT7uHxaMYSrLyaMyCV2uM+l+fb7KW0=;
 b=FuzXWr9Bisvk1oQiC3Yav17toXFDR5ljlxKrez5Uxo+Eip17tM4+siqh+imCpF5UzNNE51LA3
 bRtU3ATx2oFCg7+cXb5Qy7ScuB20V/+ug3DUKLQZSpJkAJN6tb5vHec
X-Developer-Key: i=pcw1658@gmail.com; a=ed25519;
 pk=nhPk1g8Olo1Anc9sKGQp99ThZKX06Z4+sUzzZslmvmU=
X-Endpoint-Received: by B4 Relay for pcw1658@gmail.com/20261231 with
 auth_id=2066
X-Original-From: Chanwoo Park <pcw1658@gmail.com>
Reply-To: pcw1658@gmail.com
Content-Transfer-Encoding: 7bit

From: Chanwoo Park <pcw1658@gmail.com>

ACPI battery already corrects buggy DSDTs that expose a negative signed
16-bit current as a large positive value when reporting in mA
(ACPI_BATTERY_POWER_UNIT_MA).

However, some firmware (observed on HP OmniBook 5 Laptop 14-mh0xxx/9022,
BIOS F.03) reports power in mW (power_unit == 0) after multiplying a raw
16-bit two's-complement current by voltage, resulting in transient ~765 W
readings whenever the underlying s16 current is negative.

When reporting in mW with an implausibly large rate (> 500 W), recover the
implied raw mA value; if it is negative as s16, recompute the rate using
abs((s16)raw_ma) and log a one-time FW_BUG warning.

Tested on HP OmniBook 5 14-mh0xxx: reliably catches and corrects the
transient ~765 W spikes in daily use.

Signed-off-by: Chanwoo Park <pcw1658@gmail.com>
---
Changes in v2:
- Use !battery->power_unit instead of undeclared ACPI_BATTERY_POWER_UNIT_MW
  (reported by kernel test robot <lkp@intel.com>).
- Explicitly include <linux/math64.h> for div_u64().
- Link to v1: https://patch.msgid.link/20270101-acpi-battery-s16-mw-v1-1-2cc554f83c33@gmail.com

To: "Rafael J. Wysocki" <rafael@kernel.org>
To: Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org
---
 drivers/acpi/battery.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/acpi/battery.c b/drivers/acpi/battery.c
index ab1a7a0db..e37ddbb44 100644
--- a/drivers/acpi/battery.c
+++ b/drivers/acpi/battery.c
@@ -18,6 +18,7 @@
 #include <linux/kfifo.h>
 #include <linux/list.h>
 #include <linux/lockdep.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
@@ -735,6 +736,25 @@ static int acpi_battery_get_state(struct acpi_battery *battery)
 		pr_warn_once(FW_BUG "(dis)charge rate invalid.\n");
 	}
 
+	/* Some ECs (e.g. HP OmniBook 5 14-mh0xxx) report power in mW but
+	 * compute mA * mV from an unsigned 16-bit two's-complement mA reading,
+	 * producing bogus ~765 W spikes when the underlying signed 16-bit
+	 * current is negative.
+	 */
+	if (!battery->power_unit &&
+	    battery->rate_now != ACPI_BATTERY_VALUE_UNKNOWN &&
+	    battery->voltage_now > 0 && battery->rate_now > 500000) {
+		u32 raw_ma = div_u64((u64)battery->rate_now * 1000 +
+				     battery->voltage_now / 2,
+				     battery->voltage_now);
+		if ((s16)raw_ma < 0) {
+			battery->rate_now = div_u64((u64)abs((s16)raw_ma) *
+						    battery->voltage_now,
+						    1000);
+			pr_warn_once(FW_BUG "(dis)charge power rate invalid (signed16 mA*mV).\n");
+		}
+	}
+
 	if (test_bit(ACPI_BATTERY_QUIRK_PERCENTAGE_CAPACITY, &battery->flags)
 	    && battery->capacity_now >= 0 && battery->capacity_now <= 100)
 		battery->capacity_now = (battery->capacity_now *

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20270101-acpi-battery-s16-mw-590142f850b2

Best regards,
--  
Chanwoo Park <pcw1658@gmail.com>


