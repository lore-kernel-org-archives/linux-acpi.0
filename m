Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673244;
	b=oo3172EBDpbjw4gtmm0XZcOPqNC2QOvV6zO+eAG0C69iJVR4zSwiVo1jcZBhFML83m5b
	 uBR14i+4wedTdvB8D/T0ai8raV5jUgLH+D+keuwgDci2jD+PQcwiZhMZrdciorYjeijEe
	 ICCLdssShWjt2asbFfYegNjvAq0t+90ACrob7x8a0QVl/gQ33NHD592YJUK6BQ/1YlywT
	 VzWNbBie8ElX0TRE8UWYNxSiEg9GxHtXje7+Hon3/NvRgdxyEnCrsFVRS52S8DLPBvipC
	 Eh5/92KC4afCDexnBouBUtHT9hv2naejPpQ3FtagLc6gIULgCtgb+C3gtzc8xs5X6SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673244;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QpwQvReqJsSLQR+P4lm8UFKMS4TseZsldgKHWQEZBRI=;
	b=u3dkyrbcXqfFgxksOA+bNnYMNAfA4KQM+Y6syxgSNL328ARANXizuHTROfdz6BdXSpMr
	 yt6UQQEqyVOyc7BAgEisxe88NtFh8OF3S9dmVo4e5lXQ6A/TPyNM3Ql4mS4bfzSRhzoHQ
	 1MTYS8U4AnBFBcli9sJIPSkLeR2jDkQHN1nCDY7QJ41k2KkMxRNq5fzs6KvpOzoT3RjpS
	 2vz+966rFJ+yGV41hn6Wh9LzHVDTFDyj4phsy0oQ8/+BXqvRbucDWXaKEV6BiD4+19RxH
	 kjuUcOVFdFB7w7LXM9d41mwZUPBnToWVYifJey5fE3278pzLpi9RLcomjY8fUt47m4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tretyakov.cloud;
	spf=pass smtp.mailfrom=tretyakov.cloud;
	dkim=pass header.d=tretyakov.cloud header.i=@tretyakov.cloud header.a=rsa-sha256 header.s=protonmail header.b=ATVPaJKn;
	arc=none smtp.remote-ip=79.135.106.27
