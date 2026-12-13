Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797129234;
	b=ETvug+OevCUL6dC7AmRYrbrtmAxGqVDBbCTPSo5z3kLMWxLIADKQoZkOXkDnsxUeY6Ji
	 TKVkmnDY/eODnaydiA8PCC3PlElPXI90il/W/9GFhVchdPFpHfjueUXkEtzVkRrGUh6ov
	 tidkEublsda5sxVdNJI8nGRUQCzI6gY5JCCD17yQTtHdieMcknnzsS/y8wTFw+nPCcB2K
	 MdD5PS/Xrzb+RYpxJCaCqoKJVZT0+6KbR1bkTF/doJRBoENUVU8bfxphk7nh3igoBw6Wh
	 o5JkFF8HNVki0sJ7gWsQmaGJX9snYI0vf68MWyjLNeSXRIAzgpm+Ym7tmutq/WHvGrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vEJ8pcMxj6GuAcLdjMcCV0vCqxg/XF3pCVrsFABbwys=;
	b=Nfv7EfU+DOpFOuux5EVMuCB9/wQ5mnajOJWsv8HR0puTSeVhAdKrYi5rsKOoMIA1HybB
	 FDtcNzwRkdxn/SWu5Vc11IDorVRWji7QdPqmNnIl8149gYjypK4EP4D7ttCTtJBIgdqex
	 hRRCadcNCIba0/22sE1ee9IJf2qW8GoFu6SOheY4R75sxpRWKsEPnL6uV+Xn7ZRWHqgis
	 DH3afr/3lqU2i+hB/ni+K8Qvi/FfaTcGdXWi15xhA8QPLdFjEvhyYC70Arj00UKrUFbR0
	 TO+cPs6EdywfvnCWMwZ5XBkmktzd62GuBLl9IH8tM3dPZQA0NEi+OiBewn6XJ1J7yqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMmDZy2I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BD7606A31D
	for <linux-acpi@vger.kernel.org>; Sun, 13 Dec 2026 02:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1BD7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMmDZy2I
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c526cd606f0so319999766b.3
        for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 18:33:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797129232; cv=none;
        d=google.com; s=arc-20260327;
        b=QdYk/y9IBPSi9SoMUQXoi6j8yKSjILvQK40hVNgECYwjaguOQgx91rK5JgFjeQzpRz
         5WZk+z/I4/fWCNKDCaUXJsxblxcmKK8nqno6h2LimUO1LwbH8iy2WQKbp5RRdhUNWuyt
         YZ7lV3mUmsGzbnT9WVjlqy403E7K4IcQo404pvwzIb70V9a1gfqOMEWockccNagixx0B
         jZeNjfiZ5J4spJZgl62G3vCaawL90cPvgax9kImmm8b0JGYRg9y6NHWSYYrNPHTbKwxg
         AfK7sTr7CRRuIle8QLQgF2P4MA00JW7Xd1d+klmzRAZ+Gnb9DqF06TgXPyn2lnydXsUJ
         xl8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vEJ8pcMxj6GuAcLdjMcCV0vCqxg/XF3pCVrsFABbwys=;
        fh=AdFsIcamcXbiy7RwGGCNeDZnWHqc97DU8ZRszJnoM98=;
        b=IJnAf2Fi0Lw4O2Zd2JZaF/QzXgWsP7lb4ehda1j6t4+ZAf3Mfxnq8m50iSppOadckr
         YMMN2C8dinXB09Y1mtUdVs7kwbs5Gllx5l1NPT+8X7LkH9fK1Tp3x+3aMyZyyawy5ytn
         dfMjFnThbXfitemlNUqSKNj3PT3rLxfoeycMViQa6xbXoTY0rWbEP3WGYpsLKE3Kajfe
         KRKkj4ApnmHZPrW0syZhyCHPo8Lg7Ri9B3u44dMx0XIluNVvOxKe91CsoC3Bj079l9WD
         2dN/TEU4GffQwDG0BsuRD4KYwRDWaF9xTLYXzbmYK/tR7oO+r+VAoghq5tusTLG2wxX0
         AePg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797129232; x=1797734032; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vEJ8pcMxj6GuAcLdjMcCV0vCqxg/XF3pCVrsFABbwys=;
        b=hMmDZy2In///saOhtyYrNenGd02BFs6q4ggYE2AmS80m+ke959XAAl40nx0hQ8FyQp
         NRmWvKyAnsXlsJLx1fJJ2EZbyR5yJUXfQvWyvnnp1M5igwqs5jsbjZrIRORIcZ7CJ5kD
         knotDySAI0Afjvzi9H3CkzkpuQz1XUR0rMRxLztCGW7kicfBioGmFEWWXSWcTKAyrVIs
         j6ZwLbDvtvJvBZB4/RvafvGdYqGXgFkL2/ZV0my5h6LqNiQ4GQs0IRxy4GWXqllQlfLy
         zSKdomtBZ7ogq/YuFRKUJiIisUUHi+uWcwW3J+NdZ3Hfkbt5/GnHgB0pV/EjQrK/7FiH
         0Lng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129232; x=1797734032;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vEJ8pcMxj6GuAcLdjMcCV0vCqxg/XF3pCVrsFABbwys=;
        b=hq1OQVYeaYlYcyYxVtohaIDkWdCA2uttIgNr0iZFXSN2gMkFe+4rt0EHcXIFGcLywe
         POO4AjOH+Y41NPpDKBoHGuKBMg31tdCPvzVJNG4w3OVINs1JTaFSEU/86yNMkzbprUFG
         L0zowh+8DmtwNHjrGp+IumqTmhXT5FlylOueWbqQKKqQpnHSt12jtNN7/fCB3vv79B6b
         Tdcj3VgmzAGrmJ4WvZrGNjWIxxaxlmgM3DO+NiIEn2kVAPFB6+0jm6qhVLTPtrKUr8kL
         WjY2qbTXETNJzXxTYTfvj1Bw763zTDHTuKRjkn3y7fdGVn8XQmNuzIS6GdALt0i1eIhL
         4yGw==
