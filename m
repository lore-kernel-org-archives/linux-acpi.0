Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354456;
	b=iN8rStpplJGY02wVJPNG5KG97NEyFKVsSP/D3CGUPKGA5Xa1edfuxE4PRbA9W/w4194E
	 WtzfCCluLidv0nlkPvwjZx8Fxyjc6Gwg4PrB5STfz95Gu3LqG/mdMkY476pJSipLIEIQp
	 Ody53n44xRkISwrFEsxM/vJpKGKb8pc16rUK1W8XAe5TQB4staggLEbRUjbymbADszxfM
	 CcphBU/H2GOq3IAe5TajqZNYXXkYa4pnZFs9TzRPtKAUG4JapB0HtRZAaiSiYD0lzBj+F
	 77uRsvwrsReaRQGsFTX6p+2JQasQMsip92YEjIKaAvAodU7llPRiWx+HpSoUBQlrOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wUn6+g625OpQ1g4jXlmJZqIrn9g1HXHrjfhiMXWW+Q4=;
	b=WLI6NdmQBAMeZnyJtAd0ZTYECSEzwyC0hBYNtmwaAcMml/3Sy0KkBtxeMpEgFVqfXx+Z
	 tK2NYz9PqrJZChQhHD6v8483ZL3LRkIOnwTXMB4Xecw+wL1HugHh01UFcKtJfa5zdiGH9
	 0jGSJoCPR8IogIfz2LpjUn2C0Z6x2v8Y06PeBZdZDZAVheShVLwZXkCzhnKwNoMoDH/0j
	 pFhqACNPMvJMwtOZFX/ipqZ31uecmvgumfPQplhzGBb0JbfRzeCMvpymt/E5/X/WYPQ4M
	 MhK5slu2PgyqDUqsthyVkA0yCSAKMigtn+JBIIWQSumQ5KiIImE9EFG1bIwxPWQenGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FQ7JeYF1;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A567606A322
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 17:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A567606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FQ7JeYF1
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-47cfa971c9eso1366859fac.0
        for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 09:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797354455; x=1797959255; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wUn6+g625OpQ1g4jXlmJZqIrn9g1HXHrjfhiMXWW+Q4=;
        b=FQ7JeYF1F5R9wFLSBgBACVI6Gmmpe396xWze5BqtMFaiJvgMnm6PhD+p6r5njU+liT
         D1NyzDRUHHq2G7GQQkyMALo+3KKsi3VQ6NlLc2zQZ3v8CyD4qyj1FEFeuj8ZoDvVM2x3
         2PEpY6U2aiAJ/v4U6Y2NkhaRlzGRRmegII3xWYO5+ZNW7mIOGLQx8waV+JtxTXoJeA2P
         b7DwWGW6xlFxqaemlA9dBp6PBMakdYDyjUeosuphpTyFWQS+RGaSXXqsq/Wg+BMna9Ne
         1A6v/+gxrul5D1c9GL/ssxmnUQYqf3seIPJ9s5WcXsgazVn+Dzn4BYomNeQefVgCmeVf
         wgcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354455; x=1797959255;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wUn6+g625OpQ1g4jXlmJZqIrn9g1HXHrjfhiMXWW+Q4=;
        b=MBSecpwvWEWf8ZPhi2D3E9xfnBuMAc5sgZE8DnPUTDbMpnaC+Iotq033ul0Nr9Yyyo
         wPHgh3PEcNzTgoy+550tCTyok0wJ91EKKjrQRMMRY/90PsUBMRy18Uw65JP8iN5PCwfV
         2J2IOP/cG97OCn91kEP2Wp492H3TGfUIeS5FOOICD2y9S9hSTePjgxHaAM9RyrbE3M9o
         Iw1k1s+QfL+5k1Yls0dUbLI8uPWVoX24YdUSiXvlt87wkDZO/REcJF1aE9WK0BtMe8EP
         etpw/xF8B3ei0zeqCqhfby8INvBp3o5eqF+xKZefjt4Z4s+9xgfCFoHJ4hAqFVOqBMvc
         g5Eg==
