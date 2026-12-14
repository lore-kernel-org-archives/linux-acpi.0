Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250950;
	b=j06SIy4WJzU+ROpEjOYPAJJGR3UilcLQU278Qqd4wy3xsbXP5/y5p0tuXWmiqVDt8yzI
	 1pM8uHHkqqouajUGEj0LsCeBxY4WTI+HXBb8ZsL9vUgpA3f7jsLMjbldxazVPZuLh+wC7
	 Sw5F9jNC4Q0KgDZM1+SVjwSuTZIizWvDlaQyuIrJnNSWw7L+HpZ3R4fuseG/xCCWUd2lW
	 1DvjECMrKJZ94AN4tG3iDt1wSwltRMmDmNI2niKoYEharnR3imPGldimrRvgXJoPpv4eY
	 BUS/G2DeFfVhbpSHl7tHcbjuVyu5nvov/7bmemk+vLxYyDKwldvV2fNd9UcYfK6iwng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250950;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=S4GTSwZqcl9ZpKIqtmPWioNXwS70bCalQqFKxtqxtSc=;
	b=BmvmkLILji9FvQncJZSeQ26XJejt1QSiFNS/oN7xM9hXCrUr3sH6bG8xhxy7PrdxS+0G
	 ulun8bw/UaNoJK2BxjCJIYAOibuwKZJ5dPERdOGO43eBGjp6EqxURBJzZypVUy741y/pd
	 RaQv/FpCXn/cBMD8+ZXFXTzWrmsTQS68DrdVh7JdW38r+luQBajzWXaTvhem0QekwVxQJ
	 WZFkRgIUGWs6asxCaX/jOe/d7Tc4JvgGHOYBaQSDDqbIZwqznZif8Z95Q/+q7xVMQfQxl
	 hFLtItfMPtE+iOXstsgkKcALXZgHzDieMCbbRgpmm2g1SrBqCblkzRi8JU/dU60i62A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Br1z0Pfq;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD5F606A327;
	Mon, 14 Dec 2026 12:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD5F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Br1z0Pfq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797250950; x=1828786950;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=S4GTSwZqcl9ZpKIqtmPWioNXwS70bCalQqFKxtqxtSc=;
  b=Br1z0PfqdtSwvfLUENInGIRZg/ho6qlMWR2G0H9dUZNHHApJZjcaeUFu
   zjUCqfs6KlLlhV84ILuAW1k1d1D0SmlRymoV29wHAH1yS6XaJ2y2xx8xb
   HojPJVJR0BaOJkfG5oqUxXVQDEulhKHw9hQTY83N//Lt0gqbgKFyCTogd
   7I+0wxccDcfO/bAUf4n751aPN4K7+UHNbxwBo8RdDa/h1BVSRQig+AIme
   ewKtGJHUZEgS5xCfDqdCP2Wp8f5I9tcw4+kR18VY9gxma3KjLHaNs8B9P
   CqKN/CrA+lABysNS7kWWLsfhIKU+hPs69RVmbXrdkflbZ/3MTLDbJlkyM
   Q==;
X-CSE-ConnectionGUID: 8W2Lqn87S42kJNHhYuCulg==
X-CSE-MsgGUID: EbOk7znBQGquKyZ63hruyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6342104"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6342104"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:22:29 -0800
X-CSE-ConnectionGUID: vPontjvBQjazdObGNuKKYA==
X-CSE-MsgGUID: 3jRrW7CdSPq7hqZdQunR0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16414631"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:22:26 -0800
Date: Mon, 14 Dec 2026 14:22:23 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Theodore Winterbottom <TheodoreWinterbottom20661@outlook.com>,
	Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>,
	"rafael@kernel.org" <rafael@kernel.org>,
	"lenb@kernel.org" <lenb@kernel.org>,
	"mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>,
	"andy@kernel.org" <andy@kernel.org>
Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506MJ
 (Meteor Lake), two pending GPIO SCI sources
Message-ID: <ax_ff6gjLQy88GgA@ashevche-desk.local>
References: <BY5PR12MB5511DCDA81590EB57E7F9F40F9512@BY5PR12MB5511.namprd12.prod.outlook.com>
 <ax6sDfTWg6xmFj29@ashevche-desk.local>
 <CAHp75VdUwPzTNmL7_+7JxZzuMi1WS+0RcPti0Yjm9eg75aHr7Q@mail.gmail.com>
 <BY5PR12MB551130360898CD468C689067F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <BY5PR12MB551130360898CD468C689067F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 10:21:44AM +0000, Theodore Winterbottom wrote:

+Cc: Alan (he is GPE expert here)

