Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879450;
	b=dcWYjvsqTZNyTX1QMW0KBlX9V31jrzxdVhNg9oV3AeZ7PJrecifN9QQ7+9AGP3pJjwSf
	 nONwMxvpMZRtCm925gX7CB251A7cjgQaF25eWKK618CyrwKIru8lWdUu17sxt5LzW35ug
	 zdsoXeIkrZEM+YwNGlCcDlHC1EzdLNTPlS5NnE6alttd+OjhgK2zOXRLOjXYvJ5Ga/n24
	 3RqW0ZqBXbK+1xlZko/moOxzRWRZTTUmyiN1lA2oUfYcGZxWrOip1GZeA1NXa1Q7gDFNU
	 MkM/Rlv+0pNGnW9JPEb45sX6WmFazy70X03SUSJbdJfl5Nx38oRkhG+vMKd33HhZ5SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=T6ods5eLauWkWteLRzoYdA1Ogh3JhxqDtLFiQVVfs3o=;
	b=bo5x1sOdp5/FffVrKdH/2Mg0Fw1iyQeNVLwoI2ABKJIsusqUx4gRfONx1L2pr4D2Aq4i
	 fcP3YE0hUgZJIzsXQdEaV+s3m5DgPXI3gc+gz9FvFPj5OiZrirnIuzLFhut7ZbwLCxq4f
	 qsSUILwEBMPlwy958bBJmODQ8LEuJk0FFoUtLpk5DDMJExi+mv5paKJ/+AxzDWT00gnIU
	 +holGxWqgYbGlkAEozy2FzZpaKt7O0uSgq+i3+Vh9wra+w+L31sa/ihQYRsYJ9hoDyC2b
	 LZH9Xe1l1QID2JV40hSrekK/KmeuX0InrB7eJLY2W8Rmic9DcLX5M2B6kR4XmhB4yWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=TXfz5Gep;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76273606A31D
	for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 05:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76273606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=TXfz5Gep
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38692f62b22so3475974eec.0
        for <linux-acpi@vger.kernel.org>; Wed, 09 Dec 2026 21:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796879449; x=1797484249; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T6ods5eLauWkWteLRzoYdA1Ogh3JhxqDtLFiQVVfs3o=;
        b=TXfz5Gep6rksuqBWs5ozdcprp+yohI6nanwEBWTsHPPg3ETIKVzEIvyLJ17lWAQ2V9
         KRxjaiph9EkAJSFABX6yV09H2k7XcQ5mz4jY0HJNMY5Fi7zBkNBPilKNqZjeuYo8DLp+
         IupOoQIgJ8XJ7Dbw9J00pq+ygGr9WmimAJOBAzwajcBsx4v0uc8Oqy+fXbleEXkdWmy0
         DET8nGGZwXWSP/d7iLGSeyPsWQ1zysmFigVJEu0/KMhrkRQYJxsugW6DtMy2BcVzlHl1
         ijFeknPXTsYjRJid70iyQIuig3Td6bRQlplBtStplvlJqoXDS/52wnzzHK1xzifd4Npz
         WlRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796879449; x=1797484249;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T6ods5eLauWkWteLRzoYdA1Ogh3JhxqDtLFiQVVfs3o=;
        b=YhxhPzsKCC5sciI+pRIH/E2/aPWt6+Yqeq+jyOdm2Ll5pwy0rQ6h8dV9jlOUkcp8p2
         aryRf/LgtRPBIMQD0OWMbkPLjQa7W9x7x07nDhnFaIW5gaws8N7U/DH+fu0pjOED5pNS
         x3Xc9AtgluTHVaGKDHPgiahts0zjqW8PpX5+QLaIrvQkDNNjdiRYxu65imYHKuu1G0rM
         uG/F0lZpgGSd8xUtdC56MOszlBXuqgR7UqbO/maezhafYLhrKHWVUCYXleXD7CgBDqhB
         NxjEm9+dp2IUwJKcZ8sjOgsPIGVbino0oEiMPn3KLhVUAsHsXFXvQYH2bRbZt37Xw48D
         QxXg==
X-Gm-Message-State: AB4q+uHZl7tz7C4FFfOdIXIF6x8mjMJ1Qd/vdbK3Llv568GzNUDB0V5j
	yWGlci1VcMBYG4wNtGmexpam7m0s+9hJsywqDOKZghIJ5bOfURSjQIu3nv4eqfptPQ==