X-Forwarded-Encrypted: i=1; AL+hErFxCq45WTUAyCQ7DAgfCHUXhdxPY+JCyyoVHqd7Yd1bWUqVHmFVF/+RDjNxREhACWi+jSOsrOjO9//a@vger.kernel.org
X-Gm-Message-State: AB4q+uGmVmiNRS59QiuGUgjoHSXHNTp9pKNsbJluCm+7cu0FOFdenYOH
	jgVCJOl1KMCgKXz4pw78qNN4bGQ+/FYsN2ezbswx3iQobrrpOTGe6g65MF/KstRDkv9hZtQc8F+
	YQuvNNevWZK3JL7yPaefHk9iAQi5DFPk=
X-Gm-Gg: AZFdTZcTCO1K+opXK0naJBaW2ioOnanK5GHM4DuOjBd5rW42F0VGe3lBxJH/xPhtEP9
	pJ5t1R22ttOqO/TycLPvM5YvcVf9kKK6jqocOxg9RcWGgpBy3EpuCQ+K9k9AcOLqCI9Y41c+vII
	vRNNXKEle+7JHDW3aX8r6fEWsXR33VaiD51LdNnUcZtQiV5/hk6a6cPLs9vNDgqsPsoqxqVAY7v
	is/BxEkDIUzGQ2qhTz2KCioEXHkDnDCQxKKMYd5hyW4NqeyadHoD1Ob1fI8BSfXlsv2DJdq45ca
	XSLCt+l6l1sP9/efbY3XexH3xV91TwP0Cn4DLnflrR65m2U2btekUyKMOFJ/oikJedC1w2IJhmm
	eB1n0ROBp5iX3D/yLqdoJQWWBdQzf2L0mTWOq0HE=