> Apologies for replying privately. I will keep the mailing lists included going forward.
> I have conducted substantially more testing since my previous reply, including identifying an important confounding factor in the initial patched/unpatched kernel comparison and experimentally isolating the individual GPIO sources responsible for the interrupt storm.

> SYSTEM INFORMATION
> ASUS Vivobook Pro 15 N6506MJ_Q543MJ
> Intel Core Ultra 9 185H (Meteor Lake-H)
> NVIDIA GeForce RTX 3050 6GB Laptop GPU
> BIOS N6506MJ.313
> openSUSE Tumbleweed
> Kernel 7.3.8-1-default

Just to be sure, can you share here the output of
	`grep -H 15 /sys/bus/acpi/devices/*/status`
?

> INITIAL PINCTRL PATCH TESTING
> For those who were not included in my previous reply, I compiled and tested commit 8e5ea87931e7d98626186d6ab6fed3bfa650d825 ("pinctrl: intel: Mask and clear interrupts before requesting the IRQ") against the openSUSE 7.3.8 kernel source.
> I performed an alternating patched/unpatched/patched boot comparison, with all three tests using systemd.unit=multi-user.target.
> Patched boot 1:
> 41 STS disabled unmasked
> 0 additional interrupts over 10 seconds
> Unpatched control:
> 160143 EN STS enabled unmasked
> 33274 additional interrupts over 10 seconds
> Patched boot 2:
> 41 STS disabled unmasked
> 0 additional interrupts over 10 seconds
> The pinctrl_meteorlake module was loaded in all three tests. No manual GPE masking or disabling was performed.
> On the second patched boot, the total SCI count was 112, consisting of 71 GPE 0x6E events and 41 GPE 0x6F events.
> The patched kernel successfully registered the touchpad and initialized NVMe.
> However, the patched build used a separately generated initramfs and lacked the distribution's proprietary NVIDIA modules. Subsequent investigation established that this is a significant confounding factor.
> I therefore no longer consider this comparison sufficient evidence that the pinctrl patch resolves this particular interrupt storm.

Would it be possible to ask distro to build a test kernel with that patch included?

> IDENTIFICATION OF THE GPE ENABLE SOURCE
> Subsequent kernel tracing on the unmodified distribution kernel established that GPE 0x6F is enabled during runtime suspension of PCIe root port 0000:00:01.0 (ACPI RP12), associated with the NVIDIA GPU.

This sounds like a wakeup event that helps to get RP out from D3cold. But it's
far from GPIO controller features.

> The captured call path includes:
> pm_runtime_work
> rpm_suspend
> pci_pm_runtime_suspend
> pci_finish_runtime_suspend
> __pci_enable_wake
> acpi_pm_set_device_wakeup
> __acpi_device_wakeup_enable
> acpi_enable_gpe
> acpi_ev_add_gpe_reference
> I independently verified this relationship by alternating the root port's runtime power control between "auto" and "on".
> auto: approximately 2764 interrupts/sec
> on:   0 interrupts/sec
> auto: approximately 2728 interrupts/sec
> on:   0 interrupts/sec
> The GPU itself could remain runtime-suspended while the root port was held active.
> The GPIO status and enable registers remained unchanged across these transitions. The difference was whether the aggregate GPE was enabled.

> FIRMWARE WAKE GPIO IDENTIFICATION
> Live ACPI evaluation established the following:
> P4WG = 0x141096 (GPP_D_22)
> P4RN = 0x15
> GGPE(P4WG) = 0x6F
> The RP12._PRW method uses these configuration fields to determine the wake GPE.
> However, GPP_D_22 is not the persistently pending GPIO.
> The two persistently pending and enabled GPIO sources are:
> GPP_B_20:
>     Firmware GPIO ID = 0x141014
>     GPE_STS = 0x00100000
>     GPE_EN  = 0x00100000
>     PADCFG0 = 0x80080102
> 
> GPP_D_23:
>     Firmware GPIO ID = 0x141097
>     GPE_STS = 0x00800000
>     GPE_EN  = 0x00C00000
>     PADCFG0 = 0x80080102
> The intended wake GPIO, GPP_D_22, has PADCFG0 = 0x80080100.
> Live evaluation of the firmware's GGPE method confirms that all three GPIOs map to GPE 0x6F.
> Both offending GPIOs appear to be configured for level-triggered, active-high SCI routing, with their inputs asserted.

The GPIO to GPE mapping is setup and configured by firmware as far as I know.
(GPIO) driver has no clue about this.

> GPIO ACKNOWLEDGEMENT TESTING
> I also evaluated the firmware's CAGS method for GPP_B_20 and GPP_D_23.
> Both method evaluations completed successfully, but subsequent register reads continued to show the corresponding status bits asserted.
> This is consistent with persistent level assertion or immediate reassertion, although I cannot conclusively distinguish that from unsuccessful acknowledgement at the hardware level.

