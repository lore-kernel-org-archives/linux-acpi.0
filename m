Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798777117;
	b=WvJlWmWwQLaofNiT+36dOqYCUvAd9lMmmGr+vu9bsd0qSi/8a9M1mph7TKnNsSjYcZh0
	 1WVatJojvuOLvUwYNaS/L3/RKX78H2PEplrTxKPPXfP/vfZJ3pCDFSH59OH1Y5Q7VVKL9
	 KRoYUZvxAZWaYx4pyIvU3R1DVrBv/45wzFU176gKuA4JvJvpF0jrOExEynR5urHmfyWjG
	 pcZKSIoDKLQ5rLaowzVBfC/Gt/oNQexTvjIRWaPyCZngL2miGVuTqdDeAB1sB9MJXYUBl
	 jwbHl0VMtQ3dz00R57vrmBFul8UXW57yJQveAeYYesqxFgm8yQZiwLEujzwaHf4j9Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798777117;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7tWd8ZKHHMxv4zNbJqlJ/8wH3ElrnPJx5rydL80BESQ=;
	b=ahXttKyT8FO6tp0MUuWOVwsgR5DHp//5g08tuNqIS4nF9lkzb/JLiLjTSxHyyCuvkusA
	 D+QNF4YG/wa6Sv1lmHEnlKmX8cssJVY0RmAM4aCjCteBxuhFF2R+934zSnSopzsHwHnUw
	 iRVdK9OWCtkF9Q0FRqrqGVE+6H/leW5mL12nCteX86qm7zIHOvStgootZHeBygXy4V+2Q
	 /513ZZmyep512rhEuPC8Msxw1hY2cVOpPcFN/GUFkPaBM8VTvUtd+cyykIJJaXmF6U5p7
	 MDfjV8xO/8805VKNf1hSuiVitWQOYng1MSNk9v4q4+mNiUUFdkeV/IWj3euzQORIdTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BPw0Wjie;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B28606A683
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 04:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B28606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BPw0Wjie
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798777116; x=1830313116;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7tWd8ZKHHMxv4zNbJqlJ/8wH3ElrnPJx5rydL80BESQ=;
  b=BPw0Wjie1+Ykq1M407sHjedmEO0HwzD5CZOti3QL2Hn584u4HlcwpwMC
   9kEgMly4OJsnufSU3qpe0bj1Mn7wJgobRtJWkfzuHj4YxRd41yp223tHT
   uwkNj5js42h8f51O0oMXZj+iDknPF+Orom7QBtUnKmkDBgGFoC08E5QjK
   2sXfq2nWc2nMXRXlYW2nY620DXJlybQwY/9pqrz/wZUVc/zBsuPjFl5DK
   yIBzxqs/w1dwr0EPqJ+e1ii4acFXBueMOFAqiERUS0vte51jpnWm7sd9+
   Yg94LhSPBOUA19WvZOun6vdRSuGl+Evv5LgX+SN7Q6SabIv4LJWeEMvYg
   A==;
X-CSE-ConnectionGUID: qqAAzOS8SUGRbfjGTI0h6A==
X-CSE-MsgGUID: W9hEojXxSumLOtYNYNQvlg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7733006"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7733006"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 20:18:35 -0800
X-CSE-ConnectionGUID: 97n7AOZZTyWrNwWBA8Ar8w==
X-CSE-MsgGUID: cQh7HcMtRZyzCB4FqRew4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17691039"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 31 Dec 2026 20:18:32 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjU62-000000002uX-0ykA;
	Fri, 01 Jan 2027 04:18:30 +0000
Date: Fri, 1 Jan 2027 12:18:21 +0800
From: kernel test robot <lkp@intel.com>
To: Chanwoo Park via B4 Relay <devnull+pcw1658.gmail.com@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-acpi@vger.kernel.org,
	Chanwoo Park <pcw1658@gmail.com>
Subject: Re: [PATCH] ACPI: battery: fix signed 16-bit mA*mV power rate
 overflow
Message-ID: <20270101121416.4P43Ftxy-lkp@intel.com>
References: <20270101-acpi-battery-s16-mw-v1-1-2cc554f83c33@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270101-acpi-battery-s16-mw-v1-1-2cc554f83c33@gmail.com>

Hi Chanwoo,

kernel test robot noticed the following build errors:

[auto build test ERROR on f69035c81d74357401522b7e4275fa6d7f482a85]

