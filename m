Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796872124;
	b=yUa+n+tkzxaiZx/CO8z0o03hFdUHFVp+S3qjEJBll62nvTG9Dl2XfOU07IRyy1NzZhtu
	 kc0VP5K14+Kho8sXeywgYlcJaBO5JbvNqq234/QrwMS4IX2BKX5xRe2uVlwHF/E0fzxqM
	 YadK1X7/apDK1aTYtGevmGyxpS1xLollTGi60y8L4lZu/v1OxuaZsRyfGAMys8s+Z/z3t
	 +m59+GSYHPDMRoMSSoZrmt77CP82ehdpL0XM7E5V7+aXH58s6xYIH8JxOky2tKRIC49xy
	 J78b4ZRE2QqpNJHlQW/moCQPVuy9V1X89PW2foaldt1BcJuBLLzfq+PZqIQi8GsxC8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872124;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bYhS5ku3kBTTEMwv6xNbbz0O8U0DrVhmsPw/1zVBvp4=;
	b=Lka/P65xNtHYBK0KMmbIJVKaMwnToXEJUVOnzoJUTdW5GJl3V1vvzsv7Ef/1DXYqTPuE
	 5t1OH8F7yMjG37RHfLYIn35gz6PgHYWtj2vzYHe/0MoF4H6GhKQM0t6BO2zBegRONlDAe
	 LK6LNcgxO0mif8u23v/zyQj72YzsK0FhirVa8ZTfycpxbZo8965PruW9+ahM6s7Iu/Mf0
	 OuNNSvGXT5uj5egh6+1UU+/EXGmEz49bUjHk1XNNfimEhNAZ1rJtdGtH4x5m+OyZ3BrRd
	 DcgrW4fU8qbM8FsJ+oyIzUDRIIb/t3GmRf1Qj9AYstSLeyIM7vaobkMDP/b2EvlN6XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0OIWoZy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EA7606A31D
	for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 03:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0OIWoZy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796872124;
	b=C3cJTfkWdNoJhRf3TJ4pUA61U6Tbc11bf+eogGeKVhhiHuRQveddw6ahJ9hE46kpqISp
	 bwJcX8q0wr7MlQ35KGLoNO/BREH/gXVS7PRAF3YULhzkSmDjgMs6NlbN5YlWeorTv+mxR
	 /sgIdadZ6kZrG0soja849dpUHQ2tblBcRKyT9fmK370mVUTtrN9XpYDAbKcoO0s2huaGx
	 hYRQLGQkdnjpxN9QPNwcJUk7ogFK3i6j5G9qlceohg9lKGj+HJjOvbyLoxlB0fpKjhm4H
	 eSCqYuLB6oeIcGGolRuF81fSdR0dzgV4P0r40DmCWzG/G9q5kfVBIIdFIiNy8qb+n2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796872124;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bYhS5ku3kBTTEMwv6xNbbz0O8U0DrVhmsPw/1zVBvp4=;
	b=DgRRAatBlWWB5jn6SDuCsYED6FNhRHzZPc1TKn4d42lSHlyoF9IhboPGe1eTXLiWLQ4B
	 p9Esi0skvzqSZ2b+dzilsOskv38PZmH92l4r4asLNn2eb4kyGckTCFWNS7o9BTxea2aAc
	 yKCVLpvZuBfmThcZroixoGIG+rbcWoszVNwcbA2gnn3HIoWL70s8Fg7CmRcEHBk99mO4Q
	 czaEaPFcd3UNpUt0NtZf2AB3iHpBReCWVwV5CGygL5fTIH7qzrhOyI3QHsdDcMd651rPt
	 4qHgGK/XARZMFSmY0mwzb9NdqlA71RmfCovvjy3xHUPW2KDJ8/JEmGPfv4UNs43GzmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE2B81F00A07;
	Thu, 10 Dec 2026 03:08:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872124;
	bh=bYhS5ku3kBTTEMwv6xNbbz0O8U0DrVhmsPw/1zVBvp4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=R0OIWoZy9BW/ustoD4Qw2SdgT+o3KC24ErQkNOPQcaVIykIXif/KVGbgLRU9cY+1W
	 WGyVdRUBbMftq3nZeT0rm3szM9ncnyjWZKVDriYytHMXI/PYowLuzpjb5aiMBBnya1
	 Y8J8BxgAotoqe//JxE0m4jC3g0WFoU3D1BcipFFuJ18r9cXIsFI8s1jhJRYY9wf6mD
	 S1SVLSVO/UIcsN023EUPrTaoYPAOBH2To7JdXAdJTKYSQNoncuE+/jINOekIkf5n+X
	 7/337Ug8F+i7cmXq6khU6jPwnwqJ5BS0Jx9XVDrDsJwx/Hl8xCpDqoE5ALObIxPtOy
	 /f2IMk4ASbFZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6AB8651D42;
	Thu, 10 Dec 2026 03:08:43 +0000 (UTC)
From: Jaroslav Hejtmanek via B4 Relay <devnull+hejtmanek.jaroslav.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 03:08:37 +0000
Subject: [PATCH] ACPI: battery: Report discharging when state is 0 with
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
Message-Id: <20261210-acpi-battery-discharging-v1-1-1ce102942f36@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQoCMQyF4asMWRuYVnThVcRF2yQ1LuqQVFGGu
 btVlx+896/gbMoOp2kF46e63ttA2E1QrqlVRqVhiHM8hhhmTGVRzKl3tjeS+lhZ1VZxfxDKIhQ
 lE4z7Yiz6+qXPl7/9kW9c+rcH2/YBLs6aYHwAAAA=
X-Change-ID: 20261210-acpi-battery-discharging-35fdbffd2fbd
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org, 
 Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796872122; l=4258;
 i=hejtmanek.jaroslav@gmail.com; s=20261210; h=from:subject:message-id;
 bh=2Obtj2tFAg40MWKMzC1DGEqrVQZpm4Dhn1r98zcEYds=;
 b=d7uIZzWWkQUCzJ4RM00VFDl1/LiEOCrfgJJdvOShGjB9FKyqZjgAWtMnjy92RgltDuxpZMXGH
 q9uEhrlD+YoCcHdMgFRooMuCyYjeoNa/d2dBf/0vk6d/SA5CAw9tfSt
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
 drivers/acpi/battery.c | 35 ++++++++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/drivers/acpi/battery.c b/drivers/acpi/battery.c
index 1db23627a..801c2ff2e 100644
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
@@ -244,12 +251,15 @@ static int acpi_battery_get_property(struct power_supply *psy,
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
@@ -319,10 +329,13 @@ static int acpi_battery_get_property(struct power_supply *psy,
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
@@ -338,6 +351,14 @@ static int acpi_battery_get_property(struct power_supply *psy,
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


