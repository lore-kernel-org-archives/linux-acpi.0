Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511839;
	b=vXn0IzMIvlj8l3nrX01fSOJXqz5bDEZNrSMzlsen8iAyjP9a4xOr6DuAVHQHkRDMy833
	 vh7horR0H+wS/9SyUncvxFZLX8DVfKwv9woceHpqW8SHreIFI7sGuZw122qkutyKo2fyJ
	 sJ8oDERuY5NJV6c4Y3QdPEtqECmWDf2n8WKCsja3D7evjQpJAp2RBpuGVILrFKjZqoH6R
	 CXUVD/H8G93CmTA+bg3X41GsCOkbVh7We7WMoZzN3ayqGp/yIz8zJbalNx4+ArKHT/odg
	 hliA0+Ad1xUKt+ilXqDmVPxAjL+S/4HHIOkyLMgimR0spJ8Y48WVx+0deHFJhAN3oaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511839;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=2tfNSnajCnlFyvYE6hOV1ib5V6wOAfPgzQc6e9MU8Uk=;
	b=XyW4pqDJnJZqvTJiRQH/VjQhpKaRsdsAL9d2vUr6v25619IHDNJHS0JTOJldJgyXDmnp
	 H/jabxzxGhN24cVsPRSx2YQkKavkmBW5yD/Ru37urCtucI2eZ14Qb54XFNowpk4omVnyy
	 UDNsvSD9qkOwEeB/JkZnKHDXrIPrnBwfy75NAsMsMLYfEMX1JnL7dgEMrzNsJWAAej/68
	 tOJUzq95FwYVQkQ8rt538Cy2Tr81SCPR8V4XWUKG1QCW6hVh5com80tXUeYvTVBSQ6c69
	 5aMNOGgKjFDOojPLlvvCOitNMHU0tfae2WKga3rSr/eECcA4kS+HvqsuOOmtLFOcwiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehEETR8s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44851606A31F;
	Sat,  5 Dec 2026 23:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehEETR8s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5673C1F0092B;
	Sat,  5 Dec 2026 23:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796511838;
	bh=2tfNSnajCnlFyvYE6hOV1ib5V6wOAfPgzQc6e9MU8Uk=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=ehEETR8sgRM6U1rgXone6sHl9PRMddCADNCwul51W+fzb5JLIvUs/S1rFWVLpW5do
	 tzmkXfDn+oUbCuzEP/lIsMaMSpMfY560SBi92Q3ReDevPnthdwCWlQMvTK3w763NuP
	 aZDiqfbiF6zh8mY+nZi96ntsYoG+PQfTY7k3HKbuXpSaoOKSZdqH9pKhPmG+UdPkwo
	 2Ec8tBvQwc6DvZYJ9cWPrcvpwFWP9Xz6EKCmu6wRtOxSyC4ZFWpvuiWcyczI/xzhcw
	 ZLDh+3xHgoLAkSIZDfzGgHBuk/DJekTX2AdoBhy5HbPoB+sYJXPEB48Agx8kSfMn1P
	 TJYDPf8knRLQw==
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 00:03:54 +0100
Message-Id: <DND6ANHABYLV.2KXFHPR0YSA58@kernel.org>
Subject: Re: [PATCH 1/3] driver core: swnode: only release owned secondary
 software nodes
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Andy Shevchenko"
 <andriy.shevchenko@linux.intel.com>, "Daniel Scally" <djrscally@gmail.com>,
 "Heikki Krogerus" <heikki.krogerus@linux.intel.com>, "Sakari Ailus"
 <sakari.ailus@linux.intel.com>, "Bartosz Golaszewski" <brgl@kernel.org>,
 <driver-core@lists.linux.dev>, <linux-acpi@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
To: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
 <20261202-swnode-shared-primary-fix-v1-1-7ff23caaa1ed@gmail.com>
In-Reply-To: <20261202-swnode-shared-primary-fix-v1-1-7ff23caaa1ed@gmail.com>

On Thu Dec 3, 2026 at 2:34 AM CET, Dmitry Torokhov wrote:
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index 44f79f427b6b..673dc5941019 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -5250,12 +5250,19 @@ void set_primary_fwnode(struct device *dev, struc=
t fwnode_handle *fwnode)
>  		dev->fwnode =3D fwnode;
>  	} else {
>  		if (fwnode_is_primary(fn)) {
> -			dev->fwnode =3D fn->secondary;
> -
> -			/* Skip nullifying fn->secondary if the primary is shared */
> -			if (parent && fn =3D=3D parent->fwnode)
> +			/*
> +			 * If the primary fwnode is shared with the parent and
> +			 * this device did not attach the secondary node, clear
> +			 * dev->fwnode without leaving it pointing to the
> +			 * parent's secondary node or modifying fn->secondary.
> +			 */
> +			if (parent && fn =3D=3D parent->fwnode &&
> +			    !dev_swnode_added(dev)) {
> +				dev->fwnode =3D NULL;
>  				return;
> +			}

I think the Sashiko report [1] is valid (though it was present before this =
patch
as well).

I think we need to preserve the borrowed secondary when detaching a non-sha=
red
primary, and ensure device release drops only references the device actuall=
y
owns.

[1] https://sashiko.dev/#/patchset/20261202-swnode-shared-primary-fix-v1-0-=
7ff23caaa1ed%40gmail.com
