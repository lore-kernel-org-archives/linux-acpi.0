Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247241;
	b=NNNA79D/i2ncKFF/6AgscdoWAtRC7Dvr1PjIN2kHDqNmNjNXbX6ezfniyI+yhb4wamba
	 Q2OzgikzyoIifSyH7hQCZunD7jXzd7GjtaYwyVq8huIupa2UotCGdCogZ3rT5J42EmDDx
	 jqmwNa3FbhB1dS7lMcIcKZeXW+JdPVzifRGCwH1/GDSpo6bR7wD/l8UtW2NiKPJhFSd4i
	 3jrHNyn4gwlmy+vrEpmYQh8nq5kmZe2kRvyxcDXs8fAU/BAW7T3zYmcW9+qAz03BPbYXP
	 tUbXvuU3EytXGgjO2hSL8/9/0ogzy1N5SOIxG00vj7f7WkjAGkH6a5HTtsqUsBXCgNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247241;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Cet89gKC5JTjT5GPO1LmmYtdQB1dMtdoVHAU0mq+XLQ=;
	b=mpZdb2HZVJfuDta5pdDT2HnL7r+Cx1H0nGphu4BSgvY7N+t6Xtjc0JamCfHHgYVpYJWO
	 swd/fMwdDHD0lwR4KEq7CDw2nYFG2MQqYs7a/viZaxWswBhnXUk338/9ftXrRmhZQkSgO
	 ga9aBS/5y8BJM1a5oJQuKFfAsK/pXOryXMmo7kTcXZV1hkBdRxavf26SzJDB1oh03qv/9
	 HmmiXsPMFK1D4cOM3NIjIW5a7/+Iw525716ueXEZg8iqx2EClEpUnpGqF7n53ULu3HL0L
	 +5msd07rugz8A+/SyW8OixHeWGW3lnlMi8zuoNHksTyWOR9Ocz80Tzbt7zpSN4kZGQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CgWv/67j";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DC3606A33C
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 11:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgWv/67j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797247241;
	b=VprGVcT6uoGFKt1DwhD6zTXSCoXTkEukdhAfE0OtzDn/CoepvVlOgHBjWiRXw9BxAkZ0
	 /Kz5SWnNILHhT9t8RJ6qnHrai3FBTlENKYk89ePmaWLU88lbJ9ZjA7Ily0lBH0FNkdOIe
	 hUbe4exoHi++ouJptsgssNyFMyVdSTJe6kRfUoz8l3ExBFHFgERDl0IT3jIJSYGXvwj0v
	 Rx8JVCpuz6PCVRQPcJ3CaMNvA0zPqZdsa24yuiDPKp819C/W5DOYzh7sKMBBP7ejd0SaG
	 hXpKxobvpwUyk4DKGSYMTqmvbWWEN90kGskVYbHA0nKBTbcwAuA1dBDEmVmD7ZvaFcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797247241;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Cet89gKC5JTjT5GPO1LmmYtdQB1dMtdoVHAU0mq+XLQ=;
	b=HYaEv1y1OSi22sibh0UcR4mETZRx5xI7zICxdqkSvxh8LWRlOiiYrzCfNXH20y4UXHph
	 G14EZ7ha0bAf4zCc8ixNo1ojJmW7A78YvzlgSB6dMTYuMoCHIVNZsUZ8471gfzaqk1+Lc
	 XCBMhXmgkkioAeqaZduyjGxpwg/1Aidzi77JOkVqYQvGxeL9ZXISqodk677iScaEgA21f
	 atAHOmX/Ch588g3HXh1I5dIQeSjPEayu2d/G20w6s9ln4sIK/5ZrtuseV+mDUEZCF9Cw1
	 O33rV6eC7YvOZDpiDTBmZ0Hl8E3LEMLPvyqAA5eCDoFS29hjADnV/QP/z8ZDBccMraA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9542A1F00936;
	Mon, 14 Dec 2026 11:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247241;
	bh=Cet89gKC5JTjT5GPO1LmmYtdQB1dMtdoVHAU0mq+XLQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CgWv/67jmrYRbtUMfsIEUVCz5rkPqEKysHz6VqWRoHL6S9TRHZ3hnruUIwp4uCA8k
	 MoESngr0gmZmWENUPxD0Lt9kd1SwcLGLkGPJRmgVrP6uBvlKKY4U6tURTPY3fuyiqT
	 IJkE+j+8TV4+zsIXaU12q+gAWQVjtuXXqmvcaJpXwFdaYKKdobyTG87H3UimuoRsCY
	 oDq3Ki4duKyo1VBk7F6DT18mANLg59gjJB4/ZFXg+x41GiClLAanhq/+R2+mm2TMcK
	 /1+PrjPJ69VP16fuwZbUd3q5iX/slDwZ8w8Z9QrLm3gz1wvl3YhKJVJHT7z/7AYFG1
	 6c8m+J/tqfWEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22AD353B12;
	Mon, 14 Dec 2026 11:20:40 +0000 (UTC)
