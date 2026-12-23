Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798037219;
	b=UsBq287DVxY1RJ54gm/TifMhNHGdT2MUlVSKQ++2syJmNj2e/tKEEJ7/0N+vve075P7a
	 5y271Xq6BvoajipEf7Mn27UAmgtxdxKi9WAPELftSAVv85mdT7aH8VHh9kR1F8frLs/gG
	 N/f2nGt45p1bOb3st2/BYZh6aOYlDy9Ap0i565//hw2ImpItEX1zv7k5+pBvdoYrWjUN6
	 pmOBj1IdS8el9bqRifSyPRFqPbDcRbZLm890Pkvp3IMI7savy2VNfCithlRlh4JuuFj+B
	 hbLWMRh3mWGa/BDf+A5I9PCBPzqL+7V1GabVWO1eNAxkdLuSMnTh1ZSAcXMt3DAYJ5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gOy8T63WJN2qBdTRiIcmVbankold4J+jCXMr7P5RXO0=;
	b=zFn1ogJYOtACioAQV2UAUszjVxJCGZH+XLYO9M25H6/0a/e80p/RYIwYwqcQ4SycusSk
	 dFIOQkejp8fpoPBO2GAaYYSebxU11pykGVXaEArKpvi2ae5st+jvl0t0Ha817bwsEU7AF
	 fik1k4Pkcjd4HwuCSh2d+uYu5iwwoONcIFTzI8QEPlIozUvpV6WPYnq9vClUMPJ/B9Dru
	 XL+QoFi4IQ3mJ51/ESiukDPUF8raLKzZ42+uu3F5+xbjndnl3w2rQWhY103Bi/yYmRSoV
	 DERSW5vHH6tMVFeTqho424SQ8cz0t9kt2vQ/pfw9HPZgHQkRdM9yq6QgUFk1uywptXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVhH9OZY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D17D606A31A
	for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 14:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D17D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVhH9OZY
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c56c8410f28so386108866b.0
        for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 06:46:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798037218; cv=none;
        d=google.com; s=arc-20260327;
        b=OZCuMNWo4y09gU8AE0KU0NKHIsSUvMwrNbKDqKHKA4lnhqhqYVJsMEU8/Rp9AIMb15
         5NUQuyyAJoQ874SFuuoH7r2rZ65yffHm+eRY8hUKrQ+L3BdMdJd8EdVuEpSiu56lbvJ+
         E5EQx0wrxYTTh/7xljB7JBic2/AdYnprZe1DSi3HinbcnErazVcuobITQneNbPVXgFk8
         xosYpU6XdH8IKNZllYYbBJyfmmT55ETyQD536GwKBP4Gm78bOC4yquyqJh0+wIlqn6Ar
         W8t8gyaU9XCxuRtjrE0gYQUN6IVo+APLVrz4tjtT8UGxyh/lBBIYjDnjjJw3va7W6KP2
         aEeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gOy8T63WJN2qBdTRiIcmVbankold4J+jCXMr7P5RXO0=;
        fh=7Zgm3uFrWgLy2olyhtztHU7Q9WfOeldfu0vV+OoSQaI=;
        b=V1Noo3CYtPHrOF4bYa6w22d/SjTSco/WZheJxmyAfYaxy87OhJOik9gJJ6+YsTGFJV
         pG6TcJsA4BxYYyrcDl2MrU3824eYGEzxX16yL7jji2pUQQ2VdNqVquNK2eiHu7rw6b9K
         Vy0QvqTEEuQM996+5B2ytulhVl99dt1e+09rjIE8t9ryibgxpyXb5ZqErhbeh0W+iv72
         RjSfImdiHuHljH8EAYO4tFgpGcwyBr8+Fhplhasp1waKxu3LUjPEFVe7BvPCJcXrK9Mp
         TOEod+zemZIR5XVUXrkCS61R6l66/pZzewOZ1NEeaMMsW0UTM0GLxLV/9p/DU5xIOLeQ
         VVKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798037218; x=1798642018; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gOy8T63WJN2qBdTRiIcmVbankold4J+jCXMr7P5RXO0=;
        b=ZVhH9OZYdkYH/n8ornyw6RhNDNYhy88mi5iiKzEjBYBBSdYP+y8Y7pXyfx4FOBelae
         5/jagCvOLNu36tdJtphfSDWgvfwiXVSFMM+457STjc+ScuMLOT5hC49F21lnY7f3Cw2F
         5UmjSrvb14oDqZGMqUM7w7MdWCyIQLim2LLuFEnRAP+YxvuRAw4zGeIyhvocDLcXZI3b
         WRVxtw0bJ88/P2X4Z2nEltStBKEADTQQ9NavFI4Ip7i0cipa2WB/jX58m0tOgV9zS69x
         NFSJCuVj/Csu44aYsGDjQ1CatjOIjc4jNFzQKdsvQfOTqpM/y09AKmfq5VUt4uUqSiXC
         8SqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798037218; x=1798642018;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gOy8T63WJN2qBdTRiIcmVbankold4J+jCXMr7P5RXO0=;
        b=K+KRxqpgrmjWYNenV5b/BlWV00G0L8RYwCywUsDzUceh5X6HXEQ5QnZDpO5QPE7/mI
         98wic56+IPSIegeKihELQF8LUcrYWy3LMmBO1i5ai1PLdSIu0Zir2EKPXabj+lcy52RX
         WaGG2Lg0HqyYv2HQfNBlc09jjKBvvIufHB4CIBEoVVSI9viDL+zv43IyhkXpDi/A4PVJ
         nVa3Hn8eCpMdAAdBpOhJi1Fl0aKRh5hJQNj82JgSfEwJXAibIwqxqi4NGjDwcT0I9BSK
         g4V+9jQhBpWeHwjxEKIOyC5NiFKhxJbBQ9yh3kVMxlkuq5N9W8xcegyEGS1HU5/eiByj
         Ixbw==
