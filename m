Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343475;
	b=vggE1vDyYlV13U4pMYTL7e//wHpsEax4bi2MuFgAaNoPOBHOyURcTXxzfIOYd5DxVz7w
	 9e6tRthmmlsFZ8QljTdG/AAtYtnexLonkya65sXZG23/OC/b686IrHivrZmS4IsGymQvD
	 XsgMnkovQx0aocf82tUl2MRiuzFytmaS1nwMrIb5v1Jvf0gE97Jm9YgW+dKMhRNDN3Ued
	 KJskhre/D6caItwJ3wxlxLBvuL7iGqFAzhmHlmmLvQhUnFW8/wSr8lRQ3Jf6Z+My1DEwy
	 TAVRftJQGazWE40NHnDTxpX+aMvRXwtyiWLuUe0sFj58UluimZm/4iozx/sZllIicYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343475;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=C5srN75e4zhaxPj50hY5HiXb7zSKceCJ3lynWA1krdw=;
	b=5mZ5r4uUiwsi7mewQK0QqY48ofhYTP3wcYmRrKt7et1KqDiDST3Q/tO5F9+k6LHZiUM/
	 JzGVKeq+LF7uS5xA4vxzAQf8qhW691T3Lsrq6bbLlZ5irBXYQvzZD4Wn2vrWD4K9cRn3y
	 Uv5b5BGcg3AzN6KtGBJDDjQxU9y7+wkZ32C3KoPeTVV8z8hRZH58Qfsj8700gdn2R16Wp
	 xaJfn6wxIA0Cl3oM/qHhYU2BVJGSoriS/cMxyH/TrdvQKnvoyfyuIZi+vwUVbtoafxx0c
	 2RqkJSOpiUx7v0uPE8SA0LP5dpoV1Wr6/ojALhxKY7rJKKrQ3ky0EN3yLQB8HZqbGeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=R94nMUE7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OVmAkg4T;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=e70+RuS0;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AKdztRn0;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FE4606A31D;
	Tue, 15 Dec 2026 14:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=R94nMUE7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OVmAkg4T;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=e70+RuS0;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AKdztRn0
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C4E151F7A9;
	Tue, 15 Dec 2026 14:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797343473; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C5srN75e4zhaxPj50hY5HiXb7zSKceCJ3lynWA1krdw=;
	b=R94nMUE70U7FvzzqGP4N0gi4tkKvhTaYiRquT/kxiXEigtMQO3j4fhx4+DLGY9XiQahwZK
	izkfEVe/FoxHrKe08Zxcn2Sza2YPrZ7aO3KF7Chgr74/Fby4InyCbUpMqZVMvc66na1NLR
	WrBpuz9E9J9A7VwhT12aTBdnVOFE7lA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797343473;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C5srN75e4zhaxPj50hY5HiXb7zSKceCJ3lynWA1krdw=;
	b=OVmAkg4TI/CGJ7zwJn59K3dQ3mI12nRluepWHoU0OFumdlox0jkS+n1hJaIM23560aybbX
	6S/AO6KqZlb1SjBw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=e70+RuS0;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=AKdztRn0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797343472; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C5srN75e4zhaxPj50hY5HiXb7zSKceCJ3lynWA1krdw=;
	b=e70+RuS0v14gJLmUcJytO3wB14C0Ux0+OiuTjdC0ibFJJ5ZMnltNftc7YQ8fHkF5j0qnhu
	/uja5O/t67+SLby4p6r9zja9TF4DW/SwMlASOMJXSXbTy5x+5rrNE6MGeHc4rN8uAQpXxc
	M7KCl/YMLZ3qg3S3JFuNYQHYBOYaIAE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797343472;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C5srN75e4zhaxPj50hY5HiXb7zSKceCJ3lynWA1krdw=;
	b=AKdztRn0iup8GElzqlg7ydV57hndHbRqgMN4yMxIXYuZbMkAem55Vnotkva9ZIfQtOZ5MO
	iSvUMPhK84d/0eCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9982013505;
	Tue, 15 Dec 2026 14:04:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id RKGBI/BIIWv2RAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 15 Dec 2026 14:04:32 +0000
Date: Tue, 15 Dec 2026 15:04:24 +0100
Message-ID: <87ld5q3ajb.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Stephan Lensky <linux@slensky.com>
Cc: Takashi Iwai <tiwai@suse.com>,	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,	Kevin Cuperus <cuperus.kevin@hotmail.com>,
	Mark Brown <broonie@kernel.org>,	Liam Girdwood <lgirdwood@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,	Ilpo =?ISO-8859-1?Q?J=E4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,	Hans de Goede <hansg@kernel.org>,	Len
 Brown <lenb@kernel.org>,	linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,	Uwe =?ISO-8859-1?Q?Kleine-K=F6nig?=
 <u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH v2 0/5] ALSA: hda: Add MAX98390 side codec support for Samsung Galaxy Book4 Pro 360
In-Reply-To: <20261209225539.41646-1-linux@slensky.com>
References: <20261209225539.41646-1-linux@slensky.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,hotmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,perex.cz,vger.kernel.org,hotmail.com,kernel.org,gmail.com,linux.intel.com,baylibre.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: C4E151F7A9
X-Spam-Flag: NO

