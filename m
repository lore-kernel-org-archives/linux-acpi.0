Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387262;
	b=5ou7C4U/J6gVO6//4gNgONldAx1Vch3jBSdUwTByjju6eiWGaEq4LOD+fUH7aQsT+57t
	 4ZBrMibF0KKL6bTUEore5GR1Mlb49RNo6lFBf7vxphlJ7qTMlfGiyXn/yaYMD1vafCfRU
	 DDjXGmyvezrFyM0vnA7+PIke7AU/x5EMVBTCNAjaM9UG0Q1+p1TjsPpLJ7tFJ9rrXOrb7
	 wjE4TT5FlJAnIgBJM1LaQia/zkfXB2qyqk8c17bY3dUfOmnzuNNWOP8a/03UYybmRmqtT
	 876i3Fb5QOybw6BVLAZyzG/4gBX+iJFJEL45jJ7c/eDKwvQZJor8hAmk5reW0Apdgmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EDETF8r9nxsGTN5SXXT6bJon8vwVOKZDrF6v7JYoGck=;
	b=4o+6z4OMTBrYxhNXbVEYKGzqDAOvhtmE3pcvTUsurDtrt18wC7haAJrl8BHJxOriLR7m
	 ME2SA7yPxV1gN42mWKmdlDm41Nj9a8nL3lfnzHrgMMG6epbAhDyn+EbnlgOqSnSwyfoxr
	 jeAHulCCITPjRCms1Kc0WtyI2ZSzgBGRMppAPrCt2VTWH5xmsEMQ0p8rWLCX6hMoLIjOb
	 0oNJcQ6y97wJSBpVgkxIkqH7qgABcGaO6z3d/vQq+ObyykDy3gsr99+xckt00FUhLOFjm
	 EMQzq0g5yzlXbkUOlZQzq4YgFa2DRo7LQfgMW5BH/qSMWujpz9mvfA3jKgRK4S9EG0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOHFFxGC;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76922606A31F
	for <linux-acpi@vger.kernel.org>; Wed, 16 Dec 2026 02:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76922606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOHFFxGC
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7a47e4595so18034237b3.0
        for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 18:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797387261; x=1797992061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EDETF8r9nxsGTN5SXXT6bJon8vwVOKZDrF6v7JYoGck=;
        b=SOHFFxGCw5a/pVSfqx6D0Rv8aJ0H6wesL9LQfOKASvk1Nz+5sgF5D3aCmAmb2dNC0O
         AmJwdnalKdrKdlIt6FecW2PZymHpphoUudbjpsO1O0XSRfFz/Srfh9Lx5UifFZNIrncN
         CmFZsH6+6tg9PX5F4FluVYXtZ8z8hG28Bw8zaTdncvd7OGcM8SgVECbiK9to2ZDoCcc0
         ArYaCrdmJm8Zug7SNFp3Bgx20icPdTyxmlUq3gew4ETvhiEnH8ztvrNdPWhzPycJ04p3
         SPV2o3zxCqbsMgYW6A5N3FbmZahlLcJZ7xyRH+KNrIT0TiMJ2qQkQfswVte/TW9YONqe
         EAWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387261; x=1797992061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDETF8r9nxsGTN5SXXT6bJon8vwVOKZDrF6v7JYoGck=;
        b=lTRiVAEuqZSDotYhiqUK84S8E5DM/0vzKQD0u0OfHoF6hI3qqVPvryzQ0VB8KzP62z
         o79Z5jgUm9sMoz792UsDMPVWncHGfPFqc8QSx3sgpF5L4hxNIzK2otJov2L903y/RhkV
         yF3ZfRY/2iFS1sBdkcVSnbWm55tbGZOEDPHM9uXqufLXsvc7r/UhRv6vGYhLiYxEA3EV
         RdHqCxuL3QVZC3b3HpP37HrloyWKaQXrJYi5M2CD7KmM0bDlT0HigyKQ+uILH/6gCh6I
         dArISlX0vZK4/m3okYQXOjBqIb8LqpNFs0ZGFszoLsovySvViEWqQoAiWRPgnJYdMwOQ
         Bpmw==
X-Forwarded-Encrypted: i=1; AL+hErGsOxEwWfhtyHYWBrLw44sKLj+KqIrrkhkTwX2wijR+Gd5Js76KcARDVX07AhM71r/T6xPc4LduuFZh@vger.kernel.org
X-Gm-Message-State: AB4q+uGia/YujJCOrVXxFV4crpqzSeHd2Na8BTA1l2fccXLvG68WENfS
	ZX54pwC/7Sqvg0WlFkffbESpLOduvToUH1yf5T/ywLFr/peTg/6NTAjn
