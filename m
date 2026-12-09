Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808658;
	b=Sz22mOkBsCDFanjWird8N/qST0badK0GqK/k/z2De0hoiqW/neesn5PlpgRT9bGgLRO/
	 VJD/0zVrYCnMNreMwXCdkEoQr9mWPy+dQj24Rs1Zp4yy2qHiYXS4lTqvfUWxKP/nh+3oU
	 Lx7aaFAAXukerQQtHhkSe3NMao5w9BZAu+Fw2OFeWHyqmo6uegXU1m86mwJqr7/zj9JAG
	 nlg0vItqCGv4QuqZv9MpmOc8YckiEiPw+uiDLTXyK6u4rv1Bh7MIjpSQO6eu3po95yj4+
	 IlQt/k4e2OYHkzcfAZ0esvt00FE/KD/7TKGB0FLGE5dCpiBsdZ8VKQf9O4h2Yc9Pang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808658;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=yVvfKqzZhCeprqwIYOy1yNGDLVjTe+jn39xr1qvbGTU=;
	b=GikHLZZlRCAfAO8NDueIUD1mnE1mLtqm3UoTHcIzVDAPpM04yOwUthkZz5nif8rbi/kv
	 b2UtujTnRIRtRoaFsOzJBv6DL/0hmdMJr+sAJN5ibjAa1eydik+r/cQrwarfvDEFK/n/d
	 NxnW2m04Tec8OUpNDg/L6O8e8Zf3BB+Y39yV2h57BCJjeZVSsnzjTKs/bttfmFI77JWpr
	 pW39jKszHS4XqDDaLAOKMTse24tjEjJlj3pLblaQEjFSKCxAgjaHnSSHp5y53OdD0Q2Sa
	 FriOI0NYIYue5ECDT6V2fJy4Cc4iAcHllRjn/b35JCgQdKzd2UGZMpD6x8iZiKo9HlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3tm8zKr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F86606A33C;
	Wed,  9 Dec 2026 09:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3tm8zKr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9A4D1F0092B;
	Wed,  9 Dec 2026 09:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808658;
	bh=yVvfKqzZhCeprqwIYOy1yNGDLVjTe+jn39xr1qvbGTU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e3tm8zKr2+7K8icuEwswSXevvc/0k7FEO5Nw8xKm6/YTl/VbqDfzLjB1ev26YAbvd
	 61j/GWykmAOWjstJRBO2ziu25qKPZZ7ByaUUnWi2IHILA0YA3SJ4FIHqLFviLgesIR
	 xv3ngtcns6HcRuIGzkneLFybS/4Qdek0p4Aw2V4qSysgqm7Gh8xAy3EyHyEmoE9nS7
	 bXKxA3OIa1uq3D4+65ErqXBwnjTkdp3ondP1rTnASJr2xgnkMsv//NY2YY3VIXTwUU
	 fkuTSsZxIDeFWNh+lYJ6SGoXvXRJK671OQCD2QGky86Cn7Q/AktOXyVMTscXMKPiDK
	 OR73RwV6NksEQ==
Date: Wed, 9 Dec 2026 10:30:51 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Leo Yan <leo.yan@arm.com>, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	driver-core@lists.linux.dev
Subject: Re: [PATCH RFC v2 2/9] ACPI: Introduce IRQ methods for static fwnodes
Message-ID: <axkfy5OjP6DDFbtp@red-moon>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org>
 <CAJZ5v0j1CumCEoMUFzo6YJA2R_fO1TRxRg2d==JmYY7z9fBafA@mail.gmail.com>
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
In-Reply-To: <CAJZ5v0j1CumCEoMUFzo6YJA2R_fO1TRxRg2d==JmYY7z9fBafA@mail.gmail.com>

