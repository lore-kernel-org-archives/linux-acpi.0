Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415497;
	b=MmSZcaAYbe6LYYvDwG63v6wiTxO9hRMUpdSq5bl7jCEYndfW8aGB/40FnVtqyunKq24+
	 IYuWMpaq3wuRtZ9DbufG9J1IwyBozGFlD7/3Fd0KJqIdsPpVrMBiq9Gfhb62pU/rWqOts
	 uJT5GMhKPCYsF9+/L9fLHoRtu6i/pFBPOoWCrtUxygMt8BNQg16eqVBYDiK87ergEPSIq
	 FUQ9FmLrJY8PvHQe+pgF2uN2/n2iBCvOuFIra5f/2WOWGHqxOQo0QIoxt9Wb5V8qmfT0g
	 f4vSv/SmnWfYI7JXTD9r91jNDdy2V0YAKw/If9rzooaT7O/StNnjV1yVAa67A3loViw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=thKBequnanEx4LtTaacZIwKbKcjHO+v1zsOmmoWtMiI=;
	b=Y5RzbHJDPsS3P+v7nm6SpTZ/ZsTYzIk+n2IAEGABfkQn+XwezMs5QECGpNQn5F4NTX5d
	 siGFkZ8iK9Mduh5BJP6pD1Gwx1zMOdg5MF7txguysZ3WNbe8edJ3D6Slbty/o/hJOv6Sw
	 jv7tbKhsD1GWYOh48n2FJEl+6I2FuPJHxz8wOC/nHrHj584uubH3HyWSPWYpLvA/FiWN/
	 9qNNHixmrzlUKoU8T7Ekpf5kLN74BG+t/yXfr9/sxeuKbv7UZBlXP9BBtt64rGLT9qNTE
	 tJ8ZbS8yxFC/fvSxcNFDvtv0n0i8EcC66fkGiT0g9vm2mk/Ja5MispzwHtVHwf80sBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZuWIK+h;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07EEE606A32C
	for <linux-acpi@vger.kernel.org>; Sun, 27 Dec 2026 23:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07EEE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZuWIK+h
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a3a7cb097so9126885eec.0
        for <linux-acpi@vger.kernel.org>; Sun, 27 Dec 2026 15:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798415496; x=1799020296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=thKBequnanEx4LtTaacZIwKbKcjHO+v1zsOmmoWtMiI=;
        b=aZuWIK+h7lG2MLkxdKajZNNdy6CGx5oeHPI1dUgoWjNxneJr+8CV3ueoS4IZieKi3k
         LYbIpoaZuz07kNfrO6xFbA4sCDOkyNldEriM7ucBQsqHKsNhbEpS4ooF58N49YZQ5m3a
         YkNM+DXQJ7ra6i3bny95t4qq6LNelcr0qy2yWG0bT03WnzeUamBW+7GtFUN1xEh1Sof5
         eRdqD10OCf7ZxXZDk6BdbLQzNvYG1BT1oi2mpDmPKkJ2WGm0K9suew0OmEtKHqnmh24g
         8wJXUUmSxSLzBKkVeSefhmC7v39k5x0QI6PSbx/DYN88fN3MudbhYsVSNBz64ew7Uz13
         Sm/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415496; x=1799020296;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thKBequnanEx4LtTaacZIwKbKcjHO+v1zsOmmoWtMiI=;
        b=dJdBqw40MjlV0j/CHE3uEKYYJvfcah3Xc12ENJLaV/6jI0s7EoF7W6CelGcSaFWGGQ
         lL30ZFus7jb4vefcV7ny2WpK4MfyDlT6ACC4u/iyHHP532yRTow8wO1bKcFU/eHSOQOM
         e+ViKp2Tngr4k4rW+h2hXRZvawNYA4kBGhZ55I8LxZ9BBTYVe3xkfng70cc4lCNvkw2B
         z57/a1/xalGgwYmv5xWS0cZDOtv+wSh5IvKzHSPpLvKxMoPnJew2ZCAxbOWlmJ6vkFYa
         D3BdMRu6gbOoQMqYBfMT1VmYCv3XCfU0OJGoRMMJpQi3S84rx2KA3Qmipeq0uskixqqD
         oucQ==
X-Forwarded-Encrypted: i=1; AL+hErGX3MbVT6DnNtdLYCnRX8X0W0IyDHYWInVrI/XTMGcK9MnNgFwAv4QmlzGIEbbVdw3vmPkEYfzbacy6@vger.kernel.org
X-Gm-Message-State: AB4q+uFoJ33wWrCPFDFbn/FhuSDtYLkJsP5WK3n1w9MWMzTKBY14xiec
	0IXTX0S28Rio7BB1nuMq+h+qtnVWUzfKCLIxMltIk2dehwaUhgR0Utyw
