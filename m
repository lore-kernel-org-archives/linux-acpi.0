Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798715757;
	b=D2r6v09oSrg9ggkzLZTcab3Na4NQw+k94FenPnGQPM/CYPQjFjzZrs5pfBncf0bubd8F
	 iNVacuj6XYwKnQdwFIBeODStjNcceqsNmsV5VHQxDI1WIMuLA7CwbCFynMiELC2wEaJMG
	 MQMqBFZngzqw/tYc8TxvxfHnlFVyP6AzdLnRjQ9DRSbAhPu3Jo429NidMOiWWdARRNVwf
	 JCDhGakj0/G7IZ+GftP4G6q8g64Z05K3sQXSLJWG/I7VpiHiiD9N5LHa62gwrIA5khi91
	 gurEzOTVhqk0gPSioBlP9ofZZDlVvI5e84xis425wcwhXCtHz9X1jSnAQg2zY2ca2MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715757;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2J6ZiqBlXQO7WFSqQrI4ToBNc1ZgvcNhfDy1+Grsc3w=;
	b=q7zv/zXDKQ9rSks9STQ5YEEdY2RqCAU5PZJs43tT3yPonqtytc3XBtY63/JIznxEtspG
	 OZAl3tMaSoxzYyyGqoRsTsLiVeSXWiCBnKOHoImXTgBAyhSKWi6or6uGN+KyIMn+9XyMc
	 mBbrvbBpViqu6sQ6/46yyw8mZ/LEItLqMNxjhAcQZjhgzDH0PolTlReEuo4vu1XnAyK3Q
	 ti7cE7+RV6PFbXNIyYuLz7JNb7ySupvUbxQ3QRSPOzPyWq56kSdM/XoK/QrLkFPIj2VJQ
	 7IUpc2MQn1mCpnz19vgEYLYnTnSawT0r0E01TBmtpTqyDZG4Fx6i+2hr9HauH8sd3yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vjoud8Iv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597E5606A31F;
	Thu, 31 Dec 2026 11:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vjoud8Iv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8F531F000DA;
	Thu, 31 Dec 2026 11:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798715757;
	bh=2J6ZiqBlXQO7WFSqQrI4ToBNc1ZgvcNhfDy1+Grsc3w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Vjoud8IvG1ftBNQ7IetU/N3rBRn6QHaeBgkvMBq+b/8nfZ1HTf4zjPgKC24W6T7LD
	 7BwMZFWxiCuOrOMgWmiFopngxoSmnk9UOheYIP7nDQ2QGyfmgqcDzRHLsUYYVdue6Y
	 UiU2SGbrWjqLosCHKHTyU3ZPcDqvuu2jYF8qpHeL1Wo0fi7PlX6kBnj8Tw+DNtEV39
	 9cUhLl2CIUqOiMCsxELr2wKGOnVU34Dx911biOIEgVZ4yDULJpPp8qnHxAK/1OUYAG
	 3G/nwb6NJ6CQ4+Rn9FtGPCwQlsWnZd5kDH0jf+AQfkdt0KMcWs7AvYZVNHRxLyGbBh
	 VAEkHYyvu3rXw==
Message-ID: <04864b34-0897-456e-8c72-eae47b1b2345@kernel.org>
Date: Thu, 31 Dec 2026 12:15:52 +0100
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
Subject: Re: [PATCH v9 1/3] platform/x86: x86-android-tablets: Associate GPIO
 nodes with suppliers
To: Maurizio Casciano <mauriziocasciano7@gmail.com>,
 ilpo.jarvinen@linux.intel.com, rafael@kernel.org
Cc: linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org,
 lenb@kernel.org, i@rong.moe, dmitry.torokhov@gmail.com, jekhor@gmail.com,
 andriy.shevchenko@linux.intel.com, bartosz.golaszewski@oss.qualcomm.com,
 dakr@kernel.org
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-6-mauriziocasciano7@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261229231729.1593026-6-mauriziocasciano7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 30-Dec-26 00:17, Maurizio Casciano wrote:
> GPIO controllers are already registered when the tablet driver
> attaches secondary software nodes. Setting the secondary pointer
> alone skips software_node_notify(), so fw_devlink cannot resolve
> the supplier device for GPIO references to those nodes.
> 
> On a Yoga Book X91L with the two actuator clients described by
> software nodes, both probes remain deferred waiting for INT33FF:00
> and INT33FF:01 even though both controllers are bound.
> 
> Use device_add_software_node() to notify the software node core and
> pair it with device_remove_software_node() in the existing cleanup
> action. Keep the node group registered until all nodes are detached.
> 
> Fixes: 37e586675993 ("software node: add fw_devlink support")
> Cc: stable@vger.kernel.org
> Reviewed-by: Rong Zhang <i@rong.moe>
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
> The two proposed DRV2604L clients reproduce the problem on an X91L
> and in KVM. With this fix both bind under normal fw_devlink policy.
> I also checked a simulated Cyberbook T116 GPIO keys path before and
> after this change. I have not tested other physical tablets.
> 
> I asked OpenAI Codex to simplify the board changes following review,
> verify firmware assumptions and test in KVM and on an X91L. It
> helped write the code, tests and descriptions and analyze traces.
> 
>  drivers/platform/x86/x86-android-tablets/core.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
> index 5cd200489ee2f..54b75bdc60ff5 100644
> --- a/drivers/platform/x86/x86-android-tablets/core.c
> +++ b/drivers/platform/x86/x86-android-tablets/core.c
> @@ -378,7 +378,7 @@ static void gpio_secondary_unset(void *data)
>  {
>  	struct device *dev = data;
>  
> -	set_secondary_fwnode(dev, NULL);
> +	device_remove_software_node(dev);
>  	put_device(dev);
>  }
>  
> @@ -428,7 +428,9 @@ static int gpio_secondary_fwnode_init(struct device *parent,
>  					     "No physical device for ACPI GPIO dev: %pfwP\n",
>  					     fwnode);
>  
> -		set_secondary_fwnode(phys_dev, fwnode);
> +		ret = device_add_software_node(phys_dev, *swnode);
> +		if (ret)
> +			return ret;
>  
>  		ret = devm_add_action_or_reset(parent, gpio_secondary_unset, get_device(phys_dev));
>  		if (ret)

