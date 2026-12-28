Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469762;
	b=YlqZ/UbSMVGuG/3F7nsufgKFFFpXOgteWIKlIx5MAj2vaq7lXR9Oztxsj1ivIV+zsSO3
	 XXKevzeFeplvDCGZr4/O87vTvViKzVIFCzfOPfs/7hErUCyu2kJBP4z5EZZnWBiYgsV/z
	 9qs3SnmDl9E1MMteQZs9lJBZvqSmV6dN2d2xWD3VSmEfQSWCkAIQSh7iq0q0Zwb5vHAJa
	 ypHAWOlZm3wqMt8rqfWfeu/yFVdV4/npO2cGYOj/U//4Ai57847eoEyRm7t//Bv/ClhHA
	 Ru4Q/v39kid1yHsxLMoDM3rxGtv5NGBxCaDDU4qwhGN7f/7VBCH8kDVHuTyUMyvZKKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469762;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UnND8bcPrM1YqhMzXMcTwPTm/ixwdjkNR7ha7ebzqac=;
	b=XWGAuQG68llh9S4nqDMe714N6KC/GBApRu0GS0nrxVu5dcaJEF+9+eiYJHeinYuEu2j3
	 lw0rIXlOCCw3s0rp8aufPeba6T2AIP5gOddSzvAjlS2bUdkkm2xz5r7CnZMXM+TxbNiVh
	 hMJD2lZxRrS+UQeLZdHQKwgOjY/AKcyBIdQpik6ks8sy1F396RvV93oG2G3AfNwzq4Y4Y
	 Z6SI8k7SeobPd0DzI3BSort4hNb0HW3v2HJcJh1PZ3V8aiVCHnG01Nl7jgQI/K6MjfFNv
	 Z3TF16EjjJA18exXbsCVF5/mEITGLZ0peYeqFeUWEcg4oayaeUGGDFRBDMbViu+OTOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mA+uK04L;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FE08606A31F;
	Mon, 28 Dec 2026 14:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mA+uK04L
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E57B1497;
	Mon, 28 Dec 2026 06:55:51 -0800 (PST)
Received: from cesw-lenovo-m90-1s-i9-03.blr.arm.com (cesw-lenovo-m90-1s-i9-03.blr.arm.com [10.164.19.7])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 563223F673;
	Mon, 28 Dec 2026 06:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798469754; bh=ofQ58JQBcST9kbKtAW/M70n3rmw8JghVRYTF7TLmeBg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mA+uK04LtAI4DUQkIbOPV9pPr6d7d79XCdkNpofPm+jgF51w076Yjg5FDoKBzrRzf
	 H2u80ruJ5K4RZOrpTMAppml2ecwP82QOJ6C38b1uL/ELE4LdtYATBK26Mxz0oj+2Qc
	 630ZXk/hxYGkks33m+4rSCjcKDmk0wQ/nMFWY3Z8=
From: Omkar Anand Kulkarni <omkar.kulkarni@arm.com>
To: sudeep.holla@kernel.org,
	jassisinghbrar@gmail.com
Cc: linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	james.morse@arm.com,
	Omkar Anand Kulkarni <omkar.kulkarni@arm.com>
Subject: [PATCH v2] mailbox: pcc: Use threaded IRQ for shared platform IRQs
Date: Mon, 28 Dec 2026 20:25:31 +0530
Message-ID: <20261228145531.507673-1-omkar.kulkarni@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123161231.3912629-1-omkar.kulkarni@arm.com>
References: <20261123161231.3912629-1-omkar.kulkarni@arm.com>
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

PCC platform interrupts can be shared with other ACPI interrupt
consumers. One observed case is a PCC platform interrupt sharing the
same hardware IRQ line with ACPI GED.

ACPI GED requests shared interrupts with request_threaded_irq() and
IRQF_ONESHOT. If PCC requests the same shared IRQ without IRQF_ONESHOT,
genirq rejects the registration because shared IRQ users do not agree on
oneshot semantics.

