Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.228.49.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507578;
	b=y6aLnLlQAX7C2X1iN9Ps5nZWM3PGjIKKGjclL+ZohajpHOAzEvmOGqt1/1tl7ag9yBkQ
	 Ox3RAkCV2KxmxOIwYCrIxNiGbJ70T98WuI37Xh63DHpSRVutFK3QkGhaLLJ9+QMNf3EGV
	 aCAC1fvOY6U6ASFrx41qOUuGRWQwyfu4oIHKrgkReQm0tGr/EZg+tDpm1goNhNn+QdXng
	 RGNSHz6U6jgIuYXQqe1PIfvHmIY+1u1Ndb2zhyY4EYb0Zr5c6kEzMr1/SlVRxAR9wmVaz
	 ZfhJ3vnMVNU+Exih93932A9RIkdn3guLum+8aPsuCCr06zcrFk/iKRsZ6k2oOxoq5mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507578;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VdvXjYy8C17LcYyRvqwr6ZuCPBI8CQf4qDM2K/AblG0=;
	b=2YLTkqEokPKBTMHxLomWALi3/oUPyggegN3ti12pB5QxnUktUEMRCHVsYC4NZWVyLL/I
	 FSug0sRUsPqu0kY9o86eGs0joTm+dUk4xukJB8vL/SdYoAqm+tzBlcXuPYp5rEd+t7H7m
	 fZnFCPK5DHWr1ykLu/jpH4ixJJYHuYbA15Z/WRgthHaYU3AuqkdkSkNsvQgAgb7uee0hm
	 aTJ991oMQlOAI7roUu+s8AguNpcg5RpMxh8ZB53fLU9Cu7MJEL3gZWqKnbgjnZ8yfNqCJ
	 eIGnYKq/QNnnewZVcGalpkxAOBYR+2rP95r4NaoYy8qU5h01xLZUplFeh8PXD3lAABA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6bit.com;
	spf=pass smtp.mailfrom=6bit.com;
	dkim=pass header.d=6bit.com header.i=@6bit.com header.a=rsa-sha256 header.s=dkim header.b=rlqAuuOz;
	arc=none smtp.remote-ip=66.228.49.9
