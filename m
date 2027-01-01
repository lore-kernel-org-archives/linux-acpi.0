Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844458;
	b=trmraI1PiwS7iKSWgKqsj5B0XHp/9AEptePaSLb90iOoudc3FzKRHkOHLErM3pNi4ubj
	 J4fj46zCZvarEX0qtECUA1v4PQGlubrq3ouFbDeo1ewvV7O4QnhBDMSDzFpxhZfcB5x5S
	 jEQBFlmCoVSS2oInJO96j/AysI5l3D27jpdfBIDAVlWhtDJj5VUXPAgegxHcFizhWygdy
	 tuEQWZZjJpDAtrdH+syyVUc3w5aHpAxY+ajTMrLUPVqx0PbL+SaCUL7YYi6d0Z2wRfjPW
	 qNDfclZc17ytdWwhv17zrg/t1URUcQTC7bUFJhVkQD8Wx1Yaom6v7UeVEA1Bu2KvkIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844458;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-JNJ;
	bh=aU8iB7r4FU+zyUjU9YQoyDckkFP91yHam5c/ntHvYvc=;
	b=PyEo95y/x9+YhJogwxCiwNWauCZhJO7mbkScE4c8pWlRmDxDZaQ8a1jCFvSD9gEdrHF7
	 PD4kIH9U875JYDxO7Hygrv+8WwDUbrQMwJmZ6wClz0AASWxFV1rmIyTggH2QdTUgXXMiA
	 n0f0TC03T7F8MYiEDGQxgIrLdkhhTa3w2zBEP32uD6h2uHPmtVeTsgyG5Qvd3rlOJQ4AA
	 ylk5L2D1bhPhRBosD614haMWj+6GPKtu3/WXWwdSx+S+w1iHQJuZiI4GQ8K7AeH+zanvs
	 hhkjA8lVydwvaLKt7U1FNoY1/KGFdkIDIYwFoy99vrqyfsFkiSEEx9KLWaCiuf8L3rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=macfixer.at;
	spf=pass smtp.mailfrom=macfixer.at;
	dkim=pass header.d=macfixer.at header.i=@macfixer.at header.a=rsa-sha256 header.s=sig1 header.b=CISYsaDt;
	arc=none smtp.remote-ip=57.103.77.211
Received: from outbound.st.icloud.com (st-2003f-snip4-11.eps.apple.com [57.103.77.211])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D849606A683
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 23:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D849606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=macfixer.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=macfixer.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=macfixer.at header.i=@macfixer.at header.a=rsa-sha256 header.s=sig1 header.b=CISYsaDt
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-0 (Postfix) with ESMTPS id 2356518000B5;
	Fri, 01 Jan 2027 23:00:54 +0000 (UTC)
