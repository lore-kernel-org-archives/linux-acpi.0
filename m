Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891749;
	b=DGi+0Z4stPYwsUMdpcdfbu4ByS4+DFsALZZ4Fo/zY4Ig8P3Br59bkbcdzI7puOn5KRcf
	 NfDrNjuMf1e3JiDiRIUVNHNc8CBhbZjDVVwwM3x1nxmeuviyD3ggmN8o6BMTtcxgahL/P
	 voiiBNfjhAGwG2uaytQN/mtfCzM1WBiMVG8R6brsolClWMl/kffgE9YYSb2V01mWdnZrN
	 /hgvQpsVHAvj+HuZ3hwIkOa71bJfnZ06TviaX02p3I4NZNCmm0tfRudWoSuEVWbepO56V
	 VwOZcYRTC+nEYJFpuhMA9pOqWzxnFs/olFijmjucYs75RKwUnmKpewTGOnMAWiQVI7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PlpYT3Vl+HjAf52bKijdBL4LV0tQKsgc9k/BBlV7/UA=;
	b=e7TuW2nZD5dqJk6AJXtHXHfM3UMl8PtexUf8pzGBm8hzKHpJ13MBh0ZJOQVEqS1RBr9M
	 im5sEx8QsFI3/d0YdBN+eHVCpjjDEQxU2jjfqnJW1UbiPOy0ppCWJAqrDa2zPV/urL1+S
	 YX4/v/UBCmG4TLhOPGRBOmiLlVZqHCRxCwsDjM314sXzmfiLMY6gmkThPJfpq3RjFWyJ7
	 ER6LpP8GOIyr2oyTFKbajkMjmyrt1Br/AMbVoJGHdpv6uhBih2x9eljittHAoZt0FFjyE
	 mWb7yHF+lkjvurAv6iacExd+voxQA3hL3I7D5WkBjVdKFw2Rg2IH3LgI02lbP0zB42Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2pwdVWp;
	arc=none smtp.remote-ip=74.125.225.75