X-Received: by 2002:a17:907:3d8c:b0:c55:ce7f:e2f7 with SMTP id
 a640c23a62f3a-c55f3853377mr130206866b.13.1797129232063; Sat, 12 Dec 2026
 18:33:52 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Davi <daviazevedopessanha@gmail.com>
Date: Sat, 12 Dec 2026 23:33:40 -0300
X-Gm-Features: Aa3M54pEhwW2wWx_H4g3fPR1MyWhpFPHy-BEbdo_jrGpEheEZ5k8e8G5CHP7J6o
Message-ID: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
Subject: [RFC PATCH] ACPI: x86: Override I2CD status on VAIO VJFE69F11X-B0321H
To: rafael@kernel.org
Cc: lenb@kernel.org, linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	hansg@kernel.org, heikki.krogerus@linux.intel.com
Content-Type: multipart/mixed; boundary="0000000000007e58d806627ac160"

--0000000000007e58d806627ac160
Content-Type: text/plain; charset="UTF-8"

The VAIO VJFE69F11X-B0321H with BIOS V1.24.X reports the I2CD
controller as absent while its TPDD touchpad child reports present.
Without a platform controller, the in-tree I2C HID drivers cannot
register the touchpad.

Hardware is Positivo Bahia - VAIO VJFE69F11X-B0321H, board VJFE69B,
Ryzen 7 5825U (AMD family/model 0x19/0x50), AMI V1.24.X dated
2025-06-19.

Static ACPI analysis found that I2CD._STA requires TSOS >= 0x70 and
IC3E == 1. TPDD._STA separately requires TPOS >= 0x60 and THPD == 3.
In the control boot, firmware status was 0 for I2CD, with no platform
node, while TPDD reported 15. The initial TSOS and IC3E values were
not measured.

The physical A/B used the same Fedora-prepared 7.3.8 source and
identical resolved configuration, with different release suffixes
and local signing keys. The prepared command lines had no explicit
acpi_osi argument. Secure Boot remained disabled. Neither
amd_i2c_enable nor v4l2loopback was loaded. These were not official
Fedora-signed kernels.

The control had no I2CD platform device or touchpad event node. With
the override, the I2CD DesignWare adapter, TPDD i2c_hid_acpi client
and hid-multitouch Mouse/Touchpad devices registered. A repeated
five-second input test on the 0911:5289 Touchpad node counted 0 bytes
hands-off and 30480 bytes during finger movement. An earlier run
counted 13680/21696 bytes and was inconclusive. I2CE/F remained absent.
These are photograph transcriptions and physical observations, not
raw logs; cropped paths have not been reconstructed.

Override only I2CD on the tested CPU, product, board and BIOS
version/date. Retain the exact CPU, path and four DMI checks used in
the tested build. The candidate changes only the source comment
relative to that entry. It neither writes the firmware presence
fields nor explicitly invokes RSET, and leaves all children and
siblings to their existing methods. Successful enumeration does
allow the normal drivers and firmware power callbacks to operate.

The A/B supports enumeration and touchpad activity, not which parent
firmware condition caused absence. Clicks, gestures, suspend/resume
and long-term stability remain untested. Secure Boot and EAC
eligibility have not been established.

Link: https://bugzilla.redhat.com/show_bug.cgi?id=2597506
---
Hello,

Tool-use disclosure: AI coding assistants GPT-6.3 Astra and GPT-6.1 Sol
assisted with ACPI source analysis, the narrowly matched quirk, test
automation and this message. GPT-6.3 Astra played a fundamental role
in developing the fix and preparing and validating the experiments;
GPT-6.1 Sol assisted with subsequent review and submission preparation.
The requests were to diagnose native touchpad enumeration, minimize
the workaround to I2CD and check it against kernel source and A/B
evidence. I performed the physical tests reported above. Automated
checks covered patch application, style and laboratory boot.

This is an RFC for early guidance, not a request for stable inclusion.
No Signed-off-by or Tested-by tag is asserted in this review draft.
A genuine contributor DCO sign-off is still needed before a
merge-ready submission.

