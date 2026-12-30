Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629885;
	b=Hs+zMPc/OjcqX8/Rugz1e/JoZl7McPRVU+xFki2Xdt0iBjycrAw/9SUTRXCgtFaoFeJ2
	 Hd6Zi4L0Kl3E04mnyZNfKyTuFElMCwEK2eAVSFhIOTbnXDoWVIr9lBkEaE8QYRNLIkoPN
	 yQFF/gJTsiELU8iU2ilRI7D0fGP+JrdkQnaS69yGqHpjEaYFNbG4g8IvP0prABcHdS4Ol
	 rbWZnzq1Oa5e4wjOq8Am10db2pPaALrELzYzCLAlT3ed0sPRKVXujLjAq0oXx+CcEGsl6
	 fv0hpC6BLdYPJFj4p2/xk8QZablLhNbGim3bwgCSvpAxh/7iboVcLdmJDHc/8SA5JXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629885;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=uU7MZFAjC4fV9N3ZfJBClf8F0lN0uPMUmqtgRRZpY8c=;
	b=wIYJM+XT0ojOTMMDopNF9RM9Gx5KvQKHrn4q90hPwAQ9XUSUMmTeVRas7C+/pliXgClt
	 juzaijDOEGenEt+C7JFK9i1o1jyhxeOs3696cbys8ViIlak2V25Mow1yMgGiCfc0Jr0EP
	 Wp8tpgvCCGbT8Ufhl/lDiStMSpboZOQRh/rlyQakiuwfI74wvBNfPCy2RuGyhivx3KC92
	 N/uoejxtokfVL+j5YHVKjA+RP4shfpCali+uTicJ7LZCkQ5Vrn27ubyN82/EILXhlUTQI
	 zziE4n55kIncUbsxo6aAdJOit+M4QtpOsyCt8rAOaoKXtjWQmW5dcEWnxvJ7yiegkTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HBUEWjDc;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A74606A31F;
	Wed, 30 Dec 2026 11:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HBUEWjDc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798629885; x=1830165885;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=uU7MZFAjC4fV9N3ZfJBClf8F0lN0uPMUmqtgRRZpY8c=;
  b=HBUEWjDc6yCe8BSf1KFeYTHA2omoO2wdZwffkMMr6EsdAIf57jsCY5+X
   f7GiXx/E59LVxMzs0BP1+M5GruFmeKQ/XHADhOZ8zzrGRyBt28OlE/7K3
   +q57l4niQZSl4kfEzM6+/SUo5vZBxK/aA2yEwB0CnkBNOZh9g0qkWvQf9
   Y4SU2Lm3YOsSEmHCjtm2GM/Uy1jeHUw5TYD5M6sC84abMIbGJHGQB77zp
   c9vlqVDC6YsJ7VhI3Za8vfy3QChn2mSd6SBUsP5oPqZnGIocfTDHS1jkh
   zQFoBSzPEFTrIr6Nu8DgRUX6Qk5iouYxiXUgYQNhm/QCPjlkjqgFWSsgu
   g==;
X-CSE-ConnectionGUID: eUuVUi2qTcKP3+0cVT+WAQ==
X-CSE-MsgGUID: aDWBGvEgR7qkgf3BU+aI8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7491873"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7491873"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 03:24:45 -0800
X-CSE-ConnectionGUID: JUgqKBNtTnSHakdSKQTojg==
X-CSE-MsgGUID: 1KgtpMtqQqGoYQw2mTbdoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20528288"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.90])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 03:24:40 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 30 Dec 2026 13:24:37 +0200 (EET)
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
cc: Hans de Goede <hansg@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
    linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
    lenb@kernel.org, i@rong.moe, dmitry.torokhov@gmail.com, jekhor@gmail.com, 
    Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
    bartosz.golaszewski@oss.qualcomm.com, dakr@kernel.org
Subject: Re: [PATCH v9 2/3] ACPI: x86: Skip DRV2604 enumeration on Lenovo
 Yoga Book X91
In-Reply-To: <20261229231729.1593026-7-mauriziocasciano7@gmail.com>
Message-ID: <a1cefdbb-e569-8a53-59d6-033046a884f6@linux.intel.com>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com> <20261229231729.1593026-7-mauriziocasciano7@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Wed, 30 Dec 2026, Maurizio Casciano wrote:

> The two keyboard actuators on the Yoga Book YB1-X91F/L lack the
> properties needed by drv260x. The driver fails to probe the ACPI
> clients because the mode is missing.
> 
> Leave the I2C addresses free for x86-android-tablets to register
> clients with the board properties. Skip only DRV2604 I2C enumeration
> on these two models when tablet support is enabled. The X91L firmware
> has empty _PS0 and _PS3 methods and no actuator power resources.
> 
> Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Link: https://lore.kernel.org/r/aae33d9b86ed44c6147cc178167e2459@gmail.com/
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> ---
> 
> I asked OpenAI Codex to simplify the board changes following review,
> verify firmware assumptions and test in KVM and on an X91L. It
> helped write the code, tests and descriptions and analyze traces.
> 
>  drivers/acpi/x86/utils.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
> index b6ef5dfb662a6..183028a657851 100644
> --- a/drivers/acpi/x86/utils.c
> +++ b/drivers/acpi/x86/utils.c
> @@ -478,6 +478,12 @@ bool acpi_quirk_skip_i2c_client_enumeration(struct acpi_device *adev)
>  	const struct dmi_system_id *dmi_id;
>  	long quirks;
>  
> +	/* x86-android-tablets supplies the missing actuator properties. */
> +	if (acpi_dev_hid_match(adev, "DRV2604") &&
> +	    (dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91F") ||
> +	     dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91L")))
> +		return true;
> +

Hardcoding these into an if condition doesn't seem the greatest idea.

>  	dmi_id = dmi_first_match(acpi_quirk_skip_dmi_ids);
>  	if (!dmi_id)
>  		return false;
> 

-- 
 i.

