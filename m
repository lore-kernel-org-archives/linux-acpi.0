Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589026;
	b=uz47T0RGaAjEfHHU6m/0H5bZjcrdOjN9WvOEcgB96nSfNqH/cTn1BPVSi9a//xPCV/sZ
	 ta8N1tl7R/NghkMIHNZEmTPdXvr8QkAeC6fPStYSClwE3uYbyfwqaEfEpQDgDQEzoiiCt
	 Z0oaKOoINEUpTNAL/R3TadMIIRdsg7ZjIURKMkG88f4o6Dp2ozuAN6svR7VLBEzKDfUZg
	 zOuXuxkZ5uKim+vp5dE23n20s2hB8k1UUyNk1oyhCr8NhI6HWONL2zvWvruuv312iSOge
	 dxcNE9QLPzXzSg8p+4z1SlnuAtXXc5jqoo8Sqc7xbCW1sP6h7QGxhgjEL4g3Bqx84Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589026;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=T7eEH93nE0np6MrjW8jhbD2lKZUp5rx6p32e7FIBzWA=;
	b=XDhO2nnLFIkPJqcuFYcUzcExl+7WnLRmGv4UqcuLOHB6vl/MDXl1KCtKn1Hc0xSr3ake
	 94d8rr/5R5FNQRTc5d0gcmhb9HSXOKX0U8kb/aDQAnkFtQhmZgR562ozpMx/j30nm1ski
	 lH5kU1LbA8m/gG9hqk4Xq3daIl2PYhU30Ur3S0Y/YUp6XLlaV8cDrS6AwX1774U1jcZQh
	 9PHHln3sY3ux8H1oy8mPvjS9ocS/0+0lutOv0oIkfnqTHBKWa1PnQYCwHczCWn5L+ZIsi
	 TN1TBtXWOzcmp1NP26inJPL5Epm2zs4waW73Y/Cn8Y7ez2Ivba/nsdPBVfaj6e0yDdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfFYSCAF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF019606A32D;
	Fri, 18 Dec 2026 10:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfFYSCAF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797589026;
	b=po7X/W8PHUOzu+WldoZTh6W5Yx1uHy0tg5Xw/8ebHYpzY8tQZTaR8QgnJ8bYKNTz7QQF
	 VGrbJertzwRXSuZLe848QLwg+uYexBHC9JK5GeUFJQDDReoIZr/ilx3MEUCOlFceWxC5r
	 imzbfEAO1HyOluQE+PiWgcScbwnTBSM7TzhXAcsovrBevDICC6a3iP8cr0BeB92+jRB10
	 j8l400Hu7HP+n8AD3g82hhN4GVPSyilNFqRxfZJoIocohorxc5L3pLL8eeMCqMNl9sk2S
	 hEEdVZ7LKpVffekGwWoChVu5jYjRXYFwtrQq8JRfrgbUx6KIbOO/Eh4zKFpkb3P780Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589026;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=T7eEH93nE0np6MrjW8jhbD2lKZUp5rx6p32e7FIBzWA=;
	b=uGjuxMeuGAMFTzIEEi00FhEKWgCf1XDCwOE7CiGB2aK6yFLv+z1yV62WAJAWenR3ff8o
	 RbkVQXQTsDTVE2fQRXTv4hb1+muFbYFWPPCJBblxZwWfeLfSazYvqSOYdFiIhSHE7QCtb
	 N23JOR57qi96I7DJpPQwI3ZxHzh247B0FBTO8GxviJGcxFAPnAKlahVbk+zDHJOkNcHmM
	 c5SxTaux0e5oPxCuoRHEcaFCfuzpsmDqD6Rl/DA535hPDCi5ijHpmbvLkTyQaq80tFj3T
	 1hVgFXyx+3kttWxBf/yxh6Pm3Dqm59HBx4SVsSd9UM2tDanl0ThoI5BvS41FnQUhrAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AB4D41F000D9;
	Fri, 18 Dec 2026 10:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589026;
	bh=T7eEH93nE0np6MrjW8jhbD2lKZUp5rx6p32e7FIBzWA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=IfFYSCAFs4mmm/4jHTGKEei0HTSQAVYdWcuMeE6TljJXo2oMs5M/fAcK/Tp6yUFGO
	 bSQC9lPiMKOiExF97ssQynEpckWwxYSMwdc5bQq9nyZBMuCabAFRspgpucA6R4fLMJ
	 Yj2Y3DzienFRPhVNNrh3hNr0sh2ls8fmqd/v6YVr/5Wtar51iUzQEr+xSFrqt3xpvZ
	 KSc1I235zYoDmOO07X3u7sI/xXtNFSISbsOTApv0//3ShjO0bCrsw0Npa9/AptLOFZ
	 VUGNfGNC90Yckv6rg/MoSUwQ4HFq1AvX4yJQPntp5xTNahoxseh4PHE21IQujNp21S
	 Cp/lovgwLvd8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 08BDF55211;
	Fri, 18 Dec 2026 10:17:05 +0000 (UTC)
