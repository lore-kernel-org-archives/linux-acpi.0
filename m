Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234933;
	b=muR2O4mB89b3SXxKXkqjczfVOkY4hUDPBcGtbenOuHWq/qYZBsx+SN38fvJpCi6R/TI6
	 Dqy7so+rkR5Xl8own98zDh0FusNCKioZq533XRrmaFUA0YYeAhqczfuTKeUbUg4NErXFl
	 RQ9yZsGE/KXVYCFVRb9B81JZZ91eFKqzK1Z4MfnxKmZgwK+yUJUXcG9zKx7MC5PV3GeKo
	 F5J05aCVl+5ZEwkSeZ9r7biJ9FLhlawf7Ms5ZhyK1BKrVBAEt3NZ/uGjA/JmrBCThPTg7
	 99dW76VsNq+WxpR4eY7CFkfTPLVa0ryl6+fI64dGp23n0NrSBNppOCIrOYodxukWBMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DN/42tO3eDk61A69SLKkCFkgEX8f5pUMwlutBVco4bY=;
	b=YabyjN/nHkWFL09Yw3/6UHvktSv585LQThkfsNsZWv2u3U5iCsiermjyYDspmr/vOlQp
	 ERv9JB0OwrhGdqBRzaMFWSln9vHuOJ68umBQfcsSBnPpZ9N20yJWuKYNUGDBKGDt9P6Sl
	 hWgxIMwg8/P4zH+Blct7RLJlYxnaKIo/rCRnC35iWC69u4m84OnGT0WUwNOSRngdEAWYF
	 Fr+EOlBLCK9gy2+/UoN3+IWUmoxB5yJkIeTAWpE7sYLAfm4Td+GmAZy3nLyvPj1v8bYjp
	 3yL969nCzU0lUGqyZQNcQFJoKKhvR1fFCui4QwUT1QgcFu3Xvwi5VEiQ/qWxCs22bYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ooeo5GGb;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77334606A686
	for <linux-acpi@vger.kernel.org>; Wed,  2 Dec 2026 18:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77334606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ooeo5GGb
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so104382365e9.2
        for <linux-acpi@vger.kernel.org>; Wed, 02 Dec 2026 10:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234931; x=1796839731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DN/42tO3eDk61A69SLKkCFkgEX8f5pUMwlutBVco4bY=;
        b=ooeo5GGbVHuCNLS6yz+y7jmxK4np3aAxComscynkST1pXs+80hxSjHAec3Ey1CW3Yg
         KyMeatRNkl+dzJ3VAvNzM6cnVPx3Tidwxw+PTGg0kQPR7ATOkroOB7nZiWRluOYLBwXE
         hAgHhf3t3pDPS9I84PwJJWMjGitvsjEPiuVGSsZuugTmSJgoqRW4yoDyQEZjkdtTyuIY
         nBb6Cnzicj8bzWIcKltpnNBp2/c8hDr6w/saNjplYCWuJn8b319Q8GRILkX9JxwQXyF4
         O/GsB+n96SPeMMXM9LxIJ5A1VK38q58iwSSQrK6pPX/gWxOFUO8OLAaj89hcW0tZNLLu
         VZXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234931; x=1796839731;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DN/42tO3eDk61A69SLKkCFkgEX8f5pUMwlutBVco4bY=;
        b=TlKMOgs04qFUQz4R0ZIRC8m/TKnkJMPukIn8FXdFJcAkhltUuk53mHCM3AULM8rPrn
         78ddA0C5ftwNsmigdnWrBUtMSWHwhbDtR193H/L+9hIAXBcO6VRhajS8JEfm+f5Kj7Vl
         KhPp9saV0+GSwuVfFsLlXJ2nePyly2e2AH1U9yxWXnDxyaY6keiiJmozx+tsk2LsPiwG
         Lx2i7aIT1Q54HB1rvSvLhiSmIj88USCWkhSyxsdRXqolQwUeGDXs4RLYS/osjCokvu6f
         ZCihPQ5aHsOSWe7bGMpNDM4kc9CevD/BVq3E0Fgvh8Zdkgd1UUbZRbeN8Tiy/Q7Pgmin
         yE/A==
