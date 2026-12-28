Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501607;
	b=aUdDV3ba0I+mu8t+HE5Y67VeYcR/fnsrK1PjXAL9oF+zWZGOXNa2h5qBq5Ti83LiclZN
	 t8STYaKz0O2dE53yIYy6ok8iC8wUNfywrLCDrS67YRcFgyLS0IFA0S4V4e/M/C7GcXnSr
	 4gvDmnH2iQWfQymkrDAFtkimzbGAXHt9voDkpQIrdMqWTzUEz212kwhfZeWIhVw+YjjEi
	 6xk0tPYNv2pcKzs7L2e999buE3nuINaeYlGllZU5Jc+Q/jDnjx2zykbxOhOD9fqEUC2nI
	 J0CznAYCuMwXX+EvX6/P0X//WMKBR3O/HtIhvtgH4pAnUIuEcPlpbVM6NxBI5CBJtQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a7nRiRQIQzIzg/xQDF3bBtm5cWY1bPFu7WLjmv8Rmuo=;
	b=sDoIlGgbttjSJOWfzwJWzR6S3WyXTUDwd8qxmKtpdfAvKFxBcMH0FTyITaWFomTADf7i
	 o/kIYe+ihVEdOge+8RSa/0n5oh+fpMelxcUnlTgSuJfDDbX7UWo0SYuKwON8LiQ1G1sZX
	 V1qpI8EDLqL1cmi2g3P2rv1qiQ5UMdCeL/375dcwWEkzhFfEuN6XZjBSax+lVo4Kas4Ky
	 Sa88OStBdWkTrH2YiZzlsnHsjcbHK8rU9W8eSZe91/K0tId7vVbsBwqHHxExd+d1/QFRj
	 mqcJ6WiOL49qyo/1buqLSQaqVVqfvQS0FYCp+rCDbz3Cc5nPwPIWL0/w5KVIicjfX+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpp7xVGL;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B106606A31F
	for <linux-acpi@vger.kernel.org>; Mon, 28 Dec 2026 23:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B106606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpp7xVGL
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso1656985f8f.1
        for <linux-acpi@vger.kernel.org>; Mon, 28 Dec 2026 15:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798501606; x=1799106406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a7nRiRQIQzIzg/xQDF3bBtm5cWY1bPFu7WLjmv8Rmuo=;
        b=xpp7xVGLLrNTFHO0AvapYE0unGOpUNE5DvPZelnuhV8n09fRN2ktmMMJZbThPe2Mwx
         13I6eHYEukKrViToRCyyK+UzhF86aP5xGccyJxOkp+x7LwkPuGl42/5FEavXRBVQKNBU
         s54v/x8TR/Zriu0U+FaqXQsM/VQJLK/MkB5zpUGvgL1axsHGNkEKTXZjw7ZOdqG7XTSm
         OszYBfC9h9ZKmdHjs/Dswc3wxeupWug1RwK7mODYClYyYd6srOhuX+it1U/2LuCkVq1Y
         H1qzN9snCtdctJ+yfNILz5EgJkfGNcJ5highetY0qqQ03kx4sLb4jdL836l0NbcfpjeS
         Q5Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798501606; x=1799106406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a7nRiRQIQzIzg/xQDF3bBtm5cWY1bPFu7WLjmv8Rmuo=;
        b=Kmz0ROhsyfwDrP2nY0s5Kj6mb+pygaHbQp/M50sf5BKjROLUGm5B+HzFhprJ5Muf3k
         M/sEfVKnzD2v5HR2ase/DB7Jfg5egqBnkw1x86ffLBUagxFEFOXRZeO85cixrZL5sVIm
         JgeJF2QSZYgdRX3+Yr/bxRpPtJMeXJ+DBSsN+Fg/b6dXkDuWbaOErmuR6VFtxu6YE7FH
         NX68vCYHDT7O+0LsWhvJ6VOtoIACUgoymj2l+CRLXEKy4UfroBn755cLe5aGktOCma7G
         zSVNuFWi+xpbNnt/rThM6kakad2IDU/6vHbDEOmFi9YzTu8zTbsnk+sOZPkA81w34jV3
         i9Uw==
X-Forwarded-Encrypted: i=1; AL+hErHYxB42bYuS4fdkafKktFLHhPfatbWN6lDdoY+TEpteIasxRYOOin3qTVL/MXm4dHn0cO1HFxAEuuNf@vger.kernel.org
X-Gm-Message-State: AB4q+uHwqz9r28AqRO6D3Wy4brGdGHLbg+zFz1Bc/bn+7IG3bAuS/PfK
	sIEf7rWJinoLqdjYVOQmZIWQNoNcV8zzgZ6FqEQXWUZv7dFVNqjDn0tM
