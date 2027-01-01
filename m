Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840291;
	b=qE0zgnVd9jaGHafI/hw+ChBHopE+L5nABq6NcQLWlJkSkoKNCNVuei3uWLvttSTkSDj9
	 hjbZXyKvF/Vt972jNfWN95Csq9D9BrQjSEk3bt8fO/CRJ18U7DPDXEUpWZ+Rmw+qGJIc1
	 In4ZBxKz/DisM8K9BfpxC+SfHRmd5amT0fGno6ZV1nvfdlKazIe3G2y4dLrg+msPoEf3v
	 PzG8UrfJ8kgTLp5l8oUMWL700ObgjJm2ZSoRbW0fotLpngrkdo7PycEJPCLorbZxSnzm4
	 vgfo50I8ZYHVbOTttEUqHyH8y0wh/AKJeqSu5uGe6zn6xAanMqFLnwBPyNiloLA7i8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k2l3z2yGZkf109qiF+aZ4u5bHjNFH/IAwBdqVXyCq08=;
	b=knM3YmWTe9xPy83mEIcg+fOEUO07i7ZFI0iDdy7GhFfpsxoVHXPc0y/vEocZ7YGLrbNh
	 NTc4Rqqn2gNzUHEN0USQKu1tYwo+0tOFMzhYoIbbHW9JmGEkhf2VVj7hkFgrDPn3XEzdm
	 CaBZXTFYOsT8Z+wDLpLHBAkmO7dQsoQy3JRfhVydOmmgiQdtWDxuKamRMOe47Ca3rOspO
	 aoMAYmFrN1g+hhBaluit2nekqfVCtCfjlGoF9faKb2qqVxmZ3Mve1BQjdyUsaOQCF1dCY
	 12K/lOskryvV7PUHuYpRl7NN9foHZrNcKMcef+Hw2b2N4vaBCM3t9DnZhA8vNWRH4fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xg5d716t;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EFD606A683
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 21:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74EFD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xg5d716t
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f2bff18be5so53361f8f.3
        for <linux-acpi@vger.kernel.org>; Fri, 01 Jan 2027 13:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798840290; x=1799445090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2l3z2yGZkf109qiF+aZ4u5bHjNFH/IAwBdqVXyCq08=;
        b=xg5d716t6ysOM0oukithGjGKsuaJl6U5eVIf8nD1UAPO29kEXSnxeDrkgqhBzmPabm
         s5ymGTxY2LSXq2mmZHwBJKrTCO2qcPcJ0W+87+Z3HiP/1Zlg95aqYjm3DI4RtFWF2Nia
         nzQnYvp4ySA85lNyEaRHEfZV4x8ekd2uvizBt7DN8XsBFGTgoSrassLWLQR7Q0mkxTk6
         g1BEx5jq0OOxLOm9Vej2ECASiqbHGPYyyxt2IBZdhc/Ub0waDA60f8G+TOK/1jRyP+IC
         js8Peinjn+EcrIVKb7x/BtoDFqJcKa0B7RMmx0e+EDJTlBI5oJiyrhexBjw/67+vuFWF
         C5Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840290; x=1799445090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2l3z2yGZkf109qiF+aZ4u5bHjNFH/IAwBdqVXyCq08=;
        b=OWsQUGaHiBqT5U4uH+TpagHfURZWNZRBg+X4kdvHRBTyaHjzL0qYIABpxQWCR4eXtA
         mgnpHrOYl7AlVQ8DzjHDv88isHc1GosbYY9HBz7wB9f1HLE0O9DTmmo738xGb5pcQtNT
         4h9c4tuza7kmRiAuBDoUnotZzftlFSPAbZLpbI4Psw/gVpx6xh3L7CbG7tAzn3gY2ZYR
         7RCNUcmdPogmg6GndNuOx2ieFyVthbULpyid/boTOmTh/cQMvRh5r7+8sUnRCAbulq6g
         Xqb5o6r7fgiDOgHKgvO0FfSPDd1yGHaPikCY9QNzBW5O5T8CYivbwOOhIy18Lba3iQ/j
         CFJg==
X-Gm-Message-State: AB4q+uG/ZEfGhggNbe+H1Ogw9emaAx9Ann3I1I12bAPQC2eF8Sq6deSx
	5qU54SUU7qxe86wW3JdLFJfERa3YtdM20z15qSUcq0kz1nDyrBKqYmXI
