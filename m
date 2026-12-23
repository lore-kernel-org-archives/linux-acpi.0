Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798037866;
	b=EvizoFxq1d+YVORhwQDo96D0vg/crMsG6U+Dz4LPuD6PeinnUmcxF+6iOX84zsG4yvWZ
	 7CnHUQ7AHs0EvUR7k+fM30OHqEHSWsrZP3j+S1ZH/tmUtyIIDDOuOAa3tSFU31heN7ay9
	 RFV+UsoSQkzsGW5vD0jrMbJEui+6sOx5sdwFZKB6+RGpl5mlab5kXccu3v91+V+rz+p0x
	 oM22UJhnzTSN+S6YMwioabB4cC5hYogI8xVFgL/Fer3s2nMvgGQRW38zv/fD9pARXHuXw
	 xkhBRntoRZbAYHJeBh5piPz5rpQaAXrS6u9hVrUGo/6YwdFMGTtM304+lUr0N4UcyAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=AEHt7oLlkrEoGWubwNJSoWrsZZF3JO9gR8we+SaN28M=;
	b=USkv0apPkmvibMDjlYmdLVHgMfPfCetmIM5DV041fdvvJv+BlU+L6YLwhAFtHjZbBoH0
	 Np73jX0gRPYapYehVJRlCGF6mLdcit2BTc+NK7iArPdt8eB34IRs4nnsdI4MbY5iHO0nn
	 W4WG9HQSTLlnzNbQMs04rLXHEg7Yu2VvaWyiacCGm0jO8ZMn5BROn2q2uTdFR0CBTkIQt
	 G5LYdIU7/PqU/Du0EXE8Gw9CUMDJh15+HplgdolVnLcz01Qt0FDZbdY8Xay6wHt7AkIa+
	 Rcy77ezO0IvDEX4HOGsYWkUYniqr6Dt2vvsA2W4/bBhGDdjMGRu4POjabzjuJelPG/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT1eWLmt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55011606A31A
	for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 14:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55011606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT1eWLmt
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c599178442fso298347466b.2
        for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 06:57:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798037865; cv=none;
        d=google.com; s=arc-20260327;
        b=SW/eB/A7ZeSjItDtiI3vO5/UQYRSO/gmsfzfoQfklsiDuueTCiWyqC23UUxgqENgz/
         dZYflYJ3kd1cDJR4lWGaeaczIIJjjzmNIXdpMnbSERhTV0TnnjmEAkGp9ok09c59jKZO
         2EzfoTUdGKiGKVyOzzdf9c9IQWLp1rYVSO55LQzaLvOhQhQxrvdn67mkY3gqVxkuS5/w
         Sbla5ZBKbC7xyJJPecDq09FEukg4WYz9bxEd6UqTY3ocESQejKa+xer9T7A1DmrZcq60
         QjyleHMXPw3dRBNKu2/kqL1sElGaf3RBcYDRM+9QNi16Ekp+mfPbOJhSiZ3Lg/+sOjac
         AmvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AEHt7oLlkrEoGWubwNJSoWrsZZF3JO9gR8we+SaN28M=;
        fh=f6i5l1lbGaDCTVeTV0091PH902TFUSl/eBzOWs6O55I=;
        b=HKzUgJlTCtozVbdLcosiEyEtTN8re1gFMceXwHU5vzXVsw18kouiYVg50Yv7S46clV
         n1+6jLenWWF5AKb0Yq83K6/FYwsjVe8kmH+08/iqk9a6GILFTNGl+V4RfWkC35LaRMXK
         jpPJYxTmpnhva7PkP39ndDXSJHDrQdPR6UB8DQ8IR5Xqwj683tN9ctiaMcWT0L1fw0si
         4wtXMwwOa8q2JyYU7PlQUrlgYodw590+9V345Xqo82Zf2Ft8QAbVZ6iLJdDHC66kXAEP
         YU0B/Gml0dOtGksJaXaqK9017VO0pNsK9l6Rz6eSJTyks0+eFghKjd6nejKKZDoxEVsZ
         wOfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798037865; x=1798642665; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AEHt7oLlkrEoGWubwNJSoWrsZZF3JO9gR8we+SaN28M=;
        b=eT1eWLmteox4pdRXwkWXxYJAXci4CnTYntuqQzmn6pdVSzbQF6sykf3JvM7fxsKOlh
         /okcy1xIo1fK3GZsFA6/ssh4EnKWafK1NlNxFT3m5KITHVellqXk3x/kBgXn+dYpVGgq
         Aa7zK9TI7CJgBVzWhNKQYLJp0Jz1LjssRjC19mJdSSGVZBqSELZFgvLZmfHoGFYkp8P6
         zBq5Xvf/1vjkSA1NijnzjhaE99+1mM4BlTf9t+UrNfHWNSq8wNVmCltoF3SMmqO6x/HR
         o7u1KIALVHOIUgMO7jkhKWN/X3HRAgupk6uYNOmyKVxtDBARahxqbISVn6IHQ0RYDlNh
         L0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798037865; x=1798642665;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AEHt7oLlkrEoGWubwNJSoWrsZZF3JO9gR8we+SaN28M=;
        b=ZKkUtiZnxSkptmFENe+Cst14dF29547erYDhUQRGRN1o5DkXjHt19oWkNO5ApTgmJ+
         VzPaTYwcGrSh4TUZi6b3FSvhKzIrluGwiWthq/k4HOeOyYM8Xs8dpiNaj0Xf2slTXksT
         xBtoCvggxtTSDpEpeuVaLYMxGpgnDRvDsy7HULSb1LIA4Q0oIwgC4JP+lEsZLsQs4rZd
         fhHgKSKU0gtqjlSBs/8ao6gY4z91IixR9cVr/upsHD+UWPBYPumWoGiU/4epCAved9wg
         OylweP6yNKDbYwL0Wynk73Zm5kvgJLQ9vy4B6GbLt5VzJB+Ok7Iao/I9jNMqw+BSMorA
         CvIA==
