Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633019;
	b=kvkRTpR7nbJKGmEXyT36TO4nr2YFvBmNd0mI/1j+2e+kYsWOkafKzTjiXe5buCVVsDEk
	 oKjkiThwQ7BZrfbOfFJk4UTHaEwG9ZkU0C0H9sYBwKhaHxDGFW2qQ402BXMdbsSBkfI1G
	 zuwOCCnzjY2NokJyx/t2uHzjeXEYEdj9hy1uS/ZZi9ObiFACWn4ewBI0AagNvp4jfyE4I
	 5SKkEp9u6SMKjZmvy4/+nL/mpMkX5JoSfFba87E5Yaaag9UnIkRLTp7CEjlX4SPOEO41v
	 un/9PhhZ1cHJnDjjWDY0WrI7+l0gJnuJtoTW3x6TMt7DXyn0WIlcl07uhtIHxYoOSCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633019;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=ItNaHULiCFOKg/dAuwGoBrBrwKIqyJ2BZ8me4Neh1/8=;
	b=QJMh1sK+oMjkmsZOpfOxtwWaiFS1L6ovW50v988Rd51IYYVpej/WjvUl+Q6ncVOvaaK3
	 PKwYC32Zy6tZV7Y9aruEXPRxJo4zGobHTyR5xRqxEU7H6pA53P6ABuxVU++xhr5AXlFiN
	 5odfRdPfo6OvnGjqUC8WaXKZdbNzO0lrMCtD0j0JXL6uKw4477cLF86NWmCz/X9iHbPb4
	 VpIZbo1KuuD9bAbOFiG/A/DJat9MohhoRPClXO7BsLPD+LrSCrfFPNYJr/jozm+DabFGi
	 UEgVPoM7o5VfPWtGvoiGT8Cv4wtEqPHZpKRmYhB4Fg5dijD3h8UWkm2G84JFcTkBEmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=CTdsNdyY;
	arc=none smtp.remote-ip=57.103.78.188
