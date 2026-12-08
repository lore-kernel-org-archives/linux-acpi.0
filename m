Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740682;
	b=IJHLZ/gPhc+XTzetW0Myx7RGkem86gifCZSwARggg+dSHeA4hZj51yIH8Phc5ExyhB+R
	 tZbcB5zs9cGaAh5dJa5Mk9eygH/Gm8/mAEcQo3eLIaBFf9G0brVCOaK1oN+GndgCH3xjW
	 tqfojasgg85ON/NTbxWuMnZZ9IZqslu6FKfPo+YBi0zbRxC8PklzA/h1Lvn1CJyyI9BmH
	 HntARMw133Qs0AxUyrve7F8duZ8pihQuVp/1/sqvmGsju6YwdkTvPw4jeZ9xGFvNt6b9o
	 yBxSP8942E+y12GSF7SNUOGqqQXJ5RYEJD/qcyqnP9/g21ZdXXJCRFs9VzkB6+1h3dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=94yrUL174QL3QG2yTJQSSEMNOTfTZdgqiubQ6XXuDh4=;
	b=EFhld6afSRTXJEnPOdoeePWslhn1pXEPdDSEZQDiEB5idMncs8P0IPji4n4shtbE099E
	 FjdXl2UpCiYbRXmTr6dI+oOC3/t+FOnYefS8P7R9MEc9MnKOdXF0XLzmA8qna++c8x3IO
	 PLZnBqte6r/5gfY6fU9XHPhuYVMRM2zk5onOsQRcZfGPJv495uBrDBHpyysPkeYZXzia1
	 u8zliqI5InOcOfaxajZ87PHz8Dzo4Vb9TTxO2JcdobwzgmSV94dVvO2aU6+9u/DIgg1kU
	 C4GKmRbyPMatU5qkZVK7LZSYDGLsV/5WxzqmMyE3mopiSZIUTxo/9x7zyx1HQj24XOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWiBYWcO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492A5606A31D;
	Tue,  8 Dec 2026 14:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWiBYWcO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7661C1F00936;
	Tue,  8 Dec 2026 14:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740682;
	bh=94yrUL174QL3QG2yTJQSSEMNOTfTZdgqiubQ6XXuDh4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iWiBYWcOVMnP3XWAw2erVEfDh9b1kCsapOFEVpoulZCZTnV3fFLo6d17pNbYdb4b0
	 9WxIF7vY/BQ4vPw3wCDwpiYqukb1ehQwSDq/xbCt7nM4zRGWhFQs2dYwnV9vjz/fOd
	 1LGbq6UJpnHBHdhJNCsgtj68dZ3cQarHOVXyBrKeov0aptZPzoS5ULzgH1AWUde0KB
	 GzKU5jthcFcpleE/2n2kAYdg/KIG5XikBYpFI+NZgON3xxVrsBzr3YARWvHNzcLPfy
	 K+x3ycboThbuZ8LN1tNTsSzTohXrydSPm56cq6yRMhUCIvsNVztPHQIw+7V4+XtA4/
	 4IWFAQNlrV00g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Mika Westerberg <westeri@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-acpi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/9] gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
Date: Tue,  8 Dec 2026 14:36:22 +0000
Message-ID: <20261208143729.732005-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208143729.732005-1-lee@kernel.org>
References: <20261208143729.732005-1-lee@kernel.org>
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

acpi_dev_gpio_irq_wake_get_by() obtains a descriptor from
__acpi_find_gpio() without holding gpio_devices_srcu or acquiring a
reference to desc->gdev.  Because acpi_get_gpiod() releases its
gpio_device reference before returning, a concurrent GPIO controller
unbind can free gdev and gdev->descs before gpiod_to_irq() and the
subsequent descriptor configuration helpers run.

Expose gpio_devices_srcu internally within gpiolib, guard the
__acpi_find_gpio() lookup with gpio_devices_srcu, and acquire a scoped
gpio_device reference via gpio_device_get() before leaving the SRCU
read-side critical section.

Fixes: e348544f7994 ("gpio: protect the list of GPIO devices with SRCU")
Closes: https://sashiko.dev/#/bug/linux-97d822c4-1532-47ad-ab8d-717448607bc1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rewrite using scoped_guard(srcu, &gpio_devices_srcu) and __free(gpio_device_put) per Andy Shevchenko

 drivers/gpio/gpiolib-acpi-core.c | 15 +++++++++++----
 drivers/gpio/gpiolib.c           |  2 +-
 drivers/gpio/gpiolib.h           |  2 ++
 3 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/gpio/gpiolib-acpi-core.c b/drivers/gpio/gpiolib-acpi-core.c
index f94f456dbe5f..4737963e9acb 100644
--- a/drivers/gpio/gpiolib-acpi-core.c
+++ b/drivers/gpio/gpiolib-acpi-core.c
@@ -1029,10 +1029,17 @@ int acpi_dev_gpio_irq_wake_get_by(struct acpi_device *adev, const char *con_id,
 		struct acpi_gpio_info info = {};
 		struct gpio_desc *desc;
 
-		/* Ignore -EPROBE_DEFER, it only matters if idx matches */
-		desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
-		if (IS_ERR(desc) && PTR_ERR(desc) != -EPROBE_DEFER)
-			return PTR_ERR(desc);
+		struct gpio_device *gdev __free(gpio_device_put) = NULL;
+		scoped_guard(srcu, &gpio_devices_srcu) {
+			desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
+			if (IS_ERR(desc)) {
+				/* Ignore -EPROBE_DEFER, it only matters if idx matches */
+				if (PTR_ERR(desc) != -EPROBE_DEFER)
+					return PTR_ERR(desc);
+			} else {
+				gdev = gpio_device_get(desc->gdev);
+			}
+		}
 
 		if (info.gpioint && idx++ == index) {
 			unsigned long lflags = GPIO_LOOKUP_FLAGS_DEFAULT;
diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index fe2d67c5f8a4..972d1efd36af 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -102,7 +102,7 @@ static LIST_HEAD(gpio_devices);
 /* Protects the GPIO device list against concurrent modifications. */
 static DEFINE_MUTEX(gpio_devices_lock);
 /* Ensures coherence during read-only accesses to the list of GPIO devices. */
-DEFINE_STATIC_SRCU(gpio_devices_srcu);
+DEFINE_SRCU(gpio_devices_srcu);
 
 const char *const gpio_suffixes[] = { "gpios", "gpio", NULL };
 
diff --git a/drivers/gpio/gpiolib.h b/drivers/gpio/gpiolib.h
index d5eb47e5c517..258db09ca02a 100644
--- a/drivers/gpio/gpiolib.h
+++ b/drivers/gpio/gpiolib.h
@@ -283,6 +283,8 @@ int gpiochip_get_ngpios(struct gpio_chip *gc, struct device *dev);
 struct gpio_desc *gpiochip_get_desc(struct gpio_chip *gc, unsigned int hwnum);
 const char *gpiod_get_label(struct gpio_desc *desc);
 
+extern struct srcu_struct gpio_devices_srcu;
+
 /* With descriptor prefix */
 
 #define __gpiod_pr(level, desc, fmt, ...) \
-- 
2.56.1.987.g2ec0ab4260-goog