X-Gm-Gg: AZFdTZfMJXnp1NFDCtDJT8mn9b41VfI6SqrblEUPpDLeXEFli8xgX8GrnnpBk4ENGkJ
	IuwrUBB3gPIfTnThQChD6s3FAIdRXxVEKF2GiGZQ5/di6rdd3zja00SFCo5Q78J0KYPab1ysb1Q
	KKbbyR3Fc5Ufyr9xt0rlylqU8l1p5dXazsAkWCvWJQ3oUrtoxAkh6EnTo/4D+AxNzWxf4woUwwm
	BvkmtPyRlroVW+qRav4ImPsxJyuLTepCKaiyfjV/iLJAKPJYPUf4nKYeY4z1Vig4kmGhvVdDo+g
	zM7K4qyXW0qN2mJq5CUtIHcmDFKTuQU+IygddNu0eFxb/nxIfCkiKhJsxhMGh+bWTCQoN4roMBl
	f7FBcpHaP38jaGSqxhvawxtAcYw421tvse4/hMaYUvqza3avRpcLtlm4vMYpagY/fG5XfuQGbhy
	iqe1Ik+hI0Kq1IAyf2rPnCJea+I7D1nqjqMowFfytU8DGCZR00vqZUCxy0/MtCpwLnMtIAUZrXb
	HT4SRNqy2j4BucS3RKBwca8ul9ATyf2sNluGJPqgSB0VuggpwYuSq/j8+vPWmpWQrDPgxffK5s9
	VRqlNcFByMR4wT4IolhmKOiQcX1vv2iK/68IVABzXJf9gH15pDdCudCyz33KBy75olXDvKPSJvA
	gZzsdHQHYfrVExEEIOgb2aLW1TW7qNJghgtUUlcHjUZgWcdl7P7xlYQfTTnBp7iVzpzGd0llK+B
	K46E+1aoA=
X-Received: by 2002:a05:600d:2:b0:4bd:c114:f2ba with SMTP id 5b1f17b1804b1-4bdcf85bcdbmr269868985e9.4.1798501605835;
        Mon, 28 Dec 2026 15:46:45 -0800 (PST)
Received: from Lenart-PC.local.wgn.si ([2a00:ee2:300:4d00::b27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm37910476f8f.28.2026.12.28.15.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:46:45 -0800 (PST)
From: Lenart Kos <koslenart@gmail.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: shorezero@proton.me,
	Mingyou Chen <qby140326@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-acpi@vger.kernel.org
Subject: Re: [PATCH] gpiolib: acpi: Add ignore_wake quirk for Lenovo Legion Pro 5 16ADR10
Date: Tue, 29 Dec 2026 00:46:41 +0100
Message-ID: <20261228234641.6575-1-koslenart@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261126104936.GO191152@black.igk.intel.com>
References: <20261126104936.GO191152@black.igk.intel.com>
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

On Thu, Nov 26, 2026 at 11:49:36AM +0100, Mika Westerberg wrote:
> Then when the system enters s2idle and
> the pin 4 triggers this only sees the controller wake and brings the system
> back without even running the second level handler.

Hi,

I have the same pin 4 problem on a Lenovo Legion Pro 5 16ARX8 (82WM,
BIOS LPCN62WW), but with S3. The 16ADR10 and the Lecoo N176 reports are
about S3 too, and as far as I can tell the draft only covers s2idle.

I traced the pin 4 register over one S3 cycle on 7.3.10, with an external
display connected and without ignore_wake:

  acpi_suspend_enter() entry:   0x00057c00  (nothing pending)
  acpi_suspend_enter() return:  0x30057c00  (interrupt and wake status set)

So the pin fires after the kernel has entered S3, and there is no event to
handle before that. In June I also saw the wakeup with the nvidia and
nouveau modules blocked.

With gpiolib_acpi.ignore_wake=AMDI0030:00@2,AMDI0030:00@4 the laptop stays
asleep.

Would DMI quirks be acceptable for the machines that use S3? If so, I can
send one for the 16ARX8.

One related problem: with ignore_wake set, pin 4 can lose its interrupt
enable bit over suspend on my laptop, and then HDMI hotplug is missed. I
sent a separate fix for that, "pinctrl: amd: Don't lose INTERRUPT_ENABLE
over suspend".

I have not tested the draft. I used an AI assistant (Claude) for the
tracing and to help write this mail.

Lenart