> EXPERIMENTAL ISOLATION OF INDIVIDUAL GPIO SOURCES
> I developed a bounded experimental kernel module to selectively disable and subsequently restore the individual GPIO GPE enable bits.
> The relevant GPIO community has MMIO base 0xe0d50000.
> GPP_B GPE_STS offset: 0x230
> GPP_B GPE_EN offset:  0x250
> GPP_D GPE_STS offset: 0x234
> GPP_D GPE_EN offset:  0x254
> The experimental module validates the system model, BIOS version, GPIO controller, resource layout, live ACPI routing and original register values before performing any register writes.
> The results were:
> Original configuration: ~2731 interrupts/sec
> GPP_B_20 disabled:      ~2733 interrupts/sec
> Original restored:      ~2728 interrupts/sec
> GPP_D_23 disabled:      ~2737 interrupts/sec
> Original restored:      ~2738 interrupts/sec
> Both disabled:          0 interrupts/sec
> Original restored:      ~2739 interrupts/sec
> Each of the two GPIO sources is independently sufficient to sustain the interrupt storm.
> Disabling both sources eliminates the storm without globally masking GPE 0x6F.
> The resulting register configuration is:
> GPP_B GPE_EN: 0x00100000 -> 0x00000000
> GPP_D GPE_EN: 0x00C00000 -> 0x00400000
> GPP_D_22 remains enabled throughout the intervention.
> The original register values were successfully restored following each experimental phase.

> EXTENDED RUNTIME VALIDATION
> I subsequently extended the selective GPIO isolation experiment to 240 seconds.
> During the corrected interval, the GPE counter remained unchanged, including during GPU computational activity and subsequent runtime suspension.
> Validation included:
> Two successful CUDA computational workload cycles.
> Approximately 266,801 CUDA kernel launches.
> Verification of 1,048,576 computed integers in each workload.
> Successful NVIDIA GPU runtime resume.
> Successful subsequent GPU and RP12 runtime suspension.
> Short manual peripheral functionality testing.
> No observed peripheral enumeration changes.
> Successful restoration of the original GPIO enable registers.
> Hardware-initiated wake through GPP_D_22 has not yet been independently verified.

> POWER CONSUMPTION
> In the first controlled validation experiment, average turbostat measurements were:
> Original configuration:
>     Package power: 11.11 W
>     Core power:     3.79 W
>     CPU busy:       7.04%
>     Package C2:     0%
> 
> Selective GPIO isolation:
>     Package power:  8.96 W
>     Core power:     1.88 W
>     CPU busy:       2.85%
>     Package C2:    23.40%
> 
> Original configuration restored:
>     Package power: 11.04 W
>     Core power:     3.69 W
>     CPU busy:       6.80%
>     Package C2:     0%
> This represents approximately a 19.3% reduction in CPU package power.
> A subsequent experiment reproduced the improvement, with package power decreasing from approximately 11.73 W to 9.18 W, a reduction of approximately 21.8%.

> SYSTEM SUSPEND/RESUME VALIDATION
> I also developed a separate experimental module to apply the selective GPIO isolation during system suspend preparation and restore the original register values following resume.
> Two RTC-timed s2idle suspend/resume experiments completed successfully, each lasting approximately 56 seconds.
> The selective GPIO configuration survived suspension, and the original GPIO enable registers were successfully restored following resume.
> There were no observed suspend/resume failures, although some PCIe and interrupt-routing warnings occurred during resume.
> The system still failed to achieve hardware S0ix residency despite entering CPU package C10 during suspension. I am investigating that separately, since eliminating the GPIO interrupt storm was not sufficient to resolve it.

> CURRENT INTERPRETATION
> The evidence currently suggests that runtime suspension of RP12 enables GPE 0x6F for its intended wake GPIO, GPP_D_22.
> However, two other persistently asserted GPIO SCI sources share the same aggregate GPE. Once it is enabled, those sources sustain the interrupt storm.
> The firmware's _L6F, AL6F and SL6F methods do not appear to contain explicit servicing or acknowledgement logic for these two sources.
> I have not yet established:
> The physical functions of GPP_B_20 and GPP_D_23.

Their functions in accordance with PADCFG0 values are GPIO. And the route for
interrupt is SCI. The real idea behind that is what OEM connected to those pins
on PCB level. Not that I may anyhow help with without schematics.

> Why the firmware configures both as enabled SCI sources.

Exactly a perfect question! But not to me, I would love to know the answer,
but this all is done outside of the pin control and GPIO drivers.

