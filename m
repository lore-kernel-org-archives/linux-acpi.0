Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798635949;
	b=HruMVeuqQiJg5ZBrkqn6hksyBnjNdLQhzT0x7CTAtoNwfB/cOeTYHidUfbeG/thEm2eB
	 SWeGhymlgINiIQp9ab3QEpgMSZD7GhfJqTMY0E3ucfwbs8l0v+v9Ai6KRlAVubHalP1yS
	 fs7KH1k8V6aIz5DRT3uUckySOq8dY8TaSHeXPKkJVhkzluP5zzfCws4OK0VF8beI7SO/5
	 FqNFJZGfcqomgm4NFhAG297Ctfn+f8bG2iXudKNOZtvyAubccpOlacs+omM1fc0jLpiau
	 O8YTX7/4x87vw4cQ8FVk7ALS/blyWykAGA5ioi70O+vHVSIzx1HFniIG7jmrOmfTPNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=PxmR/nXuYPHzuvED6tVWaInHu3jfZH7CsN7aY4/Oww0=;
	b=h/V7YfduH1muv/Xzx6k/U41DBlWBw+cFu77j6ionjNjXjlacCxLWoVCSQFI/Mlol1Mi/
	 UpT2kizg6Ed3L2K20hH+QHgV2uumIebrDZqCiwvWvwILZwPPDNgLkbfHALAuH30eSUoZj
	 YWUTbFhlf1AuwRNH0MnvZnNcN6JA1eX5UrwB+VxUre/AkrDPx8yKohCUgvhpuVPiQMcCt
	 iMfN+wTYwKVeLBEEBQtKZQI1DOxgQwts+N4q4VB5m9fhocstIzDCEpwOegh4IB1i8ShCp
	 EVxJhaTc/LeGbivr1Bz3+jZr5nCb1ZCsqiGxuLQ0nZr9JNR2CH082ZIWm2mBDQMf7Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dI1vyz/l";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EF9606A682
	for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 13:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76EF9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dI1vyz/l
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-9a39eaa5751so3147301241.0
        for <linux-acpi@vger.kernel.org>; Wed, 30 Dec 2026 05:05:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798635948; cv=none;
        d=google.com; s=arc-20260327;
        b=Fg13QAPtXsh833BBy2UASB9/Cj7hlLhUSC9bKcP6LgqxYaIjSZXDziB+dpDtg3OZBO
         fGlj8vKtwjpjwWHVjNcv2SGdjGzJFK2HhAII6ZYMQPBoJFVIYoV4DcWm8gbzkZwH1krd
         YFhBS8BNE/E7SLIzDLU46xxPkPKl4uXaTd7sv0yoCaoNzWXQi4jEJMmXetszw1j4nSQI
         I4fg2TFHv/iLct+mgx143BNKXVsaxWDLr0wCf/KNm1MFW7tQxaVkKzgO5ABCednAEmrR
         2P5+Q8iKMUbd7GQ+s6alIBrPCrAwwkxTNNFLv5ib9yx8zB6ZK2IdAjNXoafF5JJsMZ3n
         u1uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PxmR/nXuYPHzuvED6tVWaInHu3jfZH7CsN7aY4/Oww0=;
        fh=X8KmILTpIvG1ae1LV5b2a6pbhCjSgiQ5KiKaKCcVPyA=;
        b=X1lTaMyEGLFI6mf3hoTkKAHqE/y8fmkz/v6gcCXYQ+CoO3wkOjc9KEXzMm0kzb3+ul
         J9xg18sqfZuaoMHJoLQCmM76SsMtgVWkHCt52/wGgUhomEKY0ZB4PxLTqDKORXi3fXYn
         2BJPRhCXC7oMJxevzJWyCqyhFk1QOgOLQ5Drsvt6pFgFoahhjWR/ZiUH3b+NGGwpfgx7
         e+pCjp5PmjSSlTxJGvbbCE9sRLqsRodlnOlqCQk6q198D8xnK+B7nZl62gJ159tP2an+
         6cxeDrhSGr5j/pnvJai0+do0KmsHDvM9zf4ldVefu296GbaArPqu0MKmWR58QJ0x3VFu
         x0hA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635948; x=1799240748; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PxmR/nXuYPHzuvED6tVWaInHu3jfZH7CsN7aY4/Oww0=;
        b=dI1vyz/lPO1wwXjed6GMx4oVg7zY4ehyeGx8ilbyIPU7R4BgpOy8Pua/HPECJrrZlA
         RrljluKOSaq2C2x4uThgenyMD9TY9maPJq3h5tMXQql3El62FMwOan1/Eyq51BucA4HC
         ZWKVlWggu1iSawHM3RMGkO/Fx0x7Ab8SQZtQ2qF7PyU0tReX2E0inDNd4SE17zO8f0KX
         Bk8DNwIob/9YsS0yE/a4aksGNyW5bYlryHaW0WzSMNzRX3tyZaR0J5B5Ae/WwP1Qov02
         r7yXGKWUWm+AGQB6p9ZZ89aRMUss5EuWuV1fwM+mRbJexFsS4byKIouraa5t+NTar8Es
         /BHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635948; x=1799240748;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PxmR/nXuYPHzuvED6tVWaInHu3jfZH7CsN7aY4/Oww0=;
        b=MneRasr/vOyQ5TyMtidXyJpnpq/6bAevXHii7r6i0MyDQT3dFX2OLO846UxbaBwYAl
         L091m0xtQTPn/DV5fTY8FwSq1V4ijAFg4oEAqO6pFVJvIInuZZ9EVens/Gfb8q3oCSqB
         tsftdCi/Xg4/RSCmHbIHZfKScDpJdDbRRjsBvHUnTaFgPRlxm4YmtXf+mJmLfXHn4bR4
         suxd2n0dFcgXVqX5Yt180twko6rjvHau97zGd9Qev5DQPdhX+8bzUXFTUTpb4uf7drL3
         pS6mb3iDnpDtAQxL8lUixZayGKWa0wlmK1KPLixduJvsQrA8uiud/rW5F5NLWokwUxlA
         b4Vg==
