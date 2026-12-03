Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261744;
	b=XMs4fbmWm1iRrN2oFRbLQHH9oQ5G4k+0h3WFeKQGznDKIStLIMdnhsM8OAOntOxDtqWH
	 /4B8DDHbTCX/sHQfbxBDk+ydFxWGuufjAJNDq8x9jvJB2dvusOYD0f4+yGJ3TFcDNOgj7
	 lw5S+YU1geSIWw1U+WvC5fOnDICsC0tjQxKvxOQcEy0I8aNIrQFlRBuDGz/o//edTLZFa
	 d7MLymqOymyf/FvhK9ZleCm+CdnVBZAhEB5pUnz3xUdhgnhD/lengobrtzOGsEKVqywT1
	 LbzFFQKqTw9LzeRPbPkyvgA6zm+JgjSzEtlf7yx5UfH95U+i56jypP3V3704KwQZ+tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1eCHTCdSl5/UN1ohzVRb2Qvx8AtvUeorVvMWUM6MLWs=;
	b=40nGG6D3w2aEv6LvpE9bkalPcBtxRDlI/Cu8fT3pl8E5hz0tfpXHl0Ye89vpyCphPtnZ
	 0UZloRvxa7E6VZbjQs0LcCnR9wu+Y8tkoaIaWijKjNqiBBhJHqc9DvKia45NAg8h9hjj2
	 4CY1NTHU4Y2falg9zw7V6SxSqn5g+wwH6AMYubWQUz52UTq5GtVeEfAXizKtVQh05fcky
	 KSOfjyCwygWAgRVgd4/6jI4mmGQr+WEYMThJdV2VSOdd44nH8TDnTdpgWK7kOl8bY5/AI
	 9pHIHnNJYQtHB9MsxTBVgBfNoyUjUeq3+HKxMFY3JKcuPwIbqyBF4wmGoAQx8AtRdTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/PsNcgP";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A47606A32F
	for <linux-acpi@vger.kernel.org>; Thu,  3 Dec 2026 01:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A47606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/PsNcgP
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c71feeeaso11773407eec.0
        for <linux-acpi@vger.kernel.org>; Wed, 02 Dec 2026 17:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261743; x=1796866543; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1eCHTCdSl5/UN1ohzVRb2Qvx8AtvUeorVvMWUM6MLWs=;
        b=P/PsNcgPJ7E5yzRNNP4Y1keTW1mYRp4q2j4C/cfKM/B5snPtVB3kpllG0Pc/JySNJz
         XxtRoLWSNxDzqFRfOZe/EtnoTKkW6kZDtPVT3PCnp/NoKsGtraIVssDaKYQ9TTzcIzN1
         /jUHLqjjmeUM8b46Vl1GjhSJz7Vk/XfRS6lMwBn6oGBNg+UL4LY5dfZ594g0YPZXDvcL
         GpnI8l9GcaJm9GfL1CSeessFtfZKTAnfpEUP3tajcb7VDNzRN5ZwT+Og4tDvHRNDkQ2z
         L3VERUGj2xaVRrK3C6z40uncvhVAmxi1FBb1EaiNgw/p6KHb86fjVkHrMp2+CfuZBxRK
         T5Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261743; x=1796866543;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1eCHTCdSl5/UN1ohzVRb2Qvx8AtvUeorVvMWUM6MLWs=;
        b=w22pP9/0fWqr+wArmN4NiA8Qngx5mRSAmSRbDbrnG/nooXPVQVcNW1JIOcYbvsp4Hr
         Atj+otMFhfoV2iXAYZ1ZaA37j1gp24Nehok1AYk7XxYs82sjaFJMF2ZFZkvKvPBBxX1c
         g8PPIpOl6CPFERco/6x2p0Qg1F++i63xaenXocfNhURP12cuVZ247ZWCYmTtapchvfgI
         Du1RCmrw4TZmG2PdFNOYYVtSF291cEm29E+NsqNNwwBDnFjgk68FvYt+bEUlkYPKxL0f
         hVP8tJVo7vtAOWbOl353Gw2O0qi0SzgAq0rbQVzrOiSnoTgRdTifW+yFku5mHccbU/4o
         uWdQ==
X-Forwarded-Encrypted: i=1; AL+hErH2zHxZm13Qj0BRLphGoJql7P0yceZCgO1fDeWn1WFFuAoahkExG5ZntKZhpw66zh5asAUuGqn7VE3E@vger.kernel.org
X-Gm-Message-State: APuU4Z8s9PYILXAFVWep57g7wsaXeG5SuskQgyQipjZ1lD0hSd8aJwOc
	/7VUZOGCrRGkNMEuRffUQJ5BsoPQ5Cvlhe/9tqfKecfrayyIAgcRh1KP