X-Forwarded-Encrypted: i=1; AL+hErGzvBndz7xOCBXS6VHCh7moKvXt8Y7TdyhdkO/jq8o27dT83hDcMHHgKzguXujNwFU3Lgkkcd2xMLsX@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ3a1MDZSVBtmRsLgnxPrWwAq1qPWzoJf14vym6cZui5qK5f9X
	x/5mkJyjS7aaKFHTCaIwikB4yBSN/l/zrJp01jx6kWHDJtr+KdP/JklleWgdEqxYZEwHV3faxp4
	AToXn9ZoZB3yXYpWwxfhW0HvBU3Uxndc=
X-Gm-Gg: AZFdTZfbpWPzxn18tEbICb8/QrEmUHgNT1jyiujwzYYVRGY7O9Mx7NOo3QxFToLD2wJ
	tLfymYLqdnqPcMTkh7eoojDST2mMKs3IiRkCkPsfQqZ5dtkoHxqDh12GKOOsFEGn0+nUJ0RyW5q
	zjPJF90YGIlqHaImjXY2X2H0cvKhkQKfyLUipwStjpMRutAsFLMmQBRJo1z1vmcL7dDX6dKC9gG
	T9NZ/+YONiZP3f17MGdpaWioFIqeKkslY1rjhAXCtElafOgjyiWa4ABhGj9A73EJ7ILCWlOA6Ow
	IO9LOc86ckdCh7NXVnQPyUuUspMPLEW65lfGynE7pHuBqiiykBpDDC5Z7zE29gr28cESU1nutlJ
	rYQ90JeWJ+f9F5rd4zXYCtuQWQdG/BkTYsfS2MNkIfwXSVcZQnGkdjy2nF59n9BmHnldgVPFq+9
	RmQltO2V6VmrFkRW7nLlsseIfUNCBrM+F+9NmfSC5d3A/NB226MRfjWbSsT1qAlAK3yiKqUudI4
	+qA/cnASf5xukPNgOov5KAG
X-Received: by 2002:a17:907:728b:b0:c49:bc1f:fe2d with SMTP id
 a640c23a62f3a-c59ea82ae9bmr382338566b.28.1798037864605; Wed, 23 Dec 2026
 06:57:44 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert Fleming <fleminra@gmail.com>
