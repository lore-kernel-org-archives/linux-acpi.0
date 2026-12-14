Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238056;
	b=4POiS7VM9JbnzendpBStnjLpg/sEMhwNyGfDl0sEy7Zh4Yd8Tmom8vDExGkBbjVhRqot
	 JIjCSpNoT9QtaD4zySy72UMaL6S5eOlg3PG5YklKy1NYjpbEuKAVNlf3fqlvSi0oVBlRf
	 PJnSrySiAx3jkae7h1VPrx6xAF3e92DtdosBBku4dHctM8fNuNW4yZtTlagIP/sW6++5Y
	 kc2toR90LLirwe+yGEVlG2g7qtVymtFv81IEd3W/4LmtgR4sJT1xPBQaKqrH3VQO1HMtE
	 13ixPYJLARfY8qNDvXKTopsG3sCI2+ahHgZFZ3sUdfe/hUyqS9n6DhqMzM6ah/NqPzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238056;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZyaIcebSBJfoFkdi8FGZI3KqjXPAeHcpguH7DZdtudY=;
	b=othZLTaijPlDhPmlnrUSuM6aAhqvKAF6AlnBQfu10afPee0a5vL2gycbe/dplDUsfr6y
	 DpAl9QMsmi3FC3e9xUAB5woHGpSfnIe51iIXEJrF8C8rqaG9wASwkQl1C1yjncvI2W243
	 zz2LKLmzsaLStxIWoFof5DIZ46GW1EmXgu9Pa8DWDzuYAhjKBNImaHpfBWSSxbnRRqwmz
	 KbHyWvL7jMnS4FbUFZu4Bkd5vH0BYhD6qVEOZh/iZ00GhuC7O0w3eNVJ/4NqQOzMZLPV+
	 BCdcrk/gS+yT+fl3gCeKAL4TrD3BQfKgc0G0EKfZwEnCdNj5DbP3RLCZPCN7+MOUA6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nimvqR1p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E01CD606A31D;
	Mon, 14 Dec 2026 08:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nimvqR1p
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 94FAF1F00936;
	Mon, 14 Dec 2026 08:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238055;
	bh=ZyaIcebSBJfoFkdi8FGZI3KqjXPAeHcpguH7DZdtudY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nimvqR1pzoPhGoRCCPY0nv7EjUIOCvBVNQOy3irGSknUz9fJssqTWOPz4MMtQOXY7
	 s8atO3dG1uqh8F14Ba/RL1ed88MM2w4p7l/Dvk+pG/ZcVRdV2cOoYFYIjmroJWH+yV
	 G33v7+Er3ZXoM1jwXXmOyQBjaKKQ038j6UJpVX3v5RyBjTP0MM7qQ3UPiC7JsyWWxn
	 edTYMQGznOoKhSJJGh3idkwKrmI2WwYnNLOW4nK+YoaypQb9Vq6AAAdMqtQdV5JaZk
	 CIJZNIirecKpQ9Xj2GPASs4LjqTVfvexJzurgZj8z4HGk/zhgONMBFNQhqyx8wMYWs
	 j4Ow4t8kwI1tw==
Date: Mon, 14 Dec 2026 09:47:32 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Alejandro Colomar <alx+linux-hardening@kernel.org>
Cc: Alejandro Colomar <alx@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Kees Cook <kees@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-hardening@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
	"Maciej W. Rozycki" <macro@orcam.me.uk>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Andreas Schwab <schwab@linux-m68k.org>, Daniel Scally <djrscally@gmail.com>, 
	Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Hans Verkuil <hverkuil-cisco@xs4all.nl>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Joe Perches <joe@perches.com>, Johan Hovold <johan@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Len Brown <lenb@kernel.org>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Linus Walleij <linusw@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Rob Herring <robh@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Saravana Kannan <saravanak@kernel.org>, Tom Zanussi <zanussi@kernel.org>, linux-acpi@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Subject: Re: Ping^2: [PATCH v8 0/4] Add strprefix() and fix a bug with it
Message-ID: <phi3jwiankunasrthvqfdbns2exineeemqwnqoogptahong3vi@f6or7afh46tk>
References: <cover.1793876837.git.alx@kernel.org>
 <cover.1795695151.git.alx@kernel.org>
 <axKxwhUiNoSqZ4kt@devuan>
 <ax1nWvlI-uZIE6DF@devuan>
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
In-Reply-To: <ax1nWvlI-uZIE6DF@devuan>

On Sat, Dec 12, 2026 at 04:28:47PM +0100, Alejandro Colomar wrote:
> Ping^2
> 
> Hi Kees, Andy, Steven,
> 
> Are there any issues with the patch set?  Or is it just lack of
> maintainer/reviewer's time?
> 
> I wouldn't normally be concerned with my patch taking time to get
> merged, but since Bartosz's patch set depends on mine, I'm a bit nervous
> about it (I don't want to be blocking Bartosz's work).
>

I think it's not clear from the cover letter what the merging strategy
is for this series. I'd suggest an Ack from Kees and have it go through
the driver core tree but it's not explicitly said anywhere.

Bart