X-Gm-Gg: AZFdTZdVzCZQs5vsFTw6GNUl89t+Vl9Ma3dROJvl/vGSmqYaj53eTPyJ0sFD3pWcWRJ
	cU0c14Dwsl8e7xuMiVn6d9Nx/XtjShrs+da/UCkbhKpldYKa+9aTtkZODEITRT8RaxKoQUKxC8q
	HArPn2pxT02wHwTJPGLe5b8V66Qjl+PlI9L7gmrJd1QE4p+90lOh8fTqBSO2jaavSngs41Pj2bs
	sxBS2di9FpviPwilwssUFvbkpH+zeABtUEC18AHwPpdfbZq8jhTcTYBdiMiZc4vcNPQvl1/4QZO
	ey2P2T8+DGkgIKLo1TVH9ftobez8Kwd9kOzCLI/b4vlNdUaiE5e1+OiXx3FFecowpagY3NVl6QF
	WiyXQEmmWSKHwjMf8+R5ni1si39SStlp/0qfuK2dTwmzbYkyYAt6YKh0HHxIZg0kjYWcHapkCwE
	kf7CyQE022wqeGl5jdHJgQGa+vPCbE61kssiEPWBoebmWbhjtd0dKXF2CwTFRmfjbPYyELjx9QI
	Len9iTnPHVl/5Ba6oHAFMovmWpOYXv/lmqZXpru32boSl46XKJS3n4BDIJNcedwcNWFTMgtI/Os
	K3BQYaFUGnuSGiw3yJHOIu+fO1CN2EoNMaNCp+ROyi+xcfdA1rsdzWFO7cVlmNExKSkVptF4UHy
	b6/aKMMzCMd/EAYXEnV5ljadhTTTkfmbIApZ27EUA5bKB9V1qVDkbYEtatbZxiwI0ayDPgPKki/
	qkrUSkHYOd+cTAbrWE0526LeAzXpo=
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr25353979eec.12.1798415495897;
        Sun, 27 Dec 2026 15:51:35 -0800 (PST)
Received: from cachyos-muri (pc-31-49-86-200.cm.vtr.net. [200.86.49.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm78092779c88.7.2026.12.27.15.51.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:51:35 -0800 (PST)
From: =?UTF-8?q?Mart=C3=ADn=20Murillo=20Henr=C3=ADquez?= <martin.murilloh07@gmail.com>
To: rafael@kernel.org
Cc: josh@joshuagrisham.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ACPI: EC: Skip the clear-on-resume quirk on Samsung Galaxy Book
Date: Sun, 27 Dec 2026 20:50:02 -0300
Message-ID: <20261227235002.8396-1-martin.murilloh07@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAJZ5v0gHuStZ8+rWVGNDEzFBf77Xa_g0P-LvmOU+efgTC+KJkw@mail.gmail.com>
References: <CAJZ5v0gHuStZ8+rWVGNDEzFBf77Xa_g0P-LvmOU+efgTC+KJkw@mail.gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ec_clear_on_resume quirk was added for old Samsung notebooks whose
EC stops reporting events when too many of them accumulate during sleep.
It matches on DMI_SYS_VENDOR only, so it also applies to the much newer
Galaxy Book laptops, where it causes two problems.

First, acpi_ec_clear() sends QR_EC on every resume, but the EC in these
machines does not respond to it when no event is pending. Every resume
is delayed by five 500 ms timeouts:

  ACPI: EC: controller reset, restart transaction (5 times)
  ACPI: EC: Command(QR_EC) stopped
  ACPI: EC: 0 stale EC events cleared
  PM: resume of devices complete after 2511.998 msecs

Second, it changes ec_event_clearing to "status". On a Galaxy Book2
(NP750XED), a key press or opening the lid then wakes up the system from
suspend only after 11 to 45 seconds, or not at all, in which case a
forced power-off is needed. With the default "query" timing, a key press
wakes it up immediately.

The quirk cannot simply be removed, because the old models still need it.
See commit b6a3e1475b02 ("Revert "ACPI / EC: Remove old CLEAR_ON_RESUME
quirk"").

Add an entry matching "Galaxy Book" in DMI_PRODUCT_FAMILY before the
generic Samsung one, with a callback that returns a nonzero value, so
that dmi_check_system() stops there and the quirk is not applied. This
also skips the drain at boot on these machines.

Tested on a Galaxy Book2 (NP750XED). It woke up immediately in 11 out of
11 s2idle cycles, using both the keyboard and the lid, including on
battery with the low-power platform profile. Resume of devices now takes
about 153 ms. Brightness keys and AC adapter events keep working.

The problem was analyzed and this patch was written with the help of an
AI assistant (Claude). The tests were run by me on real hardware.

Fixes: b6a3e1475b02 ("Revert "ACPI / EC: Remove old CLEAR_ON_RESUME quirk"")
Closes: https://lore.kernel.org/linux-acpi/CA+Qax5=+tC_Us4sZ=QiKxVzYmYZ-W1+Sm8Abnderck4LNcnudQ@mail.gmail.com/
Link: https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/104
Suggested-by: Joshua Grisham <josh@joshuagrisham.com>
Cc: stable@vger.kernel.org
Signed-off-by: Martín Murillo Henríquez <martin.murilloh07@gmail.com>
---
 drivers/acpi/ec.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
index f5e23e994..2b34c0777 100644
--- a/drivers/acpi/ec.c
+++ b/drivers/acpi/ec.c
@@ -1929,6 +1929,18 @@ static int ec_clear_on_resume(const struct dmi_system_id *id)
 	return 0;
 }
 
+/*
+ * The EC in Samsung Galaxy Book laptops does not respond to QR_EC when no event
+ * is pending, so polling it on resume only adds a delay, and wakeup events may
+ * be delayed or lost with the "status" event clearing timing. Return a nonzero
+ * value to stop the DMI table walk before the generic Samsung entry is reached.
+ */
+static int ec_skip_clear_on_resume(const struct dmi_system_id *id)
+{
+	pr_debug("Detected system not needing EC poll on resume.\n");
+	return 1;
+}
+
 /*
  * Some ECDTs contain wrong register addresses.
  * MSI MS-171F
@@ -2040,6 +2052,17 @@ static const struct dmi_system_id ec_dmi_table[] __initconst = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "82C5"),
 		},
 	},
+	{
+		/*
+		 * Samsung Galaxy Book laptops, must come before the generic
+		 * Samsung entry below
+		 */
+		.callback = ec_skip_clear_on_resume,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "SAMSUNG ELECTRONICS CO., LTD."),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Galaxy Book"),
+		},
+	},
 	{
 		/*
 		 * Samsung hardware

base-commit: 7161004595a766697526af856704f9cebad77ff6
-- 
2.98.0

