Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797710242;
	b=Yvt09ncYbFzUT+6lnoew7sdYGEazcgfEPzMU7XSK71dVvmpZqUJj83EqHlCMjQJv2xcr
	 +lxiejl5Wv36KpET2tmcM2NUz+4+PDJAKOm3e4FiohqiRLzAyRvCH5crhas5lKwHGrqFZ
	 ODhDZ33mffUt9W0mu/6m/ODgVqKwCPeGni3ozMLpDlaWboqNJr5O3VRhBSrZRZHMGUyAi
	 te+btK6bY0e9LDRzbRFOsUqLGIkub1mYRG8jTy5vnFJGtQLRwwKctGZSsAGwXVUSG2qVn
	 eorqp/IJKp0+PWoxFnIdL6oH2NgJhXao9Hwz93mvP0BC3/RyoYKyrS/ivovbTtCZg3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710242;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=32rKBP/iZM1p8L4U+bihtM1Zrx7z21mcdDsrnL9nCm0=;
	b=uZSFQEiqHYFp9PPEVx9UApc/vhaMho3njsw5dr73Dr84bQGV6fKXV9ECvF5Yg337ZX03
	 rh4oOTxSAFrnoTbZwIs3xGQeYhQDXsvgPXfez545LkzR/QbFoj5YgIlD65d4FZu6MW0dL
	 HslYRCHrIvNpnHIS8X98Qsgmq0J3DImArjPRgRfQ2IZ1lcSj78VoYjOJCIQHCbu4DQJhX
	 yayKhUa+9lYjk4OzPC/aRvrLz57kwU6OIRUVhOTH+uUfHMz1PMdUrXm4J1VJQqkYag5kt
	 4WkmmCo5KnW9Ul5BBS/Ewglip0lktnR+ump6Rh9CY1qhJw17MpXOvqmO+LMQCHV851g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3USxk8F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58D5606A32F;
	Sat, 19 Dec 2026 19:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3USxk8F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67981F000D9;
	Sat, 19 Dec 2026 19:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797710242;
	bh=32rKBP/iZM1p8L4U+bihtM1Zrx7z21mcdDsrnL9nCm0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m3USxk8Fvj4LGNDcFULcIBWUOojGJhlbn9pFSqyM4/ZyPn8XAMwcMqPpsiusImAtY
	 qo5qsMXbhz8y3ASl8FPprEFEPjdfmGyPtiqP4u6w1ZD9zIRgA0D1WdtxFCQvRqeUoc
	 pEtcdQcIc41ADudypc9+x3KJBHFsV8PwkV8RZKtDPLUXQ9g6VJZV5yy0vfexn1crZl
	 q6olTA3x0Ss958mCmQOBdQAN4jQL5vLNtdF2H6QJ/jt/x/uPeffp5/cGLmPBlgEAiw
	 cTRNaYaIOLj4Az8smt5WrSCB94uv5RoiITogVGSMgUgn5K9nEPSub7CULDYGdqToSK
	 UYTgPWeGr1Qzw==
Date: Sat, 19 Dec 2026 11:57:20 -0800
From: Drew Fustini <fustini@kernel.org>
To: yunhui cui <cuiyunhui@bytedance.com>
Cc: Sunil V L <sunilvl@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup.patel@oss.qualcomm.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Radim =?utf-8?B?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
	Zeng Heng <zengheng@picoheart.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
	Tony Luck <tony.luck@intel.com>,
	Adrien Ricciardi <aricciardi@baylibre.com>,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>,
	Gong Shuai <gong.shuai@sanechips.com.cn>,
	Gong Shuai <gsh517@gmail.com>, Weiwei Li <liwei1518@gmail.com>,
	Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
	Kornel =?utf-8?Q?Dul=C4=99ba?= <mindal@semihalf.com>,
	Samuel Holland <samuel.holland@sifive.com>, guo.wenjia23@zte.com.cn,
	liu.qingtao2@zte.com.cn, Dave Martin <Dave.Martin@arm.com>,
	Babu Moger <babu.moger@amd.com>, Fenghua Yu <fenghuay@nvidia.com>,
	Peter Newman <peternewman@google.com>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] ACPI: RISC-V: Enumerate CBQRI controllers from the
 RQSC table
