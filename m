Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413410;
	b=hhp0Kk1IvkBTu77QA1mj0711SjXxTTXH4vv+x18XbRRonnQKBSLzuWN1x21U8T/uHpFB
	 wDKjndzcnO2Xw76mWj55ghmIwhdDzGnhbpxKfQu0q5fc/IRzXwVaN3nz+k68hAAUigQQp
	 q1DSdlgtKWiKvkOSs/dWwhzn2doJoyXs7lv0uurr/TWK5eLEe+/stT14srYXzW9KFslls
	 SzPwKXkd7XxUbr5HOApXJQpxccJGZVfRRF2vtta0jBg0nk8DvEFnyhMRQmgfzakOcVL99
	 RUuAW2noEcykDrA2NWF8UM/cN7BKXEMIiQh+ktMk2GVGeQwgHm0UZyqMe51qR3UNQaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
	b=QmaoQXRLUhxlK1pkl9QRue8VYZSYUkP4xTboKz8qRNMA8WiurDQGYIPUKbVPELC8OGYB
	 oAvk97kPkhXXL6SnaXRz93ZXturFWpbNZT6dUdTWeDMr5NzQu/3wA0ed8lRmIJrstFNhN
	 GfyBD/IXFhVj4IkDQIWpJy1ABagnP97F3lNQ1nXTjycJY5jmJg1JIVKRF8CUG7V42pQPW
	 Q89d/OjQPe7h2WoKBcTG0GDlfcxLb983KkT+DNk80WGmELRmG+7D/MzrOhdTtzps/5QYc
	 FfXU9HKoeCUi3DBZAXJuTWhjRdhoCu7sbQG+2+AplMO39b+vyy6Io8Y9VhqjbWWhzrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68249606A6AE
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 19:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68249606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387504e1934so1426260eec.1
        for <linux-acpi@vger.kernel.org>; Fri, 04 Dec 2026 11:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413409; x=1797018209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=ithMdBLgBAR3TF9o6KXo6ZfgtMjr9gj0xsWHYBY9Fkwxf+mVTl2hbcoGhdKzamaMSY
         Iakq7YeDiSXgcngW3CNyTrBB7EnCI5V4ku55sNfdenT2H0TWJSIOkHYjW2VTWX8zRBbm
         /oS58sOTe3SKoBMbqfZLwektO6Vng0OweXkn5wRp0ajPF6ohpG57NrfthvV3ETfWDbrs
         gAG/Trq9IMYyaomsNsqs/PhnidepmC5os5RFAkbEW8+bAjWfGq+4OjfHrVcxXkEEsPaR
         KABM7HqoqigdYMXHJ/gDHZDHiBwSVyV4SpUrqie52wmzEV5VykqeS/mFY49Stec8Uavk
         7DRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413409; x=1797018209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=KDDfaZQLuwfn43/uk7Rs3yWpBWq9mAwk8d8UcLJV2Yki++FALjPZ+ykpFA4v9WT5JH
         DRbC00+Rh5JulYZNR0xKuejjD9PaDynl1gls28Ddq9jTHaqJu3X9CL+bzok1luIXd7gG
         CFX2UObhyf5me8iaix0KETd8uc1nUb7rleQYl5i7SrYed+yP5VP9Mb6mT3xL/JwBtUNe
         YwUwsU0GRzWpuIG0ss3TgjmjHLudSYQ0xCetHJiR7aqyAX7Ti8CZeOs5azaNViftz1y/
         CGZnALJ2uADeYcNtJmDEBfPTr3nrGcXG/Npbfj3NAPBiAW2euOzEsxo0zSvAQ33YC+Fm
         q2DQ==
X-Forwarded-Encrypted: i=1; AL+hErFpPIuv93/MOhbNO/LzK8NMijTykFF4EF06Om8aLPSnTQnlh2ZVpVJZiBro4lcjnck5NuVNvsrnYF64@vger.kernel.org
X-Gm-Message-State: AB4q+uElg2mqG8gsXK1sCxNbC4IRkLpnCKBTRXSPEmTBMijtXWySgrBN
	zBpmSM0RUpflMsWx9RJSERFJA3rYxGfyC/cv/ye9tk218YaqPxnRIuQ=
X-Gm-Gg: AZFdTZdWHCKkSuWplYLsm2zYul8nkq4K+j3porLzGlXTrjTwzPpEKx4LtkdcDfT6zXL
	S/rgd/cFCK9rG3+WprxTVSGBBgAK+K0SJMojUc0oDNr77WUCAwizuiEEVbaFLGKVhg0ozzoF4vE
	UY2M0qzRDNHTImx7taAY5ErTwO0UQrkY/DAq9PyNHsw/pidaU2VFYlQVgB5LmfSMnes9o6vufRZ
	b36X/vfUfuxmsEfySg9AjcdSvhKutJ3gYAxMvmH0Tj0na7PkwwuREfqvhjZGxv/YmkAWG5G6NU1
	h7OOVVa1oMGXawHhsKDA7RyYe1dAR8nUBqb0MgkN8ZMxpBCYMniTT1lkrEHS+f3DK4fIGHbuP0D
	YjN/BC2erImMm8Tw2Qr6ahkGqmYsrrHfdpYc2ud7Wdq8HSiQDkucLyZDpg1J9/3+7UWXxHLlJV5
	ZXpO/WBQUD3BsamP/7YQVBrDEk5LtClexeEjUjm8OZZX23xsp3L1qm4aYJgAjjLYlpZ6fMOCclE
	3Se+mJsexOeLtrztXBq/BECcYXL/pIX7EjJNsZT2GAM53b+23vhN+ngHWbWJstW/um3xsGX6/hC
	zEcAEUyrmjRRoZDJNo3hdDNw+AZZqqCn2K4f2+krUZjvTluyuFdp8PROdzRe1A==
X-Received: by 2002:a05:7300:dc14:b0:386:d917:8d8a with SMTP id 5a478bee46e88-3875219719emr3538675eec.27.1796413409302;
        Fri, 04 Dec 2026 11:43:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm15679300eec.18.2026.12.04.11.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:43:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 14/14] mfd/macsmc: add ioctl to access smc keys
Date: Fri,  4 Dec 2026 14:43:13 -0500
Message-ID: <20261204194313.2874-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
References: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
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

> This needs a key whitelist too, AS has read-sensitive keys.

If thats the case, i will just disable reading for AS, or if you can provide
the keys that are read-sensitive i can add a whitelist.

