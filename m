Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796540877;
	b=vk7su9CX+UbDaa9LRnNebl+o4AYIUA0Tf9ORBDirU+0xUm0wUTSICBp3i+OBsCqlXyHf
	 RoTkwUv45qXmuCH5XVhmW9q0B+id3iHLdwz3wCbopW6HutgxMkKS7fWbmyMYFaGEW+//I
	 YFvIIgjnm40Z3z4SQ+AVqkTflzK8EfH+uZgYv+SFAD82+deFp7fva4+/x6Pcz6FcA7p+C
	 n29iN/UZOmYIJZzRnTOj2F9KzvN210DJ+d9zt5RzPMWF8IhMwg4inikia3jozgbmb8onG
	 zZUJ4gDlaNLYCLsQmbnXC92CLznvVg6SSgSAYT0nB/6kwNHK/ApklHRI4YSrcReQtLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=G1lg4L8WuFri6efpvwoH6OtJVXEL5iHPHP50a4q4oOs=;
	b=EyKwd5isPJ2Hzmk2FrR4Qrn44UT06+J3QeBt3HuGe9KzfNWu168LkuwfFVc2Egyk07w5
	 geqoDqiAzoQqYUz6I72bL9iWwe7Oe25N13meZRTP05mLzS5g6sVUdlnQfSJjrOuFAQqnU
	 IARs4LqmfPNPrFc6Sag+VVievfZ8lov4UMMaJLdq28oM5smgRy2lv4kCPPzlTchGHutFu
	 nXdRGr0aEqw/4h0bTPjGHhs4FfP4u4gsLiUsYUdPqBpHM/sL6DfNFDyFvkVS+JDPsnPHw
	 i+Nh4GE+f9ibgwY1fDcP8VGOlIfaqzBglVa0I8T8w3vppLjFCl9Pb88/W+FjNUS73wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eB4Hf4Ei;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A1F606A31F
	for <linux-acpi@vger.kernel.org>; Sun,  6 Dec 2026 07:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eB4Hf4Ei
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387504e1934so2433884eec.1
        for <linux-acpi@vger.kernel.org>; Sat, 05 Dec 2026 23:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796540876; x=1797145676; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1lg4L8WuFri6efpvwoH6OtJVXEL5iHPHP50a4q4oOs=;
        b=eB4Hf4EivwPMG3vXgzzTuPCBas0yp3Tq4KRML+wn7ucUILHq+BAN4FKt7nTsUhPjMd
         urQlL/M8iUQWUeleXf98jT13ez1DUUHAFe9QWz/1dYVkRrCuWzOq1LG7q8GJBJxDDEhH
         jiYzFwKRKN9nBmgmpD6rlOlxN8Ksf10sbcNH+f0aCbx7A1ljmLKX+s8x14ddsZkHgkzB
         bdflNTB4SfNXXnC4Uba25lCy+DrmxnGF6yQIZEitTCFjdz7229k0MmPgcLp7RbfU466X
         v69mHvvTatsK21B4sOIW1pa1bJZag8Rq7ayrYlM3CznQNiKvRUYwGaL32qFYQSbMfePZ
         EPAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796540876; x=1797145676;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G1lg4L8WuFri6efpvwoH6OtJVXEL5iHPHP50a4q4oOs=;
        b=zlIZP0oA1z2Dcl6GXRYyctI7n911jsv6rxcwHdAd83+V4vF5LbV56utFeb/qcE1wmb
         EdvdaXEJ89Pujmu9BtS1HewMK4kvPoHZ89MarIgQgR+UwEpdXKFsGh62dd9zxmhT34iA
         4AYoeXyS3jMwlDbh3iNRo73ClyhXGuOu7BT3UjTS2DmkFeUSBNR0zb5eurazKCjazzi1
         BqVsBh0CtHhYhGBSv5D4jWaJ6EmnXgF/ZtI3XtCbDniK/9FlRWZsax9UbJYgTFezYl3L
         3xE1nlK8WFK0OZpfGC10BHOaTtr97geIXowsUUMMH1veZfIggc2sCGaTd3kUs+INMqD6
         8M/A==
