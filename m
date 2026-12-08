Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720131;
	b=RY5v2AWbtbmZZusdxt4xEgp9BgNWUuEe8Gl2LZvBIQAeo+JVw1YR5bL8ug0Wzv4M7jv9
	 198SEWOq5lza/IO/WzlIJQxDbv6oWcHtLC3ZjUtKz9Eiusb8KzX5rVqjWwWbWAYR9ujJb
	 Wcuo9LACfDYC/k21+IzRpAQ5t9aCBCpuKTbUJfCSIE7DyjA8vv0fkO33H67CSLjkL78gm
	 TDdmwnhmgK2N8ReHN+43WomO6VOnhiXis0XCZljUINEGGFkUNQM2GSK/zVBJebItCySPm
	 gNN3SffQCYRBifBSiZb3aeU0grhtytIXsFA6AzVGeUGITfuVIhiX7Dgv6O1GQ1tB3WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=zm0kQdZJW1gRzWIgZp18Krr4Yzc6qq9vNRPfFkD80z/5REQlIFAtE5EcpEKEsmfeaY/m
	 LsaXlxzOqEFgLT6Z5NHCae3aev0VAV4a/lxRGs8txyK95F486TJYN4sWMWyRakGrGW73d
	 LxDavdRAzamFE+6VP2i0WBBGDbwC2bKykyWtuvuPm3plQmkcvhe1ge9KiKPXcgggfriG7
	 pS1XXNdUQqoahfAULBxJcWr5hdXKxllkNABiY0YR7u2LkQgGqZu8oz1u+D1zNBDXmLYNj
	 n5OYhPupuve9A9pO10HMt1pDglCFaUOO3luBAYrtrVbnodiOSd8LcC6CdcQiMqPz2fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mi7mSfGI;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEF7606A680
	for <linux-acpi@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEF7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mi7mSfGI
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso7682467eec.0
        for <linux-acpi@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720130; x=1797324930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=Mi7mSfGILVv07ka/pE2gsH+gezWSmNlFnM7HRcWmfQ6+jOsXZjzWJDnfMNs32Vu5eC
         ik+KoE8Ed0Llm0lVDlcc4dvVC5YVHaBAHw/QtLJSofEqm5eUPC5QO2kSPG0v3dF0FeUO
         xxgZv582Qk2ejy+y4ZH7S1XMWndiPeX0q+Iv5zlxEWdFuPwoPeVW+VPaLkxn28Q3ejTw
         xlTWnabonFdYEFkJCdCHTkFR8l+lE2Tk2XuLEU8goySAIE6cTZB+HGxo9QoxjtHWUGGA
         TkEdtdWi+qsNmPVKy558fPiv/VkKSkm7uYv2JiKd6MshcNjVUr6HYawZ7Ak2plJKjdFn
         w48g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720130; x=1797324930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=Z70jAJo0XzTJjFBrP6t1dIJv6Qmz/CEuSZpvMp5cUt2AKUHf/GN8t4mjYdUxgH26wX
         vvgV+ct9knxWHszwlB4Wyja9O5IxZhJdgI1Reudth494LvX/46KNRaGryi6IK8E1Qy7+
         +2CCnYCFENS5kLk99OT+0sys3WfeLPjCxgldBcn5/fWO89VnF0Tor+eURSAnCScGp5O9
         vqFlhZzqtbtksnPoDauxaBipZe/71uHXabaGR1nnWgPeTgGU3UAvzKIjh1smoCKXQ8k0
         WrwKXC/oSUU45C0c6Lnty01xjDQZ1xmvutP2VbnWzyG0EpGacWIc2J2oyOYQJE/t/IDI
         3Suw==
X-Forwarded-Encrypted: i=1; AL+hErEF4LujBgjBXO2uzFBEqW3HWF8KKuimjdKcP4F5gD5z0BCSV+kzfppXnPnJZBca4HTMlY8b3oWQAhOo@vger.kernel.org
X-Gm-Message-State: AB4q+uE95EZfpMMlD/+I1FIiSjHwoEXRSnrZ/bYjo4/8KWgoJUG58YX3
	fwc5zidUUUExswYHxIjEmcI387dgtqUPs/LPU+xgiGhwX87Gdv1AOMc=
X-Gm-Gg: AZFdTZeLlUn70VD5UbAqzM+YXN/n+8+koiFb6NGXrez3Hffk/x3tckg2Ac+g9MriR6V
	KpCofi15TMXzSKnnr2NzwSHmZ0WfQFlJYUrPzXhW8qbeKzCCPIiXVWUCcZiMnWokQkTaxks6Sl0
	amZvNCYdqV0tHkINxuiteZlAaw3dp9j+E0ziEHUEIkWtGo8XIfWjCRTlXbc7b1iSTsk9AQtVY8t
	lo5qId4cfFl5/k6Z5NQMksBBsjA8gQcMZdBkRsiBKD/nib8kdNGSC901WlPsCbaQEOpJ33D0L+2
	OvFuN4Jge5YN1bVVx/z8TD6q7yjCGNTsNEFXntzmTdSCuaqlkvyZBs/iXqWQ55/p6itISsxufmO
	muMSuROdtv+wVRr38sm2tVkOybCN9KfQMlu9Mt8jGizHa634C0ZYO9/GCkTTedjV6C2lVbOfUNM
	8cG00c4F+V7fNJcpP1sKukK7oekZOOvQTtSZhMYM6F6QJPn+kjH7EQBOe2jZ98wC41qQ3Vgfoif
	o7ct2lgLJeAGbB7Xib+t/ILHUWw6X9iUm4tlCC9dd3/Dw04jZL3YiT75SAiX0zVKMDmkLDOaYzI
	PmOLe8aT4gwO6J3j3Vyzd82MGya/OlxD4Lx/PxliGagjO3LdSBinCTXO9t9XqvPDcQ==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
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
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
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

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
