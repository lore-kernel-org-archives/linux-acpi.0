Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354465;
	b=lpW7bG+zOWIRLXbnr8SexgeHnGvpyKbCcKN+WWn18eEThEKoZuVYuDAA8E9m29xDCHCk
	 IXugNfz7PvKyStxig/VLb5UKyQDye8aMgmnZIkRJ1zE3m1xGqw6YnWjEzz+RmBheBMmEX
	 kSfp/KMA0NwdPVY7JjUaaLZxIkA4ya8IB4DRMGxZ6WG+YLM9XrUW2M3DfQbdMJpGgkinW
	 OD4aMEmbxJtVpx8RKyMQrZvfVko1b+RAF6QduqF+95isUWjgPUNLX+CUrltt80Luz0Vtw
	 rE47qyXzRkCOidLg2VKg1x55pdNM+OOCuze24U8yjz3TNHxjjPGGJZYv4cAG7IOJ+Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=U1mTYeRgUIXH04iV1ICOwP9RAsqZPEkG7zbbAutmVbs=;
	b=J8alR8SlX7icNQISg7dwCIuqb+xy/RNG1uPp1bplKEFlucIn3foy7w8ZxL4o3ZoHHeaw
	 FssGGzdQ/6e8Z/AUBRagyr6bl6FzNnk8OarbrU0RKFhYx/QNEGg8eiXWJzDiMMGBRI6pR
	 TBHxM6fIrw102KsGaVRZNvpsLCiUQVkzJiIHPLDkWJ7/1i3wJcGhYXYqd33NHKWxoLdCC
	 cYjkV6ceOKbqiZL/sALX5+9Y+11QAUt2gcIp33B6XxEbXpNtaTcV37TBUqJUBq3udgGsP
	 GM9s0bU4V1/EU2j8sb5GSYVf5pWyY73rVkIvqW1oxTzluUKW6fcQ62wYi0zB7gYapvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PkvPrXim;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E729B606A326
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 17:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E729B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PkvPrXim
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4f8281066c4so883678b6e.2
        for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 09:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797354463; x=1797959263; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U1mTYeRgUIXH04iV1ICOwP9RAsqZPEkG7zbbAutmVbs=;
        b=PkvPrXimb/CYkZxDEBCBQ4JjMmWYPXZT5P4BUyHVxhPI0SDgR8ouJa4EoHYXBX4z9R
         s9IV4Fc69w6bdXyGylBFFeBNWOoSKOtAhNRK3QPOaVE0qntiRy+8n+YtNOdgQ4a84ifT
         NLToHb8zZYC5FGMrjRkfZELWw6UcYIHwZgUvz4UMLmn9lnUrE1/UzSBNoco0fJvAahYE
         sdNHri+BQ0MwuAU+R+aY8stXq9qvEJGtt4F6cRy3u09yqI8u5THtlFqTNlg/KPdRNwt5
         Rm1KvYnNT9cl1MsmAaWlUKSNyFy2OSIT1JS7Gh8hnnflYN2tEwG7MLvQUbII1OTNTsU/
         SiTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354463; x=1797959263;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U1mTYeRgUIXH04iV1ICOwP9RAsqZPEkG7zbbAutmVbs=;
        b=1HDKdvrKSuFmPj7DNiVEo0bMPqcXYF/BEwCUpRQay8mCyhYt9Gils+tpa578IuA2P0
         yb5AGDm4RylZtBgqnrVNA8SMZZOmqROUUKZ2zjywD1053+iRXmaLV36o5M6cTqUQg6v2
         zNwmh6Q197z1qhsBZETBZCYWecVSRLcjOZxPIy6df2/uaz+g0Ev+34CNxKguR7ULIuix
         TGfSt/SEqFO3G9oLerjz//0pNM+9LnTfm/q8crsPjVp7mL/y/P8K8dT1J6XTYRDqLqFV
         HPpJ59McWsNyYun+b1e/GrugPmuug/LTGDX+P5gH1iA0G5cHgtlDTRBjidBLPTiZyJas
         sFkA==
