Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798038693;
	b=5VXQOGk3a5KeB0qPyn+h3Me9VPXV33+vLqkg+LNd60epwt8iFrMRjBbotTDh2sF+vvgo
	 zMAXAcQSZRYc4Z40U7raWs1ypMIpZ4WzvexWwVzqWZnf9W2w5aMRu4zsmnzhq1A+XNqzA
	 ARq2RIDrG4K1qWRs3BVZ+th4INk7EJ+mVpijCjjKRkO+FtU02yn33k8BT8EKB71h265Hf
	 buZVUsxpxaeS19RWu6U1SWu75Ev6lgdpC808+gOfnqC2fb0+EbdcZzrv/Bz35+Vk50V6d
	 bob6KCdZPzxt2ftMPgrc4JKosulSEnYEnPhFV4Ie/bg6XfUsony0zzKidvW8hdjhwJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ydqKDLpOjtaPpFeien0+2SN+agKDLxGD/8kKx58LJIs=;
	b=tI7M5KTqaURNE1D0X7idcSh1vwU+E4C2FiF8Z4HLiPPfHp5bbA3eeX8c3mI3J8tTHk7x
	 7PVH1IWHO/tTKqTlZ5mG7rBjPKHji5PCf9hESfAYinNyxt0omSFtjHgD9DuFChppGC4dJ
	 b+1WIVi7zglFXROcnyDSAooudHSdqsIt7LLegK61WwbuvlHe0avItbsex0Csb4ZDaUGMk
	 3LVTAhZmXJWQRqKLptktFfdZLvHfK0prS3XaaDEt4DGPyKFRtDSWJlksAp1WEI6sO5CNG
	 czRiksTwaH8nhelBPcuJUbVzjGffPhoJ7r0cGDyra5lvEdRPFhQU2dFaSXmMxy7S2AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFMaY2IP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF706606A333
	for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 15:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF706606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFMaY2IP
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56ac34384bso326216066b.0
        for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 07:11:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798038691; cv=none;
        d=google.com; s=arc-20260327;
        b=RZ0P+iz2bSDg/rHijUwMKx7URtSq29Dr3+vExaIT0wVf6FUdce2JQ8UPgatzKng42l
         LN6sfjGIvbwT9+iTiz+nzw05cyWdllbNCrXLEtNiPKjFpZ2DZHw61zT6BNBF+3flPfIe
         uMhcRVDu3MjRqZbSdBpAFyZ9DZw5mtriA0xmGZ1CAkpsEZVBvY0Lr/0lLDHVemAWojH6
         KX6OqPZNwRX8G6jxloNGkcUi1GSBccTlhGrUW3bQK3BkoGQcMCP1SNhGd+LzNxXqb1Oa
         oRUyX2Jo9hPD8nOMhCJAXWy5dVwiCh6Nkldvv1bJIc7Xei8N61c9bMs7xFLyYXQHgv0x
         XJbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ydqKDLpOjtaPpFeien0+2SN+agKDLxGD/8kKx58LJIs=;
        fh=Y7F6zTiBL66K72J0q9Q+hmes+tdCc3cK3n9RgI+sVIQ=;
        b=Oe6AhdD5spfqdkEXfpwnVxJaCPLgaCUYDDUm2p2e6/5fJxaz6pQ1r4IAru785F9Bw5
         AUaWaKyEJPH5W8ELeoxmefca6do6xCarpE2lLbr558CV2z/vytRzuOGbM4kvF/UopRwJ
         vcy3mab+PMuHDOX4sQdSfrWjcPFXviP+QtPhYcMtAihOzY0JILdlwsseL12oL2Nd+Qb0
         xntABtlizQjKLKoWjP3HMVOIS69ceUVxafiK9u/BDAVNbcbkkQk2hdQqrWJcJ3KyCvHQ
         g9sUIG/pOqxTo8ad/149uPzZj+p+FW4r2C7NZk/h3isAi9hKIRBV+jmIK5woYEuTzM4M
         JVig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038691; x=1798643491; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ydqKDLpOjtaPpFeien0+2SN+agKDLxGD/8kKx58LJIs=;
        b=YFMaY2IP+mK7goeL7hpZQXyovuP1Ei8l/p6SDwRotuxsgVv+WkX8HgjmrVc0dyCqNU
         vXZBE8mKOcyIUwKgtthLZ/FEp8mtwk9iN3FhE/547xbnc4CtRA4DdILodkDD+fjDoDxV
         14+kphhHa6vwBuQgvOiq7f2V5iKUhHyhWFkFOJCDsnkjqugfeMFXbqQYJ5bkMlUgdGMD
         JQ4yswDiRM88jiZ0qF9VthAiX/46fLSOUJVu/TV0C4BtTp2+4bks46C5w1CW7v9n5cUr
         GO9KEsLXUImAQEQu/bs6DvqoCmv0I7ThPr/cDMj9MXfwGfu+4Hhe0z2hW7jP/G76tWhB
         sqLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038691; x=1798643491;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ydqKDLpOjtaPpFeien0+2SN+agKDLxGD/8kKx58LJIs=;
        b=jS5XGnzczubnn1h8FvqNzMRu37alOfWr8eGTSl0pI+hscgBGiZiAo7D+Jce5gI+UvJ
         dbSYBxxlkKh6d8F/kinZbiZlCh7u1NvypeCi1jkele7I++9MgnsildvJp8STNEDxSJEQ
         fiUdnJoM9XuObyZ4XbKXAxFXL+kk0bbIEsyT28ZUy5kuCPSZACHf6w2Op4MblytW/KwT
         G3Qcs9MhSp2LKC80sP/97OTyIg9ZhCN6O2iMTiXfJn7sqiY9vYFfCnb6p8fOLb/dq4q9
         LlduG8CiH6kEw9SA5y4X26XTR1HDzdVjTj8G0GZfeJfPD5b3DQVTgCTL4UO1mPLpbg4M
         qQVg==
