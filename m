Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519787;
	b=Tc4ux+z5U2ChHo5oj9fpYGhXyO427UBibjq/+46tjuKx5YC9HUvwYjpsfEDFImIr/iB2
	 Sobt05k3cMnOsDaMLX5jBbHGKNfdNTvwGxsaQQrzV+1rXJ9Fl6wxP64XhqEJ+1RxgE/Bq
	 Jc5yOPi3xRvi1rndnhnP5fLi/iTpMEU5F9/6c56P2hhS4R5DoM4bKh7HKQvAwmqQHl1eH
	 5cIL7k1ez08yKx/hgTfnDJCSwhq+R0oSQQL/52RsMz1E+iC4bOiM/uEFspBlnkfrLBKaY
	 pX/g9Dnqayavw+iiA+r6do3kClYLPkmjSnTIV80nZGAebJbL14idwCNE42ZeOmki9gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519787;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JOW+7K7+445PAngByQOIV/RBAogTwJC8svQtwoXBsOY=;
	b=o9y+9vsL6xCQL5tt46mEdEt/iFMBG73dHH5akdDnljZxbzrbFJ1CFsBn9Ovb7KD7N7pb
	 eIPvPgzXPCCpr6zOmtZsR2TwG0U2QWYJyGRPnh8vL7DYmTT/bcglc1Focg8n/hqUonaxX
	 bkr6K1webKQRgGD1WyFJfNBFKaQoR8aSc+nAGiozKhIclAqvKEAtELtx0thojjpOX9jtT
	 SqsbiNV3q5mHdq1uzTlv7EJ5WxH0K+7XXAWLeacnYtAOIeTp/kPw9Aex46d+iYBizJx0P
	 Gpc4Lz5NjjYSTozGo91XNObuX3BvuBpsS7OVo/dnQWFNy9LsMIQWjQhDtcDgKeh0SDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CISG2otr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D2B606A329;
	Thu, 17 Dec 2026 15:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CISG2otr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49BA01F01564;
	Thu, 17 Dec 2026 15:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519787;
	bh=JOW+7K7+445PAngByQOIV/RBAogTwJC8svQtwoXBsOY=;
	h=From:Date:Subject:To:Cc;
	b=CISG2otrwGb/wE1djpuaseeYxIEyqBxWflO5BkCJEnkKQh7xfKW/QtJZCxahUbO5F
	 94/WFR0O5q9tJltL45ax1juvqQMi4zqy4ZNU50KayKs2Nn2Vbiqy/2PX6fkPZM8aAh
	 THAbd9p28EVsN7iATRVYWDr/zwo6uqD2xo5R4KWxpOYs9/SwTRRezGtgrp97FTcNtg
	 EcIMkOI3HfT4M1nfDXYLED2KxFvSY2wqNlDfe4VClLr2/bXdQbZKH9v7katjgFpjvo
	 9moHOkggIeFO8NX85MF1zdSQmm2cAO0zWkxTHsbSxJKrWQlObwvMk88gTA9AeRyzVW
	 ZDkFKwN/qJaVw==
From: Mark Brown <broonie@kernel.org>
Date: Thu, 17 Dec 2026 14:49:24 +0000
Subject: [PATCH] mailbox: pcc: Preserve 32-bit minimum turnaround time
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-mailbox-pcc-32-bit-v1-1-90cb82a1e96e@kernel.org>
X-B4-Tracking: v=1; b=H4sIAHT2I2sC/yXMTQ7CIBBA4auQWTtJGZL6cxXTBeCoY1oggKYJ6
 d3FuvwW7zUonIULXFSDzB8pEkOHPijwTxsejHLrBhpo1KRHXKzMLq6YvEdD6KTiic2ZjoOxzjL
 0MGW+y7pPr9Pf5e1e7OvvBNv2BdpLRWt2AAAA
X-Change-ID: 20261216-mailbox-pcc-32-bit-8e392703abae
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>, 
 Pawel Chmielewski <pawel.chmielewski@intel.com>, 
 Len Brown <lenb@kernel.org>, Jassi Brar <jaswinder.singh@linaro.org>, 
 Sudeep Holla <sudeep.holla@kernel.org>
Cc: linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev, 
 Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1154; i=broonie@kernel.org;
 h=from:subject:message-id; bh=wkbhWy+IYbEuoT/1uF2JJiTfcKaPNuEcbV0eEpaYa3M=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVfy53+K1xlPvN4Q0nnVVulRVsfXC6f3XKO7E/R8zk/
 4Us9NKQ6ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBENvoz/I9c8kBJWE7dZmu/
 l9HleKZ93scVGf8lhPCtZf91z+VrtiQjwx1p4e47hekv+adcWH1087Gq23/ZecNPmBjwPJnyv5j
 RhxkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

PCCT type 3, 4 and 5 subspaces encode Minimum Request Turnaround Time in
32 bits, but pcc_mbox_chan stores only 16 bits as used by type 0. Values
above 65535 microseconds are truncated before PCC clients can use them.

Widen the channel field so clients receive the value provided by the
platform.

Fixes: c45ded7e1135 ("mailbox: pcc: Add support for PCCT extended PCC subspaces(type 3/4)")
Signed-off-by: Mark Brown <broonie@kernel.org>
---
 include/acpi/pcc.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/acpi/pcc.h b/include/acpi/pcc.h
index 840bfc95bae3..8b8f088b3236 100644
--- a/include/acpi/pcc.h
+++ b/include/acpi/pcc.h
@@ -16,7 +16,7 @@ struct pcc_mbox_chan {
 	u64 shmem_size;
 	u32 latency;
 	u32 max_access_rate;
-	u16 min_turnaround_time;
+	u32 min_turnaround_time;
 };
 
 /* Generic Communications Channel Shared Memory Region */

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm master
change-id: 20261216-mailbox-pcc-32-bit-8e392703abae

Best regards,
--  
Mark Brown <broonie@kernel.org>