X-Forwarded-Encrypted: i=1; AL+hErHHnarsJ1bwvmrG5+w4plWpITffTJc4pKXZRLWnJRkSHGlb7uGHVi85J9OAHGNIeEgF8qWViTh8/TGl@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ0gObpJTvIQpsSLKgk5E8pBuHWQG0AUDG4I+L7Vqvcd1btqs5
	dnb//VcZI1aM/7PQNoqJzBP00aWGsH7Jd43Ek3AojDDZnPr1DL2D/3fz
X-Gm-Gg: AZFdTZeq7uc1tQ0Jm53r9F8FHRbUQJ8/eEEF35E6zYl0CwsQzFgUdmKSOwmg7yXM5Zy
	LEG6lGB6iTeKwBoymjoFW0E+DcE0iw0MQpK41CvJd2oHjcEaK0C00nIhcOi3252PsbkXPDV/8NF
	9DiVygxeF/pl4wLs2eLKLTzMdMVSdA1KDaJyC/qqhozEzffyFoepAXIUB+GlJQlmvoJO47RlQls
	qGNMQQTOGEYeDq627Yls4V6dwbdsFFGBOwGMt49yP401/qvdKf9Kty0jpXZ+8rPf1x3vqqnUUbO
	X80M0gfuPkJgF+4bBmT8JkriT2Vwarn4dI+jwNri+EyA6udi2hV779xIt5U0koURy4drhVq144N
	5pTAhlhaCQ9XuoqlPIBIuaihfAb0fntawQERNKuicQHoQ/Og20fUBS5du7JPgQH0SCCzABCOTMd
	QQhct6n9LzTYeajdOnhLhVvGHKy+MMaqJ+Vx04nhjKePESeHhPaZPxccUDTwHSw+VYrgzEjry4Z
	Y0vBZY47Sk8zea1Q+zUk21VutOHJsg+Okv6tVTcVKxbbHC81EQaXgOCEQLV878G2rWW3u70gGNl
	RCTfp8Pkd2oZ/5anIi3nfnQD4tYJkzPKq2cFDcy4iFS+efVf7IVnpyHyDfka8o9MnmwSMg==
X-Received: by 2002:a05:693c:62dc:b0:386:c960:278 with SMTP id 5a478bee46e88-38752154359mr7297186eec.17.1796540876258;
        Sat, 05 Dec 2026 23:07:56 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9c1c:d617:9ac7:42d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm30352912eec.11.2026.12.05.23.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:07:55 -0800 (PST)
Date: Sat, 05 Dec 2026 23:07:54 -0800
Message-ID: <052097db57228acd881b7684032e7eb0@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	driver-core@lists.linux.dev,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/3] driver core: swnode: only release owned secondary software nodes
In-Reply-To: <DND6ANHABYLV.2KXFHPR0YSA58@kernel.org>
References: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com> <20261202-swnode-shared-primary-fix-v1-1-7ff23caaa1ed@gmail.com> <DND6ANHABYLV.2KXFHPR0YSA58@kernel.org>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Danilo,