Message-ID: <aybhoC6MfQpqwMP0@x1>
References: <20261117-acpi-rqsc-v1-0-381ce645751e@kernel.org>
 <20261117-acpi-rqsc-v1-2-381ce645751e@kernel.org>
 <CAEEQ3w=C=kY4k+m5GTGDYFw6u6H5cLM7t_-E4R9aYhbytD2SJg@mail.gmail.com>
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
In-Reply-To: <CAEEQ3w=C=kY4k+m5GTGDYFw6u6H5cLM7t_-E4R9aYhbytD2SJg@mail.gmail.com>

On Thu, Dec 03, 2026 at 11:51:12AM +0800, yunhui cui wrote:
> Hi Drew,
> 
> On Wed, Nov 18, 2026 at 6:11 AM Drew Fustini (Tenstorrent)
> <fustini@kernel.org> wrote:
> >
> > Walk the RQSC table at ACPI init and create a platform device for each
> > CBQRI controller, so one platform driver can serve device tree and ACPI
> > systems. Nothing selects ACPI_RQSC until the CBQRI driver can bind to
> > these devices.
[..]
> > +static struct platform_device * __init
> > +rqsc_add_device(unsigned int idx, const struct acpi_rqsc_controller *ctrl,
> > +               const struct acpi_rqsc_resource *res)
> > +{
> > +       bool is_cc = ctrl->type == ACPI_RQSC_CONTROLLER_TYPE_CAPACITY;
> > +       struct platform_device *pdev __free(platform_device_put) =
> > +               platform_device_alloc(is_cc ? "cbqri-capacity" : "cbqri-bandwidth",
> > +                                     idx);
> > +       phys_addr_t addr = ctrl->address.address;
> > +       /* The GAS carries no length, so claim up to the end of the page. */
> > +       struct resource mem = DEFINE_RES_MEM(addr, PAGE_SIZE - offset_in_page(addr));
> 
> In the QEMU test shown in the cover letter, the controller base
> addresses are page-aligned and lie in separate pages, so the resources
> do not overlap. However, if two non-overlapping 48-byte register blocks
> are located at 0x4820000 and 0x4820040, their resources would both extend
> to 0x4820fff, causing one controller's probe to fail with -EBUSY when
> requesting the MMIO region.

Thanks for reviewing and sorry for the delay in my reply. You make a
good point that it is wrong to claim the remainder of the page.

> Since RQSC provides the base address but does not define the MMIO size,
> could we first request and map the fixed 8-byte cc_capabilities register
> to read NCBLKS, then release the temporary mapping and reservation,
> update the platform resource, and request/map the calculated register
> span?
> 
> For a capacity controller, cc_block_mask starts at offset 0x20 and its
> size is roundup(NCBLKS, 64) / 8 bytes. With cc_cunits following it, the
> span can be calculated as:
> 
> span = 0x20 + roundup(NCBLKS, 64) / 8 + 8;
> 
> This would make the MMIO resource follow the CBQRI register layout
> without depending on the kernel page boundary.

Your calculation looks correct but I think a fixed size is enough for
now.

cbqri_probe_cc() rejects a capacity controller with NCBLKS > 32 because
resctrl uses a u32 for the cache bitmask. I think changing that would
need a separate effort and probably real silicon to justify the changes.

With NCBLKS <= 32, cc_block_mask is 8 bytes, and your formula gives 48.
I will change rqsc_add_device() to size the resource to 48 bytes for a
capacity controller and 40 bytes for a bandwidth controller.

Thanks,
Drew