> Whether their persistent assertion is expected.
> Whether permanently disabling either source would interfere with any hardware functionality.
> Whether the original pinctrl patch independently affects this problem when the NVIDIA runtime power-management configuration is held constant.
> Consequently, the selective GPIO isolation should be considered an experimental diagnostic intervention rather than a proposed production fix.
> The diagnostic modules perform direct MMIO accesses. Although they validate and restore the relevant register values, their accesses are not synchronized with all possible firmware or driver accesses.

> REQUEST FOR GUIDANCE
> Given these findings, I would appreciate guidance on the following:
> Is the sharing of GPE 0x6F between RP12's intended wake GPIO and the other SCI sources expected on Meteor Lake?

No idea, it is not related to the SoC, it's related to firmware / platform
vendor(s).

> Is there an appropriate mechanism in the Intel pinctrl or ACPI subsystem to handle persistently asserted GPIO SCI sources sharing an aggregate GPE?

You can block them as "spurious" interrupts, moreover somebody recently
submitted a patch to disable events on some dGPU on AMD machines.

https://lore.kernel.org/linux-gpio/20261125-legion-gpio-wake-v1-1-8d49be040868@proton.me/

In that thread Mika proposed a patch to handle GPEs in ACPI for all. Have you
had a chance to test that one as well?

> Does this appear to be primarily a firmware configuration or event-handling defect?

Most of the GPIO related issues are firmware misconfiguration / misunderstandings.
But driver's or system's bugs are not fully excluded.

> Are there additional Intel GPIO diagnostic registers or documentation that would help identify the intended physical functions of GPP_B_20 and GPP_D_23?

See above, nothing more I can tell. The driver pinctrl-intel.c has bitfield
descriptions for most needed ones and you see no magic is there, I decoded it
above for you.

> Would a more tightly controlled test of the referenced pinctrl patch, with equivalent NVIDIA driver and runtime power-management configurations, be useful?

Any additional test cases (even if they are not appear to be related to the
changes) are always appreciated. A comprehensive testing is what we usually
miss for Linux (or say, non-Windows) OS.

> I have also contacted ASUS requesting escalation to firmware engineering and
> opened an openSUSE bug report:
> https://bugzilla.suse.com/show_bug.cgi?id=1295382
> I have retained the diagnostic kernel module source code, complete kernel traces, ACPI table disassembly, GPIO register snapshots, power measurements, CUDA validation results and suspend/resume logs.
> I can provide any of these materials in whichever format is most useful for further investigation.

Perhaps Alan can give a fresh view on all this and suggest something
interesting to try.

> ________________________________________
> From: Andy Shevchenko <andy.shevchenko@gmail.com>
> Sent: Sunday, December 13, 2026 09:35
> To: Andy Shevchenko <andriy.shevchenko@intel.com>
> Cc: Theodore Winterbottom <TheodoreWinterbottom20661@outlook.com>; linux-acpi@vger.kernel.org <linux-acpi@vger.kernel.org>; linux-gpio@vger.kernel.org <linux-gpio@vger.kernel.org>; rafael@kernel.org <rafael@kernel.org>; lenb@kernel.org <lenb@kernel.org>; mika.westerberg@linux.intel.com <mika.westerberg@linux.intel.com>; andy@kernel.org <andy@kernel.org>
> Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506MJ (Meteor Lake), two pending GPIO SCI sources
>  
> On Sun, Dec 13, 2026 at 4:30 PM Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> > On Sun, Dec 13, 2026 at 09:07:35AM +0000, Theodore Winterbottom wrote:
> >
> > > I am investigating a persistent ACPI GPE 0x6F interrupt storm on an ASUS
> > > Vivobook Pro 15 N6506MJ. I have narrowed the issue down to two pending and
> > > enabled GPIO events that the firmware's routing logic maps to GPE 0x6F.
> > > I would appreciate assistance from the ACPI and Intel pinctrl maintainers in
> > > determining the underlying cause and whether a safe kernel-level workaround
> > > is feasible.
> >
> > Isn't this the same that was reported earlier
> > https://lore.kernel.org/linux-gpio/CANRTNrMwu27kejOB=G3XoTKHuD5wbwvjymyEmThWB_zFkBH6Sg@mail.gmail.com/
> > ?
> >
> > The patch is available in my tree
> > 8e5ea87931e7 ("pinctrl: intel: Mask and clear interrupts before requesting the IRQ")
> > (in the browser you can get it here https://git.kernel.org/torvalds/c/8e5ea87931e7)
> 
> Sorry, wrong tree, the correct URL is this
> https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/intel.git/commit/?id=8e5ea87931e7d98626186d6ab6fed3bfa650d825
> 
> > and will be passed to v7.5-rc1.
> 
> 
> --
> With Best Regards,
> Andy Shevchenko

-- 
With Best Regards,
Andy Shevchenko