X-Gm-Gg: AZFdTZdjjaMAsyJeruLA7zCZPG4NRYycPWNdL1mCBCAnmgK3qQYOp0WcxQnUr9HxbVT
	SYcuEu8WSoHUh2A5GwEOApmv0W/O6+Mu7LTrKM8Bd+GZA6Xr+bXUPQYrJyFhSF+Pp514kS2ZIjo
	N2tiFNm5oAhK7SLdTtY1gPshX8xUdGCtv6q4AdKnky/LzqT6HD9gN78nkiUTFuGbWIuKniVuBqs
	obKpXXJVuYg7xVmyenUUZaTn4i/uqbGtlEBZzi2W6EUipXgWzAMSXk5vz0Z0rgX9dxY17Wj2IsW
	nS+6IEBBx+H+/ClVqVKAEjMhRDSmmXCgtDEpgbvI+pk0jGwMMLziOfgfk5Ms4Ev+pFZpXXqRpav
	J5JcGXk5P/O+c6fmxsXSfoE9T9UxkM8gWosR290U6f5pegWKdQNvWEgwg1jRogszQrO4p3o5uD5
	uL2RiaTgXIoJ7WIWiwFgKuZ0jk8Dp5tavs7yaFMlGae6w53PIzImDnLUVVTkTY1QP/fosXBOCfY
	n4Z7yfd92dL8t3gONfJQRTx3g4hm7oO5+TZKM3BR2XhWLDpKLlr5XemepQX4s4mhP5GlCJitVLf
	0niKh+hd9+3Dg1KIjFD0uyiQsP7zSisiJJMCFGk=
X-Received: by 2002:a05:693c:4144:20b0:386:8d2:929b with SMTP id 5a478bee46e88-389bc541640mr5066088eec.23.1796879449364;
        Wed, 09 Dec 2026 21:10:49 -0800 (PST)