On Sun, Dec 06, 2026 at 12:03:54AM +0100, Danilo Krummrich wrote:
> On Thu Dec 3, 2026 at 2:34 AM CET, Dmitry Torokhov wrote:
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index 44f79f427b6b..673dc5941019 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -5250,12 +5250,19 @@ void set_primary_fwnode(struct device *dev, struct fwnode_handle *fwnode)
> >  		dev->fwnode = fwnode;
> >  	} else {
> >  		if (fwnode_is_primary(fn)) {
> > -			dev->fwnode = fn->secondary;
> > -
> > -			/* Skip nullifying fn->secondary if the primary is shared */
> > -			if (parent && fn == parent->fwnode)
> > +			/*
> > +			 * If the primary fwnode is shared with the parent and
> > +			 * this device did not attach the secondary node, clear
> > +			 * dev->fwnode without leaving it pointing to the
> > +			 * parent's secondary node or modifying fn->secondary.
> > +			 */
> > +			if (parent && fn == parent->fwnode &&
> > +			    !dev_swnode_added(dev)) {
> > +				dev->fwnode = NULL;
> >  				return;
> > +			}
>
> I think the Sashiko report [1] is valid (though it was present before this patch
> as well).
>
> I think we need to preserve the borrowed secondary when detaching a non-shared
> primary, and ensure device release drops only references the device actually
> owns.
>
> [1] https://sashiko.dev/#/patchset/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed%40gmail.com

Right, I agree. set_primary_fwnode(dev, NULL) already preserves the
borrowed secondary when "fn != parent->fwnode", so the gap is in
platform_device_release() and i2c_unregister_device(), which call
fwnode_handle_put(dev_fwnode(dev)) assuming
device_remove_software_node() cleared any secondary node first.

Before I send v2, which direction do you prefer?

1. Track borrowed dev->fwnode pointers with DEV_FLAG_FWNODE_BORROWED and
   add device_put_fwnode() in a prep patch (diff below, against the
   series base). This also covers ipu-bridge.c and mipi-disco-img.c,
   which write primary->secondary directly without ERR_PTR(-ENODEV).

2. Move fwnode_is_primary() to include/linux/fwnode.h and guard the put:

	device_remove_software_node(dev);
	fwnode = dev_fwnode(dev);
	if (fwnode_is_primary(fwnode))
		fwnode_handle_put(fwnode);

   Smaller diff, though ipu-bridge.c and mipi-disco-img.c stay exposed
   until fixed separately. Those two can't set ERR_PTR(-ENODEV) ahead of
   DEV_FLAG_SWNODE_ADDED, since fwnode_is_primary() returning true is
   what keeps device_remove_software_node() from dropping their ref.

I lean toward option 1 since it makes ownership explicit instead of
relying on ERR_PTR(-ENODEV). Longer term it may be worth reworking how
primary and secondary fwnodes are stacked and refcounted, though that is
beyond a stable fix.

Thanks.

-- 
Dmitry

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..460dc2485160 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -5252,16 +5252,18 @@ void set_primary_fwnode(struct device *dev, struct fwnode_handle *fwnode)
 		if (fwnode_is_primary(fn)) {
 			dev->fwnode = fn->secondary;
 
-			/* Skip nullifying fn->secondary if the primary is shared */
-			if (parent && fn == parent->fwnode)
-				return;
-
-			/* Set fn->secondary = NULL, so fn remains the primary fwnode */
-			fn->secondary = NULL;
+			/*
+			 * Set fn->secondary = NULL so fn remains the primary
+			 * fwnode, unless the primary is shared with the parent.
+			 */
+			if (!(parent && fn == parent->fwnode))
+				fn->secondary = NULL;
 		} else {
 			dev->fwnode = NULL;
 		}
 	}
+
+	dev_assign_fwnode_borrowed(dev, dev->fwnode);
 }
 EXPORT_SYMBOL_GPL(set_primary_fwnode);
 
@@ -5279,10 +5281,12 @@ void set_secondary_fwnode(struct device *dev, struct fwnode_handle *fwnode)
 	if (fwnode)
 		fwnode->secondary = ERR_PTR(-ENODEV);
 
-	if (fwnode_is_primary(dev->fwnode))
+	if (fwnode_is_primary(dev->fwnode)) {
 		dev->fwnode->secondary = fwnode;
-	else
+	} else {
 		dev->fwnode = fwnode;
+		dev_assign_fwnode_borrowed(dev, fwnode);
+	}
 }
 EXPORT_SYMBOL_GPL(set_secondary_fwnode);
 
@@ -5367,9 +5371,29 @@ void device_set_node(struct device *dev, struct fwnode_handle *fwnode)
 {
 	dev->fwnode = fwnode;
 	dev->of_node = to_of_node(fwnode);
+	dev_clear_fwnode_borrowed(dev);
 }
 EXPORT_SYMBOL_GPL(device_set_node);
 
