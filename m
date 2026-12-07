Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.200.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676210;
	b=o+InCKD5AONza8arL0hgk5CU0o4RNljLxB1QfuNehVrypqh36vU7DxKaCo8qSc7uxT6A
	 Cf4LH8A9koL39jA2VsYCtluLyFb5q0GBYbreqd9cSSlEbL+X82/qAERGWLa/PpX4ka6Vw
	 Al9XA8XIHw7yphWCM55ckn4u6N8GpDQoRl9+E0A2cnAO8DkCSzx6I2a+7A9RUaRpyr5IQ
	 aW1CqdKE7wvNuVI8uEu6Vym8n7kPhp6xpnPMjGnqvD6Gu4aFUaGYfel6qZG143X6O1Y5/
	 dA+xBr0sLeC+Q2a8pS/ko6yr0I3YDfTkvjUYk8yE7ZrNc57PZG45jWJoXMplV+aw29w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676210;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NMKNM2EhLdsTVtS6/rp4bGtDa3n8bQIMpE2cHnpKLRs=;
	b=YCzWQGHwUoVfCUG6Kn357XiRnmqoE6yi1iiWCwEMobAY8CHAr2Po/+OVM4jG02jfDGbl
	 h9qicDeN0lzm1pFpRNN9AUdIEmuzR/AUacij8DTZqtTFJNmMmTtdB3JRcdsVQuZ0c6GQD
	 YP1EDiiLJZyFCXOjSz6GdiyZm/XLuToNYuLBz0fYgboq9j8Hw9zH7XlJMfk8BoFF9Wr5p
	 Y0fRHkcXw1Bz6Qegl2gK/OHbnQ9mq36YSYrFbtqMKNs7DWIBDo/3OcnaOh7HjuxvtzLBH
	 wbY6V1hWYHC0m0KuqEioawY398XRN7EyMuPzxhwrcXblIcUQHUks++CHJJv4lwi+x3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernkonzept.com;
	spf=pass smtp.mailfrom=kernkonzept.com;
	dkim=pass header.d=kernkonzept.com header.i=@kernkonzept.com header.a=rsa-sha256 header.s=mx1 header.b=UkBvHqkZ;
	arc=none smtp.remote-ip=159.69.200.6
Received: from mx.kernkonzept.com (kk1.kernkonzept.com [159.69.200.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F71606A685;
	Mon,  7 Dec 2026 20:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F71606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernkonzept.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernkonzept.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernkonzept.com header.i=@kernkonzept.com header.a=rsa-sha256 header.s=mx1 header.b=UkBvHqkZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kernkonzept.com; s=mx1; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:References:In-Reply-To:
	Reply-To:Content-ID:Content-Description;
	bh=NMKNM2EhLdsTVtS6/rp4bGtDa3n8bQIMpE2cHnpKLRs=; b=UkBvHqkZX8IakqNanIMI17QTWa
	was83tk0vIZUR03iMy8flXH/qIW87dWS0zj9HxLaTG7LJUx8CW2uCtyvUTfcfn99AwJZakH/1hWRB
	EqMmC7pRV1rMg7sGM+eaW4zruuvjDQKy8p9g4QIbk2wWZvOw0w8VR/esVQYzubgcA08vbb2zR7xpq
	bdez+eMqze0r/96REWSgmdd+o6tde9dpcAOGQtE2QcSSCwPl7OJMAObeaZoX3jhFKbDqf5Pxe78d4
	P+r72ExbjQLWS3/w+6FZ7YvDjrsoKO8F0Fwil84OWIyLNuyOvhHIwl8mJU44P2t6uv84JEDFWAYWV
	rO2WDBxQ==;
Received: from pd9fe9894.dip0.t-ipconnect.de ([217.254.152.148] helo=iris.dd1.int.kernkonzept.com)
	by mx.kernkonzept.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim 4.98.2)
	id 1xafYM-00000003CPT-2t6v;
	Mon, 07 Dec 2026 21:43:18 +0100
From: =?UTF-8?q?Christian=20P=C3=B6tzsch?= <christian.poetzsch@kernkonzept.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-acpi@vger.kernel.org,
	linux-usb@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power, EC.PUBS power resource left off
Date: Mon,  7 Dec 2026 21:40:20 +0100
Message-ID: <20261207204041.9687-1-christian.poetzsch@kernkonzept.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

since 6.12.119 the USB-A ports of my ThinkPad T480 (20L50000GE, BIOS
1.56, EC 1.22) lose their 5V supply. 6.12.118 works, 6.12.121 (latest
6.12.y) is still broken. Kernels are the Debian trixie builds
6.12.118+deb13-amd64 and 6.12.121+deb13-amd64. Mainline not tested yet.

Symptoms on 6.12.121:
- As soon as a USB-C power source (the Lenovo charger or a dock) is
  connected, both USB-A ports on the PCH xHCI (8086:9d2f, 00:14.0) stop
  working: devices do not enumerate and a phone does not charge.
- The kernel logs nothing at all, no connect, no error.
- The ports stay dead after the charger is removed, until a full
  power-off.
- In the BIOS setup screen both ports supply power.

The xHCI's ACPI companion uses PUBS for D0-D2 and wake (DSDT excerpt,
PUBS is the only power resource it references):

    Name (_PR0, Package (0x01) { \_SB.PCI0.LPCB.EC.PUBS })
    Name (_PR1, Package (0x01) { \_SB.PCI0.LPCB.EC.PUBS })
    Name (_PR2, Package (0x01) { \_SB.PCI0.LPCB.EC.PUBS })
    Name (_PRW, Package (0x03) { 0x6D, 0x03, \_SB.PCI0.LPCB.EC.PUBS })

    PowerResource (PUBS, 0x03, 0x0000)
    {
        Method (_STA, 0, NotSerialized)
        {
            If (\H8DR) { Local0 = HUBS }
            Else { Local0 = (\RBEC (0x3B) & 0x10) }
            ...

sysfs on 6.12.118:

    \_SB_.PCI0.LPCB.EC__.PUBS in_use=1
    \_SB_.PCI0.XHC_ state=D0 real=D0

sysfs on 6.12.121 (on battery and with the charger connected, also
after writing "on" to /sys/bus/pci/devices/0000:00:14.0/power/control):

    \_SB_.PCI0.LPCB.EC__.PUBS in_use=0
    \_SB_.PCI0.XHC_ state=D3hot real=D3hot

Evaluating \_SB.PCI0.LPCB.EC.PUBS._ON with acpi_call on 6.12.121
brings both ports back immediately, also with the charger or the dock
connected.

Reverting these two commits on top of 6.12.121 restores the 6.12.118
state:

  5b9a6f177d60 ACPI: PM: Avoid initializing power management for
               absent devices
               (upstream b91ad39f29ce, 6.12.121, fixes the one below)
  4c20b872f666 ACPI: scan: Stop calling acpi_bus_init_power() early
               (upstream 2f4ddf2bd1ba, 6.12.119)

    \_SB_.PCI0.LPCB.EC__.PUBS in_use=1
    \_SB_.PCI0.XHC_ state=D0 real=D0

and both USB-A ports keep working with the dock connected.

Before 2f4ddf2bd1ba, the extra reference described in its commit
message seems to have kept PUBS on permanently on this machine. Now
the xHCI companion is in D3hot, PUBS has no user, it is turned off,
and the EC cuts the port power once external power is connected.

Thx
C. Pötzsch

#regzbot introduced: 2f4ddf2bd1ba
#regzbot title: ACPI: ThinkPad T480 USB-A ports lose power, EC.PUBS power resource left off