Date: Wed, 23 Dec 2026 15:57:30 +0100
X-Gm-Features: Aa3M54pkME_m6VQJ_Tb-LQdyME5-Cz41D--lyv1muGRqhBTbB6QAOcwawqww4vA
Message-ID: <CABA-fbj_-gGTnARQ5rT2-M5NZ1oRqHH0B4eOJgjkdqNP7csaRA@mail.gmail.com>
Subject: [BUG] ipu-bridge: camera sensor loses its fwnode graph when its I2C
 client is re-created (LJCA, hibernation)
To: linux-media@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Dan Scally <dan.scally@ideasonboard.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, linux-acpi@vger.kernel.org, 
	linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[SORRY, third try as plain text; the lists rejected my first copies,
sent as HTML.
Sorry for the duplicates.]

Hi,

On my ThinkPad X1 Carbon Gen 10 the built-in camera (IPU6, ov2740 on the
I2C adapter of the Intel LJCA USB bridge) is gone after every resume
from hibernation, until a reboot:

  ov2740 i2c-INT3474:01: waiting for fwnode graph endpoint

The LJCA USB device is reset on resume ("usb 3-8: reset full-speed USB
device"); usb-ljca has no .reset_resume, so it is unbound and bound
again, and its I2C clients are removed and created again. The same
happens without hibernation by unbinding and binding the LJCA interface:

  echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/unbind
  echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/bind

ipu-bridge sets the sensor's graph as the secondary of the sensor's ACPI
firmware node once, at IPU probe. I found two places that clear that
pointer when the sensor's I2C client is removed (confirmed with bpftrace
on 7.3.4; the code is the same in mainline as of 204d9a62039b):

1. i2c_unregister_device() -> device_remove_software_node():
   dev_to_swnode() finds ipu-bridge's node through the shared ACPI node,
   so it is "removed" (secondary cleared, plus a swnode_put() for a
   reference the client never took):

     set_secondary_fwnode dev=i2c-INT3474:01 fwnode=(nil)
       device_remove_software_node+100
       i2c_unregister_device+85
       __unregister_client
       i2c_deregister_clients

2. Even with 1 avoided, device_del() -> acpi_unbind_one() ->
   set_primary_fwnode(dev, NULL) clears fn->secondary of the ACPI node:

     set_primary_fwnode dev=i2c-INT3474:01 new=(nil)
       acpi_unbind_one+266
       device_del+384
       device_unregister+23
       __unregister_client+72

ipu_bridge_init() won't rebuild the graph either, since the IPU device
still has its part (related to Fernando Rimoli's report from July about
module reloads: https://lkml.iu.edu/2607.1/13508.html).

What fixed it for me, on a Debian 7.3.4 kernel: (a) the I2C core only
removing a software node it added itself from i2c_board_info, with
chromeos_laptop removing the node it attaches itself; and (b) ipu-bridge
re-setting the secondary pointer from an I2C bus notifier on
BUS_NOTIFY_REMOVED_DEVICE (after software_node_notify_remove() has
dropped the device's reference, so the counts stay balanced). With both,
ov2740 binds again after the LJCA rebind (twice in a row) and after a
real hibernation, and the camera works. (Streaming after hibernation also
needed a separate ipu6 resume fix, reported separately.) The diffs are
attached, rebased on mainline 204d9a62039b (on top of Johan's recent
device_remove_software_node() changes) and build-tested there, but only
runtime-tested in their 7.3 form.

I'm not sure (b) is the right place, which is why I'm reporting this
rather than proposing patches. The real question seems to be who owns
the secondary pointer of a shared ACPI node. A fix in the driver core
would also cover drivers/acpi/mipi-disco-img.c, which attaches sensor
graphs the same way, but as far as I can see the core can't tell an
owned secondary from a foreign one today (e.g. the BYT/CHT sound machine
drivers add their own node to an ACPI codec and remove it themselves).

I'm a user, not a kernel developer, so the diffs have no Signed-off-by
and are only meant to illustrate what worked here; please fix this
however you think best. I'm happy to test patches on this laptop.

In the interest of transparency: the analysis and the diffs were done
with the help of an AI coding assistant (Claude); I ran the traces and
tests on my laptop.

Thanks,
Robert Fleming