Received: from mail-10627.protonmail.ch (mail-10627.protonmail.ch [79.135.106.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC9D606A31F;
	Wed, 30 Dec 2026 23:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tretyakov.cloud
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tretyakov.cloud
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tretyakov.cloud header.i=@tretyakov.cloud header.a=rsa-sha256 header.s=protonmail header.b=ATVPaJKn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tretyakov.cloud;
	s=protonmail; t=1798673241; x=1798932441;
	bh=QpwQvReqJsSLQR+P4lm8UFKMS4TseZsldgKHWQEZBRI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ATVPaJKnZEP5xYa7zC8RHwDzwiKMRD+G2JQxZN9n5QFHFw5eRgm7vUQp+bYeXUkCg
	 pxgm8cvgRgkbjkmdycHN3pThhIGDiKCjC1Pqdt8Q8H3rpV8kipFt032jBMcdXoGuxE
	 GY8NZ8+BDTF0I38WqM1F3qSXANWC1/JfR8Rtuzb4UXajMVIFXCZAucbqG9cpkPcTDK
	 MeZ/ZNgS2sDgyc1mpJ1xCGc4s972iPYuBLIE0laCubXXhG0q/VpdszvMjY5IOesBcZ
	 kbjesSoiQ2c5hw2OSCbUTTaXTHgQcrpI3cCE1Yaeen07IdGEYXuReOnBYJSqp2+dfT
	 EV+KsKS+tl3Pw==
Date: Wed, 30 Dec 2026 23:27:14 +0000
To: "westeri@kernel.org" <westeri@kernel.org>, "andriy.shevchenko@linux.intel.com" <andriy.shevchenko@linux.intel.com>
From: leonid@tretyakov.cloud
Cc: "linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>, "linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>
Subject: [BUG] gpio: ACPI: ASUS UM3402YAR AX210 Bluetooth needs GPIO 17 ignored
Message-ID: <MPF82k20j0V58Pa3cLNQaCclZ8wmiwUlYIAzLqAgu-EysJVijM845aS4Lq--zRgFFDGb5n6KTrGpn-QcyLXUfFSwXfPtEacl_gnW08HuRVg=@tretyakov.cloud>
Feedback-ID: 139896225:user:proton
X-Pm-Message-ID: 34b48a92f7b17a4e374ec2c67e072ef28c75b67e
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,
After replacing the stock MediaTek MT7922 with an Intel AX210NGW on an
ASUS Zenbook UM3402YAR, Wi-Fi works but Bluetooth disappears from USB.
Adding just this kernel parameter restores Bluetooth on the same kernel:

=C2=A0 =C2=A0 gpiolib_acpi.ignore_interrupt=3DAMDI0030:00@17

Could you advise whether an ignore_interrupt quirk for this model
would be appropriate, and what ACPI excerpts or wake tests would help
determine whether it would also be safe with the factory card?

System
=C2=A0 DMI sys_vendor: ASUSTeK COMPUTER INC.
=C2=A0 DMI product_name: Zenbook UM3402YAR_UM3402YA
=C2=A0 DMI board_name: UM3402YAR
=C2=A0 BIOS: UM3402YAR.306 (2024-07-30)
=C2=A0 CPU: AMD Ryzen 5 7530U
=C2=A0 Fedora Linux 45, kernel 7.3.11-300.fc45.x86_64
=C2=A0 AX210 Wi-Fi: PCI 8086:2725, subsystem 8086:0024
=C2=A0 AX210 Bluetooth: USB 8087:0032 on internal port 3-3

Steps and observations
1. The original MT7922 Bluetooth device (13d3:3568) worked on port 3-3.
2. Boot with the AX210 and default GPIO handling. On the first boot,
=C2=A0 =C2=A0the device enumerated and disconnected four times. The first t=
wo
=C2=A0 =C2=A0disconnects preceded btusb registration. On the next four boot=
s,
=C2=A0 =C2=A0the kernel logged no enumeration on 3-3. The port was enabled =
but
=C2=A0 =C2=A0reported "not attached" when checked. No hci0 was present.
3. Boot the same kernel with the parameter above. The device enumerated
=C2=A0 =C2=A0once, btusb bound, firmware loaded and hci0 was powered on.

Selected kernel messages without the parameter, first AX210 boot:
[ =C2=A0 24.095046] usb 3-3: USB disconnect, device number 3
[ =C2=A0 26.925032] usb 3-3: USB disconnect, device number 4
[ =C2=A0 27.469106] usbcore: registered new interface driver btusb
[ =C2=A0 31.493021] Bluetooth: hci0: Found device firmware: intel/ibt-0041-=
0041.sfi
[ =C2=A0 31.567777] Bluetooth: hci0: Failed to send firmware data (-71)
[ =C2=A0 31.567973] usb 3-3: USB disconnect, device number 5

With the parameter:

[ =C2=A0 =C2=A00.973322] amd_gpio AMDI0030:00: Ignoring interrupt on pin 17
[ =C2=A0 =C2=A00.999963] usb 3-3: New USB device found, idVendor=3D8087, id=
Product=3D0032, bcdDevice=3D 0.00
[ =C2=A0 16.233015] Bluetooth: hci0: Found device firmware: intel/ibt-0041-=
0041.sfi
[ =C2=A0 17.640082] Bluetooth: hci0: Firmware loaded in 1373729 usecs
[ =C2=A0 17.666029] Bluetooth: hci0: Device booted in 25365 usecs

Without the parameter, /proc/interrupts listed GPIO 17 as ACPI:Event
on amd_gpio. The port's ACPI power resource in sysfs is
\_SB_.PCI0.GP17.XHC1.RHUB.PRT3.BTRT. GPP2 is disabled in /proc/acpi/wakeup.

Other Zenbook owners suggested a conflict between the ACPI event and
Bluetooth power control. I have not verified the AML on this machine.
The workaround came from this discussion:
https://www.reddit.com/r/linuxhardware/comments/1leog49/can_acpi_overrides_=
get_m2_ax210_bluetooth_working/

Testing so far covers the Fedora kernel only. Suspend/resume and the
original MT7922 with this parameter have not been tested.

Thanks!

Kind regards,
Leonid