url:    https://github.com/intel-lab-lkp/linux/commits/Chanwoo-Park-via-B4-Relay/ACPI-battery-fix-signed-16-bit-mA-mV-power-rate-overflow/20270101-002225
base:   f69035c81d74357401522b7e4275fa6d7f482a85
patch link:    https://lore.kernel.org/r/20270101-acpi-battery-s16-mw-v1-1-2cc554f83c33%40gmail.com
patch subject: [PATCH] ACPI: battery: fix signed 16-bit mA*mV power rate overflow
config: x86_64-rhel-10.3 (https://download.01.org/0day-ci/archive/20270101/20270101121416.4P43Ftxy-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101121416.4P43Ftxy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101121416.4P43Ftxy-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/acpi/battery.c: In function 'acpi_battery_get_state':
>> drivers/acpi/battery.c:743:36: error: 'ACPI_BATTERY_POWER_UNIT_MW' undeclared (first use in this function); did you mean 'ACPI_BATTERY_POWER_UNIT_MA'?
     743 |         if (battery->power_unit == ACPI_BATTERY_POWER_UNIT_MW &&
         |                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~
         |                                    ACPI_BATTERY_POWER_UNIT_MA
   drivers/acpi/battery.c:743:36: note: each undeclared identifier is reported only once for each function it appears in


vim +743 drivers/acpi/battery.c

   695	
   696	static int acpi_battery_get_state(struct acpi_battery *battery)
   697	{
   698		int result = 0;
   699		acpi_status status = 0;
   700		struct acpi_buffer buffer = { ACPI_ALLOCATE_BUFFER, NULL };
   701	
   702		lockdep_assert_held(&battery->property_lock);
   703	
   704		if (!acpi_battery_present(battery))
   705			return 0;
   706	
   707		if (battery->update_time &&
   708		    time_before(jiffies, battery->update_time +
   709				msecs_to_jiffies(cache_time)))
   710			return 0;
   711	
   712		status = acpi_evaluate_object_exclusive(battery->device->handle, "_BST", NULL, &buffer);
   713		if (ACPI_FAILURE(status)) {
   714			acpi_handle_info(battery->device->handle,
   715					 "_BST evaluation failed: %s",
   716					 acpi_format_exception(status));
   717			return -ENODEV;
   718		}
   719	
   720		result = extract_package(battery, buffer.pointer,
   721					 state_offsets, ARRAY_SIZE(state_offsets));
   722		battery->update_time = jiffies;
   723		kfree(buffer.pointer);
   724	
   725		/* For buggy DSDTs that report negative 16-bit values for either
   726		 * charging or discharging current and/or report 0 as 65536
   727		 * due to bad math, or that negate the zero-extended 16-bit value
   728		 * (0xfc5a becomes 0xffff03a6), which leaves the magnitude in the
   729		 * low 16 bits and makes the rate negative.
   730		 */
   731		if (battery->power_unit == ACPI_BATTERY_POWER_UNIT_MA &&
   732			battery->rate_now != ACPI_BATTERY_VALUE_UNKNOWN &&
   733			((s16)(battery->rate_now) < 0 || battery->rate_now < 0)) {
   734			battery->rate_now = abs((s16)battery->rate_now);
   735			pr_warn_once(FW_BUG "(dis)charge rate invalid.\n");
   736		}
   737	
   738		/* Some ECs (e.g. HP OmniBook 5 14-mh0xxx) report power in mW but
   739		 * compute mA * mV from an unsigned 16-bit two's-complement mA reading,
   740		 * producing bogus ~765 W spikes when the underlying signed 16-bit
   741		 * current is negative.
   742		 */
 > 743		if (battery->power_unit == ACPI_BATTERY_POWER_UNIT_MW &&
   744		    battery->rate_now != ACPI_BATTERY_VALUE_UNKNOWN &&
   745		    battery->voltage_now > 0 && battery->rate_now > 500000) {
   746			u32 raw_ma = div_u64((u64)battery->rate_now * 1000 +
   747					     battery->voltage_now / 2,
   748					     battery->voltage_now);
   749			if ((s16)raw_ma < 0) {
   750				battery->rate_now = div_u64((u64)abs((s16)raw_ma) *
   751							    battery->voltage_now,
   752							    1000);
   753				pr_warn_once(FW_BUG "(dis)charge power rate invalid (signed16 mA*mV).\n");
   754			}
   755		}
   756	
   757		if (test_bit(ACPI_BATTERY_QUIRK_PERCENTAGE_CAPACITY, &battery->flags)
   758		    && battery->capacity_now >= 0 && battery->capacity_now <= 100)
   759			battery->capacity_now = (battery->capacity_now *
   760					battery->full_charge_capacity) / 100;
   761		if (test_bit(ACPI_BATTERY_QUIRK_THINKPAD_MAH, &battery->flags) &&
   762		    battery->power_unit && battery->design_voltage) {
   763			battery->capacity_now = battery->capacity_now *
   764			    10000 / battery->design_voltage;
   765		}
   766		if (test_bit(ACPI_BATTERY_QUIRK_DEGRADED_FULL_CHARGE, &battery->flags) &&
   767		    battery->capacity_now > battery->full_charge_capacity)
   768			battery->capacity_now = battery->full_charge_capacity;
   769	
   770		return result;
   771	}
   772	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