X-Forwarded-Encrypted: i=1; AL+hErG9RP+pP/xwrFu8MJksnR1jLmMIaaI3Dr5oACurY0w02IWYdSeGQlqXInXKMuHjRnXcg+9T9gOwsTsv@vger.kernel.org
X-Gm-Message-State: AB4q+uG1mONRF6FJANIvjGbvjGhml57CdfFyT49wt1VpfL7L/Uox5UFx
	R2IA8O0YU6kNtNMmYi2dXXSzw1BL50rCO0+6oMPMFiUWu029PfMDdxf4Uxm/owFPK+w/69CdmCb
	FOS6K+PxLIB+zCo2DyIjYl/xRMjRlZhI=
X-Gm-Gg: AZFdTZfKu0DKD6AHoXkL4WotoG5ycdUU2CxcaGgM9pvjXl73dS0J7AkeidLDbZ4zoTi
	hh+wNx4ivnqLcgH9jUZ+nuz9W6indJdkT4TLH/gjcRhjVsV/v/SgOhW/BqQLJ4dsD2YsdCme0OC
	W4r4c6TpMyoH0qEQDyFZwsbLGpn0DitMYpT+K0/PpeTH7G3AjptH7bHCOLoyirmEIWucHVtfs72
	0ENuhYq9q6fSfoBxsU8Ysva9/2EcRnx1TllAiL7wNfcHDzq0r7pJDnPFEE9R6KBrr8kEmW52vPV
	lGtXaoYRgKrK3XHXQVXbu1wvFuu1NbZO0TQZqokIH5/qVHnCub/PPR6W+NxW0P0maB/jq1wtH+D
	4zrlBcN/e/SlKiSCDdgMS+MaNU0972x2pQiBM4YENrdqvZvwyuUomwztptwy53W1NJS4s12wkpA
	KECrUYWHOTrK41yweN3z/1cPK7aagO4Svl9YUntZg9xL2dzOQeH300nUOvE/5Dw1mg9DqcRMlEy
	D6EOXba0GCcngonRh5UgJc=
X-Received: by 2002:a05:6122:e149:b0:5f1:c955:e7f3 with SMTP id
 71dfb90a1353d-5f1f4c04066mr7808735e0c.15.1798635948204; Wed, 30 Dec 2026
 05:05:48 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Wed, 30 Dec 2026 14:05:35 +0100
X-Gm-Features: Aa3M54rnDX8OHQDeKlp3YV96C73VjxueROwZ-0_yifxENN7TK6h5r3UoEguPX14
Message-ID: <CAO7O_xhP4dOAH3YQRCEXrz6wYRbgpXQe1HUuw1XHnwmC8R0g9Q@mail.gmail.com>
Subject: [RFC] software node: stale gpiochip link after parent node removal
To: Bartosz Golaszewski <brgl@kernel.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

Is it valid to call device_remove_software_node() on a GPIO controller
while a gpiochip sharing its primary fwnode is still registered?

While testing Yoga Book X91 haptics [1] in KVM, I found that if a GPIO
controller driver rebinds while x86-android-tablets is loaded, unloading
the tablet module leaves the controller's software node registered.
On the next module load, registering that node fails with -EEXIST and
one actuator is missing.

I reduced this to a one-line mock gpiochip on an ACPI platform device,
without the tablet or actuator drivers. The test module stays loaded
and keeps both descriptors alive. The parent starts with no secondary
node. With gc.parent set to the parent and gc.fwnode unset, the
sequence is:

    device_add_software_node(parent, &node);
    gpiochip_add_data(&gc, NULL);
    device_remove_software_node(parent);
    gpiochip_remove(&gc);

After the third call, the parent's software_node link is gone, but
/sys/kernel/software_nodes/yb-order-test/gpiochip0 still resolves.
After the fourth call, that symlink is dangling and
software_node_fwnode(&node) still returns non-NULL. This happened in
all three runs. Swapping the last two calls cleaned up the node in
all three controls.

My reading of 47c288728a64 is that gpiochip_choose_fwnode() returns
the parent's fwnode and software_node_notify() takes a reference for
the child. Once the parent clears the shared secondary pointer,
dev_to_swnode() can no longer find that node when the child reaches
software_node_notify_remove(). I haven't traced the refcounts directly.

In separate X91 guest tests, all eight cases with the child still
present at board unload retained the node. Removing the child first
allowed all 80 control reloads to succeed. I haven't reproduced this
on physical hardware.

If this ordering is supported, should the software node core retain
the association it needs for the matching remove notification? Or
should a gpiochip inheriting its parent's fwnode avoid acquiring a
separate notification reference in the first place?

If the caller must guarantee child-first teardown, how should a board
driver that adds the secondary node but doesn't own the gpiochip
meet that requirement?

[1] https://lore.kernel.org/r/20261229231729.1593026-5-mauriziocasciano7@gmail.com/

With Best Regards,
Maurizio Casciano