X-Forwarded-Encrypted: i=1; AL+hErF5qzI+hp/HduD/Vz5iTTMZ7rC+82EU36J7SpQw/G/TOis8NxKwEsf6OSVSvBRzfzvxf456bEwP4PhD@vger.kernel.org
X-Gm-Message-State: AB4q+uGxXlGWgMfGodqD6fRAIwAmZreU8Tl9BwhCHWJjeEZOU2Xxuzxi
	a14PGVpAIsE07umU22v+yfCJOQMlDayjEyvYsF5+bowjBfu/kujuqKCBcqWDfW1e+CneRDFbQVi
	YRmN6QUaBqZjmMwdYtdHddXSzuDjLH+0E2QhVnHHErCr8
X-Gm-Gg: AZFdTZetz5qu3aoFKAGQqP864fDswFNk5TKi9HpVCv9N6X4Rc0QtvwQTQwhcFhd6CHY
	rORqM5Vq3+aNMs/NSyicFJ9m9mmwACz5M2M0v/z/gzMv9cHW1yl/iXky6j6+QtUrklk1YpvmZBv
	/VmWirTBA5hTX5+jjnt2wH4UIX0gRJ3OAQGq+e6R3rczYJrxkjBo8bWUdmWM8OkEljrMABrwZMn
	X4LrUDsq9n1wThjZgG5z5tF53HNzQv2Zjn/1hd0Vfg3DacJFYqSS+mKP39n6aMSAQa9bdlFLE7l
	EToU0YdSl62qnpENlRlLgYCHhnWqsVfow3i9M85Sfrqpc5Qfpbf68HmFaAR1PysFgmdSx9WrSRD
	kwaoQC+G23+63GSDYn3PUK2TbfiNEQoQbPCEmRWH51MttVS4KVIfBouL7beUvXO0cJyMK4aMx/O
	JAIFNLG2nn5WpkcEiM7+Vbfw4DXgahonIdBBx+WVr5TV5u0BcVXEFm+6ujV5TISGlTkXivkK5mM
	bo=
X-Received: by 2002:a17:907:961c:b0:c59:e018:545d with SMTP id
 a640c23a62f3a-c59e1358423mr451480266b.21.1798037217751; Wed, 23 Dec 2026
 06:46:57 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert Fleming <fleminra@gmail.com>