X-Forwarded-Encrypted: i=1; AL+hErHFhWlxyEQ+tsHLoGMHLmPONSAmUhZEEZet0qDbZtQOe9ePXxeww4TeFq9zT5ZH2mvYBU6OiVcv4zwQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEFzBMa4Glv81pepqhI1OZctacST0jTx1JvXRuuUo7+glSfZfN6
	nbwdpryEpxduDCgPqwBRPX8McBs+F1IMD11RmNJfDRMjzLVi6Q0X4SYU0Tl5kypIL/C3DSSEFSK
	78Vaio9uHPllwEZffHagU/aThEDDttZg=
X-Gm-Gg: AZFdTZcWvB8jtWaL9PMjMmImPwNe0zsdDmXF8IMUO7AQ+5LthjQQpkRo4lzTIcEtELT
	gNjGBS68iuyWKT/HG+bXbq8aUDongSBM+IvNDLTHbdcpoRjVdrYBO6j3OYSljgdlaObBptj76tF
	gEHeysP/iZf2oSYAqAk5viJnZB7vEfsmRklAvCIf+pMHSF6uwJ79fNdnfVqX4b7B23wvOxU/pe/
	2hoBtC76EnR3CGBX8DQ7Cfr/h1FdMs+aB0O6UJuzOezwW70ywWbLsczRhWy+jk9XKZnIEBupVh8
	mjpuRau9wEd089qNEIJu5qfp82Ns90uB186xwkHged12LhSR99cgKt4+FRRfZfZ/2xoMkx8cIw2
	WuMw/D04gff0J05/M4Cf+tf/Mv1GR9RU2osHBhdB1uRDIVUMLd7yC2A1MRCpl1piPqLuOuSASxh
	2AE/cjoLtI8H/tOXafl/i48ZjITYW96aRFZlFpcwJd9SKHcOh3ayeEjs1rrjH16B6kEPmPtaojN
	6bACkyGuuYmD9we0v4nLaAb
X-Received: by 2002:a17:907:7295:b0:c55:4d56:2283 with SMTP id
 a640c23a62f3a-c59ea8256bcmr407375166b.28.1798038690994; Wed, 23 Dec 2026
 07:11:30 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABA-fbg0QyfjAxXbdDu3gFkFrZ4=6Ah5TVjkS7hz3Pu3DCDV6g@mail.gmail.com>
 <CAHp75VfqMhs0c0hvMnzMNsxUoffTV3Nu1X+6zRbnYm-v1o0Jmw@mail.gmail.com>
