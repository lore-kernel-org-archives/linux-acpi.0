Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.31.205.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768014;
	b=oOAeG3uW3Y41uyOcF0tLPKWQL2MYygyhZX8apo44rrD86Ngqc7FO6VdQHqmc6oG6d6Fz
	 sQtYDJ3J+RlbiZSAp6eYR7wdZsivjCUG1BCotiaec4lsrAob6XgIaJtV8XHRIg1WelJpn
	 zIeYAq1waCdW6bthfyJ9+ucSuR1MAXVXCTRpvE8KImO1Z5KYaGGrZMFwv+F6Lhzf5fylq
	 gZUf0r30Z+FFaSqqnlOPdjZSmlN01YzvOVmHahy4lVMJ6WseT0z4eUmkAmQXA8O/DVBUz
	 HaJgpnHXaju0YxK4LOsr4jrA6pZVhLcjCHb2ob0r98rYLssduVf82nyF3IBf4jRZj4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768014;
	h=DMARC-Filter:X-KumoRef:DKIM-Signature:Received:DKIM-Signature:From:
	 Date:Subject:Message-Id:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Feedback-ID:X-Complaints-To:X-Job:X-PM-Message-Id:
	 X-PM-RCPT:X-PM-Message-Options:MIME-Version:X-virtual-MTA:
	 X-PM-MTA-Pool:Content-Type:Content-Transfer-Encoding;
	bh=Rl2KHVO1LglwUKW0ZjKbCnXwPyxikuM1paTy0pmefsg=;
	b=l0erJkcOMwEjalr05/JKW5SsLYUvLwoVWgBDJxl6vb4V311K/MyvHEO9UAJPrEYI4L7a
	 8Xt9S1JBBR9ZIpka5F1CyH/0h2XzAvTfheeOK+vojAB0zgG5F+qeEPGRFigC7giRIqZ/G
	 fxX4Gcig4Z98JYZrSXWwxeLUHAmWqjlbT1OZCKtqKLuKa3zk+vpAXsBBlYehiFdllTb+y
	 aMTmFDNRpxjhAC84Bl+uTH9C7ahaAYmr4Z+E30jMugNKgI7x2NzxGmrQg0DXr5+dmGHen
	 SZGDniuazEJF2+mNHI+rRYMY00BR3ZeniPGGPc+heBeQaxDLpjPr738azvzDwkoWnbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=brokengadgets.io;
	spf=pass smtp.mailfrom=pm-bounces.brokengadgets.io;
	dkim=pass header.d=pm.mtasv.net header.i=@pm.mtasv.net header.a=rsa-sha256 header.s=pm20250806 header.b=CtFdyGhE;
	dkim=pass header.d=brokengadgets.io header.i=ian-linuxml@brokengadgets.io header.a=rsa-sha256 header.s=20260408040707pm header.b=cxoX+ZVF;
	arc=none smtp.remote-ip=50.31.205.207