X-Forwarded-Encrypted: i=1; AL+hErH4Porh9k2uFNyISvu4t0OS3TsWUjCsY/TgMoXJRJtE/+gvtX4CWF2otYHyxDG6eO31dRQsYBrGbB19@vger.kernel.org
X-Gm-Message-State: AB4q+uGgl9eWbZPQLT1Sgu47qJzh8222oW8M84CsH1fwZ3gRNKzle3Ut
	agnIn5zvCC61W2snSbKsprhHHkg1UFSwIIRFi9XFVUFKm6PXQoQmfALvKyA2SF5iYU9JuYi1Gfk
	elDInT/Ax+RRf4K3oO6vvQQ==
X-Received: from ioid3.prod.google.com ([2002:a05:6602:1843:b0:9c7:5697:9ad7])
 (user=asemjonovs job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1f13:b0:6dd:c600:ec2e with SMTP id 006d021491bc7-71dbada022emr2194507eaf.19.1797354455216;
 Tue, 15 Dec 2026 09:07:35 -0800 (PST)
Date: Tue, 15 Dec 2026 10:07:28 -0700
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215170731.1515649-1-asemjonovs@google.com>
Subject: [PATCH 0/3] ACPI: EC / cros_ec_lpc: Drain EC work on S0ix resume
From: Al Semjonovs <asemjonovs@google.com>
To: rafael@kernel.org, lenb@kernel.org, bleung@chromium.org, 
	tzungbi@kernel.org
Cc: groeck@chromium.org, linux-acpi@vger.kernel.org, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Al Semjonovs <asemjonovs@google.com>
Content-Type: text/plain; charset="UTF-8"

On x86 ChromeOS platforms, the ChromeOS EC masks LPC_HOST_EVENT_SCI
during S0ix and only restores it when cros_ec_lpc_complete() sends
HOST_SLEEP_EVENT_S0IX_RESUME at the end of dpm_complete(). Because
acpi_s2idle_restore() has already run earlier in the resume path, any
EC-backed ACPI wake events (such as _Q1D for tablet mode or _Q02 for
lid open) are dispatched asynchronously to ec_wq, ec_query_wq, and
kacpi_notify_wq with no subsequent flush before userspace is thawed.

As a result, userspace can read sysfs wakeup_source event counts before
the corresponding ACPI Notify() handler calls acpi_pm_wakeup_event(),
causing user-triggered wakes to be misclassified as dark resumes.

This series:
1. Adds and exports acpi_ec_drain_work() in drivers/acpi/ec.c to kick
   pending EC SCI detection and drain ec_wq/ec_query_wq until
   events_in_progress + queries_in_progress reaches zero.
2. Mirrors acpi_s2idle_restore() in cros_ec_lpc_complete() on
   non-firmware-assisted (!pm_suspend_via_firmware()) resume right after
   cros_ec_resume_complete() unmasks EC SCIs.
3. Adds KUnit tests (CONFIG_ACPI_EC_KUNIT_TEST) covering
   acpi_ec_drain_work() (3/3 passed under x86_64 QEMU).

Al Semjonovs (3):
  ACPI: EC: Add acpi_ec_drain_work() helper
  platform/chrome: cros_ec_lpc: Drain ACPI EC work on S0ix resume
  ACPI: EC: Add KUnit tests for acpi_ec_drain_work()

 drivers/acpi/Kconfig                  |  10 +++
 drivers/acpi/ec.c                     |  30 +++++++
 drivers/acpi/ec_test.c                | 116 ++++++++++++++++++++++++++
 drivers/platform/chrome/cros_ec_lpc.c |   6 ++
 include/linux/acpi.h                  |   2 +
 5 files changed, 164 insertions(+)
 create mode 100644 drivers/acpi/ec_test.c

-- 
2.56.1.987.g2ec0ab4260-goog

