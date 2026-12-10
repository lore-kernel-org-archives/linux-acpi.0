Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873686;
	b=IaLYOSXun0QP4fAV3mqV4dk2/sxE40SUtwhUyFUFMWZ9pNB9/KSyHOVUd1YeiPPG6m6u
	 otkRjNKd1u4FW7jf7iWZEc+nvQXRsxCYB7mCoJ1uYub/1dRn4ruhBW2lrHfMEyR/1oJ+S
	 QO+5ksaO3GBnlYNIWL15If1XNkpUnrS5zQVJWrIIkcXPZdJaJBRbBuryppHDfTjzpfmOU
	 Idw0dJvplYuj7kA0Z52VXjl0LjIuX7HYWj2p80xNNC60u0KuLkuQ85OtChXgYEVO0NFIP
	 5DCkgQYkmSf3JkxSb6dSX2+ojyxB8jVgZKba21ENV8tXsRt77i3dAL5bhEjpq0Meu/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TWnCkS32wCZXUbrU0BEo1IivgmytPqgLJEiqzxQdtSM=;
	b=OfngWAOC5yWF+CNf0s7M8uZSYcDmhtEBJOAfqfoVM+Bq0SXDIHFC6+XELwXbygW4MwKa
	 NvMdm2lceE5Wg0o40eTQVfx+5j3IYbYWbSw96pzeis6M/4YBIoK/x5NAdhJppxW/6x+46
	 1QYGJZ2fM11DLr+1VtXVopaEnW0h40icNTfPVq7X1kmSm+zJuUwqHO6G3xyVAyCbsMp/9
	 Z8owI6nHOxz1WqxmOTvJdnN68PZa/5MzBVjdkdL7dad5bFDAe9RC384+0f8LimguIJxAi
	 aAJ+AlSWX6cvH0Ea5ORFsuntojuhhJr9U8SCXp5B7hCTj9WLUEsIDVUi/HZFmrVyv4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTICcXoL;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAD8606A31A
	for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 03:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFAD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTICcXoL
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-15ea896ddc8so257976c88.0
        for <linux-acpi@vger.kernel.org>; Wed, 09 Dec 2026 19:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796873685; x=1797478485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TWnCkS32wCZXUbrU0BEo1IivgmytPqgLJEiqzxQdtSM=;
        b=aTICcXoLCahdJuQCPfWfQgLQi8LSOb44JlpUjvEqq/jM1VkaKCacBfFdUG9usXgAfL
         TEvIp+44Qpb70Fe2bkmpK3shehJ79VFRYKc/RxDmmi5z9M1nDN4aRC/b6pHwZJk+JyX6
         RQbHGNxW6hymTBAJilpdMDYssbNsNZLsyGWDE7udc2RTXqJITRYvlKxGRipnF9ZX6H7r
         5UWDOpDqABehHIPaoFMWxiwqPQXQjxDoLg3zllc8g9x3Oo/+uV+gV2wBNuyCDb7qJf+g
         iKdELgdFBoV/zfhv/aHnRXRqn8NKXuaKt92StS3dTabYus76iutL9/obsn5G4mqvsnsC
         zfHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873685; x=1797478485;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWnCkS32wCZXUbrU0BEo1IivgmytPqgLJEiqzxQdtSM=;
        b=fMglf0BfpsZU9sgpoxXQHFp6mDmVXwJSI9msNOk0lkIS6NLimpcDzw6/DwuEhWW2cP
         XjL72Nxapzz9hseLFfa8lMfxYUc8YnyCRqHrQ9lPj2zn8VDOJ/2huwjPe48OvFSNciwJ
         cez4fuOqLbxehIBsLiuQjO/vAWGTax5X31145TDE2v91TmPcmbNnYtbI6ZdktMSW76Fa
         3zfSwWgTRc6KXE2lhezoIbX5OAvxEum9WwH2WLq/ip04s4h/fJg4ZBHAPGZyomB4l2gY
         U0UCB4oBG5jP5+6bXXZREGrPbdiPekrpfCU6ccI03ck3E/wjFwfP3aZkXqzxT9W6DbeE
         EB8A==