X-Gm-Gg: AZFdTZdWIhwIyDqtdjMWWQwVjOKUWhcNDHp9lf/WKGQ3OjPAOqWcbVlEHekXl15X7ZF
	JxN7F1aFqpFIAVfayHGeKGlqOoJ2K1+iJ4SSCiRrH38IA07aq86mpwQlkUVbbS9EINJ4Q3Gn0Yb
	BMryTPgZXN7xDfxV8LzqAArIJ5GJBXNyHmlLnyGuPP5QLQbYSKdzgZsoSZBIPRVHpQPLOHz+FGo
	JlOjVd83Yb1lGD2isH6HAM0GFbAV9ZD4VZ+EFmEftVFh5j+I1nKt9LmG0oTfBb9BfQ0PXRhLJdi
	2ee3eb+WKeR5hHiqHr0C20vColOQhlOsi/333Amx3ysL2ZmX3eN3qpzKeePdor4t7ZhLvc3ebDP
	a+c0uif6Q/Izlf9UF8+PiGhRWCFnO0smI6HYkd4M311kQSq9rceK3iIjj7xQXyihxDZZzFwlO8+
	Z4vkaq1gmyHFObiYRQc2NfCWqZjoSU34cvkh3K571axsQZN26YKEJzSzEhcn05lCKuyBfcjSz8a
	L1HvyeaaZJY2/OlZtgWH+xIvmtLWtvvv7oHmddKsLyQ7wMIRNyOIsUVqEPckifWr/2tJ5R+5Byp
	vX3wPAAbRcddzP8Fk6bdN2BAaSvxLwYeZMnvshu5hU+p6bnMWullIr39q44lCi4ET5BqVhBHNoU
	7LaKei+Lmyj5sn9fodDrVUj7xzpSXCeeu1Bk4zPTNDVUasE4eq2DYeY9Gkw==
X-Received: by 2002:a05:600c:4fd6:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdcf8b1971mr510733455e9.22.1798840289828;
        Fri, 01 Jan 2027 13:51:29 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:8f63:31aa:646a:d6be:36ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm872161115e9.7.2027.01.01.13.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:51:29 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	rafael@kernel.org
Cc: linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	lenb@kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	andriy.shevchenko@linux.intel.com,
	bartosz.golaszewski@oss.qualcomm.com,
	dakr@kernel.org
Subject: [PATCH v10 1/3] platform/x86: x86-android-tablets: Associate GPIO nodes with suppliers
Date: Fri,  1 Jan 2027 22:51:22 +0100
Message-ID: <20270101215120.1106701-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101215120.1106701-5-mauriziocasciano7@gmail.com>
References: <20270101215120.1106701-5-mauriziocasciano7@gmail.com>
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

GPIO controllers are already registered when the tablet driver
attaches secondary software nodes. Setting the secondary pointer
alone skips software_node_notify(), so fw_devlink cannot resolve
the supplier device for GPIO references to those nodes.

On a Yoga Book X91L with the two actuator clients described by
software nodes, both probes remain deferred waiting for INT33FF:00
and INT33FF:01 even though both controllers are bound.

Use device_add_software_node() to notify the software node core and
pair it with device_remove_software_node() in the existing cleanup
action. Keep the node group registered until all nodes are detached.

Fixes: 37e586675993 ("software node: add fw_devlink support")
Cc: stable@vger.kernel.org
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
OpenAI Codex assisted with the code, validation and description.

 drivers/platform/x86/x86-android-tablets/core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
index 5cd200489ee2f..54b75bdc60ff5 100644
--- a/drivers/platform/x86/x86-android-tablets/core.c
+++ b/drivers/platform/x86/x86-android-tablets/core.c
@@ -378,7 +378,7 @@ static void gpio_secondary_unset(void *data)
 {
 	struct device *dev = data;
 
-	set_secondary_fwnode(dev, NULL);
+	device_remove_software_node(dev);
 	put_device(dev);
 }
 
@@ -428,7 +428,9 @@ static int gpio_secondary_fwnode_init(struct device *parent,
 					     "No physical device for ACPI GPIO dev: %pfwP\n",
 					     fwnode);
 
-		set_secondary_fwnode(phys_dev, fwnode);
+		ret = device_add_software_node(phys_dev, *swnode);
+		if (ret)
+			return ret;
 
 		ret = devm_add_action_or_reset(parent, gpio_secondary_unset, get_device(phys_dev));
 		if (ret)
