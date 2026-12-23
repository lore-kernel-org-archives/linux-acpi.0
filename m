Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798032267;
	b=JwfNecW0oqe0kQszldSfXcTZ8eS56KycH3h5BUdfKQ197e6kLhuaYLaSQf7b8p+9LbBW
	 ab53xOvaDnJCySWI0SXIG7SSIG5BW+uhwpAnqyyCb/dvzXfi2NVWuIo8WkmTJBig8KsLT
	 wWF+g619jz5grwlte53hpFEl0tIae+F13lPOdq3/h0OZmyWZ6ueI4jMPjvOhvU8WR3rIQ
	 HZ857yQuYLUYqXB8qkGaMQDuCyeLASAisRllpPRKPCRkk/OKraq/o5eu2lqXgmvmJV8Yn
	 l06NGm9H+9rYMdMYMKG7zhL6hbZFmZCq2sVL4sz8R5OWz63WBrDYuLwo8e671lbUrTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4as2O5KbyY7iQ7KtzCcX4WE9nzHYncHODBgZE4JKusA=;
	b=Oh8EgpP1lWDkh1m55ixNmIltSg8L7ksnTz4OYZ+piWqgH5VsjgiJrAk8PU7QyTGEcW1N
	 Rr3MfM505/L82CereCAckPVH3bWDP17cOxRng4VnhA+HLrjRdWjfL9J7cI0n0ta5oe0/v
	 v0tbJr85I5OHDzyrNVoBnjNmMny+SFqMiFTLnlfxlYQ1UbJlbgMaakcB+ab6FhoMBz3ok
	 4mHCplGWRSNOR/tPwudCbtf0n/G4oqVnDRXwfibIdM4LCiCI3UWjxAHRHNLZOAACmXyXy
	 wqJ01fpDtZHddsbnkVA7oqAEPQgGmmF7zUqzJLQQ9yqukB8jPNIJhxfEeTPDGUZwcGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd13sWRV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73C0606A333
	for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 13:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C73C0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd13sWRV
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-681ed7a1f78so1514789d50.2
        for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 05:24:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798032266; cv=none;
        d=google.com; s=arc-20260327;
        b=oJ7vh/L6VsgGAK5uZyFIdLG/OMhEkq/1WSfg820arNRu7kFIDk+pmcKshKbGQJf38E
         EPuqSLVf9OT1cQq8t7xQCwaUyNCyXyTRTyrzrIWmCCjMze+SZMCpUVks9hmbpaFGKHbc
         HqbPU4vX/GjDYDvMF1RyKQkwx6int1pff1EUJ4fSL8Rpc2mGSCRZgfX2xJf7UtEvkToF
         1a3gWuh8HWqY5ZuyAB2oR2MRMaeSiL/ocVprkfx3S0rQlvkqw3Ulud4og6sLOVhbbjUL
         FkxnUzruJlUIrXzwBYrjQtNn4oL9Gv5TBwRFr3/f5MUp9sdYBfcEp1u2AFz21Ah3gUgb
         nrRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4as2O5KbyY7iQ7KtzCcX4WE9nzHYncHODBgZE4JKusA=;
        fh=5owhxokXlxePAZgbQ2GCGZepX9st7PLZvMjwFqFsH90=;
        b=sD0i9NyyV9VJRvtVPRoUxS2y/y4uEGxHvpsQxgwZrqfrNlh1Z7Wg6GAXc5+U1w84zu
         JTTqw0fTju6VkxW0aAd7YcHyeNinIY3QddYNB+S/V39LW04Kwt2hEMDHL1GWCLOjbxnX
         jAZ+XcDF6udGUDy2bJPcjJaZiWA684xPnlOv49lbbWJ7lJSd8Z1eannfoUyyjRknQg4S
         hb02KNUF5Zbt3R+whZi3dHD77omT1Jw1Q/rel3JVz6MJYl8spPY8WUH2MmgoiwOk7oFo
         8XMXRq7Jaw6p6RHmFSoG9TfsY0AVQITnzMAhxg6MTUSMaL2N8GRNMj8unc3FOPR2cpRp
         u0Yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032266; x=1798637066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4as2O5KbyY7iQ7KtzCcX4WE9nzHYncHODBgZE4JKusA=;
        b=xd13sWRVwBfPFBLlKb13F5jIowd2+hhWgBDgJKaGQ/xgzf/Xl9MmPbxFvykTITvKR+
         xTnJwkQ4Ts79nxygc+yxn86w0WGaXdKUoMSCyx6fDD3o1HJHyoKcIUITUBSI3Ez9F4Sk
         X4lmJZ3ibTZH6bwc/Eb5F9I4xSVAxu4gyiHF27D6STq5iTN4BZ1R0bzRoA7DpSuLKGxC
         P0oyzwkzXrBrVPCt8it7Us3ivBfEQaBhlsaGwfktdUAtr+ijJaTFVF4VfHOawHb1VRUd
         DI4u1Px9rSIuxBiUIqmg/xQZ321pus0ysWgO30nC+KmlZsoiYCYRy+cLFge4lfEMl5Xq
         CjZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032266; x=1798637066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4as2O5KbyY7iQ7KtzCcX4WE9nzHYncHODBgZE4JKusA=;
        b=v4XZDI69XFum3uvZhzpbS4nQMdKp9RrICe2lnnHJtVyCQGV5oLigOidXAQ1/QrzFJP
         GXh7YeXquVdzMVi86cvVMQFxPAGpYjRgHOB3yG7L5o7aySO32EV5n3yALsQtDKBfTDq7
         3HYycep5vPU06oBifzAtgXi+Rw22bgM3dzY6qkEKNrVNIyR6AuMF3SPavqrj8pfqpkSf
         0amXOE7J6V37Sm9H5cq4HEqDm8zGIQTe+E4FOFuvsJjUb/MaMXaXi2zOY1zSfJKDa3EJ
         IoWF0N/fYQSWGDgpAYGJ8nJ0/JgYWdAolZWCLmXyuOqaejKxIOrD93FLlXmGIEGxNB9G
         vLKg==
