Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586262;
	b=UjqT4iO9WNfqQYJyv6NmWA/HA9vu38SuOx18yxzUAamNBRBpEh9yrbJXA9zE3AZqjP+r
	 qQz7iZawK4pMYtvJbnqXB1TzOKdk8SD8hRvZ6wov2XL0A+oDIMt1ch6kB5fIzj+MWFwBd
	 WINuvzjDKSQ97dzf1AoGruxBFI6p2che8r+/N/wSGYYLuCh4QXEN+Nr4jKnEy/vOMb1DB
	 eSetEKrq2N9hmQjGLezzeoxcNkm0OP1MwrsqCgcfqvxTDDU+usD5+OafwiH8qb0939TcU
	 zjHgChBz5eW0gqGKnpl61sweON1E04PEMMkawwWyUdp4JUgH8g8mjo+fperHqnlTilA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i14kkJj/p7NdSJYTPKHw+NURtqWU1LamJhMp1vcpiMI=;
	b=yNL/ECcRvWTIdEUmQ1QV/pRsfLEQsQNrbEfiwqV/MMXc5e0mRp52hEAnbLxXtInT1RTS
	 R/qYdnyE7hbQOB5vuxKUBDX4rZr/P41QdluO8cai4GTRWjOx8psl/fwJr5zvFxZLnUswk
	 3g+9C+DjQ9dvqXmF1M4qLqEcTYqidQU3P0BpQ+wXXKptgHGBcCXajklPKI6cX4lNrHtCX
	 2OE4z0bluaWRg9h7TavcJ00Xx6lkrEFItRvwj2UXE7dgigXqhIWruCnbj5e8rdVtjI1V+
	 y8qLDMR2uZMbOErU5wuG9wSlII4FF+Y8ZboiEUeF5NF44XhErRcRKySycfu5nZI5JkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU53cJPe;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70A5606A31F
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 23:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C70A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU53cJPe
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso16816255e9.0
        for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 15:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586260; x=1799191060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i14kkJj/p7NdSJYTPKHw+NURtqWU1LamJhMp1vcpiMI=;
        b=UU53cJPetdWP6mUEgkKF0yJkqwiYP2vL4vYOXXcOopk6owPVtBZm2eSsW2UT5K5zKr
         W4K1xiQIWCtCodUkQrbFhPKupGIRqeOObTLq0/gxB8iJFrJJOymxUru34qy5D/MEbzv/
         AsvGxVuRGv87m+Yqy0XGyMqvotR5afQI9Sr97ayHXGdihyp8mrVGptQpcNXntl590Hcj
         FqdXIZcumxH0kR+b6vdHiE0liu9Eize9xHmHuwzf6wL0dJBCmMgJKaUHP0O6rkhPHIo6
         Mvdp/OVJrcWikr7595wfD6jQ1iiwvy7ogM/UPWvTBCio6Nbjl1tWHMaqV9PthMM8+sEi
         VfDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586260; x=1799191060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i14kkJj/p7NdSJYTPKHw+NURtqWU1LamJhMp1vcpiMI=;
        b=z7pmczu/lSGG6XXz65S9D6UdOdL3vhQzZ3QNQBmb3LqLImjq8F1PNZ4v38h/qWLEYu
         MRUUE0ZiCPWi5h2PJGtTBzZsEQxhSMAmHmJOP1HqBJoAlv3nppKkADQ8VYxJqeoJh5DD
         FeR/1jBBbIVUjCrzPM7/56nsmkKHU69UJQat9HhBYnTA+pG6J1YiDZuhb+zwaZJ2xuM2
         GngoQRRepQh1EMp9Q/fe68+7pCZ7wcxb98jXyTbjlXeWXMHCEWyyCQwcP3r97qsd7efn
         fmc0hOCnHIoyB1d1i9sIdMOA70ceJusoBgyJQkDlKYdGguTzURz3CNjmKrtfrLv6SC03
         EBzQ==
X-Gm-Message-State: AB4q+uEmCJUbLVqBy26ziBghJObZDzTGOASz7SIemS7j/nUjd6jdJFbV
	A1aZUi3bAhmmOMxijKrxBwh8dZbTQWyMPrkiSWQx6tP3kL/Vc5F4Y4Tz
X-Gm-Gg: AZFdTZeGyiKJAUa5SQs3RlORrHhvuxb0ID27sPdZWoE+Iz2MDfkihlcnPei1m9T019b
	8gSgbBaGo3qPXXKzdrYogMa5dotaaAc+7krHinqzdNhyBwm+7NNfAugyQrZVEl6vfi2VaTSNE45
	jWpijhtboqrbxoE16ShxfFsrW5TLi67TYC7whhgZ8Lks5OV+froDDnoTYqvoxDmE4wmZUYAMIlv
	0PXsgwsFL6uajP+Kk3rus5nmwa1NpPx5uX9D6991h5yEfO52n39I9MKQnW/rx1Z6qmIUaEAuUoI
	DA8tBfJRZ+lKJi2Cwyx6guspTfoVeC/ZVPWBfYGtbnZkRWzGpBb8b4SUWTGccRKLIx8W7/6Y4KJ
	bIVKht0K5XZiFS2an5RRkmzU0j8dg51K/0ZSSyn9cavAMvWsA9hiZkYLM7TBgHTmgU7QdDfAuVN
	86OL0jrNxVD2zNGruWMRH7Jp9cvbDsyzZMWAXbp6ngE1/Ve7PmwwvH+UL45xkHb4Rj/24v+ZEst
	F6qQiS3iZjmD+sHEw59TS69VifyLOiIZsN9UwJGYeXGgoHh5rYm7hGrRESwAV/AA1nFo08jJo3X
	tqsUMWS2m/akCpwvrizSS13XqK4JtmreR/inBxoE/6YRtunvqzseQ7ot8e0FpYIzFn0O/D0Dkg0
	seo0ETKh06973MC3fvQRbC/Q4D2lPB7b/Acs=
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr411728845e9.6.1798586260138;
        Tue, 29 Dec 2026 15:17:40 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:3806:90af:2475:93d7:991b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1044406265e9.8.2026.12.29.15.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:17:39 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	rafael@kernel.org
Cc: linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	lenb@kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	andriy.shevchenko@linux.intel.com,
	bartosz.golaszewski@oss.qualcomm.com,
	dakr@kernel.org
Subject: [PATCH v9 2/3] ACPI: x86: Skip DRV2604 enumeration on Lenovo Yoga Book X91
Date: Wed, 30 Dec 2026 00:17:31 +0100
Message-ID: <20261229231729.1593026-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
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