In-Reply-To: <CAHp75VfqMhs0c0hvMnzMNsxUoffTV3Nu1X+6zRbnYm-v1o0Jmw@mail.gmail.com>
From: Robert Fleming <fleminra@gmail.com>
Date: Wed, 23 Dec 2026 16:11:18 +0100
X-Gm-Features: Aa3M54ptW4TT8Q7ilFY8lsfQZvTYUTciQz3Ju4ROZVpZxFbPRWLo046xW9MFI64
Message-ID: <CABA-fbgwkuORbGrWjTR2x43+bg046+1apMr=u_KkqV=W9_O4ag@mail.gmail.com>
Subject: Re: [BUG] ipu-bridge: camera sensor loses its fwnode graph when its
 I2C client is re-created (LJCA, hibernation)
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-media@vger.kernel.org, Johan Hovold <johan@kernel.org>, 
	Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	linux-acpi@vger.kernel.org, linux-i2c@vger.kernel.org, 
	Dan Scally <dan.scally@ideasonboard.com>, Dmitry Torokhov <dmitry.torokhov@gmail.com>
Content-Type: multipart/mixed; boundary="0000000000007862cc06634e8163"

--0000000000007862cc06634e8163
Content-Type: text/plain; charset="UTF-8"

> I believe this was already reported and should be fixed in some
> published series.
> Can you try to compile a kernel from linux-next repository (it might
> be that your distro even have a nightly build for those)