X-Forwarded-Encrypted: i=1; AL+hErE+uRSkljiIki5Ue/GWNwYxVF8eCuuMtEKgZ1HwTmyyqvGO4Cc153fmOwkHTXECpwhRCS0bIQU44l25@vger.kernel.org
X-Gm-Message-State: AB4q+uG7QKP8neFjxLKKeJNX8k/27duGLOm6nfaASurKdK8aErfXDTQt
	IK8Vs1mbW+j3MoAtobASGDmH7O9oyWq6AJHvtIoyD16cUG2euNOs3tT+R/FrA2faqLg0tz1av0d
	fiuccc60j3JWCKdbnvutq7g==
X-Received: from iohk18-n2.prod.google.com ([2002:a05:6602:a612:20b0:9eb:4f60:764b])
 (user=asemjonovs job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2087:b0:71b:815c:f8c2 with SMTP id 006d021491bc7-71c625060cemr8850596eaf.89.1797354462673;
 Tue, 15 Dec 2026 09:07:42 -0800 (PST)
Date: Tue, 15 Dec 2026 10:07:30 -0700
In-Reply-To: <20261215170731.1515649-1-asemjonovs@google.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215170731.1515649-1-asemjonovs@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215170731.1515649-3-asemjonovs@google.com>
Subject: [PATCH 2/3] platform/chrome: cros_ec_lpc: Drain ACPI EC work on S0ix resume
From: Al Semjonovs <asemjonovs@google.com>
To: rafael@kernel.org, lenb@kernel.org, bleung@chromium.org, 
	tzungbi@kernel.org
Cc: groeck@chromium.org, linux-acpi@vger.kernel.org, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Al Semjonovs <asemjonovs@google.com>
Content-Type: text/plain; charset="UTF-8"

On x86 ChromeOS platforms, the EC masks LPC_HOST_EVENT_SCI during S0ix
and only restores it when cros_ec_lpc_complete() sends
HOST_SLEEP_EVENT_S0IX_RESUME at the end of dpm_complete(). Because
acpi_s2idle_restore() has already run earlier in the resume path, any
EC-backed ACPI wake events (such as _Q1D for tablet mode or _Q02 for lid
open) are dispatched asynchronously to ec_wq/ec_query_wq/kacpi_notify_wq
with no subsequent flush before userspace is thawed.

As a result, userspace powerd can read sysfs wakeup_source event counts
before the corresponding ACPI Notify() handler calls
acpi_pm_wakeup_event(), misclassifying user-triggered wakes as dark
resumes.

Mirror acpi_s2idle_restore() in cros_ec_lpc_complete() on non-firmware-
assisted (!pm_suspend_via_firmware()) resume immediately after
cros_ec_resume_complete() unmasks EC SCIs.

Signed-off-by: Al Semjonovs <asemjonovs@google.com>
---
 drivers/platform/chrome/cros_ec_lpc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/chrome/cros_ec_lpc.c b/drivers/platform/chrome/cros_ec_lpc.c
index c784119ab5dc0..73649069edc0f 100644
--- a/drivers/platform/chrome/cros_ec_lpc.c
+++ b/drivers/platform/chrome/cros_ec_lpc.c
@@ -744,7 +744,13 @@ static int cros_ec_lpc_prepare(struct device *dev)
 static void cros_ec_lpc_complete(struct device *dev)
 {
 	struct cros_ec_device *ec_dev = dev_get_drvdata(dev);
+
 	cros_ec_resume_complete(ec_dev);
+	if (!pm_suspend_via_firmware()) {
+		acpi_os_wait_events_complete();
+		acpi_ec_drain_work();
+		acpi_os_wait_events_complete();
+	}
 }
 
 static int cros_ec_lpc_suspend_late(struct device *dev)
-- 
2.56.1.987.g2ec0ab4260-goog

