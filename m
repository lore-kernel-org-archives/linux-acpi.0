Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009116;
	b=r1/CaHa5Gw9jC4ak1O0hHW8Q3kW90ShHJ2AYSLAcuHWUGvFySvD06qD0lzc9Sf5jkO1c
	 ak5xv2WybYNdY0oU1oO5ZeZeufv34q3vQxqG9PZDyaHv7133IsFAhC/QXWNlWCXrrWVjA
	 koOwuG2XMqr8c5uPrx4IidokQjNTJB2I0sbHE97QJk4qvJNkaLT0WCmYNeoNslq1PCfV+
	 W8S5E/E13M3pcxzXPAOCxjN5UO30GkEvqJ7r6U+IKdhN1gsGQgkMX2Nqy3xtEOTwUSTR4
	 Yc0rHLtsQ1u6aeSZ/2XXOskw3RWTAcKWgGO+ItipLrGC+3tLyA0W0TCcVPrL9hQxjXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009116;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0cfpKDg8+vBi7WdSakTpIJDTFzc9bQL3xBYLmZgtLKE=;
	b=Co4Kc5+UhcGGYhdGbgjKO7lhgYGZgY9lCP4aoyUfa6MFVb1sINGYyYU5yvlYiqKUC2jw
	 eBOcMWPOBiPGDZex1BLBuE2BsyaCShuZBYzeid4TJowZdD8CdsgEVFBP4raDnojPldK05
	 rpeKcVlrWBilgQPd72g2YP0mLoRV9y/TgKIwDlToWhO92mv73aB+4rNowMof27zlHvdKX
	 Vw5a4PR2rniOW/BVuLbLUlt1ta83hoLHbOEbRQb3dBRianrF9NbxUrzhQ3WdBzJ1fH0ic
	 /M9eXgQyuwZvoQT9/yy5cz4hkeT0dtZjAgF83hh1Io2rkDIQ3RK8JBCoNvHFMztdTkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.219
Received: from out28-219.mail.aliyun.com (out28-219.mail.aliyun.com [115.124.28.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D08260A263D;
	Wed, 23 Dec 2026 06:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D08260A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2349804|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0123915-0.00104607-0.986562;FP=7046805533467951310|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uP7X_1798009104;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uP7X_1798009104 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:25 +0800
From: Lin Wang <wanglin@open-hieco.net>
To: Borislav Petkov <bp@alien8.de>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>
Cc: Pu Wen <puwen@hygon.cn>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Tony Luck <tony.luck@intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Mouse Zhang <zhangzihao@hieco.com.cn>,
	x86@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux1394@lists.linux.dev,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 11/11] x86/amd_node: Limit SMN root discovery to AMD devices
Date: Wed, 23 Dec 2026 14:58:00 +0800
Message-ID: <20261223065800.470334-12-wanglin@open-hieco.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223065800.470334-1-wanglin@open-hieco.net>
References: <20261223065800.470334-1-wanglin@open-hieco.net>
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

Hygon CPUs no longer set X86_FEATURE_ZEN, so amd_smn_init() skips
them. There is no reason for the AMD root search to claim Hygon
host bridges.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
---
 arch/x86/kernel/amd_node.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/x86/kernel/amd_node.c b/arch/x86/kernel/amd_node.c
index b7926ba3610a..cb171a7e69e3 100644
--- a/arch/x86/kernel/amd_node.c
+++ b/arch/x86/kernel/amd_node.c
@@ -229,8 +229,7 @@ static struct pci_dev *get_next_root(struct pci_dev *root)
 		if (root->devfn)
 			continue;
 
-		if (root->vendor != PCI_VENDOR_ID_AMD &&
-		    root->vendor != PCI_VENDOR_ID_HYGON)
+		if (root->vendor != PCI_VENDOR_ID_AMD)
 			continue;
 
 		break;
-- 
2.43.0