Thanks for looking at it. (My report didn't reach the lists the first
time because it was sent as HTML; I've resent it as plain text:
https://lore.kernel.org/linux-media/CABA-fbj_-gGTnARQ5rT2-M5NZ1oRqHH0B4eOJgjkdqNP7csaRA@mail.gmail.com/)

I built next-20261221 (localmodconfig) and it behaves the same: after
unbinding and binding the LJCA interface, ov2740 stays in deferred probe
with "waiting for fwnode graph endpoint", and the camera is gone until a
reboot.

I guess the series you mean is Dmitry's "driver core: swnode: fix
release with shared primary fwnode" [1], so I also tested
next-20261221 with that series applied. It fixes the first of the two
paths from my report: device_remove_software_node() called from
i2c_unregister_device() no longer clears the secondary. But the camera
is still lost, because acpi_unbind_one() still clears it through
set_primary_fwnode(dev, NULL). The I2C client's parent is the adapter,
so the "primary shared with the parent" check doesn't apply. bpftrace
on that kernel during the rebind:

  set_primary_fwnode(dev, NULL)
    set_primary_fwnode+5
    acpi_unbind_one+266
    device_del+384
    device_unregister+23
    __unregister_client+72

Dmitry mentions in that thread [2] that ipu-bridge.c and
mipi-disco-img.c set primary->secondary directly and would need
separate handling, so this may already be on his list.

The earlier report you may be thinking of is Brian Helba's [3]: a Dell
XPS 13 Plus with an ov01a10 behind the same LJCA bridge, lost after
hibernation in the same way.

The resend lost the two diffs that were attached to the original, so
they are attached here again (as illustrations, not a submission).

I'm happy to test anything else.

[1] https://lore.kernel.org/all/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com/
[2] https://lore.kernel.org/all/052097db57228acd881b7684032e7eb0@gmail.com/
[3] https://lore.kernel.org/all/CAPwbRufPfXvUzy9qzrf52Jj2gnA3X_MWesDGu0nnh9CZexFQng@mail.gmail.com/

Thanks,
Robert

--0000000000007862cc06634e8163
Content-Type: text/plain; charset="US-ASCII"; name="i2c-core-and-chromeos.txt"
Content-Disposition: attachment; filename="i2c-core-and-chromeos.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_my09o99x0>
X-Attachment-Id: f_my09o99x0

ZGlmZiAtLWdpdCBhL2RyaXZlcnMvaTJjL2kyYy1jb3JlLWJhc2UuYyBiL2RyaXZlcnMvaTJjL2ky
Yy1jb3JlLWJhc2UuYwppbmRleCAzZjQxMWE3ZmY1OTIuLjNlMzU5Y2I3YWI4ZCAxMDA2NDQKLS0t
IGEvZHJpdmVycy9pMmMvaTJjLWNvcmUtYmFzZS5jCisrKyBiL2RyaXZlcnMvaTJjL2kyYy1jb3Jl
LWJhc2UuYwpAQCAtMTAxNSw2ICsxMDE1LDcgQEAgaTJjX25ld19jbGllbnRfZGV2aWNlKHN0cnVj
dCBpMmNfYWRhcHRlciAqYWRhcCwgc3RydWN0IGkyY19ib2FyZF9pbmZvIGNvbnN0ICppbmYKIAkJ
CQljbGllbnQtPm5hbWUsIHN0YXR1cyk7CiAJCQlnb3RvIG91dF9lcnJfcHV0X2Z3bm9kZTsKIAkJ
fQorCQljbGllbnQtPnN3bm9kZV9hZGRlZCA9IHRydWU7CiAJfQogCiAJaTJjX2Rldl9zZXRfbmFt
ZShhZGFwLCBjbGllbnQsIGluZm8pOwpAQCAtMTAzMCw3ICsxMDMxLDggQEAgaTJjX25ld19jbGll
bnRfZGV2aWNlKHN0cnVjdCBpMmNfYWRhcHRlciAqYWRhcCwgc3RydWN0IGkyY19ib2FyZF9pbmZv
IGNvbnN0ICppbmYKIAlyZXR1cm4gY2xpZW50OwogCiBvdXRfcmVtb3ZlX3N3bm9kZToKLQlkZXZp
Y2VfcmVtb3ZlX3NvZnR3YXJlX25vZGUoJmNsaWVudC0+ZGV2KTsKKwlpZiAoY2xpZW50LT5zd25v
ZGVfYWRkZWQpCisJCWRldmljZV9yZW1vdmVfc29mdHdhcmVfbm9kZSgmY2xpZW50LT5kZXYpOwog
CW5lZWRfcHV0ID0gdHJ1ZTsKIG91dF9lcnJfcHV0X2Z3bm9kZToKIAlmd25vZGVfaGFuZGxlX3B1
dChmd25vZGUpOwpAQCAtMTA2Niw3ICsxMDY4LDE0IEBAIHZvaWQgaTJjX3VucmVnaXN0ZXJfZGV2
aWNlKHN0cnVjdCBpMmNfY2xpZW50ICpjbGllbnQpCiAJZWxzZSBpZiAoaXNfYWNwaV9kZXZpY2Vf
bm9kZShmd25vZGUpKQogCQlhY3BpX2RldmljZV9jbGVhcl9lbnVtZXJhdGVkKHRvX2FjcGlfZGV2
aWNlX25vZGUoZndub2RlKSk7CiAKLQlkZXZpY2VfcmVtb3ZlX3NvZnR3YXJlX25vZGUoJmNsaWVu
dC0+ZGV2KTsKKwkvKgorCSAqIE9ubHkgcmVtb3ZlIGEgc29mdHdhcmUgbm9kZSB0aGF0IHdhcyBh
ZGRlZCBmcm9tIGkyY19ib2FyZF9pbmZvLiBBCisJICogc2Vjb25kYXJ5IHNvZnR3YXJlIG5vZGUg
Zm91bmQgb24gYSBzaGFyZWQgZmlybXdhcmUgbm9kZSwgc3VjaCBhcworCSAqIHRoZSBncmFwaCB0
aGF0IGlwdS1icmlkZ2UgYXR0YWNoZXMgdG8gYSBjYW1lcmEgc2Vuc29yJ3MgQUNQSSBub2RlLAor
CSAqIGJlbG9uZ3MgdG8gd2hvZXZlciBhdHRhY2hlZCBpdCBhbmQgbXVzdCBvdXRsaXZlIHRoaXMg
Y2xpZW50LgorCSAqLworCWlmIChjbGllbnQtPnN3bm9kZV9hZGRlZCkKKwkJZGV2aWNlX3JlbW92
ZV9zb2Z0d2FyZV9ub2RlKCZjbGllbnQtPmRldik7CiAJLyoKIAkgKiBNdXN0IGJlIGRvbmUgYWZ0
ZXIgZGV2aWNlX3JlbW92ZV9zb2Z0d2FyZV9ub2RlKCkgd2hpY2ggbWF5IGhhdmUKIAkgKiBmcmVl
ZCBhIHNlY29uZGFyeSBmaXJtd2FyZSBub2RlIGFuZCBjbGVhcmVkIHRoZSBmd25vZGUgcG9pbnRl
ci4KZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGxhdGZvcm0vY2hyb21lL2Nocm9tZW9zX2xhcHRvcC5j
IGIvZHJpdmVycy9wbGF0Zm9ybS9jaHJvbWUvY2hyb21lb3NfbGFwdG9wLmMKaW5kZXggYzNjNGNi
NjcwNGQxLi5jODAzMTllYjI3MzggMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvcGxhdGZvcm0vY2hyb21l
L2Nocm9tZW9zX2xhcHRvcC5jCisrKyBiL2RyaXZlcnMvcGxhdGZvcm0vY2hyb21lL2Nocm9tZW9z
X2xhcHRvcC5jCkBAIC0yMDYsNiArMjA2LDggQEAgc3RhdGljIHZvaWQgY2hyb21lb3NfbGFwdG9w
X2RldGFjaF9pMmNfY2xpZW50KHN0cnVjdCBpMmNfY2xpZW50ICpjbGllbnQpCiAJCQlhY3BpX2Rl
diA9ICZjcm9zX2xhcHRvcC0+YWNwaV9wZXJpcGhlcmFsc1tpXTsKIAogCQkJaWYgKGFjcGlfZGV2
LT5jbGllbnQgPT0gY2xpZW50KSB7CisJCQkJLyogQWRkZWQgaW4gY2hyb21lb3NfbGFwdG9wX2Fk
anVzdF9jbGllbnQoKSAqLworCQkJCWRldmljZV9yZW1vdmVfc29mdHdhcmVfbm9kZSgmY2xpZW50
LT5kZXYpOwogCQkJCWFjcGlfZGV2LT5jbGllbnQgPSBOVUxMOwogCQkJCXJldHVybjsKIAkJCX0K
ZGlmZiAtLWdpdCBhL2luY2x1ZGUvbGludXgvaTJjLmggYi9pbmNsdWRlL2xpbnV4L2kyYy5oCmlu
ZGV4IDZhODQ3ZmM4OGQyNS4uYTFiZGFjNjgyNjUzIDEwMDY0NAotLS0gYS9pbmNsdWRlL2xpbnV4
L2kyYy5oCisrKyBiL2luY2x1ZGUvbGludXgvaTJjLmgKQEAgLTM2Miw2ICszNjIsNyBAQCBzdHJ1
Y3QgaTJjX2NsaWVudCB7CiAJc3RydWN0IGRldmljZSBkZXY7CQkvKiB0aGUgZGV2aWNlIHN0cnVj
dHVyZQkJKi8KIAlpbnQgaW5pdF9pcnE7CQkJLyogaXJxIHNldCBhdCBpbml0aWFsaXphdGlvbgkq
LwogCWludCBpcnE7CQkJLyogaXJxIGlzc3VlZCBieSBkZXZpY2UJCSovCisJYm9vbCBzd25vZGVf
YWRkZWQ7CQkvKiBzd25vZGUgZnJvbSBpMmNfYm9hcmRfaW5mbwkqLwogCXN0cnVjdCBsaXN0X2hl
YWQgZGV0ZWN0ZWQ7CiAjaWYgSVNfRU5BQkxFRChDT05GSUdfSTJDX1NMQVZFKQogCWkyY19zbGF2
ZV9jYl90IHNsYXZlX2NiOwkvKiBjYWxsYmFjayBmb3Igc2xhdmUgbW9kZQkqLwo=
--0000000000007862cc06634e8163
Content-Type: text/plain; charset="US-ASCII"; name="ipu-bridge.txt"
Content-Disposition: attachment; filename="ipu-bridge.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_my09oiw31>
X-Attachment-Id: f_my09oiw31

ZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWVkaWEvcGNpL2ludGVsL2lwdS1icmlkZ2UuYyBiL2RyaXZl
cnMvbWVkaWEvcGNpL2ludGVsL2lwdS1icmlkZ2UuYwppbmRleCAyYTM4YzRiZDhjMjMuLjJiNWUz
Nzk0OTgzNyAxMDA2NDQKLS0tIGEvZHJpdmVycy9tZWRpYS9wY2kvaW50ZWwvaXB1LWJyaWRnZS5j
CisrKyBiL2RyaXZlcnMvbWVkaWEvcGNpL2ludGVsL2lwdS1icmlkZ2UuYwpAQCAtNyw3ICs3LDkg
QEAKICNpbmNsdWRlIDxsaW51eC9kZXZpY2UuaD4KICNpbmNsdWRlIDxsaW51eC9kbWkuaD4KICNp
bmNsdWRlIDxsaW51eC9pMmMuaD4KKyNpbmNsdWRlIDxsaW51eC9saXN0Lmg+CiAjaW5jbHVkZSA8
bGludXgvbWVpX2NsX2J1cy5oPgorI2luY2x1ZGUgPGxpbnV4L25vdGlmaWVyLmg+CiAjaW5jbHVk
ZSA8bGludXgvcGNpLmg+CiAjaW5jbHVkZSA8bGludXgvcGxhdGZvcm1fZGV2aWNlLmg+CiAjaW5j
bHVkZSA8bGludXgvcG1fcnVudGltZS5oPgpAQCAtMTEyNyw2ICsxMTI5LDg0IEBAIEVYUE9SVF9T
WU1CT0xfTlNfR1BMKGlwdV9icmlkZ2VfZ2V0X2lwdTYsICJJTlRFTF9JUFVfQlJJREdFIik7CiAK
IHN0YXRpYyBERUZJTkVfTVVURVgoaXB1X2JyaWRnZV9tdXRleCk7CiAKKy8qCisgKiBBIGNvbm5l
Y3RlZCBzZW5zb3IncyBBQ1BJIGZ3bm9kZSBjYXJyaWVzIHRoZSBicmlkZ2UncyBzb2Z0d2FyZSBu
b2RlIGFzIGl0cworICogc2Vjb25kYXJ5IGZ3bm9kZS4gYWNwaV91bmJpbmRfb25lKCkgY2xlYXJz
IHRoYXQgcG9pbnRlciB3aGVuZXZlciB0aGUKKyAqIHNlbnNvcidzIGRldmljZSBpcyByZW1vdmVk
LCBmb3IgZXhhbXBsZSB3aGVuIHRoZSBVU0IgSTJDIGJyaWRnZSB0aGUgc2Vuc29yCisgKiBzaXRz
IG9uIChMSkNBKSBpcyByZXNldCBvbiByZXN1bWUgZnJvbSBoaWJlcm5hdGUgYW5kIGl0cyBJMkMg
Y2xpZW50cyBhcmUKKyAqIHJlLWNyZWF0ZWQuIFRoZSBzb2Z0d2FyZSBub2RlcyBvdXRsaXZlIHRo
YXQgZGV2aWNlLCBzbyBwdXQgdGhlIHBvaW50ZXIgYmFjaworICogb25jZSB0aGUgcmVtb3ZhbCBo
YXMgZmluaXNoZWQ6IHRoZSByZS1jcmVhdGVkIGRldmljZSB0aGVuIGZpbmRzIGl0cyBmd25vZGUK
KyAqIGdyYXBoIGluc3RlYWQgb2YgZGVmZXJyaW5nIHByb2JlIGZvcmV2ZXIuCisgKi8KK3N0cnVj
dCBpcHVfYnJpZGdlX3NlbnNvcl9yZWYgeworCXN0cnVjdCBsaXN0X2hlYWQgbGlzdDsKKwlzdHJ1
Y3QgYWNwaV9kZXZpY2UgKmFkZXY7CisJc3RydWN0IGZ3bm9kZV9oYW5kbGUgKmZ3bm9kZTsKK307
CisKK3N0YXRpYyBMSVNUX0hFQUQoaXB1X2JyaWRnZV9zZW5zb3JfcmVmcyk7CitzdGF0aWMgREVG
SU5FX01VVEVYKGlwdV9icmlkZ2Vfc2Vuc29yX3JlZnNfbG9jayk7CitzdGF0aWMgYm9vbCBpcHVf
YnJpZGdlX25iX3JlZ2lzdGVyZWQ7CisKK3N0YXRpYyBpbnQgaXB1X2JyaWRnZV9pMmNfbm90aWZ5
KHN0cnVjdCBub3RpZmllcl9ibG9jayAqbmIsCisJCQkJIHVuc2lnbmVkIGxvbmcgYWN0aW9uLCB2
b2lkICpkYXRhKQoreworCXN0cnVjdCBkZXZpY2UgKmRldiA9IGRhdGE7CisJc3RydWN0IGZ3bm9k
ZV9oYW5kbGUgKmZ3bm9kZSA9IGRldl9md25vZGUoZGV2KTsKKwlzdHJ1Y3QgaXB1X2JyaWRnZV9z
ZW5zb3JfcmVmICpyZWY7CisKKwlpZiAoYWN0aW9uICE9IEJVU19OT1RJRllfUkVNT1ZFRF9ERVZJ
Q0UgfHwgIWZ3bm9kZSkKKwkJcmV0dXJuIE5PVElGWV9ET05FOworCisJZ3VhcmQobXV0ZXgpKCZp
cHVfYnJpZGdlX3NlbnNvcl9yZWZzX2xvY2spOworCisJbGlzdF9mb3JfZWFjaF9lbnRyeShyZWYs
ICZpcHVfYnJpZGdlX3NlbnNvcl9yZWZzLCBsaXN0KSB7CisJCXN0cnVjdCBmd25vZGVfaGFuZGxl
ICpwcmltYXJ5ID0gYWNwaV9md25vZGVfaGFuZGxlKHJlZi0+YWRldik7CisKKwkJaWYgKGZ3bm9k
ZSAhPSBwcmltYXJ5ICYmIGZ3bm9kZSAhPSByZWYtPmZ3bm9kZSkKKwkJCWNvbnRpbnVlOworCisJ
CWlmICghcHJpbWFyeS0+c2Vjb25kYXJ5KSB7CisJCQlwcmltYXJ5LT5zZWNvbmRhcnkgPSByZWYt
PmZ3bm9kZTsKKwkJCWRldl9kYmcoZGV2LCAicmVzdG9yZWQgc29mdHdhcmUgbm9kZSBvZiAlc1xu
IiwKKwkJCQlhY3BpX2Rldl9uYW1lKHJlZi0+YWRldikpOworCQl9CisJCWJyZWFrOworCX0KKwor
CXJldHVybiBOT1RJRllfRE9ORTsKK30KKworc3RhdGljIHN0cnVjdCBub3RpZmllcl9ibG9jayBp
cHVfYnJpZGdlX2kyY19uYiA9IHsKKwkubm90aWZpZXJfY2FsbCA9IGlwdV9icmlkZ2VfaTJjX25v
dGlmeSwKK307CisKK3N0YXRpYyB2b2lkIGlwdV9icmlkZ2VfdHJhY2tfc2Vuc29ycyhzdHJ1Y3Qg
aXB1X2JyaWRnZSAqYnJpZGdlKQoreworCXN0cnVjdCBpcHVfYnJpZGdlX3NlbnNvcl9yZWYgKnJl
ZjsKKwlzdHJ1Y3QgaXB1X3NlbnNvciAqc2Vuc29yOworCXVuc2lnbmVkIGludCBpOworCisJZ3Vh
cmQobXV0ZXgpKCZpcHVfYnJpZGdlX3NlbnNvcl9yZWZzX2xvY2spOworCisJZm9yIChpID0gMDsg
aSA8IGJyaWRnZS0+bl9zZW5zb3JzOyBpKyspIHsKKwkJc2Vuc29yID0gJmJyaWRnZS0+c2Vuc29y
c1tpXTsKKworCQlyZWYgPSBremFsbG9jX29iaigqcmVmKTsKKwkJaWYgKCFyZWYpCisJCQlyZXR1
cm47CisKKwkJcmVmLT5hZGV2ID0gc2Vuc29yLT5hZGV2OworCQkvKiBTZXQgYnkgaXB1X2JyaWRn
ZV9jb25uZWN0X3NlbnNvcigpICovCisJCXJlZi0+Zndub2RlID0gYWNwaV9md25vZGVfaGFuZGxl
KHNlbnNvci0+YWRldiktPnNlY29uZGFyeTsKKwkJbGlzdF9hZGRfdGFpbCgmcmVmLT5saXN0LCAm
aXB1X2JyaWRnZV9zZW5zb3JfcmVmcyk7CisJfQorCisJaWYgKCFpcHVfYnJpZGdlX25iX3JlZ2lz
dGVyZWQgJiYKKwkgICAgIWJ1c19yZWdpc3Rlcl9ub3RpZmllcigmaTJjX2J1c190eXBlLCAmaXB1
X2JyaWRnZV9pMmNfbmIpKQorCQlpcHVfYnJpZGdlX25iX3JlZ2lzdGVyZWQgPSB0cnVlOworfQor
CiBpbnQgaXB1X2JyaWRnZV9pbml0KHN0cnVjdCBkZXZpY2UgKmRldiwKIAkJICAgIGlwdV9wYXJz
ZV9zZW5zb3JfZndub2RlX3QgcGFyc2Vfc2Vuc29yX2Z3bm9kZSkKIHsKQEAgLTExODYsNiArMTI2
Niw4IEBAIGludCBpcHVfYnJpZGdlX2luaXQoc3RydWN0IGRldmljZSAqZGV2LAogCiAJc2V0X3Nl
Y29uZGFyeV9md25vZGUoZGV2LCBmd25vZGUpOwogCisJaXB1X2JyaWRnZV90cmFja19zZW5zb3Jz
KGJyaWRnZSk7CisKIAlyZXR1cm4gMDsKIAogZXJyX3VucmVnaXN0ZXJfc2Vuc29yczoKQEAgLTEx
OTksNSArMTI4MSwxOSBAQCBpbnQgaXB1X2JyaWRnZV9pbml0KHN0cnVjdCBkZXZpY2UgKmRldiwK
IH0KIEVYUE9SVF9TWU1CT0xfTlNfR1BMKGlwdV9icmlkZ2VfaW5pdCwgIklOVEVMX0lQVV9CUklE
R0UiKTsKIAorc3RhdGljIHZvaWQgX19leGl0IGlwdV9icmlkZ2VfZXhpdCh2b2lkKQoreworCXN0
cnVjdCBpcHVfYnJpZGdlX3NlbnNvcl9yZWYgKnJlZiwgKnRtcDsKKworCWlmIChpcHVfYnJpZGdl
X25iX3JlZ2lzdGVyZWQpCisJCWJ1c191bnJlZ2lzdGVyX25vdGlmaWVyKCZpMmNfYnVzX3R5cGUs
ICZpcHVfYnJpZGdlX2kyY19uYik7CisKKwlsaXN0X2Zvcl9lYWNoX2VudHJ5X3NhZmUocmVmLCB0
bXAsICZpcHVfYnJpZGdlX3NlbnNvcl9yZWZzLCBsaXN0KSB7CisJCWxpc3RfZGVsKCZyZWYtPmxp
c3QpOworCQlrZnJlZShyZWYpOworCX0KK30KK21vZHVsZV9leGl0KGlwdV9icmlkZ2VfZXhpdCk7
CisKIE1PRFVMRV9MSUNFTlNFKCJHUEwiKTsKIE1PRFVMRV9ERVNDUklQVElPTigiSW50ZWwgSVBV
IFNlbnNvcnMgQnJpZGdlIGRyaXZlciIpOwo=
--0000000000007862cc06634e8163--
