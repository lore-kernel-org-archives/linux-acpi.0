Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645735;
	b=ubrILKeg0AKbfE6qllC6niIZD26d/IUY9lk//GO1rqrSI8DDmLg1GLOosMlF/wWdnrq4
	 yxa0hf8fx6HL20RxZVdYuVO81pyKIh7+j6FNtEYVXLyaArhATpV0fPtMuWjeKYxntLg3l
	 NY49ADZQya0w1D99veo4u0bqHtOMrp4o4h3v6f5c5MZm/e3LsGSa5bJczo98MAuvuHHh7
	 ugUGRb/SzUNI1osprT3BCrovJWi8O9CV7cNovssbdVPM25YVY7ri676lz9phffhps01Ab
	 G+udzBrcwq0VnicUA61kR+zsRMWTSF8JJL2MkBaOnbErmwXyDSeYnGNayH9yQ5SV5rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gUr1VVtlb7eTYLM6dq/olUAmTmd7ls24GYDyEg2wlrA=;
	b=t8zzaCRZEPI6TDJbCAuccnLZNswIeQYYUEiahyfnaTcIGF0jRMlBwVKb09pzpZ//iyQs
	 xZ6Qata4m2PCbb0sOeZcqRfN8DROFEGwfQZMWQyF+XpKQ3emHOeKKfwibtIzNZnekAyUQ
	 azxEBnqYfwTWkjp5ZRl+C9qzwhvAz5hQ+GcM9kJ6Ghq+9zOG0brPhQ7Xo3IUw7GJhjf0P
	 cxoczUln9MC3RDcV58JrbGjTzHjsmI5Zixi3fNzX4J9wJKoGfE6mGmRPyoSPOnb/DUmuL
	 I0FabKV4x1usq5lvFVeFyr9P9ltrh/afLOyJ+WGT/PZMoaXm5OuSsXEToZSQ6K6Pw8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz3ejpaL;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D368606A31F
	for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 15:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D368606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz3ejpaL
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso3896421a12.1
        for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 07:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645735; x=1799250535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gUr1VVtlb7eTYLM6dq/olUAmTmd7ls24GYDyEg2wlrA=;
        b=iz3ejpaL9PUj3XOfjY0L+JBUSc6BF/sNNQm31KWLATE4hVa4n4T6hjmZovtM2UWZKv
         7ksB86qV88UHH0CBgLlv2hJ+WLsTabDZQsJZWFSLRZ99p0Mll4q3D1WTTuVBhYtcFgoE
         vPU2RqceYXzYgcWmBJXfcMPRgM3bxVfJFwgAY8MvTOk0LOu/brXVX7hHsL4gue1xyfoG
         jd3UwjJ6HZxsgA/SAfnuXQqvW+qx+mLDneJWOy9aBn3WA6Knhj3C796b178iiacpxtWI
         PX0qMVeogrW7DW9d8kwmbi76B20bN6AQ487aNjLb9gPRM35/dbhK+rOO9q2+k9tplfwl
         ofGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645735; x=1799250535;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gUr1VVtlb7eTYLM6dq/olUAmTmd7ls24GYDyEg2wlrA=;
        b=nLUhVhgkOwM/77LZjlkC/InyGi83c4J3/GTYTObLcem1gW/4o9e68ulEsdKAfaJCKt
         KrVUi9ZpWl3YaDpuht1ruFLylRvla/+R0lqpYMuWAUZIEkMf4V+m79aNkBj+DFynXeKZ
         x8Mmmq3/yhK2osO69qTpDtDcbclbum3TfSwBlO7KuBhTE7ityFs9gpV6+GwcWF5TVW0+
         Q0y8Mv2lwqLgvXSUX8n1nBQmJUJHwQtEdhXJc3PMGRdrcn6F8Y0CobYwZWBD2g67X8wl
         kBF9cEjBd/TNQpvqswcypmTY0pNMEq/JMrGaAJe2VkKK1cpo0UAwXg48+RIeYoszm9A0
         8++Q==
X-Forwarded-Encrypted: i=1; AL+hErHuiYE7rUKj8IJ8NroCn1l/w1vgSvayIuM/jy/C7XM+iB99o4fob35M9Ou61T2UWKmo3aa4lPc9IQ6P@vger.kernel.org
X-Gm-Message-State: AB4q+uHAxjwl6sS3RIIQgdXLaHdtE+EqzzV1ilomKA+MAjSQ5lFuSEzB
	PMCTPy1agSDKbrM2wwsC63VWMtNKiZpeilq6RyKpf+RUaapMSdr777akS6vl5RIPY6o=
