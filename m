Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085259;
	b=G0kVf0o3whD9UwKvb1RFXjvEOswsAvCVza27t8kEzTho9OJege9g/S1K0JQd+zxLDG33
	 O79NpqbsVTmN3H5CNmC9n9MZrRJIKojo6QhUHa1+2LHo62Ne55uZrxk7hcxJEykz80SrH
	 rQ67tp/36D4//E24TmS7EpH484AgfzTsPP4zBJgtuYU6Z9xLr4xbASMjFpZojuyDZeQQl
	 CrWtrZIi9Bpu66SDyvRGpv4kmxaJO998UKKD6Zrm04ohGddDZOQnnFcn0fw8U/K/rk8fJ
	 Zn81rUCozIEx4eMrDJ3P+mNjU2wxqV4+0bh9drVhXtLldC+tM1YNztE3jwPcTQv42uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/xcmEr9Hs5CfXmzRMy3rnmKplbWS92rHdhPpj1/4pbk=;
	b=tKqwi7+jiYsETfVfL5kjMJzbniT3ou0B/Tmw0kd9HHZxIDy/8+jNAY5O/okagrOnaEdb
	 18qnG3v3z1zCRxV5rJtyM/vGpdF3JZemUs5QQ4irmk3OPwO+CzuP2BDmYvFc+yCGBXzzG
	 CF6SmTGu7oey2PrR0b6KqlwKTVEuogzLptRbC/q77blKnICDXZMV8aXpeDkIMeK4QLZy4
	 jWbItLmhU5yvcNEpjTGPG6+lioFk7zXJNIEXroWk8GJAmeOp1pXpKNfjYxh9iLpXEhau0
	 7WS1W9uC7OEAKkL+cEGlZ58uvHlgGsAllBO1ldGkUEBsf66LJ0MUJzNoLU2vPHrQbjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=usp.br;
	spf=pass smtp.mailfrom=usp.br;
	dkim=pass header.d=usp.br header.i=@usp.br header.a=rsa-sha256 header.s=usp-google header.b=XIVvyNGr;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63127606A31D
	for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 14:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63127606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=usp.br
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=usp.br
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=usp.br header.i=@usp.br header.a=rsa-sha256 header.s=usp-google header.b=XIVvyNGr
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so2581240c88.0
        for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 06:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=usp.br; s=usp-google; t=1797085256; x=1797690056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/xcmEr9Hs5CfXmzRMy3rnmKplbWS92rHdhPpj1/4pbk=;
        b=XIVvyNGrQ0YrPfLaADyw6481DiB28R3DCnYlUa69h8W0I/EIcfWUyzmV52OTAyZCHc
         OguG1F32BX4n+zxMlRiEWuKynRYx+jtmGvyuW3UO7YaLcTXOqhwEYT59QbPpYzD52wVA
         vE9mXouTirC+R1O4iscZLmJT/5+VopFsSJOuUJ5IW6KugjJPEWsPz9f7/20CInOZ66gI
         Np9BfU1bKA0dAG+gwCZZMue74L+vcsNoz8Yvi++xy9lIPIKoBbZ2pZ7vjzq2CUvZlsT5
         DkX5SOzX2j9bTMbieMtO/0vrV2s0q2b9lQFPGw7lnzlcd4YkT6kgPFJxFRDc699p0OwQ
         C/Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797085256; x=1797690056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/xcmEr9Hs5CfXmzRMy3rnmKplbWS92rHdhPpj1/4pbk=;
        b=y8/RoEuTC5weQQgpgElWR1OOAguCPBDM7mL4ZwZaxyYUMKkU19ReRfZCPjy+JpZekA
         IJqxIFBLZqAUA4HczVTNg40NRYP6x2gl5k9QxGp9uXhxXOObKsXIxzksqd/uKB1U+QqN
         2d/FxA1/mDWypAtvtmuGoERqI19bgXOneVPKle2+/6Ckw2djH5VZnzSXCIIr6Io2l5I8
         Z/yqrIlBbn4NMRoAzcuijZ2ndxqj9rQ6VdAoGeeXdL3VZCD23pLcKmK5wi/vcCUtQYHI
         Esy7XeF38tu1OoI85WZp3g48b3gLAlrEOjGtnOAyoH6wwdueOtbQ6D3IP5/PoT64SjRW
         7HfA==
X-Forwarded-Encrypted: i=1; AL+hErFH6ONNJWaRXIwWMUd/eJCw/0cL3bvwk60n8VXyrK6CeKrnLvgDYmz4OByembjMqYrfURpc19TZVGQl@vger.kernel.org
X-Gm-Message-State: AB4q+uE9stOyAjVj2VxcEzMRkN64HAowA7xvy9DFFBbt3gPhgaypEgXM
	iNxn9PMmxCNWu6+0nTp8oIIEHv985lPddum5jB7nMco7qzwV4gtBMyUUEACDc2xjN2I=