Date: Wed, 23 Dec 2026 15:46:43 +0100
X-Gm-Features: Aa3M54pN3cNAONF-iFLgci818iFdwCIt9jtPzCODD3SXBjUhLtdFWjGiUlvSAuo
Message-ID: <CABA-fbhX7O0_kUHNMY8h_ntrJAz2+Uysk_rc3bBtghBzuiN1Bw@mail.gmail.com>
Subject: [BUG] ipu-bridge: camera sensor loses its fwnode graph when its I2C
 client is re-created (LJCA, hibernation)
To: linux-media@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Dan Scally <dan.scally@ideasonboard.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, linux-acpi@vger.kernel.org, 
	linux-i2c@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000a8838d06634e297e"

--000000000000a8838d06634e297e
Content-Type: text/plain; charset="UTF-8"

[Resent as plain text; the lists rejected my first copy, sent as HTML.
Sorry for the duplicate.]

Hi,

On my ThinkPad X1 Carbon Gen 10 the built-in camera (IPU6, ov2740 on the
I2C adapter of the Intel LJCA USB bridge) is gone after every resume
from hibernation, until a reboot:

  ov2740 i2c-INT3474:01: waiting for fwnode graph endpoint

The LJCA USB device is reset on resume ("usb 3-8: reset full-speed USB
device"); usb-ljca has no .reset_resume, so it is unbound and bound
again, and its I2C clients are removed and created again. The same
happens without hibernation by unbinding and binding the LJCA interface:

  echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/unbind
  echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/bind

ipu-bridge sets the sensor's graph as the secondary of the sensor's ACPI
firmware node once, at IPU probe. I found two places that clear that
pointer when the sensor's I2C client is removed (confirmed with bpftrace
on 7.3.4; the code is the same in mainline as of 204d9a62039b):

1. i2c_unregister_device() -> device_remove_software_node():
   dev_to_swnode() finds ipu-bridge's node through the shared ACPI node,
   so it is "removed" (secondary cleared, plus a swnode_put() for a
   reference the client never took):

     set_secondary_fwnode dev=i2c-INT3474:01 fwnode=(nil)
       device_remove_software_node+100
       i2c_unregister_device+85
       __unregister_client
       i2c_deregister_clients

2. Even with 1 avoided, device_del() -> acpi_unbind_one() ->
   set_primary_fwnode(dev, NULL) clears fn->secondary of the ACPI node:

     set_primary_fwnode dev=i2c-INT3474:01 new=(nil)
       acpi_unbind_one+266
       device_del+384
       device_unregister+23
       __unregister_client+72

