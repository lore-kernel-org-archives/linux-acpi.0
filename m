Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376584;
	b=ERduWCvs1IWgozRCiGVLx7SncctrQaDD9l2i+RSu5TcxZ4i6sR+9XuY0XKpAXECHAce8
	 fbJbduFCOzPVIJTJz8TFioWhDxNWJGsqdWFeI8b5ac70CRGGeFaycmu7rslSYAV9fbZYn
	 nUhTUWO4sHF9j9FWUZNV3e6Zy8YpJOBv6sVpSzCgKpuiaUhoMhzxQ93tvKBGKT84nDseQ
	 4nlGgQAyGPr3mZnEt6/xasX82wJlf8a6hG2Z7J3Zseo/3FPh99eA4gko/jcE2ef94riF/
	 AvzDff1I00k427CormVmXiJTc4RZ9wDARppmfJN2UJ07PBDMe/WAmlXBEztA41AmR8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lMZ19uTR1GEt4kgOhCkZV3LFTGYrLTESO2iq4fxAw+w=;
	b=jhylWfdbNl+0GTYnN20ItHp5/z+Tsh/cjw5MVPDGcaR+2z6KZlCsjFEcIsiEJbCJSvpg
	 ba62TEEm/usExmwbplYzxOVabbgSYLR58u/1kPbX8K5ekK2lHjmGqfQzEQ7vbvzZUA6CU
	 t32pXQfhHDe7pvOBGOKMQVRQiCs4K9zeEGZIuaQUs8ZJ1Bp4yfSKnfWGv7G4x5EU1ecpx
	 WsDl5AHTnnaEZjMY/UGwqd2zutwK7s6Bl7djhIIkzdFbbY/DOFhHVWizvt+ONHJKKk0tf
	 AY1gPrY0aWodZwyxceIE8b11j8qcnOk8DIoqaXLaufPCbqRMaLme0GuCNHGc7vgF1pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4sKbKGS;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655CE606A334
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 23:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 655CE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4sKbKGS
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cddf142187aso880326a12.2
        for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 15:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376584; x=1797981384; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMZ19uTR1GEt4kgOhCkZV3LFTGYrLTESO2iq4fxAw+w=;
        b=h4sKbKGSD8Fodr+8XNHDZnCBb5ZELZx+TCL5jaqI0UCoeUjPqV2USFkBo0gydNedIH
         CUskYClnwrQaTw/Hz0acM2EtKi7NndmD9PkFHZgHR41rOAzUWp4/aXHmLiu9tt0cy2TS
         p9iyrEBx313RZ9sU1pLy1imeWpH1MMw77/rplUWIzCAUfZeJY8VapS/yrgUAldZUBiLq
         LIw8XZZNkTdbMlGzjW8DtKn5FJngUT92GlTxUkVELJbmiF6s/exfF7PcbGUI4LlizDiY
         PdsAhNKOAqQ7TSkVF7Fqy0LuYgojBP5Xu968KniRdiA5pfXWBekeNhLod+MpcYYR55x9
         BzBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376584; x=1797981384;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lMZ19uTR1GEt4kgOhCkZV3LFTGYrLTESO2iq4fxAw+w=;
        b=N950FqFdx2+V9MG3eugmVT8v1Oec3WOHxbscSubd2LGtfKdDYyWcW28FF1xGoyox44
         XLTQZkG2iy9RqKdvzKP4Dxll9TOvzVd2XsgxQ3Glh9ie+u7cDmUmSt98H39Oagwo6/um
         rVsuzasgoWOxZapo++OXiE/8sLZbUoMrT2Q73/v9g6MrO44xzXo7MHkdYPm7IDhbWYnc
         4o6i3VqyURGXE7efV8iNJNL6HZtGvSNFqJcsGcEYy2jfNgRVVfKih53ixzs/xo07s/Gn
         u30Oo09dNFMOdcU7RoD7kFXMC1xseIeHqiTS+Lb+LfW3e75jMQKX2tTfjzExCfl4htqN
         tXZg==
X-Forwarded-Encrypted: i=1; AL+hErGO8D4Zeu56eAMerwfSjS1iNplSBeuiLqe+YosmY2BOBGJo4JZ7kv0eVbAcI0dBphWdM4GXQ/FJdDYi@vger.kernel.org
X-Gm-Message-State: AB4q+uF4ZSZ81w8/CMtEmgBh+w6jHabPzsb5CidvxIhN0RVhX5Ih1ij4
	QpDSP+90Ce/cBb03qQxYJ8SIVioQunZ0XWhQLQckC13mXpdlTYkx76FZU2U6qlh+aKmDP+iyA3M
	hA9jfmqWJVTiZzf95jiD+0gfiujb2fx1Klw==
X-Received: from pgam5.prod.google.com ([2002:a05:6a02:2b45:b0:ce1:59ea:157e])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10c3:b0:3e1:885f:b4ab with SMTP id adf61e73a8af0-4282da30b48mr658760637.8.1797376583760;
 Tue, 15 Dec 2026 15:16:23 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:22 +0000
In-Reply-To: <20261204181556.1418843-5-yazen.ghannam@amd.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com> <20261204181556.1418843-5-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231622.142816-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 4/6] PCI/FLIT: Add support for the Extended Flit Error Counter
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

A couple of quick points I noticed on patch 4:

- Seconding Sashiko's catch on flit_read_cntr_cap(): without checking
  PCI_POSSIBLE_ERROR() on hdr/cap, a 0xffffffff read looks like cap v2h
  with CAP_EXT set and leads to writes at +0x40..+0x48 past a v1h cap.

- One small clarification on Sashiko's counter-clearing note: for the base
  counter, Flit Error Counter[15:8] is ROS and cleared on the 0->1
  transition of EN (PCIe r7.0 Table 7-102), not by writing CNTR_STA. Still
  worth double-checking r7.1 sec 7.7.9.18-20 on whether the Extended
  Counter requires pulsing EXT_CNTR_CTRL1_CLEAR on resume/rearm and whether
  EXT_CNTR_CTRL2 reset defaults are safe to leave untouched.

- In flit_select_cntr(), when disabling the base counter to switch to the
  extended one, any firmware-latched base INTR_GEN (RW1CS) should also be
  cleared; otherwise flit_isr() only checks EXT_CNTR_STA and a shared INTx
  stays stuck.

- In pci_save_flit_state(), checking PCI_POSSIBLE_ERROR() on
  EXT_CNTR_CTRL1/2 prevents a bad save from restoring both base and
  extended counters enabled at the same time.

Thanks,
Priyank