Received: from mail-wr2-f11.google.com (mail-wr2-f11.google.com [74.125.225.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B75C606A31F
	for <linux-acpi@vger.kernel.org>; Sat,  2 Jan 2027 12:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B75C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2pwdVWp
Received: by mail-wr2-f11.google.com with SMTP id ffacd0b85a97d-4ef70e93884so1575354f8f.1
        for <linux-acpi@vger.kernel.org>; Sat, 02 Jan 2027 04:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798891747; x=1799496547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PlpYT3Vl+HjAf52bKijdBL4LV0tQKsgc9k/BBlV7/UA=;
        b=n2pwdVWpp9s96zon5fEGD7Jqcxr7BxWLP3YoVjmHv4KL9sueuPuLZOmWceUjQwGgNG
         0M3rPoF3NGJpMZ2rmgwKOFU8C+kWHn9D0F5EML9EMuN+UaPIkq+lOUeX3V1+VdRBrYGP
         M3MeP65Ea/AXxF8/TUbxwVKTs/qPpFUNd6i0OPjvxAO1XszHfbGS4GChm5STpYaPItBv
         Odxf2Ybfoib30qJHGcjYd5FCSnrHNrJkGBOQ51hAaEqMUwRQHiYnxyv3oTKtbLPkDldD
         MsSntZWy+AJSLk2l+DYHpb+vE775p7o9LGoPi3Mo2xGg4gfYurn94beCBSiT6Au0AQla
         SRDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798891747; x=1799496547;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PlpYT3Vl+HjAf52bKijdBL4LV0tQKsgc9k/BBlV7/UA=;
        b=v7VlvmqHHe8LAYZ7Jv8FCIt6b/HWfY/se1UcaMMQlsnPwzo8IjAMow9cHM5xmqVhWh
         /hXWhOAMOg88ThfqLTTIZF9djDN/ts5tRIiVSfNdpRZp4y88TyCn9NZAR1KqutiI8wt/
         4CC+fGYSp8RvgCEFKvYt0DAZL/YWUlN8SngdeW185TWv+lhkPhGjIzUlNXRxUSPTHEnt
         3Lb9sqIkVb9DLbrPk4c5Hbnjo8AY9Mpr6umshsZiJoAG9cJMeHbIJC1SvX0OB6M5CriK
         UaB4hJfIodqdmJrQ/NBPzeE8KkKPJEsJAnbQG+vsQaGwwCEydVOzNwO0vDqtNuGHuGzL
         vSpw==
X-Forwarded-Encrypted: i=1; AL+hErEkB76zBIRJdBW+stObfCDp01/+z1cb2oEYjp34hdiuTxOr6i7/C75jAvkxjjdmCtz+wEeL8mr+Z3UF@vger.kernel.org
X-Gm-Message-State: AB4q+uG9g7Yr3c65+pjnvZKE2ijWf5mAe+EjGDZYxk+W2GKh47CilrpY
	lXk64czQqjDKag9fufenmpDhEZ9pbWw9tRg/n518/QiVUMN4R8oHeJgv
X-Gm-Gg: AZFdTZciC2lS+sLdn8NbeJrI9EuDyeQSKmnoel5MIapjZO+ikbKEQW73uW47pmx+Dzx
	Xi1TCgI6ao0BdPQK4iMJ3SWq+3PHzIyLvQ5IZAGQSiMjCM8snKB5xPvA3V5L6TJeDNvYamoBmui
	AFWdy9byoGM8HsouyNIVExSOwJE/0+Zeo8zTFD9XHbb32Fx1WuN+LpZikyUPiyvpfj3XIEOabRd
	aiOYR5czHjm+Kv+Y3q7IRnkJx7pi25CpzU+6QLwWllMm4+LXjETob3YEt60mNptGz15N6M/BGdI
	7Ll/j3gklKBcUs+vO38KAaC7HQ8oqA2A684eJTaN64eN1nx4WVHGc61rtHg592fMQVtNV7SQT/k
	1mOJvDGot5C4TKuB9JK/FrGf8wToPSM/I0jm5qts++S5ks8Rt8sS/iTG1ava9FpSYRF/Rgo1EP8
	RpSZG25QYbsuE+J+cfvGpUXClfZ3aEpFFn0TU4r5BYCOX8k+fsyiWEB2pO5NvwNzKV2LRpC1sgH
	q4D7/VG7uNxNO97TRa+/8iG7VGiloeXjf8Kb7tjIHAfL+Sjd9T/pKQKnBXYejTNHNDpcv2Ccqdq
	6+eyLBXdo+Pibf2Oe87qWSiVgshqxXGcAasPio4SLtztwGMmOCAcXttSSVjSWNUt0EHKv057Qa5
	HEuqY1JCFOYZz0IwYWxPJ0X4CM+c=
X-Received: by 2002:a05:6000:613:b0:4f1:5df0:3f2e with SMTP id ffacd0b85a97d-4f15df040b0mr30741082f8f.57.1798891747226;
        Sat, 02 Jan 2027 04:09:07 -0800 (PST)
Received: from DESKTOP-6M0DCTC.localdomain ([154.192.130.144])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm65672634f8f.15.2027.01.02.04.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:09:06 -0800 (PST)
From: Muhammad Abdullah Maaz <krnlbash@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Len Brown <lenb@kernel.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ACPI: APEI: EINJ: Set component_arr_count before filling the array
Date: Sat,  2 Jan 2027 17:08:14 +0500
Message-ID: <20270102120814.28206-1-krnlbash@gmail.com>
X-Mailer: git-send-email 2.53.0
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

component_arr[] is marked with __counted_by(component_arr_count),
but __einj_error_inject() fills the array before setting the
count. Until the loop finishes, the count still has the old
value copied from firmware memory.

With CONFIG_UBSAN_BOUNDS and a compiler that supports
counted_by (GCC 15.1+ or Clang 22.1+), an old count that is
too small makes valid writes get reported as out of bounds.

Set component_arr_count to max_nr_components before the loop.
This matches the size the buffer was allocated for. The final
count remains the same.

I wrote the fix, built it with GCC 15.3, GCC 16.2 and Clang
23.1.7, and tested it with a small userspace copy of the loop.
All three show the false reports without the fix and none with
it. I have not tested this on real hardware.

Claude, an AI assistant, found the problem and guided the work.

Fixes: b47610296d17 ("ACPI: APEI: EINJ: Enable EINJv2 error injections")
Signed-off-by: Muhammad Abdullah Maaz <krnlbash@gmail.com>
---
 drivers/acpi/apei/einj-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/acpi/apei/einj-core.c b/drivers/acpi/apei/einj-core.c
index 947f32812..d1c8c2a16 100644
--- a/drivers/acpi/apei/einj-core.c
+++ b/drivers/acpi/apei/einj-core.c
@@ -594,6 +594,7 @@ static int __einj_error_inject(u32 type, u32 flags, u64 param1, u64 param2,
 			v5param->memory_address_range = param2;
 
 			if (is_v2) {
+				v5param->einjv2_struct.component_arr_count = max_nr_components;
 				for (i = 0; i < max_nr_components; i++) {
 					if (is_end_of_list(syndrome_data[i].comp_id.acpi_id))
 						break;
-- 
2.53.0