ipu_bridge_init() won't rebuild the graph either, since the IPU device
still has its part (related to Fernando Rimoli's report from July about
module reloads: https://lkml.iu.edu/2607.1/13508.html).

What fixed it for me, on a Debian 7.3.4 kernel: (a) the I2C core only
removing a software node it added itself from i2c_board_info, with
chromeos_laptop removing the node it attaches itself; and (b) ipu-bridge
re-setting the secondary pointer from an I2C bus notifier on
BUS_NOTIFY_REMOVED_DEVICE (after software_node_notify_remove() has
dropped the device's reference, so the counts stay balanced). With both,
ov2740 binds again after the LJCA rebind (twice in a row) and after a
real hibernation, and the camera works. (Streaming after hibernation also
needed a separate ipu6 resume fix, reported separately.) The diffs are
attached, rebased on mainline 204d9a62039b (on top of Johan's recent
device_remove_software_node() changes) and build-tested there, but only
runtime-tested in their 7.3 form.

I'm not sure (b) is the right place, which is why I'm reporting this
rather than proposing patches. The real question seems to be who owns
the secondary pointer of a shared ACPI node. A fix in the driver core
would also cover drivers/acpi/mipi-disco-img.c, which attaches sensor
graphs the same way, but as far as I can see the core can't tell an
owned secondary from a foreign one today (e.g. the BYT/CHT sound machine
drivers add their own node to an ACPI codec and remove it themselves).

I'm a user, not a kernel developer, so the diffs have no Signed-off-by
and are only meant to illustrate what worked here; please fix this
however you think best. I'm happy to test patches on this laptop.

In the interest of transparency: the analysis and the diffs were done
with the help of an AI coding assistant (Claude); I ran the traces and
tests on my laptop.

Thanks,
Robert Fleming

--000000000000a8838d06634e297e
Content-Type: text/plain; charset="US-ASCII"; name="i2c-core-and-chromeos.txt"
Content-Disposition: attachment; filename="i2c-core-and-chromeos.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_my08nq2h0>
X-Attachment-Id: f_my08nq2h0

ZGlmZiAtLWdpdCBhL2RyaXZlcnMvaTJjL2kyYy1jb3JlLWJhc2UuYyBiL2RyaXZlcnMvaTJjL2ky
Yy1jb3JlLWJhc2UuYwppbmRleCAzZjQxMWE3ZmY1OTIuLjNlMzU5Y2I3YWI4ZCAxMDA2NDQKLS0t
IGEvZHJpdmVycy9pMmMvaTJjLWNvcmUtYmFzZS5jCisrKyBiL2RyaXZlcnMvaTJjL2kyYy1jb3Jl
LWJhc2UuYwpAQCAtMTAxNSw2ICsxMDE1LDcgQEAgaTJjX25ld19jbGllbnRfZGV2aWNlKHN0cnVj
dCBpMmNfYWRhcHRlciAqYWRhcCwgc3RydWN0IGkyY19ib2FyZF9pbmZvIGNvbnN0ICppbmYKIAkJ
CQljbGllbnQtPm5hbWUsIHN0YXR1cyk7CiAJCQlnb3RvIG91dF9lcnJfcHV0X2Z3bm9kZTsKIAkJ
fQorCQljbGllbnQtPnN3bm9kZV9hZGRlZCA9IHRydWU7CiAJfQogCiAJaTJjX2Rldl9zZXRfbmFt
ZShhZGFwLCBjbGllbnQsIGluZm8pOwpAQCAtMTAzMCw3ICsxMDMxLDggQEAgaTJjX25ld19jbGll
bnRfZGV2aWNlKHN0cnVjdCBpMmNfYWRhcHRlciAqYWRhcCwgc3RydWN0IGkyY19ib2FyZF9pbmZv
IGNvbnN0ICppbmYKIAlyZXR1cm4gY2xpZW50OwogCiBvdXRfcmVtb3ZlX3N3bm9kZToKLQlkZXZp
Y2VfcmVtb3ZlX3NvZnR3YXJlX25vZGUoJmNsaWVudC0+ZGV2KTsKKwlpZiAoY2xpZW50LT5zd25v
ZGVfYWRkZWQpCisJCWRldmljZV9yZW1vdmVfc29mdHdhcmVfbm9kZSgmY2xpZW50LT5kZXYpOwog
CW5lZWRfcHV0ID0gdHJ1ZTsKIG91dF9lcnJfcHV0X2Z3bm9kZToKIAlmd25vZGVfaGFuZGxlX3B1
dChmd25vZGUpOwpAQCAtMTA2Niw3ICsxMDY4LDE0IEBAIHZvaWQgaTJjX3VucmVnaXN0ZXJfZGV2
aWNlKHN0cnVjdCBpMmNfY2xpZW50ICpjbGllbnQpCiAJZWxzZSBpZiAoaXNfYWNwaV9kZXZpY2Vf
bm9kZShmd25vZGUpKQogCQlhY3BpX2RldmljZV9jbGVhcl9lbnVtZXJhdGVkKHRvX2FjcGlfZGV2
aWNlX25vZGUoZndub2RlKSk7CiAKLQlkZXZpY2VfcmVtb3ZlX3NvZnR3YXJlX25vZGUoJmNsaWVu
dC0+ZGV2KTsKKwkvKgorCSAqIE9ubHkgcmVtb3ZlIGEgc29mdHdhcmUgbm9kZSB0aGF0IHdhcyBh
ZGRlZCBmcm9tIGkyY19ib2FyZF9pbmZvLiBBCisJICogc2Vjb25kYXJ5IHNvZnR3YXJlIG5vZGUg
Zm91bmQgb24gYSBzaGFyZWQgZmlybXdhcmUgbm9kZSwgc3VjaCBhcworCSAqIHRoZSBncmFwaCB0
aGF0IGlwdS1icmlkZ2UgYXR0YWNoZXMgdG8gYSBjYW1lcmEgc2Vuc29yJ3MgQUNQSSBub2RlLAor
CSAqIGJlbG9uZ3MgdG8gd2hvZXZlciBhdHRhY2hlZCBpdCBhbmQgbXVzdCBvdXRsaXZlIHRoaXMg
Y2xpZW50LgorCSAqLworCWlmIChjbGllbnQtPnN3bm9kZV9hZGRlZCkKKwkJZGV2aWNlX3JlbW92
ZV9zb2Z0d2FyZV9ub2RlKCZjbGllbnQtPmRldik7CiAJLyoKIAkgKiBNdXN0IGJlIGRvbmUgYWZ0
ZXIgZGV2aWNlX3JlbW92ZV9zb2Z0d2FyZV9ub2RlKCkgd2hpY2ggbWF5IGhhdmUKIAkgKiBmcmVl
ZCBhIHNlY29uZGFyeSBmaXJtd2FyZSBub2RlIGFuZCBjbGVhcmVkIHRoZSBmd25vZGUgcG9pbnRl
ci4KZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGxhdGZvcm0vY2hyb21lL2Nocm9tZW9zX2xhcHRvcC5j
IGIvZHJpdmVycy9wbGF0Zm9ybS9jaHJvbWUvY2hyb21lb3NfbGFwdG9wLmMKaW5kZXggYzNjNGNi
NjcwNGQxLi5jODAzMTllYjI3MzggMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvcGxhdGZvcm0vY2hyb21l
L2Nocm9tZW9zX2xhcHRvcC5jCisrKyBiL2RyaXZlcnMvcGxhdGZvcm0vY2hyb21lL2Nocm9tZW9z
X2xhcHRvcC5jCkBAIC0yMDYsNiArMjA2LDggQEAgc3RhdGljIHZvaWQgY2hyb21lb3NfbGFwdG9w
X2RldGFjaF9pMmNfY2xpZW50KHN0cnVjdCBpMmNfY2xpZW50ICpjbGllbnQpCiAJCQlhY3BpX2Rl
diA9ICZjcm9zX2xhcHRvcC0+YWNwaV9wZXJpcGhlcmFsc1tpXTsKIAogCQkJaWYgKGFjcGlfZGV2
LT5jbGllbnQgPT0gY2xpZW50KSB7CisJCQkJLyogQWRkZWQgaW4gY2hyb21lb3NfbGFwdG9wX2Fk
anVzdF9jbGllbnQoKSAqLworCQkJCWRldmljZV9yZW1vdmVfc29mdHdhcmVfbm9kZSgmY2xpZW50
LT5kZXYpOwogCQkJCWFjcGlfZGV2LT5jbGllbnQgPSBOVUxMOwogCQkJCXJldHVybjsKIAkJCX0K
ZGlmZiAtLWdpdCBhL2luY2x1ZGUvbGludXgvaTJjLmggYi9pbmNsdWRlL2xpbnV4L2kyYy5oCmlu
ZGV4IDZhODQ3ZmM4OGQyNS4uYTFiZGFjNjgyNjUzIDEwMDY0NAotLS0gYS9pbmNsdWRlL2xpbnV4
L2kyYy5oCisrKyBiL2luY2x1ZGUvbGludXgvaTJjLmgKQEAgLTM2Miw2ICszNjIsNyBAQCBzdHJ1
Y3QgaTJjX2NsaWVudCB7CiAJc3RydWN0IGRldmljZSBkZXY7CQkvKiB0aGUgZGV2aWNlIHN0cnVj
dHVyZQkJKi8KIAlpbnQgaW5pdF9pcnE7CQkJLyogaXJxIHNldCBhdCBpbml0aWFsaXphdGlvbgkq
LwogCWludCBpcnE7CQkJLyogaXJxIGlzc3VlZCBieSBkZXZpY2UJCSovCisJYm9vbCBzd25vZGVf
YWRkZWQ7CQkvKiBzd25vZGUgZnJvbSBpMmNfYm9hcmRfaW5mbwkqLwogCXN0cnVjdCBsaXN0X2hl
YWQgZGV0ZWN0ZWQ7CiAjaWYgSVNfRU5BQkxFRChDT05GSUdfSTJDX1NMQVZFKQogCWkyY19zbGF2
ZV9jYl90IHNsYXZlX2NiOwkvKiBjYWxsYmFjayBmb3Igc2xhdmUgbW9kZQkqLwo=
--000000000000a8838d06634e297e
Content-Type: text/plain; charset="US-ASCII"; name="ipu-bridge.txt"
Content-Disposition: attachment; filename="ipu-bridge.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_my08nq2x1>
X-Attachment-Id: f_my08nq2x1

ZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWVkaWEvcGNpL2ludGVsL2lwdS1icmlkZ2UuYyBiL2RyaXZl
cnMvbWVkaWEvcGNpL2ludGVsL2lwdS1icmlkZ2UuYwppbmRleCAyYTM4YzRiZDhjMjMuLjJiNWUz
Nzk0OTgzNyAxMDA2NDQKLS0tIGEvZHJpdmVycy9tZWRpYS9wY2kvaW50ZWwvaXB1LWJyaWRnZS5j
CisrKyBiL2RyaXZlcnMvbWVkaWEvcGNpL2ludGVsL2lwdS1icmlkZ2UuYwpAQCAtNyw3ICs3LDkg
QEAKICNpbmNsdWRlIDxsaW51eC9kZXZpY2UuaD4KICNpbmNsdWRlIDxsaW51eC9kbWkuaD4KICNp
bmNsdWRlIDxsaW51eC9pMmMuaD4KKyNpbmNsdWRlIDxsaW51eC9saXN0Lmg+CiAjaW5jbHVkZSA8
bGludXgvbWVpX2NsX2J1cy5oPgorI2luY2x1ZGUgPGxpbnV4L25vdGlmaWVyLmg+CiAjaW5jbHVk
ZSA8bGludXgvcGNpLmg+CiAjaW5jbHVkZSA8bGludXgvcGxhdGZvcm1fZGV2aWNlLmg+CiAjaW5j
bHVkZSA8bGludXgvcG1fcnVudGltZS5oPgpAQCAtMTEyNyw2ICsxMTI5LDg0IEBAIEVYUE9SVF9T
WU1CT0xfTlNfR1BMKGlwdV9icmlkZ2VfZ2V0X2lwdTYsICJJTlRFTF9JUFVfQlJJREdFIik7CiAK
IHN0YXRpYyBERUZJTkVfTVVURVgoaXB1X2JyaWRnZV9tdXRleCk7CiAKKy8qCisgKiBBIGNvbm5l
Y3RlZCBzZW5zb3IncyBBQ1BJIGZ3bm9kZSBjYXJyaWVzIHRoZSBicmlkZ2UncyBzb2Z0d2FyZSBu
b2RlIGFzIGl0cworICogc2Vjb25kYXJ5IGZ3bm9kZS4gYWNwaV91bmJpbmRfb25lKCkgY2xlYXJz
IHRoYXQgcG9pbnRlciB3aGVuZXZlciB0aGUKKyAqIHNlbnNvcidzIGRldmljZSBpcyByZW1vdmVk
LCBmb3IgZXhhbXBsZSB3aGVuIHRoZSBVU0IgSTJDIGJyaWRnZSB0aGUgc2Vuc29yCisgKiBzaXRz
IG9uIChMSkNBKSBpcyByZXNldCBvbiByZXN1bWUgZnJvbSBoaWJlcm5hdGUgYW5kIGl0cyBJMkMg
Y2xpZW50cyBhcmUKKyAqIHJlLWNyZWF0ZWQuIFRoZSBzb2Z0d2FyZSBub2RlcyBvdXRsaXZlIHRo
YXQgZGV2aWNlLCBzbyBwdXQgdGhlIHBvaW50ZXIgYmFjaworICogb25jZSB0aGUgcmVtb3ZhbCBo
YXMgZmluaXNoZWQ6IHRoZSByZS1jcmVhdGVkIGRldmljZSB0aGVuIGZpbmRzIGl0cyBmd25vZGUK
KyAqIGdyYXBoIGluc3RlYWQgb2YgZGVmZXJyaW5nIHByb2JlIGZvcmV2ZXIuCisgKi8KK3N0cnVj
dCBpcHVfYnJpZGdlX3NlbnNvcl9yZWYgeworCXN0cnVjdCBsaXN0X2hlYWQgbGlzdDsKKwlzdHJ1
Y3QgYWNwaV9kZXZpY2UgKmFkZXY7CisJc3RydWN0IGZ3bm9kZV9oYW5kbGUgKmZ3bm9kZTsKK307
CisKK3N0YXRpYyBMSVNUX0hFQUQoaXB1X2JyaWRnZV9zZW5zb3JfcmVmcyk7CitzdGF0aWMgREVG
SU5FX01VVEVYKGlwdV9icmlkZ2Vfc2Vuc29yX3JlZnNfbG9jayk7CitzdGF0aWMgYm9vbCBpcHVf
YnJpZGdlX25iX3JlZ2lzdGVyZWQ7CisKK3N0YXRpYyBpbnQgaXB1X2JyaWRnZV9pMmNfbm90aWZ5
KHN0cnVjdCBub3RpZmllcl9ibG9jayAqbmIsCisJCQkJIHVuc2lnbmVkIGxvbmcgYWN0aW9uLCB2
b2lkICpkYXRhKQoreworCXN0cnVjdCBkZXZpY2UgKmRldiA9IGRhdGE7CisJc3RydWN0IGZ3bm9k
ZV9oYW5kbGUgKmZ3bm9kZSA9IGRldl9md25vZGUoZGV2KTsKKwlzdHJ1Y3QgaXB1X2JyaWRnZV9z
ZW5zb3JfcmVmICpyZWY7CisKKwlpZiAoYWN0aW9uICE9IEJVU19OT1RJRllfUkVNT1ZFRF9ERVZJ
Q0UgfHwgIWZ3bm9kZSkKKwkJcmV0dXJuIE5PVElGWV9ET05FOworCisJZ3VhcmQobXV0ZXgpKCZp
cHVfYnJpZGdlX3NlbnNvcl9yZWZzX2xvY2spOworCisJbGlzdF9mb3JfZWFjaF9lbnRyeShyZWYs
ICZpcHVfYnJpZGdlX3NlbnNvcl9yZWZzLCBsaXN0KSB7CisJCXN0cnVjdCBmd25vZGVfaGFuZGxl
ICpwcmltYXJ5ID0gYWNwaV9md25vZGVfaGFuZGxlKHJlZi0+YWRldik7CisKKwkJaWYgKGZ3bm9k
ZSAhPSBwcmltYXJ5ICYmIGZ3bm9kZSAhPSByZWYtPmZ3bm9kZSkKKwkJCWNvbnRpbnVlOworCisJ
CWlmICghcHJpbWFyeS0+c2Vjb25kYXJ5KSB7CisJCQlwcmltYXJ5LT5zZWNvbmRhcnkgPSByZWYt
PmZ3bm9kZTsKKwkJCWRldl9kYmcoZGV2LCAicmVzdG9yZWQgc29mdHdhcmUgbm9kZSBvZiAlc1xu
IiwKKwkJCQlhY3BpX2Rldl9uYW1lKHJlZi0+YWRldikpOworCQl9CisJCWJyZWFrOworCX0KKwor
CXJldHVybiBOT1RJRllfRE9ORTsKK30KKworc3RhdGljIHN0cnVjdCBub3RpZmllcl9ibG9jayBp
cHVfYnJpZGdlX2kyY19uYiA9IHsKKwkubm90aWZpZXJfY2FsbCA9IGlwdV9icmlkZ2VfaTJjX25v
dGlmeSwKK307CisKK3N0YXRpYyB2b2lkIGlwdV9icmlkZ2VfdHJhY2tfc2Vuc29ycyhzdHJ1Y3Qg
aXB1X2JyaWRnZSAqYnJpZGdlKQoreworCXN0cnVjdCBpcHVfYnJpZGdlX3NlbnNvcl9yZWYgKnJl
ZjsKKwlzdHJ1Y3QgaXB1X3NlbnNvciAqc2Vuc29yOworCXVuc2lnbmVkIGludCBpOworCisJZ3Vh
cmQobXV0ZXgpKCZpcHVfYnJpZGdlX3NlbnNvcl9yZWZzX2xvY2spOworCisJZm9yIChpID0gMDsg
aSA8IGJyaWRnZS0+bl9zZW5zb3JzOyBpKyspIHsKKwkJc2Vuc29yID0gJmJyaWRnZS0+c2Vuc29y
c1tpXTsKKworCQlyZWYgPSBremFsbG9jX29iaigqcmVmKTsKKwkJaWYgKCFyZWYpCisJCQlyZXR1
cm47CisKKwkJcmVmLT5hZGV2ID0gc2Vuc29yLT5hZGV2OworCQkvKiBTZXQgYnkgaXB1X2JyaWRn
ZV9jb25uZWN0X3NlbnNvcigpICovCisJCXJlZi0+Zndub2RlID0gYWNwaV9md25vZGVfaGFuZGxl
KHNlbnNvci0+YWRldiktPnNlY29uZGFyeTsKKwkJbGlzdF9hZGRfdGFpbCgmcmVmLT5saXN0LCAm
aXB1X2JyaWRnZV9zZW5zb3JfcmVmcyk7CisJfQorCisJaWYgKCFpcHVfYnJpZGdlX25iX3JlZ2lz
dGVyZWQgJiYKKwkgICAgIWJ1c19yZWdpc3Rlcl9ub3RpZmllcigmaTJjX2J1c190eXBlLCAmaXB1
X2JyaWRnZV9pMmNfbmIpKQorCQlpcHVfYnJpZGdlX25iX3JlZ2lzdGVyZWQgPSB0cnVlOworfQor
CiBpbnQgaXB1X2JyaWRnZV9pbml0KHN0cnVjdCBkZXZpY2UgKmRldiwKIAkJICAgIGlwdV9wYXJz
ZV9zZW5zb3JfZndub2RlX3QgcGFyc2Vfc2Vuc29yX2Z3bm9kZSkKIHsKQEAgLTExODYsNiArMTI2
Niw4IEBAIGludCBpcHVfYnJpZGdlX2luaXQoc3RydWN0IGRldmljZSAqZGV2LAogCiAJc2V0X3Nl
Y29uZGFyeV9md25vZGUoZGV2LCBmd25vZGUpOwogCisJaXB1X2JyaWRnZV90cmFja19zZW5zb3Jz
KGJyaWRnZSk7CisKIAlyZXR1cm4gMDsKIAogZXJyX3VucmVnaXN0ZXJfc2Vuc29yczoKQEAgLTEx
OTksNSArMTI4MSwxOSBAQCBpbnQgaXB1X2JyaWRnZV9pbml0KHN0cnVjdCBkZXZpY2UgKmRldiwK
IH0KIEVYUE9SVF9TWU1CT0xfTlNfR1BMKGlwdV9icmlkZ2VfaW5pdCwgIklOVEVMX0lQVV9CUklE
R0UiKTsKIAorc3RhdGljIHZvaWQgX19leGl0IGlwdV9icmlkZ2VfZXhpdCh2b2lkKQoreworCXN0
cnVjdCBpcHVfYnJpZGdlX3NlbnNvcl9yZWYgKnJlZiwgKnRtcDsKKworCWlmIChpcHVfYnJpZGdl
X25iX3JlZ2lzdGVyZWQpCisJCWJ1c191bnJlZ2lzdGVyX25vdGlmaWVyKCZpMmNfYnVzX3R5cGUs
ICZpcHVfYnJpZGdlX2kyY19uYik7CisKKwlsaXN0X2Zvcl9lYWNoX2VudHJ5X3NhZmUocmVmLCB0
bXAsICZpcHVfYnJpZGdlX3NlbnNvcl9yZWZzLCBsaXN0KSB7CisJCWxpc3RfZGVsKCZyZWYtPmxp
c3QpOworCQlrZnJlZShyZWYpOworCX0KK30KK21vZHVsZV9leGl0KGlwdV9icmlkZ2VfZXhpdCk7
CisKIE1PRFVMRV9MSUNFTlNFKCJHUEwiKTsKIE1PRFVMRV9ERVNDUklQVElPTigiSW50ZWwgSVBV
IFNlbnNvcnMgQnJpZGdlIGRyaXZlciIpOwo=
--000000000000a8838d06634e297e--
