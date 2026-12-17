Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487930;
	b=3CQlcuR1kImHQIK/BUtbyLIDfi3sc4xWsPLum5qJtVu3N3bwDkIP/5zSR9/yst8cDQVZ
	 i2SUKeETcfdd6nAodMIHxUUbxF8Xqq8sAXGDCncetvu7AjLBdmvssjPlNiNGXLIotR2HJ
	 yPqemN7Rg+7IG0Zu4Bgx4EQkvhgQw0MhCIdgU9WcyxCzGuWcn2rFiREeSyJWr/8PbMiXB
	 2Pxmv4Eud2YxDB8lKNHbtcAYsHvNLseHIqzwE8PivjMFY8nSJBjEog3fGqafpRDL9utpf
	 pUKErYL/YAEm5FzU6BAheT9HFiyEqb6Yo0FGoKCDf0NaOZiSAMcD37soEJwhyrP3Uwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487930;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BWs75cl/H93r/2hZuwXxY/Ixf32zl2uZW8BEZ0AzYgw=;
	b=s4uqvdbsW/8gVYL4I3Zlpn2uy1ria5nWBdEH4WX1uOHZ8viKsLI/G9hfNl8T1TK9OirJ
	 KNytflaUb+oe8sXSFsB0dtmSoupIpWEGvoU5aVCBNvJI7x9o6szwumlfp9n1kXAeFJyYu
	 iW4zKM4jTfKSSkSf/tPt/lTzFIV2mZBh3McRNVIPduBuXB0Hi5L69+YCSzNPNXXwXOb2b
	 KMwwbE51d50k9k74VkWeSJ+gsYhN2Bh9zbUC5Kys10P2utcA7QbVd2DYUkrjFdCQrdstj
	 z8QQfRL1Xq+Frnygdt8WjQKw1FoXV9d+eiC0AtpDAmaKVQcZ1NRk5QdemNp8AISjn+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkDZs4dk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602B2606A31D;
	Thu, 17 Dec 2026 06:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkDZs4dk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14E21F00936;
	Thu, 17 Dec 2026 06:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487929;
	bh=BWs75cl/H93r/2hZuwXxY/Ixf32zl2uZW8BEZ0AzYgw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NkDZs4dk/HKSRMzWIuIcZRVuzYy+O+6gUclRBWFpajyNNGBdWnar14Somei5Kagxj
	 QLBdC4XiQJ4Oyb3Rks2i//3wteq1ofk11CBpC/MtQ0XuRMPdTn1TwX92kJ9nmMYn5j
	 LXV5xWgn85xEcum9ZFe0QA6v0mmgATmVYxe7L2ov6wo1VwLSFOrdumefZhl7C6wGHq
	 pvztPKuF722+s7/ESOyKDGZBXz5JVGUb4TgFunQj05QYvxNGSX3PNU2bzEKTQEV6Kd
	 UcE9vMrKsDJ+ENoQebamQsod7fU4en7pT+VPCF6/4PfXHnLbbCvX67KKvykI0zRV9Z
	 7n6edlrA7DbYg==
Date: Wed, 16 Dec 2026 22:12:09 -0800
From: Kees Cook <kees@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Andy Shevchenko <andy@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Alejandro Colomar <alx+linux-hardening@kernel.org>,
	Alejandro Colomar <alx@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-hardening@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Andreas Schwab <schwab@linux-m68k.org>,
	Daniel Scally <djrscally@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Hans Verkuil <hverkuil-cisco@xs4all.nl>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Joe Perches <joe@perches.com>, Johan Hovold <johan@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Len Brown <lenb@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Saravana Kannan <saravanak@kernel.org>,
	Tom Zanussi <zanussi@kernel.org>, linux-acpi@vger.kernel.org,
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: Ping^2: [PATCH v8 0/4] Add strprefix() and fix a bug with it
Message-ID: <202612162211.49F25A7F0@keescook>
References: <DNMJN76PUNIJ.26KSGYRP089N6@kernel.org>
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
In-Reply-To: <DNMJN76PUNIJ.26KSGYRP089N6@kernel.org>

On Thu, Dec 17, 2026 at 12:25:32AM +0100, Danilo Krummrich wrote:
> (Intentionally dropping In-Reply-To and References for visibility. I noticed
> that some replies reference both the v1 and v8 cover letters, causing some mail
> clients to thread v8 under v1.)
> 
> On Mon Dec 14, 2026 at 9:47 AM CET, Bartosz Golaszewski wrote:
> > I think it's not clear from the cover letter what the merging strategy is for
> > this series. I'd suggest an Ack from Kees and have it go through the driver
> > core tree but it's not explicitly said anywhere.
> 
> Kees, if this is fine with you I'd queue this up in the driver-core tree.

Yes, sorry for the delay! Go ahead. :)

Reviewed-by: Kees Cook <kees@kernel.org>

-- 
Kees Cook