X-Forwarded-Encrypted: i=1; AL+hErHeXZeZV2fANZTMjmFhqrqj2kpuJZqHHHK44oBeZzHCp5EgG0xjZjkcuzbOiY8rBgY0I9IONrSbkxCK@vger.kernel.org
X-Gm-Message-State: AB4q+uF/5oLssiN4NciK0UfiHNpl3tLopsnNHYl16OIYU/kHbDdtDu4Z
	N2f/ry7uIINfc3HgUedYMmDL9uenCCVCutPNrzXLrw0ZWdSqX2eCnX2HywUVayyY4U0A8VpWsL2
	DsyDTy0RNlVE5s/PMqV9yOdAy+AMEIS0=
X-Gm-Gg: AZFdTZcU17cRSw4LR/e4zrvAz9M78PeGTjG64RXsoAbmS8x7+s8ngqJvnSHybg4kQYH
	Z771o4BTeu/fYoKYaau4gLcA2tS5ehGPKnySDVNjichkmG7xTqpfjFQrFDyin0pcJEkGA5flE5b
	60VPiWsMZm8Dfgb5FWIvB0r6U7rINlWXRFiK5tUekP+zuMU9G8D1Oo+swoaGf3W2dgh4ZUU212J
	aWCAy9qAfUysTcriF0jj+3IhpetIwmgGSg5byqqEfAA2PNaS9+hCOfEc306bqye2zp9vPE7Zsvv
	N/AX6EcVAw1XcZ9XsZj7toBFI0DT6BBC/az9rL76qYZlc61PLvM/IN3gsWV+oFCFJP2Eg0YQ7Py
	hF3P6hm65aGe2CsDnpIWZb/DNbneGDznUiBZE4416gdCN4CbgBRn63smpFFc26Er+A1fNC2iQM3
	WZ7dZQex3u9vdkFOBeD7dK2E6nDCy5T/j/tCLCA3iMPqGKooerJg2x7tLiFsrlBW0xSrYsPKkM0
	nP//SU6qa5/fLz1B8KrJyxnAHqjtnTtmjVdK2+AdIvoYJ+HwJw5eVPWEhn3/hukCDksrqifNCzg
	TZqu2Z7Y
