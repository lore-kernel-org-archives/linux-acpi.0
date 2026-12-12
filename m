Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102200;
	b=M6YW0JiULXB2SujW9K9v2SjiaqZ74GO8RX8OlVLn2vjEtryIYoX7xIJfTbcyhnggvFZ6
	 +EMJOX+m8ustxkAjKfJkr3tpdhb/Jk7vPID3j8rXvppmqU7smGTW+2YtQdOfWVsS36ebi
	 G4a5/AyrH2C9Vk4+Hd+mEXGnO2EcdtlHeSDmhtVe+TdRvHk7J/bmW8Shi6DX8RhCKKX2C
	 +CRyLcGnyWrDqMhJDEzYKQM2R7snsGyRkjekIJz4t4v34hdj1K/CDyBLYZpokpYteyrMV
	 0dnfjoBRNCyF/+PQLn5l2BqMLDCFIpR5BxmnV7wnWdux+mcgquc/7iwK9Nc5xJWjX9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dKlVgt9nSRyO3priA+9f/ebW2gagMyYD2TMb5n5ookQ=;
	b=vwcxh0JMxDdz/VtsQtHIuiEJbaPXvAXVxgrGg7Rf5AcgvvIaLxlnre0XNnZEcQcR3Fx+
	 pArFcA/8YjCw/+B+3ncDn0b40Vi50osEHABS3T98WmuHETyFlD35ywcN0Uv0FcPZ71Pib
	 zIpJxtJJfaorzc7Q6XFTgimDieuedgvYfR2JGT024MJsnia4ZmYQ1f4HR+j8Sq3EO32Sv
	 bsSdoNTTyr2XjsLVYdmO9xbNfn2yK/LMwdhFQBd97sIruV4MnJXwNVddjlijpnTo0Qubf
	 Vt401ShqTyhbNgR4QVEYNJKPHNFKPYVyfFI/W1hYEBvpzAKpbEXy50R4ZyT3FIjaeAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZriSSuR1;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA330606A31A
	for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 19:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA330606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZriSSuR1
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so5030553eec.1
        for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 11:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102199; x=1797706999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dKlVgt9nSRyO3priA+9f/ebW2gagMyYD2TMb5n5ookQ=;
        b=ZriSSuR1B/e4M7VlcxlYFl0g+IEACJ05N/AuGUQ2nfns9C2Cuo7ihd30/EB9wxuhV3
         aVC9q7ZDW8AazPrq8XpVpZ1DAANgsxjARdUvlMGdgTmeCz3rwuZ9ynE7luf/z8XE2sFv
         Gj0CYDeSYHJfaygYVb8pHsuFXQb/syeefBjcTgM8KOXKWqiiAEwl9yYcnPBSFH11MWnm
         9gQl/n5yqg9LVeidGbK6ErSYXmCSUmVGMp1Jo5goi9054dxS5Ueo5MKzFIdHjoS9EeAe
         Gua8lH7hdEydwjvEoNOLPJNBVzJjZ2Zmp+a2pwHkkM7r7RPP8MKiZFxa44ECinTCiyEO
         LcFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102199; x=1797706999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dKlVgt9nSRyO3priA+9f/ebW2gagMyYD2TMb5n5ookQ=;
        b=glzN/bmZUsGfQtPSK1zYuC1gyWtb2sIfds+3XvQooKUgM+2goqWJ3pGhCWhYZBdqb1
         1tHZZmtrl0rWFIAT4PN25pFYtWRYtrojTDE5eI9cdVPN3SQgnYSuejLeHBGP2FDWOUqk
         sJikU4SC26Apr41zWzjeFXDwDtPoAz+tGvTd+bzYuWH0g1nVkbpOIJh7wkZzAR7U4Ono
         /wiRp9RN01wC5usmC2K12wPS7aifr8IRyl/skeLKrSseoy0oIlnp5JNKVIRSJA4RcVRz
         J04v/BEIsdeRsc5MtGpXQm8HHX4iUwwQqltojCvmyh6QUdfLg+84/eVyMcE3bY6b2EaE
         wqOw==
X-Forwarded-Encrypted: i=1; AL+hErGJ58U//ZmKZaW5Q8dFqL/cfN2mLbw1OnmVXh3BqdQabk50u2wvWu5w4kXYK7B1s8Tm6JNM1QYUWE5w@vger.kernel.org
X-Gm-Message-State: AB4q+uGZMOI1CGaydK1RYZ1CYbi2+WPVQjb/QkKVhAsz04RMuUNc7qi5
	daM1zzHdip9Am0+4a5A/pNsBHDSBsvu3L4M+sn9+MqByy6ysVAYhkneR
X-Gm-Gg: AZFdTZclGG7ZMVnzrt1/cGyfTTsqs7CVUdpeWtBoRX0vgCAiUFQrjQSiUdyajVYrbFh
	H5nsoVMopYlAFwTqxGlPaAO3jOcTTo73PwdEkzH1fw8Eq5v79PX0FLfewijowo8+bCBHxn6d/Bz
	p9XouCN5oJngStxbylMJtAusnL/QcqlMoDlTFXOfLmb+pAQyJvXE3DJGg0Ij2nurb+91WJa4JZV
	o2WaoJU+cboQ2REpTLehS6iU9nCf5D6gEGg1EtYZ/H223AKCzOat6GibBUHvyXIuoGLpUNmP29J
	Kp/op7KdLARTVZH/Qx8GAyPBF+rg97y3QDbM4x4VAmVtP9r0sW2mtT0wZi2i2JkVJmU3ihHdoYC
	+3iaDhnr8Gz0A9hA5+WTD2xdB5QUazTqjOXlQFsC+pGrgT+0sw/foK30QqI9H5pqWp5kKQpVKze
	/jZmcFRv3Y/v/AgSCTNML8QCHkEJQRUzDhVNX1HNhdd0VcxTpQLy6p5MtZrZdQhPs0jHVtrAM5o
	H3V51X+qYeyNzSD1YSo1XTJu6+t9M1wfWfIClUsBweACirEJ2jwtDesSycQ9XXcKBawR0uKdFu/
	5Vz9sZpWNJv7BWHkFvlg8uvzqrGj7gQvmKdlAJEu27kjPRKQYXLIxYcS02hcjJw7s6+lGXrvITG
	n8/xp
X-Received: by 2002:a05:7300:b214:b0:387:464a:9778 with SMTP id 5a478bee46e88-389fc9125d2mr1493918eec.13.1797102198605;
        Sat, 12 Dec 2026 11:03:18 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:21a0:c046:b8ee:b921])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm9391809eec.8.2026.12.12.11.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:03:18 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: rafael@kernel.org
Cc: rui.zhang@intel.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH 1/2] ACPI: processor: Check for NULL processor pointer in cpufreq_set_cur_state
Date: Sat, 12 Dec 2026 16:03:11 -0300
Message-ID: <20261212190312.56847-1-muniquefeitoz4@gmail.com>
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

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/acpi/processor_thermal.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/acpi/processor_thermal.c b/drivers/acpi/processor_thermal.c
index 11036f0d2b942..83287c7373de8 100644
--- a/drivers/acpi/processor_thermal.c
+++ b/drivers/acpi/processor_thermal.c
@@ -130,6 +130,8 @@ static int cpufreq_set_cur_state(unsigned int cpu, int state)
 			continue;
 
 		pr = per_cpu(processors, i);
+		if (!pr)
+			continue;
 
 		if (unlikely(!freq_qos_request_active(&pr->thermal_req)))
 			continue;
-- 
2.56.1

