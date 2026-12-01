Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087777;
	b=IssZakvoQsssKXGUPJjNIAvw86vR+pSFm2loI1MvthCA6/yevxPUr89PHq3QIIzzJFfq
	 Di0acMGyTjHVpdWCqJUp3HrYEhC3sxF/yBn4nlbkYvQOGaKOzrDY+u5lelzc6x/M17hNz
	 aus2QXD7ppm0oVTlZtGiIPRa8/DuFMY4QnZy369/PU5OPlATFzPpCC0R1L5M+Bocr1LXV
	 7mUsLLgE474mGTrQIrnB+l1DG2Zo41PkToMie4du/cXIShsqp+PRPik/apCvYDdu6H+p7
	 QeJZDmYo/lhskaUyxHtlD3pDLD7xlfkWc/k0dO7QUt6A5C236q8tOm+yF+pofv4TtmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087777;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DpUvfBzORqDPTsKfPrt7KRIBFTVEVba6ms8Bpj3QsqU=;
	b=5D50pibF8NsE7p6DSWfAPLs/ksU7vjCY0aZLwnH6//x8DnOK6Yx2AIpnBv1SkUHcYra4
	 mJVXe6LZRiR9G6+529PzbU0LJQw8ruzUPaYUiKCc9Wr4voc+MhDpXX9+nqHy6Fh+T8/+v
	 EJ/7hIcqplxyr4VqLD54BGkaIPAYQIZnc9rJ0c9R8nYPobeIqQGfh2nG2OMx7sJs6vWYc
	 vqwO3M7ABLvb7vgM27hJEqRHuxo2Vldz8Ve2+GNN/GOVohw8+xy/7W03htE0Z6bf9entd
	 kVDJL18Z1g2sIIqTeVdDVjo/7WbjU7HsPHoGasWqmyU7RA/s5McpdZklAfC3R6AMTDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=myth5.com;
	spf=pass smtp.mailfrom=myth5.com;
	arc=none smtp.remote-ip=115.124.28.57