X-Received: by 2002:a05:690e:4889:10b0:67c:1ebe:3850 with SMTP id
 956f58d0204a3-6820e999b02mr1527310d50.12.1798032265575; Wed, 23 Dec 2026
 05:24:25 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABA-fbg0QyfjAxXbdDu3gFkFrZ4=6Ah5TVjkS7hz3Pu3DCDV6g@mail.gmail.com>
In-Reply-To: <CABA-fbg0QyfjAxXbdDu3gFkFrZ4=6Ah5TVjkS7hz3Pu3DCDV6g@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Wed, 23 Dec 2026 15:23:48 +0200
X-Gm-Features: Aa3M54oR1oPWuJltk6kMBqhUWXrtQMwbIlqaZ9fu35MiJ1Dw3qTdA9bLOtUMRpo
Message-ID: <CAHp75VfqMhs0c0hvMnzMNsxUoffTV3Nu1X+6zRbnYm-v1o0Jmw@mail.gmail.com>
Subject: Re: [BUG] ipu-bridge: camera sensor loses its fwnode graph when its
 I2C client is re-created (LJCA, hibernation)
To: Robert Fleming <fleminra@gmail.com>
Cc: linux-media@vger.kernel.org, Johan Hovold <johan@kernel.org>, 
	Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	linux-acpi@vger.kernel.org, linux-i2c@vger.kernel.org, 
	Dan Scally <dan.scally@ideasonboard.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 2:44=E2=80=AFPM Robert Fleming <fleminra@gmail.com>=
 wrote:
>
> On my ThinkPad X1 Carbon Gen 10 the built-in camera (IPU6, ov2740 on the
> I2C adapter of the Intel LJCA USB bridge) is gone after every resume
> from hibernation, until a reboot:
>
>   ov2740 i2c-INT3474:01: waiting for fwnode graph endpoint
>
> The LJCA USB device is reset on resume ("usb 3-8: reset full-speed USB
> device"); usb-ljca has no .reset_resume, so it is unbound and bound
> again, and its I2C clients are removed and created again. The same
> happens without hibernation by unbinding and binding the LJCA interface:
>
>   echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/unbind
>   echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/bind
>
> ipu-bridge sets the sensor's graph as the secondary of the sensor's ACPI
> firmware node once, at IPU probe. I found two places that clear that
> pointer when the sensor's I2C client is removed (confirmed with bpftrace
> on 7.3.4; the code is the same in mainline as of 204d9a62039b):
>
> 1. i2c_unregister_device() -> device_remove_software_node():
>    dev_to_swnode() finds ipu-bridge's node through the shared ACPI node,
>    so it is "removed" (secondary cleared, plus a swnode_put() for a
>    reference the client never took):
>
>      set_secondary_fwnode dev=3Di2c-INT3474:01 fwnode=3D(nil)
>        device_remove_software_node+100
>        i2c_unregister_device+85
>        __unregister_client
>        i2c_deregister_clients
>
> 2. Even with 1 avoided, device_del() -> acpi_unbind_one() ->
>    set_primary_fwnode(dev, NULL) clears fn->secondary of the ACPI node:
>
>      set_primary_fwnode dev=3Di2c-INT3474:01 new=3D(nil)
>        acpi_unbind_one+266
>        device_del+384
>        device_unregister+23
>        __unregister_client+72
>
> ipu_bridge_init() won't rebuild the graph either, since the IPU device
> still has its part (related to Fernando Rimoli's report from July about
> module reloads: https://lkml.iu.edu/2607.1/13508.html).

I believe this was already reported and should be fixed in some
published series.
Can you try to compile a kernel from linux-next repository (it might
be that your distro even have a nightly build for those)

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/

and test if it has the same issues? (Note, you may first drop unneeded
modules from the default configuration to drastically reduce the build
time: make localmodconfig or use
script directly, read more here
https://www.marcusfolkesson.se/blog/streamline-your-kernel-config/.)

--=20
With Best Regards,
Andy Shevchenko