Received: from outbound.st.icloud.com (st-2004l-snip4-7.eps.apple.com [57.103.78.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1587E606A31F
	for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 12:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1587E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=CTdsNdyY
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-6 (Postfix) with ESMTPS id 8D38018005DE;
	Wed, 30 Dec 2026 12:16:54 +0000 (UTC)
X-ICL-RepId: 01a2c6e1-c4b9-7557-8db1-a0e4f55fc852
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798633017; x=1830169017; bh=ItNaHULiCFOKg/dAuwGoBrBrwKIqyJ2BZ8me4Neh1/8=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=CTdsNdyYFbLwx8S09Y5Xy1m3mLCEF5tv4lcwKKKvQITuzjrI0i4WLkAlOqLa9KadADBg0Pt5zKecie1111r1m7jQ5euYbptRraHH3Bw3CLMbkyXHSZ11jpncJuZq+OnUvNYpDIu4Q6dHGJx2WVhkbYqfqM7hpGcL88BHubqb6e/Pec9mPsdktYhuyjFqGrdTaJeWlawuyQ2K0fX0kGIUxCynx1T2akLmGpQpDVYBchxxmituXSb11BdXzBoDwHH6Q6PfbS1dvioHd1YhoFzwpl5a2nOMlm95Z1OTyRMel+7a0aSSK+5TgqIkxTww6biNWyDXFRuwAx67u7K5nlTSoQ==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-6 (Postfix) with ESMTPSA id 60C8518005D8;
	Wed, 30 Dec 2026 12:16:51 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ACPICA: Allow zero-length CreateField
Date: Wed, 30 Dec 2026 17:46:38 +0530
Message-ID: <20261230121638.3392-1-me@ciderboi.xyz>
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
X-Proofpoint-ORIG-GUID: -p56VMSufY-bmgGJ72L1QiAL8gOXJ83k
X-Proofpoint-GUID: -p56VMSufY-bmgGJ72L1QiAL8gOXJ83k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0NiBTYWx0ZWRfX0Kqv2/1NRI27
 /mfGyfDjQcwK5dntO4apZ6qtbRYhzn1gm0G63O+RjRB8kF5YM045bHmWwwN6ZYM+JDPhMPvRONQ
 wKp4kJ7fl26TTXdysh1lN2AkLvhJ7cg=
X-Authority-Info-Out: v=2.4 cv=WdqZ+EhX c=1 sm=1 tr=0 ts=6b34f637
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=EmTZQha9bAnfYDchpHGQ:22 a=SUtkaYZUAAAA:8 a=UWEga-6RTN2Z_O-VgDgA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0NiBTYWx0ZWRfX1IyVom0cmWjM
 /GdR+6+nxSE3NZhRpTxnIlwHGevK87+EZX1o4ZaATepDttl8Fh7eJQrjBPd1u/4ywvXGdxs8vDV
 R6Q+7APz/CK1oi46vihLsqPJJolHvSnMTbKIq4HiILeGLY8qWlsbMTWe2BKJXdZayvI2LL4jsx+
 B44pDvRAcMbpYl3WMklk3gLwFCLLOhjJBlrdHIKSlo6QtRg/v3oHDlj4+2Cf5jQl7maUUIRdpfu
 Ihu+FaxpDzSNSacNhw35AdMcRk3FDtuU/H+8bzGPxaPXiorjqcUowz1rXFFxxxkNFFt9UEYQaqf
 337febPD1S3v8tlVAWlSTgD8Rp0EIyHfcDUYrkdsK1rh1wjPuPJfXU1cAYMqEw=
X-JNJ: AAAAAAAB7AtUhPGCDGfUqzuUhfvuse3RSVl66P2gGHBht+jH+M4Py4KWjXXbM9de1GTb8R
 C7f+l8nRXKvIIkpPj9kbU5DZxTCT7oe4YFWUUF13lsJ+PNTFq7SO3tK1/kti6WOU9NkEev
 f7qIQ+4Q2NKuyWjrLUC8Ti92nb257J4ABeG3rnCf5dOV8WiP4zxxN09oCrxTs2zUc8s1rX
 /3kPcZyVh/9N/nWzYW7uUPDTOoE/jyv4j92ujX4XA7gg1EAkOe8oL6awH9Vg6Dy8eLW5zs
 iE2rNxkiCvjFpXrtXVjH+A56tOujQm9KzDB5xvSbzLKiZfUQwukAjgfP+qMXjALRI1kkB1
 E5DOY3/Mmu5dfLj+PKfgxi9ndzBrQ2za7BOjslmIfmm8xMpFBLXHgf1gJhmovZqfonSgAH
 sBiqL+92NpbLd9JaKTNStKw+ZjFKEz8DNmnOEys/1nrFbOUarLZsc9MknU7MxppUvtgq7i
 drANqjrkS7MI44VMNGfJBdBAr8V6JwK0SQuQpuOUV9JfmauQovALyUPBECAWmSSKaRAawL
 1APFT/z2a4KG5mJ0+EwU0rOFXMli/1ORdYHJJwoPxemMJ08FlQP/zzAM7KsWXHphKndwnp
 gdBp89Og956ZszER0IhUcVwicvsELJtWNDcNZGHzhJLMckSf6/nDeqQWfCqYgobxhIVuVY
 q48jLuqN64wMdhjWUyhLiVPDofNf5TibhXu00PMclS1UppY/iWoOtBdSk4an7mVFzuyXWr
 1HaGw6Iw1JdUVRCU0vq9lEfR3i3dhVHow0OWKdhwXsXyIagYYlUARpINxoZfeXay/IjU61
 3UqmSbpGxB9MWVxn03WOXGVc+L1udunYHuRz85AFEelsCQ/VhHo/DPX/DeOw/CTanoziut
 tFExKEhelJ0KuC8nUb/ohYUqR8hv281pai4g3Uq7REJryd5cKqc/JWEjphM0ilvqueaHrt
 VkHkYLIwHHjpJF1rXk/5g3+I7lXhvTnqL41675JJA9W9OHDI5dGmzb0cjsW3tyeJ0euf8A
 Wu9+y/6fewuOK/9bhX7APxm6ShmX3Sagkt0RNYMkNNLKAgUo5J1ztGq8LX3YHtl4vbQoZ5
 yDXNhDKV26HGMB+EoKlqwOCeDdZqaLbNEZp37p0DRrzsCLF6/+wpdj9mlJ9bJ715iwC5hL
 i0KTso3jVZ5kSSOLz0Bemtrz6FFboEG/Jid/cgm/FIJBC4whJVganlYXEOAqfpYPLr9Z3g
 aMUCTAInmJ5ziOuIapI=

The ACPI specification requires a non-zero bit count for CreateField,
but the Windows AML interpreter accepts zero-length fields and firmware
relies on this to encode empty optional fields. The HP OmniBook X Flip
14-fm0 (8D9F, BIOS F.30) WMI method WQBC creates variable-length fields
from firmware response lengths; unused enum slots make CreateField
length zero, and ACPICA returns AE_AML_OPERAND_VALUE and aborts the
method before hp-bioscfg can read any BIOS settings.

Accept zero-length CreateField as a zero-length buffer field: reads
return a zero-length buffer and writes are ignored, matching Windows.

Tested with acpiexec that a zero-length field reads back as an empty
buffer, converts to an empty string, and ignores writes.

Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/acpi/acpica/dsopcode.c | 18 ++++++++----------
 drivers/acpi/acpica/exfldio.c  | 10 ++++++++++
 2 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/acpi/acpica/dsopcode.c b/drivers/acpi/acpica/dsopcode.c
index fa13086..1e6ad94 100644
--- a/drivers/acpi/acpica/dsopcode.c
+++ b/drivers/acpi/acpica/dsopcode.c
@@ -121,20 +121,18 @@ acpi_ds_init_buffer_field(u16 aml_opcode,
 	switch (aml_opcode) {
 	case AML_CREATE_FIELD_OP:
 
-		/* Offset is in bits, count is in bits */
+		/*
+		 * Offset is in bits, count is in bits.
+		 *
+		 * Although the ACPI specification requires a non-zero length,
+		 * Windows accepts zero-length fields and some firmware relies on
+		 * this to represent empty optional fields. Reads of such a field
+		 * return a zero-length buffer and writes are ignored.
+		 */
 
 		field_flags = AML_FIELD_ACCESS_BYTE;
 		bit_offset = offset;
 		bit_count = (u32) length_desc->integer.value;
-
-		/* Must have a valid (>0) bit count */
-
-		if (bit_count == 0) {
-			ACPI_BIOS_ERROR((AE_INFO,
-					 "Attempt to CreateField of length zero"));
-			status = AE_AML_OPERAND_VALUE;
-			goto cleanup;
-		}
 		break;
 
 	case AML_CREATE_BIT_FIELD_OP:
diff --git a/drivers/acpi/acpica/exfldio.c b/drivers/acpi/acpica/exfldio.c
index bdd8e6e..5f50459 100644
--- a/drivers/acpi/acpica/exfldio.c
+++ b/drivers/acpi/acpica/exfldio.c
@@ -661,6 +661,11 @@ acpi_ex_extract_from_field(union acpi_operand_object *obj_desc,
 
 	ACPI_FUNCTION_TRACE(ex_extract_from_field);
 
+	/* Zero-length fields have no backing data to read */
+
+	if (obj_desc->common_field.bit_length == 0)
+		return_ACPI_STATUS(AE_OK);
+
 	/* Validate target buffer and clear it */
 
 	if (buffer_length <
@@ -823,6 +828,11 @@ acpi_ex_insert_into_field(union acpi_operand_object *obj_desc,
 
 	ACPI_FUNCTION_TRACE(ex_insert_into_field);
 
+	/* Zero-length fields have no backing data to write */
+
+	if (obj_desc->common_field.bit_length == 0)
+		return_ACPI_STATUS(AE_OK);
+
 	/* Validate input buffer */
 
 	new_buffer = NULL;
-- 
2.56.1

