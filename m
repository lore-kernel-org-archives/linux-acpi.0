Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586260;
	b=CHlhTwqAeL091lWos+QVBGwFU65MsEt7K5K9AySiPFzIC0+Xdtwf26V5y5EwodrBGKsf
	 yZLJEg382CA4HX0ag51csni6eX5Kp3qkQkduAS1u2fTyopk4vGoaX9EBIEv3E8lRFdpxd
	 DU+5nnbKR7z8rbU0f6HV8gAx3NM97681+ws7ZXVrpT0o6dqiIRkjG84xhdJdpLJTVBPYn
	 GeP35BxCu+ha1z6lLj6AUbttHq4fVbAg8XnG+9Jp/mPlEB4wZsfkkfQXTQgW50gk2XuAv
	 3TS97ApKH7ZHAwYZ+5p/P/ngJzr2BmU6HoPKm9N3htsiA8nR8GaIXPpYe69vco1aIog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rqWYErzfz8TMFwOWQvW9cfBmklVCdB08dKGhvWpUGL4=;
	b=HhhCq4A2Vb/Cn9RFsBvOn1qY634BIgUhSBPlra2SKqsldsPCjXpjbI78bRaNMbNA8Cq8
	 AYAyM64ctrdssoV8AI6nEYm/cz5rsjLhNoGi+L6IOeBRV1Ac1KIKFjomknBtpsi+ITcF9
	 fta4QkMEASDm2Rp9sfMIbb6LxJmt8ELQg6oupAd7NQKq49LDi0I3Ss1Uyw/m74eRGe5sn
	 AthWJopDBTHMtJX06VDT2hNebdau37zqH0hUBs8k1MMpJRvkRxXHKFbTLfJmfIlx8P8Xz
	 OkwB2klIHKJCvpgZa43x7Y14tPjo448MnwbEqTLKN6lAdcnyJjAKH6pth01aL7KEJDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCYGFSZL;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F7F606A335
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 23:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F7F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCYGFSZL
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso52238005e9.1
        for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 15:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586258; x=1799191058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqWYErzfz8TMFwOWQvW9cfBmklVCdB08dKGhvWpUGL4=;
        b=CCYGFSZL4RM1pDTww8jUvbWsWbhuyevny0Sj0Gt67clhTVWFEq3ayvt9rjrETE2F6V
         ECxi7EkVXOOkUAeW38NUG65X2Xc1WuOmpnXv8tRgr3e64xWD3tiQb5qb3cUtdbXhaoX7
         tQRsCzFKtMUePS/12k1PxRxTlp9fX1ExuONBR0oheumM7YWNce+ERboW7k80EiraBFXV
         6yE0tBKM1oXDa1xl64C4FuLNd6Um+09FvsmG7ENk0sRUS/bp0nspLjyEPSwW6lHaJG+Y
         v0Q+MShPVyYaurT2/T8b0IfNX2tsZm1hifypvj3LzcMllDDe8+34M27GNkjbNSJ+foUO
         8Nfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586258; x=1799191058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rqWYErzfz8TMFwOWQvW9cfBmklVCdB08dKGhvWpUGL4=;
        b=hrcFv48IfP4WzOkM5n3MFIQenLPPN3rIldbfCaMw99WYsmVTgC3dRYx8Zvkc6SWQfc
         KWahDFTHBDpU6bWM5My/dyuxOpIYOkhgDPvjeTSoxmHNUVum3ke2GX1RHa1eMCVrV9sU
         +oBS1zooREE1oWbEuvZlTsoVpXV/kmRGMJJAn26Fz3bmKzLmiJaoEpA9iq6NKPp7tfK7
         m8Iv0dpdeP+gNQNHaNy5xPHwS/mMyivUesQYZCN5QSu2GDBxoA8ZAhzJQZVJ7VEAcMcA
         /mlVfktlom2h7LtFtJBpUesLosYeXurL7/T0CJ8kgCqo3MxnD05ve9qGrqgQsOqWQjoa
         PE6A==
X-Gm-Message-State: AB4q+uFClRugcqbzrfcDlyszxhd3B7LOv4kQQYgMDmTaDa/6nt3QQNgz
	Ud5eSV+8MsO8Ub1l/k+pJz6IGC4Z4VoVQkm1XwC1gy/Yd8fizECLVeYH
X-Gm-Gg: AZFdTZfb90MIUahwVa4h3xylDttee/dp1Ftja+M6rB1YUoP3CmYuxx11yz3l57fCdcS
	Hkb5Fx0G5ewa7OQD8flAHFCSH5CLbBZnfVNTm3/FxBr0LKRtjbANeHJKCUz8tqigJmoOuT83Su0
	hu5Ro5Z2DZMi59MbgJL51GpKvs07/d2JmzYIWWQlHTzZ8rbuxaXrsij9a3lULnJWgxa2M3Pj2Fl
	H4q3KfiWvUOKPahtLjl1S4htc+28xMrBVgs+N47qxzI3Tfr2rUkunqzabvm+KzxrnIPPjC80Uxo
	Wn7vPd96OgKRUkzu0l9U8feuRCyOpDm3JRxe+u0RJuGe6WgQXRJMQAS/Rqb/zmPQ1LEiwWegXcV
	/x4m1HugeYYbznhKLsPxfOpc+7ms8CufDN9rCwzLb04Oquj2+MLFUBaCOwzYCZvIagqg2HY+dva
	gs1OKJLIksUoBEYGx7q2RIyMyitPY6h8gWSyQ2jaNO41sMGIAGaUdYOD/yVBhkvzAS81XSru+ex
	RfsrKBnzkPAlmHrn3Rr4CHpuCWB2PODefSq6qhYptC2tf1sMU5UzC1/+ShiqBAHt4V1OrbVYLZ3
	4DRcewj+K0d4tkx1GmoMXA9eMz7otNRMmnTHRx+MKNZ2fY34x8V5vQBevArbWHug3l89+VhZmkY
	wnQ/+R8GgtKPN8du/isEu3Gphaa5SLw/o1Ss=
X-Received: by 2002:a05:600c:638e:b0:4bd:8006:aefb with SMTP id 5b1f17b1804b1-4bdcf8e49b7mr393673805e9.28.1798586258057;
        Tue, 29 Dec 2026 15:17:38 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:3806:90af:2475:93d7:991b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1044406265e9.8.2026.12.29.15.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:17:37 -0800 (PST)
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
Subject: [PATCH v9 1/3] platform/x86: x86-android-tablets: Associate GPIO nodes with suppliers
Date: Wed, 30 Dec 2026 00:17:30 +0100
Message-ID: <20261229231729.1593026-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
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
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
The two proposed DRV2604L clients reproduce the problem on an X91L
and in KVM. With this fix both bind under normal fw_devlink policy.
I also checked a simulated Cyberbook T116 GPIO keys path before and
after this change. I have not tested other physical tablets.

I asked OpenAI Codex to simplify the board changes following review,
verify firmware assumptions and test in KVM and on an X91L. It
helped write the code, tests and descriptions and analyze traces.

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