X-Gm-Gg: AZFdTZfPNv+dXKyMlAZE2HZ9qySWofYm016ObSNHmLBL05lHnHW/NnzZcJ8o9vABP1+
	5LcYGY1y+z3aERZZd+RUJClw1lo3HLlSj1LYUzjTIpSxnmE3KVb2VEtApfDpzQTQP9E2nk8XkzC
	IJ6TEM6Pu9eTY2qC9XZmpiZUEcVLcpbpuz+o0PwI9MIoHqVyvbbbiToqI6c0FhMxOSdyxgzxbBo
	Kg78ejmGsaIQxdkHPyZE98ex1pBEsqh3+0D16KSl+1ETTlxn0iu6d2k3PyMRjX4diO88Q9d/DUM
	E6xSzNyvVbFW+yLc2n8cRny4b2KCnKX+M/a7dci4RQNaR+kIVSxfckOKH7qEoLsrhwi/gqIJkcK
	SCimXnZy/LWJImlzJYq/xteuHSeoc2PwG4f3H+Lt0wUbQGUWoelQFqJsZ9EFX0ljHqagN9diLnA
	LHeiXVcXSIbKl6M+LhFpmJCiHntlSSDLobasmgb/Q9vh9OauQzK53kqNrI2Cq1n9X9P72XeXg+e
	UBft/A0y9Jjfe4i0cuyQ0OEJVRTiOER3vmG6GS1fE9PzQRa0Bu+SA69n6YgSbWN56cuFtT7JOmM
	cc7w7230z4FyCp1Dte/f4Z81tKe1nIzAmTReN6PrF7L13ZZDsl+mM7tBdarNO0jYDXmsb0OBDdz
	+jZO88JfnvRNijhYB
X-Received: by 2002:a05:693c:41c3:20b0:387:cb1:2214 with SMTP id 5a478bee46e88-3870cb12290mr12098851eec.22.1796261743175;
        Wed, 02 Dec 2026 17:35:43 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm155432860eec.11.2026.12.02.17.35.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:35:42 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 0/3] driver core: swnode: fix release with shared primary
 fwnode
Date: Wed, 02 Dec 2026 17:34:48 -0800
Message-Id: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIADnHEGsC/yXMQQ6CQAyF4auQrm3CjCNEr2JYVKZITRxIC4Ih3
 N1Rl99L3r+BsQobXIoNlF9iMqQMdyig7SndGSVmgy995Xzp0JY0REbrSTniqPIkfWMnKxIFd+q
 OIdC5hvwflfP8a1+bv22+PbidvkHY9w9PbgONfQAAAA==
X-Change-ID: 20261201-swnode-shared-primary-fix-aa415f344a97
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniel Scally <djrscally@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, driver-core@lists.linux.dev, 
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev

This series fixes secondary software node reference count corruption
and premature detachment when a child device shares its parent's
primary firmware node that has a secondary software node attached,
causing reference count underflow and use-after-free in the ACPI case
or early detachment and a leaked reference and sysfs link in the
non-ACPI case.

The issue came up while converting Windows ACPI GPIO lookups in
drivers/mfd/arizona-spi.c to a secondary software node, and also
affects existing ACPI MFD parents sharing their companion fwnode with
child platform devices such as
drivers/platform/x86/x86-android-tablets/lenovo.c.

When an ACPI-shared primary firmware node is detached from a child via
set_primary_fwnode(..., NULL), the child's firmware node pointer is
still left pointing to the parent's secondary software node, and
platform_device_release() drops an extra reference per child via
device_remove_software_node() or fwnode_handle_put(). When a non-ACPI
shared primary node stays attached through release,
device_remove_software_node() unconditionally clears the shared
secondary link and drops one of the parent's references, leaving the
other reference and sysfs link leaked.

The first patch adds a per-device flag tracking whether the device
attached a secondary software node, uses it in set_primary_fwnode() to
avoid leaving a shared primary node's secondary node on the child or
modifying the secondary link unless owned by the device, and gates
secondary software node removal and managed creation reference release
on that flag.

The second patch replaces the un-refcounted owner pointer in struct
swnode with a managed bitfield now that per-device ownership is tracked
via the new device flag.

The third patch adds KUnit regression tests covering shared primary
fwnodes with unmanaged and managed secondary software nodes, detachment
before release, child-owned secondary nodes on shared primary fwnodes,
release of unregistered devices with managed software nodes, and
device_remove_software_node() on a registered managed device.

This series is intentionally kept minimal for stable backporting.
Storing the secondary pointer directly on the shared struct
fwnode_handle still leaves broader limitations unaddressed:
set_primary_fwnode() only detects direct parent sharing (not grandparent
or sibling sharing), parent and child or sibling devices sharing a
primary node still contend for a single secondary slot, and cross-device
lookups of fwnode->secondary are not synchronized against concurrent
removal. A separate follow-up (such as an immutable composite
fwnode_handle) would be needed to address those cleanly.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Dmitry Torokhov (3):
      driver core: swnode: only release owned secondary software nodes
      software node: replace owner pointer with managed bitfield
      driver core: platform: tests: add shared primary fwnode swnode tests

 drivers/base/core.c                      |  15 +-
 drivers/base/swnode.c                    |  19 +-
 drivers/base/test/platform-device-test.c | 328 +++++++++++++++++++++++++++++++
 include/linux/device.h                   |   7 +
 4 files changed, 358 insertions(+), 11 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-swnode-shared-primary-fix-aa415f344a97

Thanks.

-- 
Dmitry