On Fri, Dec 04, 2026 at 07:35:34PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Mon, Nov 30, 2026 at 9:55 AM Lorenzo Pieralisi <lpieralisi@kernel.org> wrote:
> >
> > To describe and map GSIs for firmware nodes created out of ACPI static
> > table entries in a uniform way later than at static tables parsing time,
> > it is required to store GSI data (number, trigger/polarity and name) in
> > the ACPI static fwnode for late retrieval.
> >
> > Define an ACPI static fwnode structure and add to it data that can store
> > GSI number/flag/names to describe GSIs and their trigger mode/polarity,
> > and implement irq_get()/property_read_string_array() callbacks for static
> > fwnodes so that core code can retrieve and map IRQs for ACPI static fwnodes
> > in standard manner.
> >
> > Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> > ---
> > Cc: Bartosz Golaszewski <brgl@kernel.org>
> > Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> > Cc: "Rafael J. Wysocki" <rafael@kernel.org>
> > ---
> >  drivers/acpi/property.c | 41 ++++++++++++++++++++++++++++-
> >  include/linux/acpi.h    | 68 +++++++++++++++++++++++++++++++++++++++++++------
> >  2 files changed, 100 insertions(+), 9 deletions(-)
> >
> > diff --git a/drivers/acpi/property.c b/drivers/acpi/property.c
> > index 8ee5a1f0eb48..4df29c725e44 100644
> > --- a/drivers/acpi/property.c
> > +++ b/drivers/acpi/property.c
> > @@ -1766,7 +1766,46 @@ static int acpi_fwnode_irq_get(const struct fwnode_handle *fwnode,
> >
> >  DECLARE_ACPI_FWNODE_OPS(acpi_device_fwnode_ops);
> >  DECLARE_ACPI_FWNODE_OPS(acpi_data_fwnode_ops);
> > -const struct fwnode_operations acpi_static_fwnode_ops;
> > +
> > +static int acpi_static_fwnode_read_string_array(const struct fwnode_handle *fwnode,
> > +                                               const char *propname,
> > +                                               const char **val, size_t nval)
> > +{
> > +       const struct acpi_static_fwnode *node = container_of(fwnode,
> > +                                               struct acpi_static_fwnode, fwnode);
> > +       unsigned int i;
> > +
> > +       if (strcmp(propname, "interrupt-names") || !node->irq_count || !node->irqs[0].name)
> > +               return -EINVAL;
> > +
> > +       if (!val)
> > +               return node->irq_count;
> > +
> > +       nval = min_t(size_t, nval, node->irq_count);
> > +
> > +       for (i = 0; i < nval; i++)
> > +               val[i] = node->irqs[i].name;
> > +
> > +       return nval;
> > +}
> > +
> > +int acpi_static_fwnode_irq_get(const struct fwnode_handle *fwnode, unsigned int index)
> > +{
> > +       const struct acpi_static_fwnode *node = container_of(fwnode,
> > +                                               struct acpi_static_fwnode, fwnode);
> > +       const struct acpi_static_irq *irq;
> > +
> > +       if (index >= node->irq_count)
> > +               return -ENXIO;
> > +
> > +       irq = &node->irqs[index];
> > +       return acpi_register_gsi(NULL, irq->gsi, irq->trigger, irq->polarity);
> > +}
> > +
> > +const struct fwnode_operations acpi_static_fwnode_ops = {
> > +       .property_read_string_array = acpi_static_fwnode_read_string_array,
> > +       .irq_get = acpi_static_fwnode_irq_get,
> > +};
> >
> >  bool is_acpi_device_node(const struct fwnode_handle *fwnode)
> >  {
> > diff --git a/include/linux/acpi.h b/include/linux/acpi.h
> > index 9d3f039ebd94..8a4d218841c2 100644
> > --- a/include/linux/acpi.h
> > +++ b/include/linux/acpi.h
> > @@ -64,17 +64,58 @@ static inline acpi_handle acpi_device_handle(struct acpi_device *adev)
> >  #define ACPI_HANDLE_FWNODE(fwnode)     \
> >                                 acpi_device_handle(to_acpi_device_node(fwnode))
> >
> > -static inline struct fwnode_handle *acpi_alloc_fwnode_static(void)
> > -{
> > -       struct fwnode_handle *fwnode;
> >
> > -       fwnode = kzalloc_obj(struct fwnode_handle);
> > -       if (!fwnode)
> > +struct acpi_static_irq {
> > +       u32 gsi;
> > +       u8 trigger;
> > +       u8 polarity;
> > +       const char *name;
> > +};
> > +
> > +struct acpi_static_fwnode {
> > +       struct fwnode_handle fwnode;
> > +       unsigned int irq_count;
> > +       unsigned int nr_irqs;
> 
> Or irqs_size.
> 
> > +       struct acpi_static_irq irqs[];
> 
> And is a __counted_by annotation missing?

Yep, I will fix it.

Thanks,
Lorenzo
