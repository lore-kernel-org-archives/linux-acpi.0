Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696843;
	b=B/m5MC6f5RrZABjXzSF14sM39o4kOHaBjI64k2XVYo5+E6jLd3in866rl9wpmn0hErq5
	 gpNtTe1Z2FBQVluAm8oTwAnPomC+3BwC/SAZ8/jTeIQQx8kIxxHq7j/R9HkhPkAnJ0BHW
	 dPT7f5kzX6g3yb24cyc3oQnZv38nK1PvQi3lmewLZXLzXQdnmf6fJEvLpcL1HdXzDjOoU
	 Prd8E256CYxKkzm6QjZuQ2qCYe1iIryNWguSxELhwbVqUihdJiqmw/+4hSvKdwzV1Vhbr
	 OdNJcfj/AlMv9OYfWQO5eoukC1cDDXcf4p/BxUn7Zvs+nIeZ7ZHAkh20zyh7zI73GGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=p01+YI8AjB7PUz/JXALWXzPJzSJkkbK/mxcse4XMXCQ=;
	b=gy0GV5Sbo5EL4SCJrgIco6MQfSJiH7nSl1w1QAyh9H0S23If40wpGFoKZoc6NKRk6ToO
	 JEs6ZzNJVV87kT1r5ymPCsnIXMC5svYhJypzbYJJ9lFZf3MKRXh8eOnbYRNbekvlvqI9V
	 FbQhx+i15bM6tZF+cdKfXkV/hRksrvhmN1VeaBAb2PjIog/WuotiAMSBQsPVyO8M1IBb+
	 E9y0mrJRvH3DFIr5SxoW0GgKVA+6es020aWtX6hbHtJQz6J3GnTn4WVOzwMnV6q/KW1FN
	 9oY096sILTcvwI5y823v3F4rdSIfJ59m2L2GIhaEFlCgtphObDS5D5BXMyt6HIym5sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WWXgVV8A;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCB2606A685
	for <linux-acpi@vger.kernel.org>; Thu, 31 Dec 2026 06:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BCB2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WWXgVV8A
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso104090945ad.0
        for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 22:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798696842; x=1799301642; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p01+YI8AjB7PUz/JXALWXzPJzSJkkbK/mxcse4XMXCQ=;
        b=WWXgVV8Az0JnAYRiGhMc8UtrkrnqYZvpmGk+56CMWUFDDfVT/Hq0scGTCKn3qrzJHi
         kg8pXK0PFENh/jbd+YqIGnWolS31nFFjocBcOaaxDE38B0dydTQ/9Y4q4S0albjpsFsx
         FivD6oBwfl92vHDp2QGKx8TzXo4XbNJjsDeTEiZxJg17kN2jhx68tGETzGGcc67FEh4I
         4QQF+dfN/y9LHOmAfhOBzk+8hnU/4RnKJVo+xfc9eSxgdUk+royapyruXjX/LiHU+4IR
         v8wVEb6+p7bd36xzsqKf37P7+uTulwROyqX8HpI+yo0Kj++VdKiXB+LlmzvPziG8U2Tj
         rw3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696842; x=1799301642;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p01+YI8AjB7PUz/JXALWXzPJzSJkkbK/mxcse4XMXCQ=;
        b=xYe/1l0kvL4t5DvnjL6n8u0iwQnCeDw/cRgvwyDX96jo9raEH4nkpoyFgpAu14Vw8q
         /p8r1qBDopUpB6p1M96OpsXKvJvUN7yt700FBEw6iZvXXYjMAQCoVjLDuPper/KwlNBi
         4SM64zN9H4xZi0Vr5zAN1hFk42xkMljzQsFO0t2K0rN8HlN2hEa13RM+LS4HnOdF0Ewn
         +gC3Tv+uv1vLWQNgS32cg05zNScaz5/KUI1F58jYlsagZUetdqb2fU9IMjRowqS9svUE
         G9oIREMr+J7Oi8+z6WHk0WVVt2LAd5ox9g8c3bbF3hV0F06EVNQUExYoRk6BwC/DgRxr
         Y/sA==
X-Forwarded-Encrypted: i=1; AL+hErEzTkhgnxLufTBQ0Kjh9y+kW69J6vZXqXmmC6xl52OcQb6ZwQCgdGOl1RbuQolOGkf+HY9HwvH9Q8LD@vger.kernel.org
X-Gm-Message-State: AB4q+uG+mgieKKSjWmi2YCrC/3KFN7CHIkeCwENtHFJtxMfFMWUFJqbI
	ABUwfc0y79U5PVeV6JFe17zMJWt4ruuE8kKl5AGlzvMU+glV2yB9zwAH+j7MUWB4la3C52EjnEX
	mDl12yqb+P/hdb1vHEVSfYnraucTreBxyWw==
X-Received: from pllb18.prod.google.com ([2002:a17:902:e952:b0:2f5:44ec:4be0])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:1670:b0:2f7:12b2:5a11 with SMTP id d9443c01a7336-2f7722f9702mr240932135ad.15.1798696841713;
 Wed, 30 Dec 2026 22:00:41 -0800 (PST)
Date: Thu, 31 Dec 2026 06:00:41 +0000
In-Reply-To: <20261230183704.20702-1-loy.christoph@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222111803.35010-1-loy.christoph@gmail.com> <20261230183704.20702-1-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231060041.3654393-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 0/4] PCI: acpiphp: Fix bridge window assignment on rescan
From: Priyank Rathod <rathodpriyank@google.com>
To: Christoph Loy <loy.christoph@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Christoph,

Thanks for the v2 split and rebase. A few things I noticed in v2:

- In patch 2, recursing in acpiphp_sanitize_bus() still misses reset
  child BARs (reset_resource() zeroes start, end, and flags), and it
  walks dev->subordinate without holding a runtime PM ref on dev
  (unlike trim_stale_devices()). Since it runs across slot->bus after
  acpiphp_native_scan_bridge() has already dropped its PM ref,
  pci_stop_and_remove_bus_device() can hit a bridge in D3cold.

- In patch 3, acpiphp_bridge_needs_assignment(dev) doesn't check
  !pci_dev_is_added(dev) on the bridge itself. For a newly discovered
  empty non-hotplug bridge, dev->resource[PCI_BRIDGE_*] still have
  flags == 0 and pci_read_bridge_windows() leaves
  PCI_IO_BASE / PCI_PREF_MEMORY_BASE at 0x0 if they read as 0. Skipping
  pci_assign_unassigned_bridge_resources(dev) means pci_setup_bridge()
  never runs to write base > limit (0x00f0 / 0x0000fff0), leaving
  those decode windows open at 0x0 in hardware.

- In patch 4, dropping pm_runtime_put(&dev->dev) at the end of
  acpiphp_native_scan_bridge() leaves dev unpinned while enable_slot()
  still runs acpiphp_sanitize_bus(), pcie_bus_configure_settings(), and
  pci_bus_add_devices() (which calls pci_save_state() on newly
  discovered children before pm_runtime_enable() or driver probe).
  Because child_count is still 0 and pci_bridge_d3_update() hasn't run
  yet, dev can suspend to D3cold before its new children have their
  config state saved.

Thanks,
Priyank