X-ICL-RepId: 01a2d37c-1891-72bc-b801-6947e7471ec8
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=macfixer.at; s=sig1; t=1798844456; x=1830380456; bh=aU8iB7r4FU+zyUjU9YQoyDckkFP91yHam5c/ntHvYvc=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=CISYsaDt6UwDvoUGduvYjo1mQMb/b3XHIAq0dwFcpgISLfLL4odDbnc2+vrarg+VmyHFOvwXzf+UIG5OarSr20RWJw3X1A21uF5q6O5trAGFhYk9VhAhkIAHk8r1GeP5DN5uSc+eGrQLswGFQsJwE63IL6+YYb2kbmpB9dhzsRLHrCIZJrTTCpEQWPUQrs3f39uzZIiUtcNm4oBAyyAgR0uNBDbMH6IiXUyIUekRLFCpc1DySn1h+f3G0PQvjQHkF7QrnlF+2+8JakYowxja85G2xkmushdjo+NT3Pj6DImTN4/T9wppSpmMjwo/g5ZEOLgF+GczjSSEBdmzuBFpRw==
mail-alias-created-date: 1649092896769
Received: from mail.txt (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-0 (Postfix) with ESMTPSA id AA1E21800174;
	Fri, 01 Jan 2027 23:00:53 +0000 (UTC)
From: Michael Kobler <office@macfixer.at>
To: rafael@kernel.org, linux-acpi@vger.kernel.org
Cc: Len Brown <lenb@kernel.org>, Armin Wolf <W_Armin@gmx.de>, linux-kernel@vger.kernel.org
Subject: [PATCH v2] ACPI: SBSHC: Write 0x00 to SMB_STS to clear alarms
Date: Sat, 02 Jan 2027 00:00:51 +0100
Message-ID: <20270101230051.20482-1-office@macfixer.at>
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
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA5MSBTYWx0ZWRfX6ye1zMqEltr1
 jaqwz2j0i/oTpp+z5//Q83jVl+UHhXmca7A43ejp7haLS+j79SYt7iqGLW/aPkwxaqWoE5NMDf4
 TN8dHZU7BAdkw0CxML8CKBIMhU6i4MU=
X-Authority-Info-Out: v=2.4 cv=HKNWhYtv c=1 sm=1 tr=0 ts=6b383027
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=kj9zAlcOel0A:10 a=YY_-XKmoFe4A:10
 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22
 a=6pjilUagrR-x8BKHJBT4:22 a=VwQbUJbxAAAA:8 a=Mf4xreLeye6gCXRvmecA:9
 a=CjuIK1q_8ugA:10 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: nwQdUR-IUIrYcqTrtAdhHQY4QaIbNqWl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA5MSBTYWx0ZWRfX/EiANw++jg0w
 YTaEpRNTvjL1/4lk58BZ1NATptzO4fLUAlIXf3p2SdFBxc4VJOCdmZ4BloTY1PUhkzw5oYNcZA1
 tBXYnstDGLwa8ugvuIUV5OYFP6y3EJsUN6w0rFwX4legOUUJjD75lTblgfO8m3iCxjWibDIZDRZ
 DIYYyF7RFBY8+y3y9A2wjv55cAopgFqchJ2zKJdFMyoQT7dxGBGgydhtfwNLIn7xfTzYipjLM/V
 AGh7o5W0bbddo4GHC209jujNOhQMgx0EKinViOg8MIyNMTeRD+dZmBmZmqH7OCr5iqQP72mtzT/
 TZZpjrwH2Ic560wMWQMxjNy7aw1jg77npSYA6Vmuh92BbFh3pzFj4l2sAfjP+Y=
X-Proofpoint-GUID: nwQdUR-IUIrYcqTrtAdhHQY4QaIbNqWl
X-JNJ: AAAAAAAB7w6VLRRDeVSmy8Hmon2ZmucKkAa26OLwa8XxSOBHT9Ik3J+/KO+xZ19Nd8MUpr
 qszynhip0ds2D2sSlCrDaq2434g5TfiZFm+/wCEXasyxdSQZnh8fs7ph8gGq0fNugN56Es
 OoOiSlwt/vVqk8SiFNHYOqGBMRxSQpsNXIlwNqUrw2zHpScai0lRvjwBkj8POmO3SelU0i
 10bkvJPbc7YU8hipR2F0RKSZmydQQbFJjrTt8EvBwHMu2fPKinDHiZo3KKsDrPJnRqx4Lw
 wUUinyEpNXmKgw/JnQKbwGCf3K17mevOWReq9WfebRo61jMN9sq9FVGZPimX+NuTeH242E
 D6GMnVDZ3IRAXsM4nsAczQEcFoBoUg24spclX4BnFIEWzWuJ39snqWYdcIjnsPa6uwkCkj
 AA8g1PWbGK//6ABY4CHpF5TeZIk+bPyEKZBKwCJUjzYwMObIXzk/YsHKtrxIYvP1tJ8yaR
 alUy8E1MLAdpHpVETzp108lvXDXHhxWt0ztibWLL9jy4EKR6zsCgn4/S22K1NCJ3TP5HHM
 SfVpmnVlF7lsoOzCf0k4RmGogZcMaMtCdMrDuDx3I24oP/l52ZnlvLtYOn1BgEZw0oxz4t
 intukQ1d4I1inNuDaAspPHgPS/USSByhimlzvu1BxwMV0aq9wVATGNbqjSRF2mr7lb2Zi7
 9XmQgqGWEg+URKl1MuvWytLQ1xhjmy52ciiYHqubxNHqhewmKQh9lrU45ZJM6I/Nu24ALY
 Pwkwct7gQz9jobqGrI3q3TFjdaM07GMtwAyoJVCo3fi2rc1MWsOerhTYpnz+laghlx+Zk1
 53Ven5ShYg/u/+CqTO9TgoJpFZOU+7L1e68bA/AYDLoJkEY/7lLTEjDCM6OhX7txBZ56Hh
 75bF0BGLKDadlcIcepn0xtA0qEUfGw4Dq5YPvueyvOJRER7ICUz0ZbFxzsNH+JodOLTPiy
 SSwdGYPs54sBIO+V/tJHWRmW4VVaxPCOvLxPaJsVc+m1myW5xWzQCOwpVy8UMhE6gcz/D+
 Rd+KASTfhQW3tF5d/ckGP8tcfVdsY5uGZCmvKKzxSL1f8NuaGCLH1QVuhbjeTfFqqNIODE
 kj2LOC5oxomk89N16CrISGMSQKTJ4Ykx6jDw9CsS6Sgo3UC4R1bA7dneYhJetICZpJ741t
 mJkgw9I7VoG01k/Eg9/haLAXCrCcfZ3ilASJG/D7K3ItWaOlJ7mQ==

smbus_alarm() acknowledges an SMBus alarm by writing back the status
value it has just read, with only the ALARM bit cleared. On a MacBook4,1
(early 2008) this writes 0x80 (DONE) and the embedded controller ignores
it: the next read returns 0xc0 (DONE and ALARM) again. The ACPI
specification says that the ALARM bit is cleared by writing 0x00 to the
SMB_STS register.

With ALARM stuck, every completed transaction also looks like a new
alarm. The alarm callback in the SBS driver then reads the charger
status, which is another transaction, so the driver keeps itself busy
forever. As smbus_alarm() also waits for hc->lock in EC query context,
the EC query workqueue fills up with blocked workers. Transactions time
out, the battery values in sysfs freeze and the load keeps rising.

Write 0x00 instead. Measured on the MacBook4,1 with kernel 7.0, using a
test module that can switch between both values at runtime (this module
also handled alarms in a work item, so that the old value could be
measured without blocked workers):

  value written   SMB_STS   alarms/s   EC GPEs/s (idle)
  0x80            0xc0      about 158  about 4600
  0x00            0x80      0          0

The loop stopped as soon as the value was switched. With the otherwise
unmodified 7.0 driver and 0x00, alarms from plugging and unplugging the
charger still arrive and no worker was blocked.

Fixes: 09f1fb41ad45 ("ACPI: SBS: Reset alarm bit")
Suggested-by: Armin Wolf <W_Armin@gmx.de>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Michael Kobler <office@macfixer.at>
---
Changes in v2:
- Write 0x00 to SMB_STS instead of only clearing the ALARM bit, as
  suggested by Armin Wolf. This fixes the root cause.
- Drop both v1 patches (alarm handling in a work item, rate limit).
- Correct the description: the alarm callback only reads the charger
  status on this machine, and the battery does not raise alarms on its
  own.

v1: https://lore.kernel.org/all/20261226131418.12050-1-office@macfixer.at/

The measurements used out-of-tree builds of the 7.0 driver on the
MacBook4,1. This mainline patch makes the same change, but was only
build-tested (x86_64, W=1) and not booted there. Other SBS machines were
not tested. An AI assistant (Claude) helped with the analysis, the patch
and this text.

 drivers/acpi/sbshc.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/sbshc.c b/drivers/acpi/sbshc.c
index ac628212c048..fb37371a9526 100644
--- a/drivers/acpi/sbshc.c
+++ b/drivers/acpi/sbshc.c
@@ -221,8 +221,11 @@ static int smbus_alarm(void *context)
 		return 0;
 	mutex_lock(&hc->lock);
 	smb_hc_read(hc, ACPI_SMB_ALARM_ADDRESS, &address);
-	status.fields.alarm = 0;
-	smb_hc_write(hc, ACPI_SMB_STATUS, status.raw);
+	/*
+	 * The ACPI specification requires writing 0x00 to clear the alarm.
+	 * Some ECs ignore writes that only have the ALARM bit cleared.
+	 */
+	smb_hc_write(hc, ACPI_SMB_STATUS, 0x00);
 	/* We are only interested in events coming from known devices */
 	switch (address >> 1) {
 		case ACPI_SBS_CHARGER:

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