From: Alexandru Marc Serdeliuc via B4 Relay <devnull+serdeliuk.yahoo.com@kernel.org>
Subject: [PATCH 0/2] platform: Make platform_profile work without ACPI
Date: Fri, 18 Dec 2026 11:18:08 +0100
Message-Id: <20261218-platform-profile-generic-v1-0-5740bee32e4c@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAGAIJWsC/x3MwQqEIBCA4VeJOe+ASkjtqywdRMcaKJUxlkB69
 6Tjd/j/BpWEqcJ3aCD058o5dejPAH5zaSXk0A1GGauNnrDs7oxZDiySI++EK6W+8DjZcZ5t8Eo
 FBz0vQpGvd/1b7vsBxfPIsmoAAAA=
X-Change-ID: 20261218-platform-profile-generic-864996dc00da
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Len Brown <lenb@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
 Mario Limonciello <superm1@kernel.org>, Janne Grunau <j@jannau.net>, 
 linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589088; l=3081;
 i=serdeliuk@yahoo.com; s=20240326; h=from:subject:message-id;
 bh=IXBe/CYPp95HqEispCK7ZhD/1avdx6HxgCeKcM+30W8=;
 b=OPtd3NyCEefK/J7PsymStQDJlnYk984dOjrI8hl12wWvYMWbOiyYPQ0T/Yf7q1do/II4qmi3a
 Aph2DaynSjFBevGRMkNWTIdQHa61xyaqBiBOVtA0ckCe4mmaP/kiRs7
X-Developer-Key: i=serdeliuk@yahoo.com; a=ed25519;
 pk=aWyveUE11qfDOOlRIFayXukrNn39BvZ9k9uq94dAsgY=
X-Endpoint-Received: by B4 Relay for serdeliuk@yahoo.com/20240326 with
 auth_id=147
X-Original-From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
Reply-To: serdeliuk@yahoo.com

Arm laptops, like the ones with a Snapdragon X1, boot Linux with a
devicetree and without ACPI. Their embedded controllers have fan or
power profiles, and platform_profile is the interface that desktops
use to show and change them. This series makes platform_profile work
on these devices.

platform_profile has a class interface in /sys/class/platform-profile/
since 6.14, and it does not need ACPI. Only the legacy files in
/sys/firmware/acpi/ do. Since commit dd133162c9cf ("ACPI:
platform_profile: Avoid initializing on non-ACPI platforms") the module
refuses to load without ACPI, so laptops that boot with a devicetree
get no platform profiles at all.

When a fix for this was sent in May 2025, the answer was to convert the
driver into a generic one first:
https://lore.kernel.org/all/CAJZ5v0icRdTSToaKbdf=MdRin4NyB2MstUVaQo8VR6-n7DkVMQ@mail.gmail.com/

This series does that. Patch 1 moves the code to drivers/platform/
under a new PLATFORM_PROFILE symbol. ACPI_PLATFORM_PROFILE stays and
selects it, so the drivers that use it need no change. I can convert
them and drop the old symbol in a follow-up if that is preferred.
Patch 2 drops the ACPI dependency and creates the legacy files only
when ACPI is there.

My EC driver for the ASUS Zenbook A14 offers four fan profiles through
platform_profile and is under review:
https://lore.kernel.org/r/20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com
A downstream driver for the Apple silicon Macs carries its own fix for
the same reason, and hid-lenovo moved to KEY_PERFORMANCE because of it
in commit 8599049a9685 ("HID: lenovo: Use KEY_PERFORMANCE instead of
ACPI's platform_profile").

power-profiles-daemon reads the class devices directly since:
https://gitlab.freedesktop.org/upower/power-profiles-daemon/-/commit/f218cdb7584d98ecfd44f3524041ea2d75ed5ae0

Tested on my Zenbook A14 (UX3407QA, Snapdragon X1) booted with a
devicetree. The class device shows up, power-profiles-daemon switches
the profiles, and nothing is created in /sys/firmware/acpi/. Built with
W=1 on arm64 with and without ACPI, and on x86_64 with platform_profile
built in next to amd-pstate.

Signed-off-by: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
---
Alexandru Marc Serdeliuc (2):
      platform: Move platform_profile out of drivers/acpi
      platform: platform_profile: Work on systems without ACPI

 .../userspace-api/sysfs-platform_profile.rst       |  3 ++
 MAINTAINERS                                        |  2 +
 drivers/acpi/Kconfig                               |  2 +
 drivers/acpi/Makefile                              |  1 -
 drivers/platform/Kconfig                           |  3 ++
 drivers/platform/Makefile                          |  1 +
 drivers/{acpi => platform}/platform_profile.c      | 56 ++++++++++++++++------
 7 files changed, 52 insertions(+), 16 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261218-platform-profile-generic-864996dc00da

Best regards,
-- 
Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>


