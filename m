Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545566;
	b=eHemVZaFczXgSyr5s1DVmRf6DEvOvSvzAj9faZMm94RHVShFEUXKlYBmeKIqMk71aUKO
	 xnYcn6VRSs8ey9fSvJlYGMCmaHKVnCJZQtS08T7R6cVZWFWfaCiY1Yo7x2vI/W4/UvDPV
	 FiwNT6MjaE+PRZakcHVkJCm2Lfot79izccPAGVODTzfBbACwNlmok5txFEUjz1PFwrpLg
	 4AS6QNdHcOxM0CcEeWT2LZdg6RnthJLp/jzgAcbQYrnkumxf+CpHyfPR/eJwobz0/fKyE
	 4TvBvGkIfdKgx6t1okjkzrTQ3zDNN6oPxuRIH6QdPbBL1T6+mhLnVkHhE5VzEXEOSLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8YWobvdVIhL1PKobQKQlf6dc2aHcRgermi6JrZWyGic=;
	b=bT1rTqF6q9Me8pyJytN/1gS5G6x29Aj5VQ362CwkWj9ODL0L/QNxFDvMG/KD/tQv2aED
	 pAx+Ebny03UKuk8y5H9e1N7b/i4PjMYdrKR/RLU/Q3UH4R5TEBtRNuh9VYecvXCP539ai
	 ufDsThbNRjJb4P+nKEOkLEjGdxMxGwMDe4j0N0sJpJnCMlxZja1MUrdsQdyVkH39+rZ6n
	 XhEYDBXitRYVNpmvZsnPsihuAXVbXe8j+d6zAD76h4zRezFFJdF+F2LWEvm4rhn9h9gM1
	 NKBDDx33HmQxklf2Y4+isX8Zav9o+DoHibLQeKRx4YpnKd6fiRHOnh0YQsXL1YjgISw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBDBgcth;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9281606A31F
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 11:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9281606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBDBgcth
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso4004334f8f.3
        for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 03:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545564; x=1799150364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YWobvdVIhL1PKobQKQlf6dc2aHcRgermi6JrZWyGic=;
        b=yBDBgcthFkrt/yPMHBiPX1s2NoA3HdD2EhbPJrrJIiNS0P215bHHIsY+ahuqc2Nbo5
         89IgBcI5lindoIsz8RwYs1EHypQSX+/dTVuXi/rs37gzypymIuyBg5wVaMEgeL6eMnkm
         qltU/glat4CG/kD/9Mn3XgEO7ame+rZbGbNl1BcyFqeO/dietiAxM4ydhCoRiaQE8quh
         YOBFqP/akph2JOauaRA/2QFPgiQWocBpCZU8NPVL8WnFcMYLWkGG/N86yL2q6V4Zf8mJ
         W0d9EDp+vh+2MIXhIsB+Zy9dZcPsFzn7v9Bz9pdZfeDVZB286eDb4Xwgq1iSMFk9DDM9
         KqSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545564; x=1799150364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YWobvdVIhL1PKobQKQlf6dc2aHcRgermi6JrZWyGic=;
        b=2DrAgbK4tDHC/vdAXMQZW/9Kj8/oC7au8BL3WWN+BG2AVH2w/fZbFal7FY1CgsrRE9
         6SNuDDR+VJAhv7r6BM6rr1J/F/ju+dDGCJn6cSeiZRuebrSFS59+eRJ+pWQRZ7cftObD
         JYABmoh6/bZskSvj1IyjlyWgpVd9LqssCZFgBeSF/jYgIHkrj3BO8nZs+W5e87jGWZP8
         agG+1YK3kHkl1bjIL9USzOBzu22mTqUkKp8ciAgqnxgtToL02yYOL1CZ56fFN9hjBIDu
         qadCQ6ZmQrkqt8g8Etq0Sl+u88PPSLj3Tz+u8VHP7LRhf9DAa3hNlIGZsmcHkQLi7FGd
         6AzQ==