Commit 673327028cd6 ("mailbox: pcc: Remove spurious IRQF_ONESHOT usage")
removed IRQF_ONESHOT from the PCC request because PCC was using
devm_request_irq(), and IRQF_ONESHOT is only valid with a threaded
handler.

Use a threaded interrupt only for PCC platform interrupts that firmware
marks shareable. Keep non-shareable PCC platform interrupts on the
regular hard-IRQ handler.

For shared PCC interrupts, keep a small hard-IRQ handler that checks
whether the interrupt belongs to the channel and wakes the threaded
handler only for matching completions. This avoids running the full PCC
completion path for unrelated shared interrupts.

Multiple PCC subspaces can share an interrupt, and platform register
resources may be close together or shared by firmware design. Serialize
PCC register read-modify-write and error-clear sequences with a spinlock
so the threaded path does not introduce concurrent register updates
between PCC subspaces. The lock is not held across mailbox callbacks.

Tested on an Arm Phoenix platform where ACPI GED shares IRQ 13 and IRQ
14 with multiple pcc-mbox users. SCMI over PCC initialized successfully,
cppc_cpufreq was active, cpufreq policy reads completed, and no genirq
IRQF_ONESHOT mismatch, PCC timeout, IRQ storm, or lockup was observed.

Signed-off-by: Omkar Anand Kulkarni <omkar.kulkarni@arm.com>
---
Changes in v2:
- Keep non-shareable PCC interrupts on devm_request_irq().
- Add a primary shared-IRQ filter before waking the threaded handler.
- Serialize PCC register RMW/error-clear paths with a spinlock.
- Move platform IRQ ACK after channel/completion filtering.
- Add validation on Phoenix with ACPI GED sharing IRQ lines with PCC.

 drivers/mailbox/pcc.c | 71 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 58 insertions(+), 13 deletions(-)

diff --git a/drivers/mailbox/pcc.c b/drivers/mailbox/pcc.c
index cd51d8e9c665..701b38a00176 100644
--- a/drivers/mailbox/pcc.c
+++ b/drivers/mailbox/pcc.c
@@ -58,6 +58,7 @@
 #include <linux/mailbox_controller.h>
 #include <linux/mailbox_client.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
+#include <linux/spinlock.h>
 #include <acpi/pcc.h>
 
 #define MBOX_IRQ_NAME		"pcc-mbox"
