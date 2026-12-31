Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798730546;
	b=O+lvO7d3ZDiOF4LHtH3Rjc7MAYQU5/3jGtEoWxhLTLQCjjaWLZg1bmgr+L02IACbirSs
	 ZTsHIggCBeMsoAjMzogYfnmJv/AQd8NCKg8V7jFRl3gCEwnrGwR7iCf7ItjwS+7mGJKTA
	 MR0Qb4sxs+C8m7k/vBnNHq5y2N77lY5C4NIzarBJFy+z59v5K9udNOCLJO2DjW3EQwWLQ
	 hyAdPR0au4JFRFW1/snHBDPxVyu0LzrjL9SvVnS49l0Gkl4b4dR4oNmsYUdBT7DsgnDWZ
	 UPkhgM/JCohiBHrhHB3uvgeL0wl41vov1f0is6uYANBnKMqIUDRSJ5jd0buBtuOIQmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730546;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ozya3k1o6hNljVpNlbEU9eyMlFpCps2HIuIX+U0qLoA=;
	b=oJqA+0TqvDRytYfszmWsNYEDesEZi0jeeathzTtoQbnGrlFExuw+qd3kAbPw0G+wDtY4
	 FNsTW5fpEWrNDW0/snbcTtbQMZrgE79CZkGY1hsIO72F48zrUZajyfNfFEqUXxqcML3j7
	 y6YFmbJifXVAiRCbRrjiIytTHFCbm6Asl2d3ifE2j2CrNyERYz848JfU2a0R2h39nkoHp
	 Mu8/T13xgeC6lhh6PLwI3YaSE6BEkcjAL6Mbt4cL4KM2UP6Gkmh7SMcevp4L3csJzfGox
	 OytrHgI6HO1/iWuuhC2Z33rTnuNTGHY7MQpseRhxj7XxNr2llNfzDJAanfE2OZSEGbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1XiQO6W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE020606A31F
	for <linux-acpi@vger.kernel.org>; Thu, 31 Dec 2026 15:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1XiQO6W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798730546;
	b=D30a+3JA2e1kBilOwAUN0CSmr3bKJTSr61hG++emw5/H23DUWJ5OaKexZ1D54DUVjgsj
	 uIPi3eseVilStV+tikO7DShPBaWwbFfzOctXuTR+3KiUz1fhUVjSGZDLp0Nvef1Ws9fXR
	 VNyWtzFfcAljibwD3wf5cikiVrz4+S21CN/WhN62m4Wj624LKTCXD78NxdXa3/1gDxytZ
	 5Qszk3DLoruORVQgX+xHnO5QY9OHyNL4vgJkICeglTW405CBuxbZa2bQf2z2G0FlSMsoL
	 irKMuDysU9Ll4OV0LYOa2tuW51HU1oDWMwzBL99BuXnsi8lfMLEcN7ueCVnW3YUh47g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730546;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ozya3k1o6hNljVpNlbEU9eyMlFpCps2HIuIX+U0qLoA=;
	b=amlIVpRcFsbCEUSXuTwVG9OGE2jY4JcHIgutBZfox4xggAEwXaAcfy28ebYAlRO61uKo
	 XalHQ0EWez139K3msI+JH1VXPXLMHpkBrLJWMVuf2rs/znDS3fmHOy1gj6yxBefW5xJI1
	 CpQfbUS14qJI5fAo46jOajeCKHi7An9iTp+D7TaZ6pcD/1wE0khi11L26cjHBbuwa1uRD
	 PQ+gkEEuDPdHgrDwJRIZJKYyYKZvMNtGeMVHAZFLa1+5MmZTlco/B7Os45v3V/wtEfbtg
	 176sG4YkGsctI3lYN7PDxvTNvI8s60rBBmIHwtn3FapgBFXqgvkcvNSWyNQTf2piEdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E62D1F000D1;
	Thu, 31 Dec 2026 15:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798730546;
	bh=Ozya3k1o6hNljVpNlbEU9eyMlFpCps2HIuIX+U0qLoA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=G1XiQO6WXqWhXMLsrL5MRV7tsaUYNhZuVL68DPZTkzEzn7xYHQTBnAfHXviBz+77e
	 iThdE+0qYcSv6NB0qqZ5vvUeqwcU16vNRJw6xOaOwJIbBfkIeOMxbw6hPdM00AfES9
	 4B0GnwPdONwCm3jJMF8pQwtjzVPLHWkLoI/kkOBhYE3xIsR54lypaRZpx1znp0f5Ca
	 Mwye4/dMsSo2tF3VqxhP46/P8OKCv3uVVtE12BLS8WSjYJnH+wMfSyLs+ykbhGlc+x
	 p169miGwR98DfAdBgySJ1HS/h+Ys1UdL5gVVwcf36Jl/NJoGsxB50UEiz4EqceiRrR
	 E+opWz7dZJu3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F30F58F0A;
	Thu, 31 Dec 2026 15:22:25 +0000 (UTC)