X-Gm-Gg: AZFdTZc+z45UymvjFbb+9+Neeado9u9SrpNe7zBkTDytZs8VOP8WYQljGdAu1NTFT6T
	cgtfRXGFLknEifrZilaqV+GRT9Fan4fXO74OneHE8ymSUd5HbnngRvVGpkpTVKWi7hIkxoBltZZ
	QbnF0IkUx6ndjHi2Y0AYnKAOYwm2sN+wwhnS6geHPHkLKISLTkXE0L9lO7ehRU3+kgMnw+2iDgf
	UCWGJsMz/pZSA2exIVgjllO/wawWhYNbXFEkz1CmbFIRVnDOoU4+ASy4U2RbrHVGaxaldLpmf2J
	scWmgrDiX1o/NC5+xhaBX87B4pE2+lOsCGHhxhg6Hzh5+TJlPgOtfGyX0yq6jVqQHeHk6cdb45v
	hiQxDxeYsX8WlMBgxABZrbxNAZCVSA9jcJdYMeoDanTn6ajZ2Os/I/IUzfKUeuEeqgxgzHmcSPx
	SfeCZAHT52eT6KWjL5+Sfzr2oWjtRFITc0MayLHdz2xrqEgYBsUtfmQGXYuvTLd9qZD0suc3tTg
	YSPs3SrpHljbUARwVhfVmE1f1h+XaO912Tc+zAQnOQMz+3oelgX0blhVPE0G78E6JnWDUTpFSoF
	zRJna5ukpFVdrj1ZhuqLNKqxcF7br9DMMSJFvHbsRDDlh0rk5QcO89c=
X-Received: by 2002:a05:6300:2752:20b0:445:eb52:9f09 with SMTP id adf61e73a8af0-445eb52a398mr57131637.33.1798645734601;
        Wed, 30 Dec 2026 07:48:54 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm3994335a12.16.2026.12.30.07.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:48:54 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org
Subject: [PATCH] ACPI: processor: perflib: Take performance_mutex for _PPC changes
Date: Wed, 30 Dec 2026 23:48:49 +0800
Message-Id: <20261230154849.620955-1-ginger.jzllee@gmail.com>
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

acpi_processor_ppc_has_changed() checks pr->performance without a lock
and then it uses pr->performance again:

CPU0 								CPU1
  acpi_processor_ppc_has_changed()  acpi_processor_unregister_performance()
  check pr->performance
                                      mutex_lock(&performance_mutex);
                                  	  kfree(pr->performance->states);
                                      pr->performance = NULL
									  mutex_unlock(&performance_mutex);
	acpi_processor_get_platform_limit(pr)
    if (ppc >= pr->performance->state_count)
		-> NULL pointer dereference

Hold the performance_mutex, which acpi_processor_unregister_performance()
takes, for acpi_processor_ppc_has_changed(). cpufreq_update_limits() stays
outside, because cpufreq calls the driver with its own locks held. The
other callers of acpi_processor_get_platform_limit() either hold the mutex
already or run under the init functions.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The
bug was examined through source-code inspection.

Fixes: ba1edb9a5125 ("ACPI: processor_perflib: Do not send _PPC change notification if not ready")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/acpi/processor_perflib.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/processor_perflib.c b/drivers/acpi/processor_perflib.c
--- a/drivers/acpi/processor_perflib.c
+++ b/drivers/acpi/processor_perflib.c
@@ -48,6 +48,9 @@ MODULE_PARM_DESC(ignore_ppc, "If the frequency of your machine gets wrongly" \

 static bool acpi_processor_ppc_in_use;

+/* Protects pr->performance */
+static DEFINE_MUTEX(performance_mutex);
+
 static int acpi_processor_get_platform_limit(struct acpi_processor *pr)
 {
 	acpi_status status = 0;
@@ -124,7 +127,9 @@ void acpi_processor_ppc_has_changed(struct acpi_processor *pr, int event_flag)
 {
 	int ret;

+	mutex_lock(&performance_mutex);
 	if (ignore_ppc || !pr->performance) {
+		mutex_unlock(&performance_mutex);
 		/*
 		 * Only when it is notification event, the _OST object
 		 * will be evaluated. Otherwise it is skipped.
@@ -135,6 +140,7 @@ void acpi_processor_ppc_has_changed(struct acpi_processor *pr, int event_flag)
 	}

 	ret = acpi_processor_get_platform_limit(pr);
+	mutex_unlock(&performance_mutex);
 	/*
 	 * Only when it is notification event, the _OST object
 	 * will be evaluated. Otherwise it is skipped.
@@ -221,8 +227,6 @@ void acpi_processor_ppc_exit(struct cpufreq_policy *policy)

 #ifdef CONFIG_X86

-static DEFINE_MUTEX(performance_mutex);
-
 static int acpi_processor_get_performance_control(struct acpi_processor *pr)
 {
 	int result = 0;
--
2.46.0