Received: from out28-57.mail.aliyun.com (out28-57.mail.aliyun.com [115.124.28.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D53606A693;
	Tue,  1 Dec 2026 01:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D53606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=myth5.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=myth5.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07566693|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.0194628-0.0232421-0.957295;FP=12537879240380002531|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=myth5@myth5.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kDfc2pi_1796087758;
Received: from precision-5560(mailfrom:myth5@myth5.com fp:SMTPD_---.kDfc2pi_1796087758 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 09:16:05 +0800
From: "fangzhong.zhou" <myth5@myth5.com>
To: pmenzel@molgen.mpg.de
Cc: "fangzhong . zhou" <myth5@myth5.com>,
	mika.westerberg@linux.intel.com,
	Mika Westerberg <westeri@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Dell.Client.Kernel@dell.com,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: acpi: Limit DLL0945 100 kHz quirk to Dell Precision  5560 and XPS 15 9510
Date: Tue,  1 Dec 2026 09:15:33 +0800
Message-ID: <20261201011549.34846-1-myth5@myth5.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <7dac94da-c783-4a17-b0de-32b3bf257cf3@molgen.mpg.de>
References: <20261119143218.586632-2-pmenzel@molgen.mpg.de>  <20261120071924.GI229695@black.igk.intel.com>  <20261127021203.35477-1-myth5@myth5.com> <7dac94da-c783-4a17-b0de-32b3bf257cf3@molgen.mpg.de>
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

On Fri, 27 Nov 2026 10:45:25 +0100, Paul Menzel <pmenzel@molgen.mpg.de> wrote:
> Dear Fangzhong,
>
>
> Am 27.11.26 um 03:11 schrieb fangzhong.zhou:
> > On Fri, 20 Nov 2026 08:19:24 +0100, Mika Westerberg wrote:
>
> >> On Thu, Nov 19, 2026 at 03:32:16PM +0100, Paul Menzel wrote:
>>>> Commit 0b7c9528facd ("i2c: Force DLL0945 touchpad i2c freq to 100khz")
>>>> forces the I2C bus to 100 kHz for all devices with the ACPI ID DLL0945 to
>>>> work around a sluggish cursor on the Dell Precision 5560. But DLL0945 does
>>>> not identify a touchpad model. Dell uses it for touchpads from different
>>>> vendors:
>>>>
>>>>      System                Touchpad
>>>>      Dell Precision 5560   ELAN 04F3:311C
>>>>      Dell XPS 15 9510      ELAN 04F3:311C (bugzilla #214597)
>>>>      Dell XPS 13 9310      Synaptics 06CB:CDE6
>>>>
>>>> The ELAN touchpads are the ones known to need 100 kHz, but the Synaptics
>>>> touchpad of the Dell XPS 13 9310 is slowed down without need. Its DSDT
>>>> specifies 400 kHz, and Linux logs:
>>>>
>>>>      i2c_designware i2c_designware.0: [Firmware Bug]: DSDT uses known not-working I2C bus speed 400000, forcing it to 100000
>>>>
>>>> The touchpad scans every 7.1 ms (scan time field in the input report), and
>>>> i2c-hid reads wMaxInputLength (64 bytes) for each report. Tracing the I2C
>>>> transfers for 30 seconds of moving a finger on the touchpad shows:
>>>>
>>>>                               100 kHz   400 kHz
>>>>      read time (median)        7.3 ms    2.5 ms
>>>>      bus busy                   87 %      36 %
>>>>      reports per second          111       140
>>>>      frames lost                18.6 %     0 %
>>>>
>>>> At 100 kHz the host cannot keep up with the touchpad, and every fifth frame
>>>> is lost. At 400 kHz all frames arrive, and no sluggish cursor was noticed.
>>>>
>>>> So, only apply the DLL0945 entry on the Dell Precision 5560 and XPS 15 9510
>>>> by pointing the entry's driver_data to a DMI table, which can be used to
>>>> restrict other entries in the same way.
>>>
>>> Yeah, we should really figure out how this works in Windows. I'm sure they
>>> don't have such a quirk list so maybe it's up to the vendor specific
>>> drivers to "tune" the bus to their needs whereas in Linux we obey the ACPI
>>> description.
>>>
>>>> Tested on the Dell XPS 13 9310.
>>>>
>>>> - The `[Firmware Bug] … forcing it to 100000` line is gone from dmesg.
>>>> - Re-probed the touchpad’s I²C controller with debug output on, and it
>>>>    reports `Bus speed: Fast Mode (400 kHz)`. The touchpad came back up
>>>>    under hid-multitouch.
>>>>
>>>> Fixes: 0b7c9528facd ("i2c: Force DLL0945 touchpad i2c freq to 100khz")
>>>> Link: https://bugzilla.kernel.org/show_bug.cgi?id=214597
>>>> Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
>>>> Cc: Dell.Client.Kernel@dell.com
>>>> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
>>>
>>> Acked-by: Mika Westerberg (Intel) <westeri@kernel.org>
>> 
>> From my subsequent testing, the cursor lag issue still appears when the
>> laptop is under high load or any other reasons, so my earlier patch did
>> not fully resolve the problem.
>> 
>> I then replaced the original touchpad with a brand-new unit. After more
>> than one and a half months of continuous testing, the cursor lag has not
>> reappeared.
>> 
>> I will keep testing to confirm whether the issue is completely gone.
>
> Thank you for your update. Do you know, what is different exactly in the 
> brand-new unit? Revision or firmware?
>
> And just to be sure, you indeed have an ELAN touchpad, right?
>
>
> Kind regards,
>
> Paul

Bad news.

After I replaced with a brand-new unit, could not get revision or firmware 
information through fwupd, but the old could.

Yes, it's a brand-new ELAN touchpad.
