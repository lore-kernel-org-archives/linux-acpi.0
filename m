Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180127;
	b=GolRyOMC/htQ08FQt45QWE16Z5fQnhWKJxGwbXjvidNa0kQcTeoiVUjXx046HCJc+Y9S
	 fuVlajrW4OSWEmLv/HeViI7rh35r5ge/7svynckAwwQTU/CpebN4Yyq8GWagJ0XnunTci
	 IA43PZ9uwlqwMEBypCzl4OA1ctulpI0VGHz4CRbkpPiQHZa4gn4fV3Ip/DA577gh4aeAh
	 on0I0g+rLRqby+gYeaiM7lsjwUcCjgKOnL742kleuhDinzZrRQ8IzU2+mL/eP7DCmZ1sU
	 +bOAsrfSTqjlPa5bUxs/qIodQrPoe29xJfqePmDlnq5iz3VyfAR0T7chevVVYpRBDWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JGXOtB8JbJ58Qzg3a8LT4+412PjyMqIFhhfR4cvIpgo=;
	b=TvK0cYDS+gSx4vYxxVLjVtsjcQBNcK6lGOLdRhwp41mgb0poJkotYnmE4J1SFxHlxMnc
	 CNqzw58D60kxNL5MLJRQf89fY4+mV8vYA4j4rPQqCfwVv3zpnxJ9Lv8a5TZFKpLF7pidA
	 OVVEHNMvY32MYdE8o9zJfOllkE6PoXob4BgbzfQM078kHUzgId6CzrrqJSKJO50LI4rce
	 Fi2ytSC0C6nT0b3O0ASxXeJwPlMh1/g7ms0W/QPFu1vDmRonIS8JvvNh2k4V8kBI7y4OS
	 EJQu5haQtTx3915/nMj6s0RcI2CBzl1HlXOOlS3ON6Bf+o7gF/jBPIt0Qe1YDI2m+9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W0VMQ7v/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338B2606A31D;
	Sun, 13 Dec 2026 16:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0VMQ7v/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16BDA1F00936;
	Sun, 13 Dec 2026 16:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180126;
	bh=JGXOtB8JbJ58Qzg3a8LT4+412PjyMqIFhhfR4cvIpgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W0VMQ7v/BpaXKN1znV5hchomU+3RMg8ld89g/yJIgyTV1SDskxPyngt5VMg1Z2bKS
	 XAs7O4YyoKX5ISF6XaUvv/RVCEUxzaNnSnrzTPlCrlnW/OpkZzW1jNg3n6ZCFgM3o8
	 F+AmdOwf63rx7ZtDGxK0O8+6d+nPTDAsTwW4P9EgMPTdG0CBjOJ/wMG7ta6dRJKLDp
	 Quat0GbXmEUBNCveBmVoQFzZxp7kKg1XIombMiS2MDryn1VXZpxAOTFtwL8o+Eg9Ap
	 rMLmULLx3D+vTMyMI18l8HKjIIx9/NF2IXPYiUZDOw2pLzpRdQgZazhXoUYWSvluWu
	 16ZOhCsDuSu4A==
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
Subject: [PATCH v3 2/9] gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
Date: Sun, 13 Dec 2026 16:40:29 +0000
Message-ID: <20261213164134.3360665-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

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