Received: from [192.168.29.131] ([2405:201:4019:32fc:2fd:478e:999:d6fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm30796338eec.3.2026.12.09.21.10.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:10:48 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Thu, 10 Dec 2026 10:40:11 +0530
Subject: [PATCH v3] ACPI: power: Serialize power resource _ON and _OFF
 methods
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ssd-fix-v3-1-3cf8d2ec9ff8@beagleboard.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XMTQrDIBBA4avIrGPJaGpqVr1H6ULjmAglFi2SE
 nL3kkB/oNsH71sgUwqUoWMLJCohhzhBx2TFoB/NNBAPDjoGohYKUQies+M+zFzZ1lgldauVg4r
 BPZEP8y5drhWDMeRHTM8dLrjVt9F8jIIcOdGJfCNR1xbPlsxwIxtNcoeYBtikIn5v9b0FRy5Fr
 9GroxQk/+91XV8YB9zK4gAAAA==
X-Change-ID: 20261122-ssd-fix-6b7ab639796d
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ayush Singh <ayush@beagleboard.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6016; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=8Wrr76+IZjTqfNqZl3E8yMxB2mBBu7E1kLSGkdxBnVU=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrGjRWxfNN0Tzx3w0/zudoXkUDUz5BuYfOpfxa0
 uqoro006P2JAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxo0VgAKCRAFzvXHieVa
 dL7rD/9fC2kMBNCFkMjEkfHuZL4cDQ6P3E6U5chDuZcvO67fzmIZqH814tppYlVBcBQUGLQjNkt
 GcaA9xEULpj1ysVZ4/YS9Ed6zSJ8TdMg9U15GXbd88ju4lXx01vIA25O3wIzFfCBUeoQgVD+FEP
 YtNMNNRsZiVm4ka+FikttQnjFr4XvbMztBvDy3BIuOVDhh/XpQMwGEsg0/iQhDtHeEa/Tdq+HD7
 vXDpP2LdNcd94m6pc1RCFUS47TjPOxoICWb6VZ4bKMKnhRcLIy6lBaWsK0PZa4zA2pH0r6k7Iqc
 i/l74nlLRdv4Rf92qv2UnmerL6M3M22ms2hKmJgyNFAwiytgA6sfZQ6qCQ+5wE6l/fYQqQMr2TY
 dLJC7YdlfRwws0P0JmQmiVNiKjAzUxAukVXvuOvHw4gyLJdntHjvkt9NX13vnrJH4PTSchxP3Cy
 eGw3sRppH8USgroQ4N/qhLv7F/hmSWsxS8f6YzugZmxwQ900R9QBSuxqf7wVI0MyNCdGPFVziwi
 bpqOWHf2s7GWeN84Hj7+3VRjgRwA1jR/rTa0g/cDiwuz+vm43n0cHOZ5ovGcFBtTwYfBNsTjUEl
 Qhp7ySVhS/khhhb2yPw8UPQ+FgIxJ3OpFz3a9q11FHiDPVjzAQyAMESyjTEaZMtqNbnuKDISvZW
 6X7oU98timei3Uw==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

On the Lenovo Yoga Pro 7 14AKP10 (83KG, AMD Krackan), the NVMe drive in
the second M.2 slot is frequently lost after resuming from s2idle:

  pcieport 0000:00:02.1: broken device, retraining non-functional downstream link at 2.5GT/s
  pcieport 0000:00:02.1: retraining failed
  pcieport 0000:00:02.1: Data Link Layer Link Active not set in 100 msec
  nvme nvme1: Disabling device after reset failure: -19

The _ON methods of the two M.2 slots' power resources update a clock
control register shared by both slots without any locking, and sleep in
the middle of the update. Since the root ports are resumed
asynchronously, the two methods can run concurrently, and one of them
can undo the other's change, leaving that slot's reference clock
disabled. Its link then never trains.

The same symptom has been reported on the closely related IdeaPad Pro 5
14AKP10 (83JL) [0], which likely has the same problem and should be
fixed by this as well.

Evaluate power resource _ON and _OFF methods under a dedicated mutex,
so that they cannot interleave with each other. A separate lock is used
rather than acpi_evaluate_object_exclusive(), because the latter is
shared with unrelated methods and held across OperationRegion handlers,
which may runtime-resume devices and so evaluate _ON themselves.

With this, 20/20 s2idle cycles succeeded, versus failure within 1-2
cycles before.

[0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t

Suggested-by: Rafael J. Wysocki <rafael@kernel.org>
Assisted-by: claude-opus-5-5
Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
On the Lenovo Yoga Pro 7 14AKP10 (83KG, AMD Krackan, BIOS QFCN29WW),
the NVMe drive behind root port 00:02.1 (ACPI GPP3) is lost on nearly
every s2idle resume, while the drive in the other M.2 slot (GP10) always
comes back. Updating to the latest BIOS did not help, and neither did
disabling SSD power management via kernel parameters or recovering the
device from userspace.

The "broken device, retraining non-functional downstream link at
2.5GT/s" / "retraining failed" messages come from the Target Speed quirk
reacting to a link that cannot train at all. The actual cause is a race
between the two slots' power resource _ON methods in firmware, which
can leave one slot's reference clock disabled, as described in the
patch. I can share the relevant AML and debug logs if useful.

Testing: 20/20 s2idle cycles with real S0i3 residency, versus failure
within 1-2 cycles without the patch. Earlier versions of this fix were
also used normally for a few days.

The IdeaPad Pro 5 14AKP10 (83JL) appears to have the same problem on
the same root port [0].

As suggested, v3 serializes both _ON and _OFF with a dedicated mutex in
drivers/acpi/power.c, unconditionally. Since the lock is only shared by
power resource methods, the deadlocks through battery/thermal methods and
I2C bus locks pointed out for v2 no longer apply. The lock is still not
recursive, so firmware whose _ON or _OFF accesses an OperationRegion that
requires turning on another power resource would deadlock. I am not aware
of any such firmware, but if that is a concern this can be limited to the
affected machines with a DMI quirk again.

[0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t
---
Changes in v3:
- Use a dedicated mutex around both _ON and _OFF instead of
  acpi_evaluate_object_exclusive(), which could deadlock through
  OperationRegion handlers and left _OFF unserialized (Sashiko review)
- Link to v2: https://lore.kernel.org/r/20261126-ssd-fix-v2-1-32c91f6532e3@beagleboard.org

Changes in v2:
- Switch to using acpi_evaluate_object_exclusive() unconditionally
- Link to v1: https://lore.kernel.org/r/20261124-ssd-fix-v1-1-ee8ef43190b1@beagleboard.org
---
 drivers/acpi/power.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
index 23a4e207a01e..ee6bed1a9bed 100644
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -68,6 +68,13 @@ static bool unused_power_resources_quirk;
 static LIST_HEAD(acpi_power_resource_list);
 static DEFINE_MUTEX(power_resource_list_lock);
 
+/*
+ * Power resource _ON/_OFF methods may update hardware registers shared with
+ * other power resources without any locking in AML, and sleep in the middle
+ * of the update, so do not let them interleave with each other.
+ */
+static DEFINE_MUTEX(power_method_lock);
+
 /* --------------------------------------------------------------------------
                              Power Resource Management
    -------------------------------------------------------------------------- */
@@ -362,13 +369,20 @@ void acpi_device_power_remove_dependent(struct acpi_device *adev,
 		acpi_power_resource_remove_dependent(entry->resource, dev);
 }
 
+static acpi_status acpi_power_evaluate(acpi_handle handle, char *method)
+{
+	guard(mutex)(&power_method_lock);
+
+	return acpi_evaluate_object(handle, method, NULL, NULL);
+}
+
 static int __acpi_power_on(struct acpi_power_resource *resource)
 {
 	acpi_handle handle = resource->device.handle;
 	struct acpi_power_dependent_device *dep;
 	acpi_status status = AE_OK;
 
-	status = acpi_evaluate_object(handle, "_ON", NULL, NULL);
+	status = acpi_power_evaluate(handle, "_ON");
 	if (ACPI_FAILURE(status)) {
 		resource->state = ACPI_POWER_RESOURCE_STATE_UNKNOWN;
 		return -ENODEV;
@@ -426,7 +440,7 @@ static int __acpi_power_off(struct acpi_power_resource *resource)
 	acpi_handle handle = resource->device.handle;
 	acpi_status status;
 
-	status = acpi_evaluate_object(handle, "_OFF", NULL, NULL);
+	status = acpi_power_evaluate(handle, "_OFF");
 	if (ACPI_FAILURE(status)) {
 		resource->state = ACPI_POWER_RESOURCE_STATE_UNKNOWN;
 		return -ENODEV;

---
base-commit: 988117cc1bb17338c586a4e21ade88b5397eac33
change-id: 20261122-ssd-fix-6b7ab639796d

Best regards,
-- 
Ayush Singh <ayush@beagleboard.org>