X-Gm-Gg: AZFdTZdiGwYRkrp/NqxqoR++8n0un9IK5LLQHJWPLLlJx2FpsE6WJVJi5i/bdTAIjiX
	bln1dotsVxZVwUlTTqxzjZvYAbrJxISY8Zk73kmqTh9drOqsCgC2DgS/xgxb3GMxJNpC2pWIhZe
	o6CJHVDR33zFBzElX5AcqRBfnKBIlGDeo16+qdhlAK0VhCtTWvCYJfUpkdeU+1yrPmtW+DSARWx
	OiwBSMGUAZAA3Q8vGU10e5bhffw9tRMcYtBw8WRd+lQ8UMRKG/k9q1coSD+tqMUTgFf5rLqP+JA
	78wKLBIm8WJX9lOFewEpXKrvOJfmCzoIvSKrNgz6AI4OeOl5HMCirEz768YUT6SSIFrTWQgB8Bh
	kilUu53IqZzGaUIcjImretd26lLKe6CUXexBdCMVkPgdsqETrSmncZzBynbvBZAjKOscYIR3gyy
	vYCwBdyDobuoTjWbYKemGHoy56wH8fO61bzQhjZ4VwUvuRdLcOlMmNvGcehZXLVHs20GjOZQZC5
	X8DS2VuRkVeMLQrFcNtyG88e9jslTWBV3wbz/f3l1qMOGggwYmdYdethPE9TFQaOhh6xS9mcJD9
	YXOfR/JTZSNy59/IAlxlMrjObQDi8McipoVqWS0LYKUVBjtsB5AAvz1QTEv6yrDo8AHDLwiswKa
	lcFyds6bLMTqMMix9sNwFPHMtxuk6M7biNFvJ
X-Received: by 2002:a05:690c:698b:b0:8ae:b617:712d with SMTP id 00721157ae682-8b7bf567129mr2297947b3.13.1797387261329;
        Tue, 15 Dec 2026 18:14:21 -0800 (PST)
Received: from cachyos-x8664 ([186.32.200.69])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8463192sm17653717b3.31.2026.12.15.18.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:14:20 -0800 (PST)
From: Snider Calvo Quiros <sniderquiros5@gmail.com>
To: rafael@kernel.org
Cc: lenb@kernel.org,
	jarkko@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	Snider Calvo Quiros <sniderquiros5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ACPI: PNP: Do not claim MSFT0101 CRB TPM devices
Date: Tue, 15 Dec 2026 20:14:14 -0600
Message-ID: <20261216021414.9895-1-sniderquiros5@gmail.com>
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

Commit 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
made tpm_crb bind to the platform device created by
acpi_default_enumeration() instead of to the ACPI device directly.
Some firmware, such as the Gigabyte GA-H110M-H (Intel PTT, BIOS F28b),
describes the TPM with _HID MSFT0101 and _CID PNP0C31.

PNP0C31 is listed in acpi_pnp_device_ids[], so acpi_pnp_attach() claims
the device and acpi_bus_attach() skips acpi_default_enumeration(). No
platform device is created, tpm_crb never probes and /dev/tpm0 does not
exist. The same machine has a working TPM 2.0 on 6.18 and none on 7.3.x.

Do not attach the PNP handler to MSFT0101 devices unless the TPM2 table
selects ACPI_TPM2_MEMORY_MAPPED, the only start method that tpm_crb
rejects and leaves to the FIFO driver.

Tested on a GA-H110M-H (i7-7700) with downstream CachyOS 7.3.8 and
7.3.9 trees. Without the patch /sys/class/tpm is empty and MSFT0101:00
stays on the PNP bus with no driver bound. With the patch tpm_crb_acpi
binds it, /dev/tpm0 and /dev/tpmrm0 appear, tpm_version_major is 2 and
tpm2_getrandom works across 11 boots (cold boots and reboots).
drivers/acpi/acpi_pnp.o builds without warnings with W=1 on mainline.
Not tested: the FIFO path (no hardware; behaviour unchanged by
construction) and suspend/resume (the out-of-tree NVIDIA driver aborts
suspend on this machine).

Tool use: the root-cause analysis, the acpi_pnp_tpm_is_crb() helper and
this changelog were developed with AI coding assistants: Antigravity
(model: Gemini 4 Hydrogen) and Claude (Claude Sonnet 5.5). Antigravity
read the kernel tree and produced the patch, starting from a helper
outline proposed by Claude, which only saw the dmesg/sysfs output and
code fragments I pasted. I asked them to trace why the device stays on
the PNP bus and to propose a narrowly scoped fix. I reviewed the patch
myself, built and booted it and ran the tests above.

Fixes: 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
Cc: stable@vger.kernel.org # v7.1+
Link: https://github.com/CachyOS/linux-cachyos/issues/1200
Signed-off-by: Snider Calvo Quiros <sniderquiros5@gmail.com>
---
 drivers/acpi/acpi_pnp.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/acpi/acpi_pnp.c b/drivers/acpi/acpi_pnp.c
index da886923b008..f3d5a4e8be4a 100644
--- a/drivers/acpi/acpi_pnp.c
+++ b/drivers/acpi/acpi_pnp.c
@@ -339,9 +339,32 @@ static bool acpi_pnp_match(const char *idstr, const struct acpi_device_id **matc
 	return false;
 }
 
+static bool acpi_pnp_tpm_is_crb(struct acpi_device *adev)
+{
+	struct acpi_table_tpm2 *tbl;
+	acpi_status status;
+	bool is_crb;
+
+	if (strcmp(acpi_device_hid(adev), "MSFT0101"))
+		return false;
+
+	status = acpi_get_table(ACPI_SIG_TPM2, 0,
+				(struct acpi_table_header **)&tbl);
+	if (ACPI_FAILURE(status) || tbl->header.length < sizeof(*tbl))
+		return false;
+
+	is_crb = tbl->start_method != ACPI_TPM2_MEMORY_MAPPED;
+	acpi_put_table((struct acpi_table_header *)tbl);
+
+	return is_crb;
+}
+
 static int acpi_pnp_attach(struct acpi_device *adev,
 			   const struct acpi_device_id *id)
 {
+	if (acpi_pnp_tpm_is_crb(adev))
+		return 0;
+
 	return true;
 }
 
-- 
2.56.1

