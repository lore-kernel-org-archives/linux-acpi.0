Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546361;
	b=1PWwkRkoBwUSKRemKy7uzLP47lebyEbegfL6n6HUQE9sKC8Jqnq90iUgJA0RvznTwxNZ
	 4fddzD0yEoiwIPlumpSozd/mFkflrG07oxhoGNnzmuvMSpDyKqlFI1KYE1h6uYtdNEscZ
	 llivghkqY4I5W3rzN4wg8zoNLcy1oqAY2qwCgmUgsrTijUwpo+Fmd96V4Sg+9dd9qpPpt
	 4bi/dTcD6VwRcy+ffIXdLmqp0zK76FI9D8/jIiZXCfF/1GRU1mfP+yvyXeT3xVlQTUxr3
	 +/n111JAOixZfqtiUyorByjFtmO5NpYjn1FARt2wnByHjcd72ik+FI9UUddtrR4PnLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UOr7CgH0QZH1nwD7NcWTMiiBbBcM60B7VEkUkUK5Ojc=;
	b=XphlrEWIUmw6IBX7Ly5POnTZvI83Mq0jmauQISO7eMPEAUK2az+rTWjmPgDPVpc3o1WL
	 8YdH3YHxHLlyzwlRqsiNF2uSlilP93DuXqhaYMFssMPx/VlyOsKv5V+vRutMRndkUNumJ
	 ekWW0vpJOJ40Jqe+4zkCT39wSzpQTQwkKVuewffmeMTaSjkwIvdVuLeehHDbtBd9kdntN
	 jv9sFylzf/YnkbgWTdhNuZEOj7sAUOmAu0Dqry2sZ21sJvbBZkegDKgwrfKqx71NGgwnd
	 RmCeQ5YJjYoau3YPlhH1944At5Ar1nYG0qJlmHZK91+IrkbjRDn3PGkPkuS2ebGTOBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDdkETyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AF9606A31D;
	Thu, 17 Dec 2026 22:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDdkETyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2549C1F000DA;
	Thu, 17 Dec 2026 22:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797546361;
	bh=UOr7CgH0QZH1nwD7NcWTMiiBbBcM60B7VEkUkUK5Ojc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BDdkETyE806Pm6vITHiuSniV6BkTmRCUlVXOTbIE/un99UJ7u1egn3W2k4KMyB7DI
	 ZqChHwxckWQ8DmaXjc2X2uNxI1mmW7cNfW63eZjPX84PpNlN2GIuANOhFgKJCz7gwR
	 2EbJE0Eu7iSVgCZfVL47hn8/z04ryqxwgW54ea4ZUXSM2mDF/JR3v+9xtKODv9rjBm
	 4I8cNCw3gGMrcpnC4UNfK9H2IfFLWZJ/oNxhv4zviGIrLI8lLTubh/zczumBxA1XVD
	 bo/pJtvyE33QP+JOVeGaiQoNmeQXLvtCgksFFvsMQNHw3dPCDDLCGfa2x4EcM531YO
	 WBEmwhQ0T9YiA==
From: Danilo Krummrich <dakr@kernel.org>
To: Alejandro Colomar <alx@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	"Maciej W . Rozycki" <macro@orcam.me.uk>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Andreas Schwab <schwab@linux-m68k.org>,
	Andy Shevchenko <andy@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Daniel Scally <djrscally@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Hans Verkuil <hverkuil-cisco@xs4all.nl>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Joe Perches <joe@perches.com>,
	Johan Hovold <johan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Len Brown <lenb@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Saravana Kannan <saravanak@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Tom Zanussi <zanussi@kernel.org>,
	linux-acpi@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	alx+linux-hardening@kernel.org
Subject: Re: [PATCH v8 0/4] Add strprefix() and fix a bug with it
Date: Thu, 17 Dec 2026 23:25:49 +0100
Message-ID: <20261217222549.975583-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795695151.git.alx@kernel.org>
References: <cover.1795695151.git.alx@kernel.org>
X-Patch-Reply: applied
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 26 Nov 2026 13:17:12 +0100, Alejandro Colomar wrote:
> [PATCH v8 0/4] Add strprefix() and fix a bug with it

Applied, thanks!

  Branch: driver-core-next
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/4] string: Add streq()
      commit: 1bd39de4cc77
[2/4] string: Add strprefix()
      commit: 3a13eda09137
[3/4] string: Document corner-case misbehavior in str_has_prefix() for empty prefix
      commit: 1532f07de4fd
[4/4] device property: Fix fwnode_name_eq() for empty node names
      commit: 35eaa53af173

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for the upcoming merge window for the next major
kernel release.