+/**
+ * device_put_fwnode - Drop the reference to a device's firmware node.
+ * @dev: Device whose firmware node reference is to be dropped.
+ *
+ * Release the firmware node reference held by @dev, matching the lookup
+ * precedence of dev_fwnode(): if an OF node is attached, drop its reference
+ * via of_node_put(); otherwise drop the reference to dev->fwnode unless it was
+ * assigned as a borrowed reference via set_primary_fwnode() or
+ * set_secondary_fwnode().
+ */
+void device_put_fwnode(struct device *dev)
+{
+	if (IS_ENABLED(CONFIG_OF) && dev->of_node)
+		of_node_put(dev->of_node);
+	else if (!dev_fwnode_borrowed(dev))
+		fwnode_handle_put(dev->fwnode);
+}
+EXPORT_SYMBOL_GPL(device_put_fwnode);
+
 /**
  * get_dev_from_fwnode - Obtain a reference count of the struct device the
  * struct fwnode_handle is associated with.
diff --git a/drivers/base/platform.c b/drivers/base/platform.c
index 9317bb2ece2a..b71c8149a553 100644
--- a/drivers/base/platform.c
+++ b/drivers/base/platform.c
@@ -604,7 +604,7 @@ static void platform_device_release(struct device *dev)
 	 * Must be done after device_remove_software_node() which may have
 	 * freed a secondary firmware node and cleared the fwnode pointer.
 	 */
-	fwnode_handle_put(dev_fwnode(dev));
+	device_put_fwnode(dev);
 
 	kfree(pa->pdev.dev.platform_data);
 	kfree(pa->pdev.mfd_cell);
diff --git a/drivers/i2c/i2c-core-base.c b/drivers/i2c/i2c-core-base.c
index 3f411a7ff592..55157e94e284 100644
--- a/drivers/i2c/i2c-core-base.c
+++ b/drivers/i2c/i2c-core-base.c
@@ -1071,7 +1071,7 @@ void i2c_unregister_device(struct i2c_client *client)
 	 * Must be done after device_remove_software_node() which may have
 	 * freed a secondary firmware node and cleared the fwnode pointer.
 	 */
-	fwnode_handle_put(dev_fwnode(&client->dev));
+	device_put_fwnode(&client->dev);
 	device_unregister(&client->dev);
 }
 EXPORT_SYMBOL_GPL(i2c_unregister_device);
diff --git a/include/linux/device.h b/include/linux/device.h
index 6b082c638d45..5edb70d638e6 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -608,6 +608,10 @@ struct device_physical_location {
  *		device and took a reference to the device's software node.
  *		Indicates to software_node_notify_remove() that it should drop
  *		the reference.
+ * @DEV_FLAG_FWNODE_BORROWED: Set if dev->fwnode was assigned without taking a
+ *		reference via set_primary_fwnode() or set_secondary_fwnode().
+ *		Indicates to device_put_fwnode() that it should not drop a
+ *		reference to dev->fwnode.
  * @DEV_FLAG_COUNT: Number of defined struct_device_flags.
  */
 enum struct_device_flags {
@@ -622,6 +626,7 @@ enum struct_device_flags {
 	DEV_FLAG_OFFLINE_DISABLED = 8,
 	DEV_FLAG_OFFLINE = 9,
 	DEV_FLAG_SWNODE_NOTIFIED = 10,
+	DEV_FLAG_FWNODE_BORROWED = 11,
 
 	DEV_FLAG_COUNT
 };
@@ -844,6 +849,7 @@ __create_dev_flag_accessors(of_node_reused, DEV_FLAG_OF_NODE_REUSED);
 __create_dev_flag_accessors(offline_disabled, DEV_FLAG_OFFLINE_DISABLED);
 __create_dev_flag_accessors(offline, DEV_FLAG_OFFLINE);
 __create_dev_flag_accessors(swnode_notified, DEV_FLAG_SWNODE_NOTIFIED);
+__create_dev_flag_accessors(fwnode_borrowed, DEV_FLAG_FWNODE_BORROWED);
 
 #undef __create_dev_flag_accessors
 
@@ -1283,6 +1289,7 @@ int device_online(struct device *dev);
 void set_primary_fwnode(struct device *dev, struct fwnode_handle *fwnode);
 void set_secondary_fwnode(struct device *dev, struct fwnode_handle *fwnode);
 void device_set_node(struct device *dev, struct fwnode_handle *fwnode);
+void device_put_fwnode(struct device *dev);
 int device_add_of_node(struct device *dev, struct device_node *of_node);
 void device_remove_of_node(struct device *dev);
 void device_set_of_node_from_dev(struct device *dev, const struct device *dev2);