From: Jaroslav Hejtmanek via B4 Relay <devnull+hejtmanek.jaroslav.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 11:20:36 +0000
Subject: [PATCH v2] ACPI: battery: Report discharging when state is 0 with
 nonzero rate on battery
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
Message-Id: <20261214-acpi-battery-discharging-v2-1-92388f82a7cd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NWw6CMBREt0LutzX0oiT65T4IH33clmvkkbYSC
 WHvFtyAma+TnJlZIVJginAvVgg0c+RxyICnAkynBk+CbWbAEmuJshTKTCy0SonCIizHbAXPgxf
 V1VntnEWnLeT6FMjx55hu2h/Ht36SSfvebnQc0xiW43uWu/fHzSxFjiFZ4u2Crqofvlf8Opuxh
 3bbti8BOan40gAAAA==
X-Change-ID: 20261210-acpi-battery-discharging-35fdbffd2fbd
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org, 
 Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797247239; l=4998;
 i=hejtmanek.jaroslav@gmail.com; s=20261210; h=from:subject:message-id;
 bh=Nb+Q6hr2rGZ7+76q9Dtr8VRxSn/Um9+qeGspRGxgBRg=;
 b=nr6t1MtI8Nqzcf9qBZ7XLYICW4KhBjdZI/99YFdmRlkCbvmaKLLsNZJuL3bzza63GNW6tjMUB
 xz9L+7VT+NxDsSQyXEtTKl+k5lPNWxuRH2TeGF0smcm6sIBI3lGSZ1j
X-Developer-Key: i=hejtmanek.jaroslav@gmail.com; a=ed25519;
 pk=p5rgPvgeYNAAuw2frvX16o5zGFzK0FTdr5b0dpzabxs=
X-Endpoint-Received: by B4 Relay for hejtmanek.jaroslav@gmail.com/20261210
 with auth_id=1819
X-Original-From: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
Reply-To: hejtmanek.jaroslav@gmail.com
Content-Transfer-Encoding: 7bit

From: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>

Some ASUS Vivobook systems (such as Vivobook 18 M1807HA and Vivobook 16
M1607KA) have EC firmware that intermittently clears the discharging flag
in _BST (returning battery->state == 0) every 1-2 seconds while running on
battery and actively discharging (rate_now > 0, AC adapter offline).

Because acpi_battery_get_property() falls through to FULL (at 100% charge)
or NOT_CHARGING (below 100%) when battery->state == 0, sysfs and UPower
flap between discharging and fully-charged/not-charging while unplugged.

Mirror the existing power_supply_is_system_supplied() cross-check used for
the inverse case (DISCHARGING with rate_now == 0 on AC): when _BST reports
no discharging/charging/charge-limiting state, !battery_ac_is_broken, and
rate_now is valid and nonzero, check power_supply_is_system_supplied()
after releasing battery->property_lock. If the system is on battery,
report POWER_SUPPLY_STATUS_DISCHARGING (and
POWER_SUPPLY_CAPACITY_LEVEL_NORMAL instead of FULL).

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222304
Signed-off-by: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
---
Changes in v2:
- Use acpi_battery_has_nonzero_rate() in the ACPI_BATTERY_STATE_CHARGING
  branch as well (suggested by Sashiko / Rafael).
- Link to v1: https://patch.msgid.link/20261210-acpi-battery-discharging-v1-1-1ce102942f36@gmail.com

To: "Rafael J. Wysocki" <rafael@kernel.org>
To: Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org
---
 drivers/acpi/battery.c | 38 +++++++++++++++++++++++++++++---------
 1 file changed, 29 insertions(+), 9 deletions(-)