X-Gm-Message-State: APuU4Z+JgcoW7Y+MeiBmvV+7ChgflMR7u0ScQsPPuctNVVq0/8kwO/5l
	OV5MAJixKHlx0E+OhKnuDh6qmYxD1k44WvBo45wrKcfPbK2chUNel5vB
X-Gm-Gg: AZFdTZcFFMUkQ03vY5+1EgOfGIde5bgv2xN09TgDgG/pBH/PIPO4P1hEmu1j6l6VNWh
	ys6gxC3KuF/9TyWXSPkTzpHNyWGaEy5ipJXmg3kxh79YZT8bon4eosDvhj7qGGHsMtvNXm4Pgt3
	YrCZHRVBhaEuUhV/hTOTZNm+n3csPU67EEr6jBoEelQA3+pmip/wT0eS8/+DCTzhb42ykd0Dmhn
	fgiJZlQNpsdmrR6lyAxpSh+l4QlLrMHfEke6gDijrkRmp09eZQuDMdAb3fO6fBbcOIGze04Z+/b
	ihb+umYNWicbdsA8uPGjPNFJjRuN05EEuQQNITAHBoORtY8594amRTlDAqm4lfd2Memd2HusTNc
	mdS4ySOtvnGoYzWl5+pJ9LTWjpXA6cXDmitXJaKYlO8/2qAVFkFPopOegaNrl+xrBPL7e+g059u
	eR3BFRNym5CxB8fojIawcGq++ZCpwEp6C0z41Cip+u6B0/La1mSe4IB8cLzsiAZNk5QPvI0zs1o
	GGjyCMyFTr0n+zrhggoHqqzq06J2RaaIZujDxRNggVSVgT2rn14fhCfar+wA+ZLBHUJt1oGprf2
	VOHj/NObNYtTBMqWeT+UmmzDOxPbD636/q5o2ro0FxnUK4qA6PDeYlpX/Ub9gLn6vkXr7f9wLhM
	2oc0stAco
X-Received: by 2002:a05:600d:18:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bbbe79011fmr244712505e9.12.1796234930501;
        Wed, 02 Dec 2026 10:08:50 -0800 (PST)