On Wed, 09 Dec 2026 23:55:34 +0100,
Stephan Lensky wrote:
> 
> Hi!
> 
> This is my first kernel contribution. It fixes the internal speakers
> on my laptop, a Samsung Galaxy Book4 Pro 360 (NP960QGK), which produce
> no sound on Linux. The laptop pairs a Realtek ALC298 HDA codec with four
> MAX98390 boosted class-D amplifiers on I2C, a woofer and a tweeter per
> channel, which the platform firmware leaves unconfigured.
> 
> This series adds an HDA side codec driver for the MAX98390, modeled on
> the existing CS35L41, TAS2781 and AW88399 side codec drivers, and
> enables it on the NP960QGK and the Galaxy Book5 Pro (NP940XHA).
> 
> Patch 1 touches the ASoC max98390 driver, and patch 2 touches
> drivers/acpi and drivers/platform/x86. I would like the whole series to
> go through the sound tree, as the serial-multi-instantiate changes for
> the TAS2781 and AW88399 HDA drivers did. Patch 2 still needs an ack
> from the platform/x86 maintainers.
> 
> Changes in v2
> -------------
> 
>   - Patch 3: disable the amplifiers in the component unbind callback
>     instead of remove(), so that all four turn off when one of them is
>     unbound during playback (reported by Sashiko)
>   - Patch 3: drop the <linux/mod_devicetable.h> include (Uwe)
>   - Patch 5 (new): enable the Galaxy Book5 Pro (NP940XHA)
>   - Added acks from Mark and Rafael
> 
> v1: https://lore.kernel.org/all/20261202031233.171555-1-linux@slensky.com/
> 
> Speaker tuning
> --------------
> 
> Samsung's Windows tuning for the MAX98390's DSM block is not available
> under a license that would allow distributing it. The driver instead
> loads optional per-amplifier tuning files keyed by the codec subsystem
> ID, in the format the ASoC driver uses for dsm_param.bin.
> 
> No tuning files exist yet, so the driver always programs a conservative
> default that I wrote from scratch and writes a tuning file on top of
> it: a high-pass filter on each speaker and a -7.5 dB volume cap, since
> speaker protection stays off without measured parameters. A measured
> tuning with protection for this model can follow as a firmware file.
> 
> Testing
> -------
> 
> Tested on a Galaxy Book4 Pro 360 (NP960QGK, SSID 144d:c892, BIOS
> P14RHB.460.250425.04) on top of sound.git for-next. Checked:
> 
>   - all four amplifiers bind and play
>   - stereo and woofer/tweeter split
>   - switching between speakers and headphones
>   - no pops or clicks when streams start and stop
>   - s2idle suspend/resume while idle and during playback
>   - loading tuning files, both full-range and partial-range, and
>     reapplying them after resume
>   - reloading the module
> 
> David Bartlett tested v1 with the quirk from patch 5 on a Galaxy Book5
> Pro (NP940XHA, SSID 144d:ca08), backported to 7.3, and confirmed the
> first five items above [3].
> 
> Tools
> -----
> 
> I used an AI coding assistant, Claude Code (Anthropic), throughout this
> series, including for the commit messages and this cover letter. The
> default EQ coefficients come from a small Python script implementing
> the Audio EQ Cookbook formulas, which I can share on request. I
> reviewed every change and tested each version on the laptop.
> 
> Other models
> ------------
> 
> The Galaxy Book4 Pro (NP940XGK, 144d:ca07; NP960XGK, 144d:c890), Galaxy
> Book4 Ultra (NP960XGL, 144d:c1d8) and Galaxy Book5 Pro 360 (NP960QHA,
> 144d:c1da) are reported to use the same configuration. I left them out
> until owners of those models confirm this series works. I will send
> follow-up quirks once they have been tested.
> 
> History
> -------
> 
> The driver is based on Kevin Cuperus' (BreadJS on GitHub) work in an
> SOF pull request [1], which got these speakers working for the first
> time. Kevin has agreed to my reworking and submitting it [2] (given to
> my previous address). The main changes are that the DSM register data,
> which was derived from other vendors' tuning, is replaced by firmware
> loading and the default above, and that the driver no longer depends on
> the ASoC driver or on I2C addresses.
> 
> Thanks also to slaschinski, Lyapsus and Emilian Miron for the testing
> and debugging that led to the original patch.
> 
> [1] https://github.com/thesofproject/linux/pull/5616
> [2] https://github.com/thesofproject/linux/pull/5616#issuecomment-7329189152
>     (archived: https://web.archive.org/web/20261202024420/https://github.com/thesofproject/linux/pull/5616)
> [3] https://github.com/thesofproject/linux/pull/5616#issuecomment-7513731729
> 
> Kevin Cuperus (2):
>   ACPI/platform: Add MAX98390 to serial-multi-instantiate
>   ALSA: hda/realtek: Add MAX98390 fixup for Samsung Galaxy Book4 Pro 360
> 
> Stephan Lensky (3):
>   ASoC: max98390: Move register definitions to include/sound
>   ALSA: hda: Add MAX98390 side codec driver
>   ALSA: hda/realtek: Add MAX98390 fixup for Samsung Galaxy Book5 Pro

Since there are no objections, I applied all now to sound.git tree
for-next branch for 7.5.  For further fixes (Sashiko mentioned
something already), please submit incremental fix on the top.

This change would lead to a conflict in drivers/acpi/scan.c, but as
it's trivial, I'd rather leave it to be resolved by Mark for
linux-next (or Linus at upstreaming).

If the conflict should be handled in my side, let me know the branch I
can use as the merge base.


thanks,

Takashi