@@ -115,6 +116,7 @@ struct pcc_chan_info {
 static struct pcc_chan_info *chan_info;
 static int pcc_chan_count;
 static DEFINE_MUTEX(pcc_chan_mutex);
+static DEFINE_SPINLOCK(pcc_chan_reg_lock);
 
 /*
  * PCC can be used with perf critical drivers such as CPPC
@@ -195,16 +197,23 @@ static int pcc_chan_reg_write(struct pcc_chan_reg *reg, u64 val)
 static int pcc_chan_reg_read_modify_write(struct pcc_chan_reg *reg)
 {
 	int ret = 0;
+	unsigned long flags;
 	u64 val;
 
+	spin_lock_irqsave(&pcc_chan_reg_lock, flags);
+
 	ret = pcc_chan_reg_read(reg, &val);
 	if (ret)
-		return ret;
+		goto out_unlock;
 
 	val &= reg->preserve_mask;
 	val |= reg->set_mask;
 
-	return pcc_chan_reg_write(reg, val);
+	ret = pcc_chan_reg_write(reg, val);
+
+out_unlock:
+	spin_unlock_irqrestore(&pcc_chan_reg_lock, flags);
+	return ret;
 }
 
 /**
@@ -268,20 +277,26 @@ static bool pcc_mbox_cmd_complete_check(struct pcc_chan_info *pchan)
 
 static int pcc_mbox_error_check_and_clear(struct pcc_chan_info *pchan)
 {
+	unsigned long flags;
 	u64 val;
 	int ret;
 
+	spin_lock_irqsave(&pcc_chan_reg_lock, flags);
+
 	ret = pcc_chan_reg_read(&pchan->error, &val);
 	if (ret)
-		return ret;
+		goto out_unlock;
 
 	if (val & pchan->error.status_mask) {
 		val &= pchan->error.preserve_mask;
-		pcc_chan_reg_write(&pchan->error, val);
-		return -EIO;
+		ret = pcc_chan_reg_write(&pchan->error, val);
+		if (!ret)
+			ret = -EIO;
 	}
 
-	return 0;
+out_unlock:
+	spin_unlock_irqrestore(&pcc_chan_reg_lock, flags);
+	return ret;
 }
 
 static void pcc_chan_acknowledge(struct pcc_chan_info *pchan)
@@ -318,9 +333,6 @@ static irqreturn_t pcc_mbox_irq(int irq, void *p)
 
 	pchan = chan->con_priv;
 
-	if (pcc_chan_reg_read_modify_write(&pchan->plat_irq_ack))
-		return IRQ_NONE;
-
 	/*
 	 * Initiator subspaces use this flag to filter shared interrupts. Use
 	 * READ_ONCE() to sample the lockless flag written by pcc_send_data()
@@ -333,6 +345,9 @@ static irqreturn_t pcc_mbox_irq(int irq, void *p)
 	if (!pcc_mbox_cmd_complete_check(pchan))
 		return IRQ_NONE;
 
+	if (pcc_chan_reg_read_modify_write(&pchan->plat_irq_ack))
+		return IRQ_NONE;
+
 	if (pcc_mbox_error_check_and_clear(pchan))
 		return IRQ_NONE;
 
@@ -351,6 +366,28 @@ static irqreturn_t pcc_mbox_irq(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t pcc_mbox_irq_thread(int irq, void *p)
+{
+	return pcc_mbox_irq(irq, p);
+}
+
+static irqreturn_t pcc_mbox_irq_handler(int irq, void *p)
+{
+	struct pcc_chan_info *pchan;
+	struct mbox_chan *chan = p;
+
+	pchan = chan->con_priv;
+
+	if (pchan->type == ACPI_PCCT_TYPE_EXT_PCC_MASTER_SUBSPACE &&
+	    !READ_ONCE(pchan->chan_in_use))
+		return IRQ_NONE;
+
+	if (!pcc_mbox_cmd_complete_check(pchan))
+		return IRQ_NONE;
+
+	return IRQ_WAKE_THREAD;
+}
+
 static int pcc_mbox_validate_signature(struct pcc_mbox_chan *pcc_mchan,
 				       int subspace_id)
 {
@@ -526,10 +563,18 @@ static int pcc_startup(struct mbox_chan *chan)
 	pcc_chan_acknowledge(pchan);
 
 	if (pchan->plat_irq > 0) {
-		irqflags = pcc_chan_plat_irq_can_be_shared(pchan) ?
-						IRQF_SHARED : 0;
-		rc = devm_request_irq(chan->mbox->dev, pchan->plat_irq, pcc_mbox_irq,
-				      irqflags, MBOX_IRQ_NAME, chan);
+		if (pcc_chan_plat_irq_can_be_shared(pchan)) {
+			irqflags = IRQF_SHARED | IRQF_ONESHOT;
+			rc = devm_request_threaded_irq(chan->mbox->dev,
+						       pchan->plat_irq,
+						       pcc_mbox_irq_handler,
+						       pcc_mbox_irq_thread,
+						       irqflags,
+						       MBOX_IRQ_NAME, chan);
+		} else {
+			rc = devm_request_irq(chan->mbox->dev, pchan->plat_irq,
+					      pcc_mbox_irq, 0, MBOX_IRQ_NAME, chan);
+		}
 		if (unlikely(rc)) {
 			dev_err(chan->mbox->dev, "failed to register PCC interrupt %d\n",
 				pchan->plat_irq);
-- 
2.43.0