X-Forwarded-Encrypted: i=1; AL+hErELffUxsAC9wxFLy2K4wzKO/PbMVNna4XF59Wxv9zu3ol7hFtGwsquOiw+a/vhSLYK57dBFjeWa+EFz@vger.kernel.org
X-Gm-Message-State: APuU4Z9B981N9eDMJHnX0UB9Ov2H4/u4BkvN41FM7d5ODuVHtZz44Nd7
	KMu377QiBp218lCE2Cqvf7lFG6Y9eoijtO0zJO5tNDDIXmf/NZH1mSWi
X-Gm-Gg: AZFdTZf59MNtqYEDnLb65HympieyXu9+03NIcFHxbpPn+Wa0WvYl5VxNGfO3isC3HHm
	LZO/Qjet0CB/RusB0T8vGMQ+gHiGpHpycQXMnQa7hYQ9qQPJNfkbRsTg2XZwLYXKgOYSyjTlCNH
	s0AXioRETdTRxWdgujCHXK43qh5xWbI5CVlHhsd6ocFrvD7HBT85K/ykXgHiIOEzjJXtjWF4UK/
	KVy2q9wc0XmyUqq08v9hoBpyOnigXXdj3A4YAG8Vkb0lHaWEUtTObJo0tAzWKLZogNlrirYgsVA
	l/h+APC+3ryGPyVHZGIO5mjqSQn/JFk1jTgrJkmXluNLy9YiOC5WdPODbYc2KuzGPhSgkMFvK0y
	GQDkvuF/xtsjL/4t4Am7uAPAlO8WjIDXcEbnw2nG6shE66HbVtdJEybDrqslwXu+G45B8g422zz
	RRCk5edN961p+jo4hQQJBN2xxe4VPpZjuH8PYA1dRExxurYqnDcCIprm9xmUcfYsXQna8wjdMJD
	35fnjnZodtcagYSfhCHYgHVPO8knFH33HntVPeB2dpBJfs6IL9NhKnB3rjENaqQMaSqgpRvj1US
	XqZwOXxJEkPY7HFMP2pK81ZUFM5yEIn0sIY=
X-Received: by 2002:a05:701b:2815:b0:1b5:5fe5:78d1 with SMTP id a92af1059eb24-1b5fe8139f3mr3917800c88.11.1796873684829;
        Wed, 09 Dec 2026 19:34:44 -0800 (PST)
Received: from embed-PC.. ([2406:b400:d4:1831:8236:b6e3:a47b:e3ea])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe657a6fsm12829249c88.5.2026.12.09.19.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:34:44 -0800 (PST)
From: Abhishek Tamboli <abhishektamboli9@gmail.com>
To: rafael@kernel.org
Cc: lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	ing.martingaldeano@gmail.com
Subject: [PATCH] ACPI: EC: Add quirk for the Lenovo 82C5
Date: Thu, 10 Dec 2026 09:04:26 +0530
Message-Id: <20261210033426.45484-1-abhishektamboli9@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Add a GPE quirk entry for the Lenovo 82C5 (V15-IIL) laptop.

This fixes the SCI interrupt storm, lid events, brightness
and mic mute hotkeys.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222331

Tested-by: Martin Galdeano <ing.martingaldeano@gmail.com>
Signed-off-by: Abhishek Tamboli <abhishektamboli9@gmail.com>
---
 drivers/acpi/ec.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
index db24a9a252a8..04003e438414 100644
--- a/drivers/acpi/ec.c
+++ b/drivers/acpi/ec.c
@@ -2007,6 +2007,17 @@ static const struct dmi_system_id ec_dmi_table[] __initconst = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "HP 250 G7 Notebook PC"),
 		},
 	},
+	{
+		/*
+		 * Lenovo V15-IIL (82C5)
+		 * https://bugzilla.kernel.org/show_bug.cgi?id=222331
+		 */
+		.callback = ec_honor_dsdt_gpe,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "82C5"),
+		},
+	},
 	{
 		/*
 		 * Samsung hardware
--
2.34.1