Are override_status_ids and this conservative match appropriate?
Would you require a different way to constrain the quirk or specific
PM tests before considering it? The four DMI slots are occupied by
product, board, BIOS version and date; there is no additional vendor
check. I have not generalized it to other BIOS revisions.

The Fedora bug also requests an early officially signed test build
while upstream review proceeds. VAIO has been asked for firmware
guidance; no firmware correction is confirmed.

Patch application was checked against mainline commit
239844758791b9204d574c61f67b87e9a08c6b43. That mainline revision has
not been built or physically tested. The patch also applies to the
exact Fedora source used for the A/B.

The original patch is attached to preserve its whitespace and formatting
for this preliminary review.

Thank you,
Davi Azevedo Pessanha

--0000000000007e58d806627ac160
Content-Type: application/octet-stream; name="vaio-i2cd-presence.patch"
Content-Disposition: attachment; filename="vaio-i2cd-presence.patch"
Content-Transfer-Encoding: base64
Content-ID: <>
X-Attachment-Id: 

U3ViamVjdDogW1JGQyBQQVRDSF0gQUNQSTogeDg2OiBPdmVycmlkZSBJMkNEIHN0YXR1cyBvbiBW
QUlPIFZKRkU2OUYxMVgtQjAzMjFICgpUaGUgVkFJTyBWSkZFNjlGMTFYLUIwMzIxSCB3aXRoIEJJ
T1MgVjEuMjQuWCByZXBvcnRzIEkyQ0QgYXMgYWJzZW50CndoaWxlIGl0cyBUUEREIHRvdWNocGFk
IGNoaWxkIHJlcG9ydHMgcHJlc2VudC4gV2l0aG91dCBhIHBsYXRmb3JtCmNvbnRyb2xsZXIsIHRo
ZSBpbi10cmVlIEkyQyBISUQgZHJpdmVycyBjYW5ub3QgcmVnaXN0ZXIgdGhlIHRvdWNocGFkLgoK
QW4gQS9CIHRlc3Qgb24gdGhlIHNhbWUgRmVkb3JhLXByZXBhcmVkIDcuMy44IHNvdXJjZSBhbmQg
cmVzb2x2ZWQKY29uZmlndXJhdGlvbiBzaG93ZWQgbm8gSTJDRCBwbGF0Zm9ybSBkZXZpY2UgaW4g
dGhlIGNvbnRyb2wuIFdpdGgKdGhpcyBvdmVycmlkZSwgdGhlIG5hdGl2ZSBEZXNpZ25XYXJlIGFk
YXB0ZXIsIGkyY19oaWRfYWNwaSBjbGllbnQKYW5kIGhpZC1tdWx0aXRvdWNoIGlucHV0IGRldmlj
ZXMgcmVnaXN0ZXJlZC4gQSByZXBlYXRlZCBpbnB1dCB0ZXN0CnJlcG9ydGVkIG5vIGJ5dGVzIGF0
IHJlc3QgYW5kIDMwNDgwIGJ5dGVzIGR1cmluZyBmaW5nZXIgbW92ZW1lbnQuCkJvdGggZXh0ZXJu
YWwgd29ya2Fyb3VuZCBtb2R1bGVzIHdlcmUgYWJzZW50IGFuZCBTZWN1cmUgQm9vdCB3YXMgb2Zm
LgoKT3ZlcnJpZGUgb25seSBJMkNEIG9uIHRoZSB0ZXN0ZWQgQ1BVLCBwcm9kdWN0LCBib2FyZCBh
bmQgQklPUyByZXZpc2lvbi4KTGVhdmUgY2hpbGQgbWV0aG9kcyBhbmQgb3RoZXIgY29udHJvbGxl
cnMgdW5jaGFuZ2VkLiBUaGUgcXVpcmsgZG9lcwpub3Qgd3JpdGUgdGhlIGZpcm13YXJlJ3MgcHJl
c2VuY2UgZmllbGRzIG9yIGV4cGxpY2l0bHkgaW52b2tlIFJTRVQuCgpUaGUgQS9CIGVzdGFibGlz
aGVzIGVudW1lcmF0aW9uIGFuZCBpbnB1dCBhY3Rpdml0eSwgbm90IHdoaWNoIGZpcm13YXJlCmNv
bmRpdGlvbiBjYXVzZWQgYWJzZW5jZS4gQ2xpY2tzLCBnZXN0dXJlcyBhbmQgc3VzcGVuZC9yZXN1
bWUgcmVtYWluCnVudGVzdGVkOyB0aGlzIGlzIGEgcmVxdWVzdCBmb3IgcmV2aWV3IHJhdGhlciB0
aGFuIGEgc3RhYmxlIGJhY2twb3J0LgoKTGluazogaHR0cHM6Ly9idWd6aWxsYS5yZWRoYXQuY29t
L3Nob3dfYnVnLmNnaT9pZD0yNTk3NTA2Ci0tLQpObyBEQ08gc2lnbi1vZmYgb3IgVGVzdGVkLWJ5
IHRhZyBoYXMgYmVlbiBmYWJyaWNhdGVkLiBUaGUgY29udHJpYnV0b3IKbXVzdCBzdXBwbHkgYSBy
ZWFsIHNpZ24tb2ZmIGJlZm9yZSBhIG1lcmdlLXJlYWR5IHN1Ym1pc3Npb24uCgogZHJpdmVycy9h
Y3BpL3g4Ni91dGlscy5jIHwgMTEgKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNl
cnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9hY3BpL3g4Ni91dGlscy5jIGIvZHJpdmVy
cy9hY3BpL3g4Ni91dGlscy5jCi0tLSBhL2RyaXZlcnMvYWNwaS94ODYvdXRpbHMuYworKysgYi9k
cml2ZXJzL2FjcGkveDg2L3V0aWxzLmMKQEAgLTE3NSw2ICsxNzUsMTcgQEAgc3RhdGljIGNvbnN0
IHN0cnVjdCBvdmVycmlkZV9zdGF0dXNfaWQgb3ZlcnJpZGVfc3RhdHVzX2lkc1tdID0gewogCQlE
TUlfTUFUQ0goRE1JX1BST0RVQ1RfRkFNSUxZLCAiWU9HQVRhYmxldDIiKSwKIAkgICAgICB9KSwK
KworCS8qCisJICogQklPUyBWMS4yNC5YIGhpZGVzIEkyQ0QgYWx0aG91Z2ggaXRzIHRvdWNocGFk
IHdvcmtzIHdoZW4gZW51bWVyYXRlZC4KKwkgKi8KKwlQUkVTRU5UX0VOVFJZX1BBVEgoIlxcX1NC
Xy5JMkNEIiwKKwkJCSAgIFZGTV9NQUtFKFg4Nl9WRU5ET1JfQU1ELCAweDE5LCAweDUwKSwgewor
CQlETUlfRVhBQ1RfTUFUQ0goRE1JX1BST0RVQ1RfTkFNRSwgIlZKRkU2OUYxMVgtQjAzMjFIIiks
CisJCURNSV9FWEFDVF9NQVRDSChETUlfQk9BUkRfTkFNRSwgIlZKRkU2OUIiKSwKKwkJRE1JX0VY
QUNUX01BVENIKERNSV9CSU9TX1ZFUlNJT04sICJWMS4yNC5YIiksCisJCURNSV9FWEFDVF9NQVRD
SChETUlfQklPU19EQVRFLCAiMDYvMTkvMjAyNSIpLAorCSAgICAgIH0pLAogfTsKIAogYm9vbCBh
Y3BpX2RldmljZV9vdmVycmlkZV9zdGF0dXMoc3RydWN0IGFjcGlfZGV2aWNlICphZGV2LCB1bnNp
Z25lZCBsb25nIGxvbmcgKnN0YXR1cykKIHsK
--0000000000007e58d806627ac160--