X-Gm-Gg: AZFdTZfAn4kuRPtqXvJrHnuBcI8gGm74kn5OoTN86JxzUIeq4xVZ1VW8y/S1edBilsT
	O+O2eCenhN5EclLwmhhX3p6HuEyuRvS/hBs12uUZGKYz490Vh5Zyfeth1vS/3ULxh0p0WacE3Ru
	M5Xgp6h0NQM/QTqgdfwUfa/crPBlJbe6Jq7WhWGsOQk5X3fiwb3xr9wFYGmGenhe/4SjEBy8GFd
	SJDJ9TqItBiFVBtPXaOCqB8IDWAzFSSxoiNGiXXiPy2aTyYL1p9zfty8qvK8yIDURaCOiBgB1Cs
	3ZtlcYdRAKQ7F3kFyJrdmG3kl9gMRaWoqXC5JqTsAFHs2KUGaFcR1VXcl6lTer8/QLmn0YaS7q/
	C9tUDDTsqilIG86ekXVWNXw1pVqC0icdXenm8JmA7P6Pjs73XvqiIwZZVAu/OdfrmILxXzD6PGd
	fHJMJD2kUuCc8W1jRTIoMWkfn2oz31b/9ld2LeiXFbPl+54KXvSZuUprLq7gVo2AthYXTc0X8Ki
	6Xk7rmmouu0eG04DgqRjA71uhhBBP0fUqMr/VKJLoSKFqUKoxho1xLWdvyuZPJ+IjFUWMKNIiVL
	U0FqxP+/TXyJ65j+LzZAOW3G20+VxITICe4e1E0uxdg2UyYgWLVW5asnq85Ev+P2bzLdl7qzyx3
	+Zu1eiR1icsUZCSoxBukdBZcaWJkYbXdFKwKi90uege8e/Q==
X-Received: by 2002:a05:7301:9c95:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-389fc9245eamr1024124eec.12.1797085256166;
        Sat, 12 Dec 2026 06:20:56 -0800 (PST)
Received: from gabrielsWorkstationLinux.vpn.internal (189-46-101-204.dsl.telesp.net.br. [189.46.101.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm8499609eec.0.2026.12.12.06.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:20:55 -0800 (PST)
From: Gabriel Monteiro de Souza <gabrieldesouza@usp.br>
To: rafael@kernel.org,
	lenb@kernel.org
Cc: Gabriel Monteiro de Souza <gabrieldesouza@usp.br>,
	stable@vger.kernel.org,
	linux-acpi@vger.kernel.org
Subject: [PATCH] ACPI: EC: Honor DSDT GPE on Lenovo Ice Lake (*IIL*) laptops
Date: Sat, 12 Dec 2026 11:20:45 -0300
Message-ID: <20261212142050.1157446-1-gabrieldesouza@usp.br>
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

Lenovo Intel Ice Lake laptops built on the LNVNB161216 board ship a
broken ECDT. It lists GPE 0x6e for a non-existent \_SB.PCI0.LPCB.H_EC
device, while the real EC device (EC0) in the DSDT uses GPE 0x43.
Because Linux prefers the ECDT GPE by default, interrupts on GPE 0x43
are never acknowledged. That triggers a level-triggered SCI storm
(SCI_NOT) until IRQ 9 gets disabled. Once IRQ 9 is disabled, brightness
keys, lid detection, and AC adapter events stop working.

The current ec_honor_dsdt_gpe quirk only matches "Lenovo Yoga
S740-14IIL", so other affected Ice Lake models still fail with IRQ 9
disabled. The Bugzilla thread has reports for the IdeaPad S145-15IIL
(82DJ), V15-IIL (82C5), and IdeaPad 3 15IIL05 (81WE).

Replace the Yoga S740-14IIL entry with a match on LENOVO and the
"IIL" substring in DMI_PRODUCT_VERSION. This uses the same "IIL"
product_version match already in arch/x86/pci/acpi.c, so each
Ice Lake SKU does not need its own entry.

Tested on a Lenovo IdeaPad S145-15IIL (82DJ), which only works once
matched by this generalized rule. IRQ 9 stays active and EC events work
with no extra kernel parameters.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=207749
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Monteiro de Souza <gabrieldesouza@usp.br>
---
 drivers/acpi/ec.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
index b896a77d9f..aa86c686f2 100644
--- a/drivers/acpi/ec.c
+++ b/drivers/acpi/ec.c
@@ -2009,12 +2009,13 @@ static const struct dmi_system_id ec_dmi_table[] __initconst = {
 	},
 	{
 		/*
-		 * Lenovo Yoga S740-14IIL
+		 * Lenovo Intel Ice Lake (*IIL*) laptops with broken ECDT GPE
+		 * https://bugzilla.kernel.org/show_bug.cgi?id=207749
 		 */
 		.callback = ec_honor_dsdt_gpe,
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
-			DMI_MATCH(DMI_PRODUCT_VERSION, "Lenovo Yoga S740-14IIL"),
+			DMI_MATCH(DMI_PRODUCT_VERSION, "IIL"),
 		},
 	},
 	{
-- 
2.56.1