Received: from mta207-ab1.mtasv.net (mta207-ab1.mtasv.net [50.31.205.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF12606A31F
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 01:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=brokengadgets.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm-bounces.brokengadgets.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.mtasv.net header.i=@pm.mtasv.net header.a=rsa-sha256 header.s=pm20250806 header.b=CtFdyGhE;
	dkim=pass (1024-bit key, unprotected) header.d=brokengadgets.io header.i=ian-linuxml@brokengadgets.io header.a=rsa-sha256 header.s=20260408040707pm header.b=cxoX+ZVF
X-KumoRef: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibGludXgtYWNwaUB2Z2VyLmtlcm5lbC5vcmcifQ=
	=
DKIM-Signature: v=1; a=rsa-sha256; d=pm.mtasv.net; s=pm20250806; c=relaxed/relaxed;
	bh=Rl2KHVO1LglwUKW0ZjKbCnXwPyxikuM1paTy0pmefsg=;
	h=from:to:subject:date:mime-version:content-type:sender:cc:date:message-id;
	t=1798768013; x=1799372813;
	b=CtFdyGhEuApuN+WfGeJV+3zHspYARzNY4JBj5o/PYWsVK+Cj6QL4aMYgvU2gNvR+Z5YJmkDlT
	bt5+GAC4TNmOnXGl9Lt6xWxJOYPnxDqq71UHXhQByp3SnJEBaOsit8fqiU16MZqwFhjIz0unWIK
	2nEQMh5XzlmAZQ19iRTTawGoiG37l7J1/FMkmxgRoPvN+Ssspx95gNKeP8CsQ98KpbH1ZNKUDMu
	uGnyu5NADu2Ns5fmIl2uPlcBUDLxTtkhnZF7B0IbdyY/RHFWbatkeuVh4CH4cy5htynrKKs8sEE
	ZAOJA3PJbzgvyT+e/uNCDd7ikdQXcQOvLXGSIkWbXD0w==;
Received: from ip-172-26-23-94.us-east-2.compute.internal (172.26.23.94)
  by production-pmta-useast2.internal.postmarkapp.com (KumoMTA 10.97.243.192) 
  with ESMTP id 3845fb89058511f2b66902fff743b9cf for <linux-acpi@vger.kernel.org>;
  Fri, 1 Jan 2027 01:46:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=brokengadgets.io; s=20260408040707pm;
	c=relaxed/relaxed; i=ian-linuxml@brokengadgets.io; t=1798768013;
	x=1798940813;
	h=date:date:from:from:message-id:reply-to:sender:subject:subject:to:to:cc:
	feedback-id:mime-version:content-type:content-transfer-encoding;
	bh=Rl2KHVO1LglwUKW0ZjKbCnXwPyxikuM1paTy0pmefsg=;
	b=cxoX+ZVFxlVD8N6ucdxyk8o1HWNyxXWRrJpoWr4mIhmFN8hdW+ZMNJIfwyqyaaTzoW/UE8LsHz9
	PKUrQ0eITnuIKnjn0/MLbhJlGJ/8NJPFLx0Z0nCNnt6FSC8gTmbSMddVrSRqOEnepN9NSQywJ9255
	+Jz48ii26QUOQLkFUZ8=
From: Ian Trentshire <ian-linuxml@brokengadgets.io>
Date: Fri, 01 Jan 2027 01:46:52 +0000
Subject: [RFC PATCH] ACPI: EC: Log AML query evaluation failures
Message-Id: <98aa028e-969a-4d19-93f6-192aa9ea1304@mtasv.net>
To: rafael@kernel.org
Cc: lenb@kernel.org, linux-acpi@vger.kernel.org
X-Mailer: git-send-email 2.56.1
X-Developer-Signature: v=1; a=openssh-sha256; t=1798767888; l=3495; i=ian-linuxml@brokengadgets.io; s=linuxml; h=from:subject; bh=Oq1/ENzVWRhd5PzEQHDXn7jW63pI4tmaqeAD/kxID/U=; b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgOfQMPL59JvOnii89ST5yMg2yp3tvH ykw/mgxmjcSSIkAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA QJ1Zb5wjA78i5lO0hfyvps1gjThryMbvbzHVX/+E4bG5TeD5O81ydwYt/cmZ0u7k/51lW/baKqS mxq9iyqPyVA8=
X-Developer-Key: i=ian-linuxml@brokengadgets.io; a=openssh; fpr=SHA256:n3wOBvGgWZ5NPlv9uTYVk6ruJO8qOUcW0RjvKyZ7S10
Feedback-ID: s18830016-_:s18830016:a502405:postmark
X-Complaints-To: abuse@postmarkapp.com
X-Job: 502405_18830016
X-PM-Message-Id: 98aa028e-969a-4d19-93f6-192aa9ea1304
X-PM-RCPT: |bTF8NTAyNDA1fDE4ODMwMDE2fGxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3Jn|
X-PM-Message-Options: v1;2.F3RPUQpW4_wV4QwPNw1kqA.PpWh7iNcN-j1DbE84AVzSnEsltanvvGxjQ9pgMU1p3VgJHPvRn4K2geYjd6EljHFKIikhg1W5gpIYveekXUgRbGMLajIFtKjZgbevf95yAOQnxoK4svJPd1QeklCS_Q-iW77xEDl5iOXKYm7tHKZ-UsKEecmyn1qdOJjWuI6yOLz9JfRLh8QIG0lcbIv_JcI
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-virtual-MTA: mta207-ab1
X-PM-MTA-Pool: transactional-3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

The EC query worker currently discards the result of AML method
evaluation. The existing started and stopped debug messages describe
the work item lifetime, but a stopped message does not indicate whether
the evaluation succeeded.

On an MSI Delta 15 running Linux 6.18.71, a retained trace has ten
instances of query 0x9a being scheduled, followed by a SystemCMOS
region handler error and an AE_NOT_EXIST abort of _Q9A. For example
(hostname and pointer token redacted):

[28846.111085] ACPI: EC: Query(0x9a) scheduled
[28846.120556] ACPI Error: No handler for Region [VRTC] (redacted) [SystemC=
MOS] (20250807/evregion-131)
[28846.120651] ACPI Error: Aborting method \_SB.PCI0.SBRG.EC._Q9A due to pr=
evious error (AE_NOT_EXIST) (20250807/psparse-543)

Capture the returned acpi_status in the AML branch of the worker.
Log failed evaluations with the query number and ACPICA exception
name through the existing event debug facility. This provides a
query-specific diagnostic without changing evaluation count, handling,
callbacks, or workqueue lifetime.

Tested against the ACPI maintainer tree at
2e13bf5f7450a05370abd83c2518b83e6ff698b2 (Linux 7.4-rc6):
compiled drivers/acpi/ec.o with and without CONFIG_DYNAMIC_DEBUG;
booted baseline and patched minimal kernels in QEMU. A test-only
fixture dispatched the real EC query worker against actual AML.
An unhandled SystemCMOS region returned AE_NOT_EXIST, and a divide
by zero returned AE_AML_DIVIDE_BY_ZERO. The patched worker emitted
the corresponding query diagnostics only when debug was enabled.
A successful AML method and a registered C callback completed
unchanged, with all query work drained. Additional object builds
on x86-32 and arm64 and Sparse checks passed. The QEMU test also
passed with SMP/PREEMPT/lockdep, on a uniprocessor configuration,
and on linux-next (next-20261229).

The same logging change, backported to Linux 6.18.71, was also
exercised on the MSI Delta 15. Two naturally occurring 0x9a queries
produced the new query-specific AE_NOT_EXIST diagnostic, and an
ordinary 0xa1 query completed without a failure diagnostic.

This doesn't change SystemCMOS handler scope or the underlying AML
and is not a proposed fix for the firmware error itself.

Tooling disclosure: I used ChatGPT/Codex to analyze the worker,
prepare the patch and draft rationale, and construct the isolated
Kbuild/QEMU/ACPICA reproduction and verification. I have reviewed
the patch and its rationale, approve their content, and take
responsibility for this submission.

Signed-off-by: Ian Trentshire <ian-linuxml@brokengadgets.io>

---
 drivers/acpi/ec.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
--- a/drivers/acpi/ec.c
+++ b/drivers/acpi/ec.c
@@ -1154,10 +1154,16 @@
=20
 	ec_dbg_evt("Query(0x%02x) started", handler->query_bit);
=20
-	if (handler->func)
+	if (handler->func) {
 		handler->func(handler->data);
-	else if (handler->handle)
-		acpi_evaluate_object(handler->handle, NULL, NULL, NULL);
+	} else if (handler->handle) {
+		acpi_status status;
+
+		status =3D acpi_evaluate_object(handler->handle, NULL, NULL, NULL);
+		if (ACPI_FAILURE(status))
+			ec_dbg_evt("Query(0x%02x) AML evaluation failed: %s",
+				   handler->query_bit, acpi_format_exception(status));
+	}
=20
 	ec_dbg_evt("Query(0x%02x) stopped", handler->query_bit);
=20

base-commit: 2e13bf5f7450a05370abd83c2518b83e6ff698b2
