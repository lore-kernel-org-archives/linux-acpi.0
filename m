Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172243;
	b=O1kft5IWNOmZzkbwKyytlUDvOxtiqVuPXbsb1pECcovmFuAXVEd3fyk4nfqZJ73LqMMY
	 GL2klIKIJlZ6iK6BtD4PMTcEdnR2756XWw5L23fPFzPpMQJUv1ER85p4855vIFTpdIJ4Y
	 KgOq4/bwLhmXRNEUSFDwUzQlI4fIxwbJ3b+LG0cXiKZxwrq+LDO1onYRDA8+95SGkHGNb
	 A7tzT5XIVC550Fqkku0UgL8YPq+6U+kCzIA/OPGeh1MiIeS0ENrfw3UHBprORn4liI1H/
	 WRQJNoED3NrvoodseyCHDIoyOYuVYFIVO8l5mfkOF6JIG4DE1xZUZZhCwWnEypJkd5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172243;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=3Sp1LmDcTq/LEyM3+2JWqsgbDrjhVdocp2d3ueawn+U=;
	b=IkMzXjcdzMI3aq5CxQoJzyppqoqmqewcG4+pSESrlODb/hQYi/xqPE+qKEyqsvXON6W7
	 DzIY5W+99Q0OWXdJPwgVIjyq9WFKhwDPXbrN4zfsOXrhAR1FFO4aU7SMzYojeBN9j07zm
	 pJUsNo9PI7e2rd0H6I+y8LpiYz523A6TXWuf144IeEexoROA/o0hLqV9LXJ4FYivLxDYi
	 RRRaQtMZiS6z0hQDsgkU7fM+sheo31QDMlmPl+RL91GC+jduJZNfTMW+7jlds2DomTkgm
	 u4Mxhl5Qs24gf0VaIYNUzbbhwFISW0kaaw5zEMUhG91oxYgtVAffmJs8pvKhNaaAC0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="AEFR8s/U";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38470606A32C;
	Sun, 13 Dec 2026 14:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38470606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AEFR8s/U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797172243; x=1828708243;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3Sp1LmDcTq/LEyM3+2JWqsgbDrjhVdocp2d3ueawn+U=;
  b=AEFR8s/UAODoaz20/zQIYcUU3Xgbrznyybphe6Wudo3XHzSf+X5GPK58
   1nWwzMau58hY+xcC2xD7MEfhRAvioszIGJkxCiLbChjRgLyhw9RSm4wOa
   LzyN5MiUvU5ElHJaJS24EsXtDm7jLeLK875Cj87MB+2NtN14eaYKSME08
   XhQvofAntR2xuYTbeO5jJ2NzYBJS/BpX1aTWVl9WMZCIdwp0M+6PqMUeW
   u/OcQmsxutB+uPiPrpmrpBwFP1pD2soH+AWwt8t4KX5J3t+sVrWK0YfI/
   L+9tywmybMKD33/d34ujHDZD9AELDbxAVj1jc9LnU+ct8B+jEVk/q3+3c
   A==;
X-CSE-ConnectionGUID: rOxvQmPTRFiizsR65arLBg==
X-CSE-MsgGUID: McSEWvFHRd+LcFxQF4PAnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6061346"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6061346"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:30:42 -0800
X-CSE-ConnectionGUID: J5jD3HfTQ+u8HRM7E36+Xg==
X-CSE-MsgGUID: /tZ6Q0UCTgmYRDPnrc4g7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16462650"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:30:40 -0800
Date: Sun, 13 Dec 2026 16:30:37 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Theodore Winterbottom <TheodoreWinterbottom20661@outlook.com>
Cc: "linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>,
	"rafael@kernel.org" <rafael@kernel.org>,
	"lenb@kernel.org" <lenb@kernel.org>,
	"mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>,
	"andy@kernel.org" <andy@kernel.org>
Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506MJ
 (Meteor Lake), two pending GPIO SCI sources
Message-ID: <ax6sDfTWg6xmFj29@ashevche-desk.local>
References: <BY5PR12MB5511DCDA81590EB57E7F9F40F9512@BY5PR12MB5511.namprd12.prod.outlook.com>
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
In-Reply-To: <BY5PR12MB5511DCDA81590EB57E7F9F40F9512@BY5PR12MB5511.namprd12.prod.outlook.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 09:07:35AM +0000, Theodore Winterbottom wrote:

> I am investigating a persistent ACPI GPE 0x6F interrupt storm on an ASUS
> Vivobook Pro 15 N6506MJ. I have narrowed the issue down to two pending and
> enabled GPIO events that the firmware's routing logic maps to GPE 0x6F.
> I would appreciate assistance from the ACPI and Intel pinctrl maintainers in
> determining the underlying cause and whether a safe kernel-level workaround
> is feasible.

Isn't this the same that was reported earlier
https://lore.kernel.org/linux-gpio/CANRTNrMwu27kejOB=G3XoTKHuD5wbwvjymyEmThWB_zFkBH6Sg@mail.gmail.com/
?

The patch is available in my tree
8e5ea87931e7 ("pinctrl: intel: Mask and clear interrupts before requesting the IRQ")
(in the browser you can get it here https://git.kernel.org/torvalds/c/8e5ea87931e7)
and will be passed to v7.5-rc1.

-- 
With Best Regards,
Andy Shevchenko