From: Chanwoo Park via B4 Relay <devnull+pcw1658.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 00:22:25 +0900
Subject: [PATCH] ACPI: battery: fix signed 16-bit mA*mV power rate overflow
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
Message-Id: <20270101-acpi-battery-s16-mw-v1-1-2cc554f83c33@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm3STsC/qxgXM2PRmohkOgKGc
 HdHWH6L92YwSSoG52qGJIOavrsC3lUQH767C+qtGBy5AzEx+tgrBp+zpC8a7/E1YnMirl17bCg
 4KGWfpNVpvV6um+0TnhLzfwXL8gO9uNfidwAAAA==
X-Change-ID: 20270101-acpi-battery-s16-mw-590142f850b2
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org, Chanwoo Park <pcw1658@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798730545; l=2387;
 i=pcw1658@gmail.com; s=20261231; h=from:subject:message-id;
 bh=LjNQxtMvg7UgH6ADBf/zYAcuPkmjPxjIQ8BpvKIK4DA=;
 b=WNFG4aRka12LsoeGeWEq39GomzB+BSzLeAaMH0yZwC4HTICvDurRg76QNJCt2maANF6hgq0bA
 oifFKRjFP+XB5cOvaTFjQlodGtpBmBijvmXDnlJvud+O7s5dUjXCrk6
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
BIOS F.03) reports power in mW (ACPI_BATTERY_POWER_UNIT_MW) after
multiplying a raw 16-bit two's-complement current by voltage, resulting in
transient ~765 W readings whenever the underlying s16 current is negative.

When reporting in mW with an implausibly large rate (> 500 W), recover the
implied raw mA value; if it is negative as s16, recompute the rate using
abs((s16)raw_ma) and log a one-time FW_BUG warning.

Tested on HP OmniBook 5 14-mh0xxx: reliably catches and corrects the
transient ~765 W spikes in daily use.

Signed-off-by: Chanwoo Park <pcw1658@gmail.com>
---
 drivers/acpi/battery.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/acpi/battery.c b/drivers/acpi/battery.c
index ab1a7a0db..08bb46045 100644
--- a/drivers/acpi/battery.c
+++ b/drivers/acpi/battery.c
@@ -735,6 +735,25 @@ static int acpi_battery_get_state(struct acpi_battery *battery)
 		pr_warn_once(FW_BUG "(dis)charge rate invalid.\n");
 	}
 
+	/* Some ECs (e.g. HP OmniBook 5 14-mh0xxx) report power in mW but
+	 * compute mA * mV from an unsigned 16-bit two's-complement mA reading,
+	 * producing bogus ~765 W spikes when the underlying signed 16-bit
+	 * current is negative.
+	 */
+	if (battery->power_unit == ACPI_BATTERY_POWER_UNIT_MW &&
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