diff --git a/drivers/acpi/battery.c b/drivers/acpi/battery.c
index 1db23627a..8e569b386 100644
--- a/drivers/acpi/battery.c
+++ b/drivers/acpi/battery.c
@@ -192,12 +192,19 @@ static bool acpi_battery_is_degraded(struct acpi_battery *battery)
 		battery->full_charge_capacity < battery->design_capacity;
 }
 
+static bool acpi_battery_has_nonzero_rate(struct acpi_battery *battery)
+{
+	return battery->rate_now != ACPI_BATTERY_VALUE_UNKNOWN &&
+	       battery->rate_now > 0;
+}
+
 static int acpi_battery_get_property(struct power_supply *psy,
 				     enum power_supply_property psp,
 				     union power_supply_propval *val)
 {
 	int full_capacity = ACPI_BATTERY_VALUE_UNKNOWN, ret = 0;
 	struct acpi_battery *battery = to_acpi_battery(psy);
+	bool check_on_battery = false;
 
 	/* run battery update only if it is present */
 	if (!acpi_battery_present(battery)) {
@@ -237,19 +244,21 @@ static int acpi_battery_get_property(struct power_supply *psy,
 		else if (battery->state & ACPI_BATTERY_STATE_CHARGING)
 			/* Check the rate and capacity to validate the status. */
 			if (!acpi_battery_is_full(battery) ||
-			    (battery->rate_now != ACPI_BATTERY_VALUE_UNKNOWN &&
-			     battery->rate_now > 0)) {
+			    acpi_battery_has_nonzero_rate(battery)) {
 				val->intval = POWER_SUPPLY_STATUS_CHARGING;
 			} else {
 				/* Full and zero rate. */
 				val->intval = POWER_SUPPLY_STATUS_NOT_CHARGING;
 			}
-		else if (battery->state & ACPI_BATTERY_STATE_CHARGE_LIMITING)
-			val->intval = POWER_SUPPLY_STATUS_NOT_CHARGING;
-		else if (acpi_battery_is_charged(battery))
-			val->intval = POWER_SUPPLY_STATUS_FULL;
-		else
+		else if (battery->state & ACPI_BATTERY_STATE_CHARGE_LIMITING) {
 			val->intval = POWER_SUPPLY_STATUS_NOT_CHARGING;
+		} else {
+			val->intval = acpi_battery_is_charged(battery)
+				? POWER_SUPPLY_STATUS_FULL
+				: POWER_SUPPLY_STATUS_NOT_CHARGING;
+			check_on_battery = !battery_ac_is_broken &&
+					   acpi_battery_has_nonzero_rate(battery);
+		}
 		break;
 	case POWER_SUPPLY_PROP_PRESENT:
 		val->intval = acpi_battery_present(battery);
@@ -319,10 +328,13 @@ static int acpi_battery_get_property(struct power_supply *psy,
 		else if (test_bit(ACPI_BATTERY_ALARM_PRESENT, &battery->flags) &&
 			(battery->capacity_now <= battery->alarm))
 			val->intval = POWER_SUPPLY_CAPACITY_LEVEL_LOW;
-		else if (acpi_battery_is_charged(battery))
+		else if (acpi_battery_is_charged(battery)) {
 			val->intval = POWER_SUPPLY_CAPACITY_LEVEL_FULL;
-		else
+			check_on_battery = !battery_ac_is_broken &&
+					   acpi_battery_has_nonzero_rate(battery);
+		} else {
 			val->intval = POWER_SUPPLY_CAPACITY_LEVEL_NORMAL;
+		}
 		break;
 	case POWER_SUPPLY_PROP_MODEL_NAME:
 		val->strval = battery->model_number;
@@ -338,6 +350,14 @@ static int acpi_battery_get_property(struct power_supply *psy,
 	}
 
 	mutex_unlock(&battery->property_lock);
+
+	if (check_on_battery && !power_supply_is_system_supplied()) {
+		if (psp == POWER_SUPPLY_PROP_STATUS)
+			val->intval = POWER_SUPPLY_STATUS_DISCHARGING;
+		else
+			val->intval = POWER_SUPPLY_CAPACITY_LEVEL_NORMAL;
+	}
+
 	return ret;
 }
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-acpi-battery-discharging-35fdbffd2fbd

Best regards,
--  
Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>


