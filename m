Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=GsCKMJEZqGUL638kv+yx2YZ42TZq/0IIWEnDGtNu2BTZWraYlDZCJ5M+JJLflYRGMsDX
	 eC97KglWWvleEGSIxUA/mxN296CTG1TLJHZADPMGAgb7MNgICUYsfA3XQZzmwKBvajEYw
	 9J7dfHCwF6fI7ksoA7A631niFHtwcMn26Vfa9AYbnwej/UcnwPNxkxZzPVP5dVCS9LPpr
	 uzKrQyqH0DAHIy+nq7M78wyGPKbed99+VRjX5eFA9v4nh7czXCFDo0KegFvCWbg+0sfOK
	 LNox3eTX6mouelJX2Wu+wvmd7I3T9U8RCVMGUOGpFUuHlYa1ZPWTn292bXcaV5qB0Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=pQ+vvTp6SychzGcraDrm0mcZC9eQluyJ7mrZa/IVhMryn3vzWNw4ZNFzcI5V2Z6/NZv0
	 Xk49PW9rGqwdxRMf9jYr1Bw9Y4+oMOd98e8JBTdx21zK52O+863Uu/6JDvCR0Xf3elFnC
	 gfYD7eQCwQBP5TkpFbk5QvvO4skHsxzfTEf5Xd4ZiYnoS5x3au9kCcuhbSSnZ2vVe+jxJ
	 87nkcITYeqxahc2sapY1wbPrx3cwELNiKtUbX8UjBCBfda+4fxEBs36K2lq6G1NYh1/zM
	 s93fiJZ+Mu431AR1YD+zW1h+/cdzBEt8jqLBScSVsNgFm6QIkAnVyyG2WIi2tfKrylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B338D606A339
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B338D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so1927581eec.1
        for <linux-acpi@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=GLetIkrZJ5ZeAptnNjlUP6pDkDT8vgcEb/WCuSl1rlR98DRINWv7GfG9VyBSJKjax4
         rqyJJMQvhif4xbHxV9RVocpUANIA6iRZwLWWPXklVAmLhwALGRNnrtH9WH2tRJb+cWEP
         TR/cu82p0htUpOZCgomnNfqmFNBT0B+jthnEHLGMVsQOavtht2elG1yCcsDtKBB7yzeA
         x+N9waq39FL90Yy/mrMAttjMFmQS41wNHOzWWBeisw6lLOTrDfljXYoJ/oFfkdeLNak8
         t1GYpfCjj6W8PahzIMz5qOZ7SfwbCl7kTh4UzlM9IjZnRy+waWK0fUUFDYRGbE/EVToZ
         5yjg==
X-Forwarded-Encrypted: i=1; AL+hErGTwcGURG177/cklB1dro0KuN5bWfgpCCQyILmXH3AxCV9D6t3QKqjPOtZtLcX4BIre5vrLgabEVbO1@vger.kernel.org
X-Gm-Message-State: AB4q+uGfndQVLcqUJ7rXu/d1SY1eIbLMw3tqpbOCD1Yb+eOFF6IUqU6p
	endudjHvCsShZE9j/cJ32Po1EXn5tsy4Dod3Um8c0BVpVwmK3+PICBE=
X-Gm-Gg: AZFdTZfFRsigkbGiCcoxHQ8n0E5I7p8m0d5/gTx0ZXKnz2Ep0TUjsJxei8l/BN3HowZ
	A+IKtOqOQZXl5Pvwh3HYEKx+MPcyoQUBECSSvQ3P7Gmqxp9HsKt+txxXmuMsJwKqKS2D+stbkIu
	cHgig7+R4b8RUl7rHS2+hSCb2qg/qCxG+C5tcHh0NK6iQ1Q65TL0SakkgaIRj/GIC8st2DW1lCd
	9BQyT/aig3xg4kiXJx4cPccPUpcYJWs9odtW12/xHtK4TaS3eeLmag77la5YKbHOpE++gt4g4zd
	0lE3bZz7vAhrWowSJZEFmIRceXjQCKkpfWfbUVwEIOX7jJUx9H+P3ebP2FKEoT8gIcwHFzC2Xu4
	tyzVWiCr5Md8Ef4Y8uxL3Ls3jsu5HwV7fZJTslbyJGuO/L67bdX7KNhadQG8iKF8jkgr2gHuPFI
	iq9L1tM1fO4rxSq34mWM4OFD5h6tCsbElZJ7bu6viadD+cJtxR6JGtF/Xg/MsIWxv5A3MDQ1Ds7
	qpj4KEPdr5W6Ht2ubFXuDnFHhjYgAjsGNlr+9p2DBMoSJC+DHqIwg8VWUatex1iIMCHE9H/fJRd
	QfHb5WNk/x83AgQ6w4qwnQ4OchUKKT0E4593h8myTOP1dfbFnA111wUs9H+Hlw==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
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
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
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
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