X-Forwarded-Encrypted: i=1; AL+hErGg0H7/aIk0yvgOxM/SKolz0hgxxu+rNHe7ycdXTl2GeWBP76mhvROxLp+NQYy2mOoj5zJiHjSFCB2k@vger.kernel.org
X-Gm-Message-State: AB4q+uF90QlEM4Kn8EG/tfVtGSMqYS4Tunu/ZS8XW65UiEVJ+uTTx5FV
	og0R4PKRuL2LguO4UojE8LktaVDNgIkr07e1cSC+dlZFwe9A8lp3fOGD
X-Gm-Gg: AZFdTZefvRop8XkeTX6gT9xCrG2DFqwYovEkZOsc9n93DtjMNiFtvdStbQUyZ26JbZV
	U0XEcPfFW9uitvJwtCEHh9ijd3HYDRQxC1uek6DfOTHm52A6pCfbqQ4JNYiGm4Bay9apX08/XeO
	/DrET76c8mYvI3SUe4RdWuEt6SX/TXg4p+svjSGoxcssYzvmCnoKx9qWCVBVmQjclwY/tMNfjKl
	QRjLKfsxaNPSx2q5erZjLZduXYRS6h3cSMXUl0mMcTwB/JIfhj5ikjF+uJg1zHm0+uY9ERhL2YF
	EqHNgPzS5wvusgEEO6KuFWHvERfAjtIbo4XM3NLEMW4WdADhoOS+aHNWBTLDzP6bRKaVaWdiyND
	4neYlMgSDODZNHTOrhSDgK/AuXe7nTrl2A/WRJEFx7qYxWIMuT0wJzhxpXedU2KOd2Zw7CBjpO0
	g+S4utlJEI6yLofEmLmwMuWq/V9zmoUShsxaA1mYDs9ZjJoTSoZyeN1y6XKpM2YbwRlR7pAuX1l
	Y03T9QFKJdIEFGgI+j24W+stpHc6Scxm+Vx9VooWQSeck2OcHgjHG/M6Laqif4YJs3CKFkA4Lze
	sAam8T2oFxgtERWRPyrSyGJZrBahyL5YxoWdQLyt3Nw0a6cOCyTA2smx12m+IVfg7K59d3p6kwq
	aH98Jd6Vb1dgQaK1Vmn7VYf153ZH6WMfcbGRLeVSmwhDSSU6XZ429bAX4
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr16409763f8f.54.1798545564210;
        Tue, 29 Dec 2026 03:59:24 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:c32a:b9be:3c1b:5ce4:5220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm63870006f8f.23.2026.12.29.03.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:59:23 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	rafael@kernel.org,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org
Subject: [PATCH v8 1/2] ACPI: x86: Skip DRV2604 enumeration on Lenovo Yoga Book X91
Date: Tue, 29 Dec 2026 12:58:15 +0100
Message-ID: <20261229115813.791807-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115813.791807-4-mauriziocasciano7@gmail.com>
References: <20261229115813.791807-4-mauriziocasciano7@gmail.com>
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

The two keyboard actuators on the Yoga Book YB1-X91F/L lack the
properties needed by drv260x. The driver fails to probe the ACPI
clients because the mode is missing.

Leave the I2C addresses free for x86-android-tablets to register
clients with the board properties. Skip only DRV2604 I2C enumeration
on these two models when tablet support is enabled. The X91L firmware
has empty _PS0 and _PS3 methods and no actuator power resources.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/aae33d9b86ed44c6147cc178167e2459@gmail.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
This change belongs to the two-patch X91 actuator series.

I asked OpenAI Codex to simplify the board changes following review,
verify firmware assumptions and test in KVM and on an X91L. It
helped write the code, tests and descriptions and analyze traces.

 drivers/acpi/x86/utils.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
index b6ef5dfb662a6..183028a657851 100644
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -478,6 +478,12 @@ bool acpi_quirk_skip_i2c_client_enumeration(struct acpi_device *adev)
 	const struct dmi_system_id *dmi_id;
 	long quirks;
 
+	/* x86-android-tablets supplies the missing actuator properties. */
+	if (acpi_dev_hid_match(adev, "DRV2604") &&
+	    (dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91F") ||
+	     dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91L")))
+		return true;
+
 	dmi_id = dmi_first_match(acpi_quirk_skip_dmi_ids);
 	if (!dmi_id)
 		return false;