Received: from mail.6bit.com (www.6bit.com [66.228.49.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2C0606A329;
	Thu, 17 Dec 2026 11:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2C0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6bit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6bit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=6bit.com header.i=@6bit.com header.a=rsa-sha256 header.s=dkim header.b=rlqAuuOz
Received: from signi.lan (unknown [129.222.131.204])
	by mail.6bit.com (Postfix) with ESMTPSA id 9DC978002A;
	Thu, 17 Dec 2026 04:39:30 -0700 (MST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=6bit.com; s=dkim;
	t=1797507571; bh=0hopiKyT1m9NA9+04NyrLu9GWoYJ3+n9TwFisyu0gTc=;
	h=From:To:Cc:Subject:Date;
	b=rlqAuuOzRn17PFDAUcGlS4ylIas2s3uxzJxdzZDcRKJBrn5DTHVHF4ltw07Zup513
	 2sMz61IC8P42LD5ZSLw9GmORczuuLy333TtpzLcezRBMR4EA0JfW5sqF+sJxhJzaio
	 s+5dNyhn9LBKsKhJwKn6Hsvdn6LSl4rAVTvOL6PE=
From: Joshua Perry <josh@6bit.com>
To: rafael@kernel.org
Cc: lenb@kernel.org,
	dmitry.torokhov@gmail.com,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Joshua Perry <josh@6bit.com>
Subject: [PATCH] ACPI: button: Send lid events via netlink
Date: Thu, 17 Dec 2026 04:38:09 -0700
Message-ID: <20261217113809.20630-1-josh@6bit.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Lid changes are reported only through the SW_LID input switch, so any
process that wants to follow the lid has to open the lid's evdev node.
That needs root or membership in the input group, and the group grants
the same access to every keyboard. The power and sleep buttons, by
contrast, also send an ACPI genetlink event. The acpi_mc_group multicast
group has no GENL_MCAST_CAP_* flags, so any local user can listen.

The lid had a channel like that until /proc/acpi/event was dropped by
commit 1696d9dc57e0 ("ACPI: Remove the old /proc/acpi/event interface").
After that, a netlink event came back for the power and sleep buttons
only, in
commit 0bf6368ee8f2 ("ACPI / button: Add ACPI Button event via netlink routine").
That fixed a reported shutdown regression (bug 71721). The lid was not
mentioned in that bug or on the list, and has had no event outside the
input layer since.

Send a "button/lid" netlink event whenever the lid state reported to
the input layer changes. The event type is ACPI_BUTTON_NOTIFY_STATUS
(0x80) and the data is the new state as returned by _LID: 1 for open,
0 for closed. This matches how ac_adapter reports its state.

Firmware may notify the lid device several times for one change; a Dell
laptop here sends three. The input layer drops the repeated SW_LID
values, so record the last state sent via netlink and send only
changes. The record is set without sending when the input device is
opened, so initializing the lid state sends nothing. Changes found on
resume are sent, as they are for SW_LID.

acpid already listens on both the input layer and netlink, so rules
matching "button/lid.*" will now fire twice per lid change: once for
"button/lid LID open|close" from the input layer and once for
"button/lid PNP0C0D:00 00000080 0000000x" from netlink. The power
button already behaves this way.

This patch was written with an AI coding assistant from a description of
the problem. The assistant traced the history above, checked genl_bind()
and the group flags for unprivileged subscription, and wrote the code and
this changelog.

Signed-off-by: Joshua Perry <josh@6bit.com>
---
Why not reuse button->last_state: acpi_button_resume() and
acpi_lid_input_open() reset it to the current _LID value before
re-initializing (13e962140be6), so a lid change across suspend would
not be seen. The reset looks redundant now that last_time is reset
with it, but removing it changes lid_init_state=ignore behaviour, so
I've left it alone. Happy to do that as a separate patch if preferred.

Tested on a Dell laptop (firmware notifies the lid 3 times per change)
with 6.18.67 plus a backport of this patch: an unprivileged listener
(no input group, no capabilities) receives exactly one
"button/lid PNP0C0D:00 00000080 0000000{0,1}" event per lid change,
including a single "open" after resuming from a suspend entered with
the lid closed and woken by opening it.

 drivers/acpi/button.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/acpi/button.c b/drivers/acpi/button.c
index 91a4e96..58e0406 100644
--- a/drivers/acpi/button.c
+++ b/drivers/acpi/button.c
@@ -201,6 +201,7 @@ struct acpi_button {
 	char phys[32];			/* for input device */
 	unsigned long pushed;
 	bool last_state;
+	bool netlink_state;		/* lid state last sent via netlink */
 	ktime_t last_time;
 	bool suspended;
 	bool lid_state_initialized;
@@ -302,6 +303,19 @@ static void acpi_lid_notify_state(struct acpi_button *button, bool state)
 		input_sync(button->input);
 		button->last_state = state;
 		button->last_time = ktime_get();
+
+		/*
+		 * Firmware may notify more than once per lid change. The input
+		 * layer drops repeated SW_LID values, so report only changes
+		 * via netlink as well.
+		 */
+		if (button->netlink_state != state) {
+			button->netlink_state = state;
+			acpi_bus_generate_netlink_event(button->class,
+							dev_name(&device->dev),
+							ACPI_BUTTON_NOTIFY_STATUS,
+							state);
+		}
 	}
 }
 
@@ -551,6 +565,7 @@ static int acpi_lid_input_open(struct input_dev *input)
 	struct acpi_button *button = input_get_drvdata(input);
 
 	button->last_state = !!acpi_lid_evaluate_state(button->adev->handle);
+	button->netlink_state = button->last_state;
 	button->last_time = ktime_get();
 	acpi_lid_initialize_state(button);
 
-- 
2.56.1