Received: from [192.168.178.203] (port-ip-88-150-66-49.reverse.mdcc-fun.de. [88.150.66.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm4853885e9.5.2026.12.02.10.08.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 10:08:50 -0800 (PST)
Message-ID: <894a3b74-294e-45ec-a966-da4f90e33b17@gmail.com>
Date: Wed, 2 Dec 2026 19:08:48 +0100
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] ACPI: fan: Broken FAN0._FST on Samsung Galaxy Book5 Pro 360
 (960QHA)
From: Christopher Bormann <wuffeljunior90@gmail.com>
To: Leonard Lausen <leonard@lausen.nl>
Cc: linux-acpi@vger.kernel.org
References: <1dab8610-d369-4eb8-af3d-9bf5591f49ac@gmail.com>
 <d5566ab4-2ce5-4cb0-9f83-a082afaf83a9@lausen.nl>
 <6561fc3d-5685-40e2-a56e-9435223e4b6c@gmail.com>
Content-Language: de-DE
In-Reply-To: <6561fc3d-5685-40e2-a56e-9435223e4b6c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello Leonard and Canonical Kernel Team,

Following my previous report, I continued investigating the remaining 
AE_AML_PACKAGE_LIMIT error on my Samsung Galaxy Book5 Pro 360 (960QHA).

Using ACPICA method tracing, I have now confirmed the exact execution 
path responsible for the failure:

  *

    H_EC.FANS returns the value 6 from the SystemMemory region at
    address 0xFE0B0087.

  *

    The firmware's Switch statement does not handle this value.

  *

    Local0 is subsequently decremented from 6 to 5.

  *

    FAN0._FST attempts to access FANT[5], although the package contains
    only four elements.

  *

    ACPICA correctly rejects the out-of-bounds access with
    AE_AML_PACKAGE_LIMIT.

The previously investigated AE_AML_OPERAND_TYPE error was not observed 
during these tests with the patched kernel.

I have also captured a successful execution trace for comparison, 
confirming the correct operand resolution and fan-speed calculation 
during normal operation.

The additional findings have been published in the existing Launchpad 
bug report:

https://bugs.launchpad.net/bugs/2178322 
<https://bugs.launchpad.net/bugs/2178322>

Supporting ACPICA traces and relevant decompiled DSDT sections are 
available as attachments.

The meaning of firmware state 6 and its corresponding physical fan speed 
remain unknown. A failure of fan-speed reporting does not necessarily 
indicate a failure of physical fan operation.

I hope these additional findings help with the investigation and the 
evaluation of a potential firmware correction or kernel-side workaround.

Thank you for your time and assistance.

Kind regards,
Christopher Bormann


Am 02.12.26 um 18:23 schrieb Christopher Bormann:
> Hello Leonard and Linux ACPI developers,
>
> Following my earlier submitted test report, I have new evidence of the 
> remaining AE_AML_PACKAGE_LIMIT failure on December 2, including the 
> earlier PRAGMATA episode and subsequent continuous sampling with 
> concurrent journal capture. This consolidated follow-up retains the 
> earlier observations and adds the evening episode for Launchpad bug 
> #2178322:
> https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2178322
>
> Earlier results
> The historical filtered transcript shows eight boots of custom kernel 
> 7.0.0-999-generic (base Linux 7.0.14), starting November 29 at 
> 00:28:34 CET. The last AE_AML_OPERAND_TYPE [Add] failure in that 
> selection was at 00:26:14, before the transition; none appears 
> afterwards. A package-limit incident remained on November 30 at 
> 21:56:53, with index 0x5 beyond length 0x4. On December 2 at 07:38:46, 
> the morning screenshot showed 4430 RPM at 67°C. The subsequent morning 
> no-match journal check was only an observation at that time, not 
> evidence that the whole day remained free of package-limit errors.
>
> Evening recurrence on December 2, 2026 (new follow-up)
> While playing PRAGMATA, I observed another burst of 
> AE_AML_PACKAGE_LIMIT failures under the custom kernel. The associated 
> terminal transcript confirms uname -r = 7.0.0-999-generic and starts 
> at 2026-12-02T17:44:36+01:00.
>
> Timeline (CET):
> - 17:41:31: first package-limit error in the supplied 15-minute 
> journal selection.
> - 17:42:26: screenshot shows CPU package 67°C; lm-sensors reports an 
> I/O error for fan1_input and fan1: N/A. The screenshot's sysfs section 
> is blank; no sysfs error code is visible.
> - 17:42:43: last package-limit error in the supplied selection.
> - 17:43:27: second screenshot shows CPU package 69°C and 4740 RPM via 
> both lm-sensors and fan_speed_rpm.
> - In the command sequence starting at 17:44:36: a direct read of 
> /sys/bus/acpi/devices/PNP0C0B:00/fan_speed_rpm returns 4740. The 
> direct read is not separately timestamped.
>
> Counting method:
> The supplied selection contains 59 primary ACPI BIOS Error messages 
> reporting index 0x5 beyond a package of length 0x4, plus 59 associated 
> FAN0._FST abort messages. These account for 118 journal lines 
> containing AE_AML_PACKAGE_LIMIT, matching the transcript's 
> current-boot grep -c result of 118. This is not 118 independent 
> incidents; it is a burst of 59 logged primary failures with their 
> follow-up aborts. Repeated polls/notifications may produce repeated 
> evaluations, and the number of underlying state transitions cannot be 
> inferred. The first-to-last selected error spans 72 seconds; this does 
> not establish uninterrupted failure throughout that interval.
>
> The current-boot grep -c result for AE_AML_OPERAND_TYPE remains 0. 
> Thus the operand-type error has not recurred in the available 
> evidence, while the separate package-index bounds failure clearly 
> persists. The former appears successfully addressed under the observed 
> conditions, but the exact local patch provenance remains unverified.
>
> Fan telemetry recovered without a reboot, as observed by me; the two 
> screenshots and subsequent sysfs read document valid readings after 
> the failure. There is no boot-ID or uptime capture in the new 
> attachment to independently prove continuity. The exact recovery 
> instant, raw EC value and cause of the invalid package index remain 
> unknown. Temporal association with PRAGMATA does not establish a 
> game-specific cause. Unreadable RPM does not mean 0 RPM or prove that 
> the physical fans stopped.
>
> This supersedes any reading of the earlier morning no-match check as 
> an all-day absence of package-limit failures. The November 30 incident 
> and the successful morning 4430 RPM measurement remain valid 
> historical observations.
>
> Continuous telemetry and concurrent journal capture (additional 
> December 2 evidence)
> Two further preserved transcripts provide an approximately one-second 
> sysfs fan/CPU sampling series and a concurrent filtered live 
> kernel-journal capture. This continues my previously reported 
> custom-kernel testing context; these two files do not themselves 
> contain a fresh uname or boot-ID capture.
>
> The measurement transcript contains 416 rows from 17:55:53 to 18:02:55 
> CET: 400 successful fan reads and 16 ERROR results. Successfully 
> reported levels are 3510, 3820, 4430 and 4740 RPM. There are seven 
> two-second timestamp gaps; sampling is not an exact uninterrupted 1 Hz 
> record. Each timestamp is taken before sequential temperature and fan 
> reads, so the two values are not guaranteed to be simultaneous.
>
> 4740 RPM is reported successfully in 334 samples from 17:57:01 through 
> 18:02:39, spanning 5 minutes 38 seconds between the first and last 
> timestamps. This describes the observed sample span, not a continuous 
> measurement between samples. At 17:57:02 the CPU package sample is 
> 85°C and the fan read still returns 4740 RPM. A fixed failure ceiling 
> at 4720 RPM is therefore contradicted by the data. A single 
> temperature cutoff is not established either.
>
> The first package-limit message in the new live-journal transcript is 
> at 18:02:39. The measurement row at that same second still reports 
> 4740 RPM (78°C); the first failed direct sysfs read is timestamped 
> 18:02:40 (76°C). Every remaining supplied measurement through 18:02:55 
> is ERROR. Recovery after this second episode is not captured. The 
> earlier recovery around 17:43 remains a separate valid observation.
>
> The live-journal selection contains 49 primary AE_AML_PACKAGE_LIMIT 
> errors with index 0x5 beyond length 0x4, plus 49 associated FAN0._FST 
> aborts (98 lines containing the error name), through 18:03:03. One 
> driver fan-status error -5 is also present. These counts belong to 
> this new selection and must not be confused with the earlier 118 
> current-boot matches recorded around 17:44. No AE_AML_OPERAND_TYPE 
> journal message appears in this new capture; this is not a new 
> whole-boot count. Since journalctl was started with -f -n 0, the file 
> does not establish that no earlier errors existed or the exact 
> monitoring start time.
>
> The close timing supports an association between package-index 
> failures and loss of telemetry. A transition into an additional/higher 
> fan state is a hypothesis only: no higher RPM value, raw EC state or 
> valid mapping for that state was captured. The index value is an array 
> index, not a direct measurement of fan state or RPM. Neither the 
> timing nor the valid 4740 RPM plateau proves the underlying cause.
>
> The accompanying chart shows actual temperature samples and fan 
> readings; missing RPM is left blank and marked as read failure, never 
> replaced with 0. No success is interpolated through missing samples. 
> The observations continue to distinguish the operand-type problem, 
> which has not recurred in the available post-change evidence, from the 
> persistent package-index bounds problem. Full raw journals and the 
> original local patch/build diff remain unavailable.
>
> Patch and evidence limitations
> The earlier discussion describes a local backport of the package-index 
> integer-operand correction. The original local patch/source diff/build 
> manifest remains unavailable, so the exact tested revision and 
> equivalence to upstream remain unverified. The published v2 series 
> entry is:
> https://lists.openwall.net/linux-kernel/2026/11/20/2740
> The previously checked November 25 maintainer response records the 
> series as Linux 7.5 material; that does not establish a released 
> kernel or an Ubuntu backport. The source-check status is unchanged by 
> this local evidence update.
>
> The first evening evidence comprises a filtered 15-minute 
> kernel-journal selection, current-boot grep counts, the active kernel 
> release and a direct sysfs read, plus two screenshots. The later 
> evidence adds continuous sampling, a filtered journal-follow capture 
> and a chart. It is not a complete unfiltered journal. lm-sensors and 
> sysfs share the ACPI driver. I have privacy-minimized versions of the 
> transcript and screenshot contents available as attachments.
>
> Could you advise on investigating the remaining package-index bounds 
> failure separately from the operand-type correction, and on evaluating 
> the operand correction for the affected Ubuntu kernel series?
>
> Thank you for your help.
>
>
> Kind Regards
>
> Christopher Bormann
>
> Am 28.11.26 um 21:42 schrieb Leonard Lausen:
>> Hello Christopher,
>>
>> you can try building a custom kernel with 
>> https://github.com/open-acpica/acpica/commit/76a97a6a44a2cb08cc005523e94497ac57ffad2a 
>> fix applied.
>>
>> Best regards
>> Leonard
>>
>> Am 28.11.26 um 19:15 schrieb Christopher Bormann:
>>> Hello Leonard and Linux ACPI developers,
>>>
>>> I would like to report a reproducible ACPI fan status issue 
>>> affecting the Samsung Galaxy Book5 Pro 360 (960QHA).
>>>
>>> The issue causes recurring ACPI errors during normal operation, fan 
>>> status changes and hardware monitoring. The physical fans appear to 
>>> operate correctly, but the ACPI fan status method fails with 
>>> AE_AML_OPERAND_TYPE and, occasionally, AE_AML_PACKAGE_LIMIT.
>>>
>>> *1. Hardware and software environment*
>>>
>>>   *
>>>
>>>     Manufacturer: SAMSUNG ELECTRONICS CO., LTD.
>>>
>>>   *
>>>
>>>     Model: Samsung Galaxy Book5 Pro 360
>>>
>>>   *
>>>
>>>     DMI product name: 960QHA
>>>
>>>   *
>>>
>>>     DMI product version: P17ALY
>>>
>>>   *
>>>
>>>     Processor: Intel Core Ultra 7 256V
>>>
>>>   *
>>>
>>>     BIOS version: P17ALY.390.260616.03
>>>
>>>   *
>>>
>>>     BIOS date: 2026-06-16
>>>
>>>   *
>>>
>>>     Distribution: Ubuntu 26.04.1 LTS
>>>
>>>   *
>>>
>>>     Kernel: 7.0.0-43-generic
>>>
>>>   *
>>>
>>>     Architecture: x86_64
>>>
>>>   *
>>>
>>>     ACPICA version reported in kernel errors: 20251212
>>>
>>>   *
>>>
>>>     Secure Boot: enabled
>>>
>>>   *
>>>
>>>     Kernel lockdown: integrity
>>>
>>>   *
>>>
>>>     Samsung Galaxy Book driver: in-tree samsung_galaxybook
>>>
>>>   *
>>>
>>>     Current platform profile: performance
>>>
>>> No custom ACPI kernel parameters are in use.
>>>
>>> The system also uses out-of-tree DKMS modules for camera, audio and 
>>> video functionality. No causal relationship between these modules 
>>> and the ACPI issue has been established.
>>>
>>> *2. Problem description*
>>>
>>> The ACPI fan driver repeatedly reports failures while evaluating:
>>>
>>> |\_SB.PC00.LPCB.FAN0._FST|
>>>
>>> The following error occurs frequently:
>>>
>>> |ACPI Error: Needed [Integer/String/Buffer], found [Reference] 
>>> (20251212/exresop-388) ACPI Error: AE_AML_OPERAND_TYPE, While 
>>> resolving operands for [Add] (20251212/dswexec-433) ACPI Error: 
>>> Aborting method \_SB.PC00.LPCB.FAN0._FST due to previous error 
>>> (AE_AML_OPERAND_TYPE) acpi-fan PNP0C0B:00: Error retrieving current 
>>> fan status: -5|
>>>
>>> An additional error occasionally occurs:
>>>
>>> |ACPI BIOS Error (bug): AE_AML_PACKAGE_LIMIT, Index (0x000000005) is 
>>> beyond end of object (length 0x4) (20251212/exoparg2-393) ACPI 
>>> Error: Aborting method \_SB.PC00.LPCB.FAN0._FST due to previous 
>>> error (AE_AML_PACKAGE_LIMIT)|
>>>
>>> These errors occur both during explicit hardware monitoring and 
>>> independently of periodic sensor polling.
>>>
>>> *3. Steps to reproduce*
>>>
>>> 1.
>>>
>>>     Boot Ubuntu using kernel 7.0.0-43-generic.
>>>
>>> 2.
>>>
>>>     Allow the system to reach a temperature or workload at which the
>>>     fans are active.
>>>
>>> 3.
>>>
>>>     Read the ACPI fan speed attribute:
>>>
>>> |for hw in /sys/class/hwmon/hwmon*; do if [ "$(cat "$hw/name")" = 
>>> "acpi_fan" ]; then cat "$hw/fan1_input" fi done|
>>>
>>> 4.
>>>
>>>     Inspect the kernel log:
>>>
>>> |sudo journalctl -k -b --no-pager|
>>>
>>> Fan status notifications can also trigger the errors without 
>>> manually reading the sensor.
>>>
>>> *4. Expected behavior*
>>>
>>> The ACPI fan status method should return a valid fan status package, 
>>> or the driver should gracefully handle unavailable fan speed 
>>> information.
>>>
>>> Invalid AML operands and out-of-bounds package accesses should not 
>>> generate recurring kernel errors.
>>>
>>> *5. Actual behavior*
>>>
>>>   *
>>>
>>>     Fan speed telemetry is unreliable.
>>>
>>>   *
>>>
>>>     The _FST method aborts with ACPI interpreter errors.
>>>
>>>   *
>>>
>>>     Fan status notifications can generate repeated kernel log messages.
>>>
>>>   *
>>>
>>>     Physical fans remain operational based on observed fan noise and
>>>     thermal behavior.
>>>
>>> *6. Firmware analysis*
>>>
>>> I extracted the ACPI tables using acpidump and acpixtract and 
>>> disassembled the DSDT using iasl version 20251212.
>>>
>>> The relevant firmware code is located in:
>>>
>>> |\_SB.PC00.LPCB.FAN0|
>>>
>>> The fan lookup table is defined as:
>>>
>>> |Name (FANT, Package (0x04) { 0x0DAC, 0x0EE2, 0x1144, 0x127A })|
>>>
>>> The status package is defined as:
>>>
>>> |Name (SFST, Package (0x03) { Zero, 0xFFFFFFFF, 0xFFFFFFFF })|
>>>
>>> The complete relevant _FST method is:
>>>
>>> |Method (_FST, 0, Serialized) { Local0 = ^^H_EC.FANS Switch 
>>> (ToInteger (Local0)) { Case (One) { Local0 = One } Case (0x02) { 
>>> Local0 = 0x02 } Case (0x03) { Local0 = 0x03 } Case (0x04) { Local0 = 
>>> 0x03 } Case (0x05) { Local0 = 0x04 } } SFST [One] = Local0 If 
>>> ((Local0 == Zero)) { SFST [0x02] = Local0 } Else { Local0-- Local1 = 
>>> FANT [Local0] Local1 += 0x0A SFST [0x02] = Local1 } Return (SFST) }|
>>>
>>> The embedded controller defines FANS as a four-bit field:
>>>
>>> |Offset (0x87), FANS, 4,|
>>>
>>> Two potential issues are apparent:
>>>
>>> A. Reference operand handling
>>>
>>> The expression:
>>>
>>> |Local1 = FANT [Local0] Local1 += 0x0A|
>>>
>>> appears consistent with the observed AE_AML_OPERAND_TYPE error.
>>>
>>> Explicit dereferencing may be relevant, although I have not tested a 
>>> modified method. It is unclear whether this behavior should be 
>>> attributed to firmware AML or ACPICA reference handling.
>>>
>>> B. Missing bounds checking
>>>
>>> The FANS field can represent values from 0 to 15, but the switch 
>>> explicitly handles only values from 1 to 5, with zero handled 
>>> separately.
>>>
>>> An unexpected value such as 6 would remain unchanged, be decremented 
>>> to 5 and then be used as an index into the four-element FANT package.
>>>
>>> This is consistent with the observed AE_AML_PACKAGE_LIMIT error. The 
>>> actual raw EC value has not been independently measured.
>>>
>>> *7. Fan notification mechanism*
>>>
>>> The embedded controller also defines:
>>>
>>> |Method (_Q76, 0, NotSerialized) { Notify (FAN0, 0x80) }|
>>>
>>> This appears to explain why _FST may be evaluated even when 
>>> userspace is not explicitly polling the fan sensor.
>>>
>>> *8. Physical cooling behavior*
>>>
>>> The physical fans audibly increase their speed during demanding 
>>> workloads, including gaming.
>>>
>>> A short CPU stress test using two workers showed:
>>>
>>>   *
>>>
>>>     Highest observed CPU package temperature: 81°C
>>>
>>>   *
>>>
>>>     Subsequent CPU package temperature: 47°C
>>>
>>>   *
>>>
>>>     Temperature decrease between the final load observation and
>>>     subsequent measurement: 34°C
>>>
>>> This suggests that basic automatic cooling remains functional, 
>>> despite the broken fan status reporting.
>>>
>>> Long-duration maximum-load cooling behavior has not been tested.
>>>
>>> *9. Related upstream work*
>>>
>>> I found the following potentially related patch discussion:
>>>
>>> ACPI: fan: Ignore broken _FST on Samsung Galaxy Book 930XDB
>>>
>>> https://lists.openwall.net/linux-kernel/2026/10/19/2287 <https:// 
>>> lists.openwall.net/linux-kernel/2026/10/19/2287>
>>>
>>> The reported reference operand error appears similar to the issue 
>>> observed on the 960QHA.
>>>
>>> I also found the subsequent discussion concerning potential ACPICA 
>>> reference handling:
>>>
>>> https://lists.openwall.net/linux-kernel/2026/10/22/1944 <https:// 
>>> lists.openwall.net/linux-kernel/2026/10/22/1944>
>>>
>>> Related ACPICA issue:
>>>
>>> https://github.com/open-acpica/acpica/issues/908 
>>> <https://github.com/ open-acpica/acpica/issues/908>
>>>
>>> *10. Questions for maintainers*
>>>
>>>   *
>>>
>>>     Could the Samsung Galaxy Book 960QHA be affected by the same 
>>> _FST issue?
>>>
>>>   *
>>>
>>>     Would extending the proposed model-specific workaround to this
>>>     device be appropriate?
>>>
>>>   *
>>>
>>>     Could ACPICA reference handling account for the operand type error?
>>>
>>>   *
>>>
>>>     Would a separate firmware workaround be required for the
>>>     out-of-bounds package access?
>>>
>>>   *
>>>
>>>     What additional diagnostic information would be useful?
>>>
>>> I have not applied any ACPI override, modified the BIOS, disabled 
>>> Secure Boot or changed the ACPI fan driver.
>>>
>>> This report is based on the Ubuntu distribution kernel. The issue 
>>> has not yet been tested on a current unmodified upstream kernel, and 
>>> the first affected kernel version is unknown.
>>>
>>> Relevant ACPI tables and filtered kernel logs can be provided upon 
>>> request.
>>>
>>> Thank you for your work on Linux hardware support and for 
>>> investigating this issue.
>>>
>>> Best regards,
>>> Christopher Bormann
>>>
>>>
>>
