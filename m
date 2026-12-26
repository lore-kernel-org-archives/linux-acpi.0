Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290866;
	b=WSqVDfda2c5bvi5BRu9nJpCVmQOVBt+id4sVMSbELEOD9LuGn5IJLdOP2Xi6XSbPb3i/
	 wzwW3TSfF9/jOaUuMvwCIZvT4cRXYeNFfMkAs9Nwd4uZ+m4Qb+aXLZkzS4lllLnTqWFgX
	 HHdXnM16PnFwPUe8KmjizCLu6jVOgGmWUja3Mr6EXGayABIn4QF8N+sNk9SZbwy8PWARd
	 0rcFQcjxGp0ATW2LvTlU400fdfgi0V224aMO7nZTQID4jUDb9W/fClsNpPy6J4Gj4w5DM
	 5gGiHrVr4IhjSp9/3ccoSyoWnWX4fhWEQn3SjVvX56icARLtdJCUNSz57hw4u11fHoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290866;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-JNJ;
	bh=SpbSbAf94a5M6SKhmULJDYQ7jKWDaYxtlUVk4p2azoA=;
	b=2ilxfaR3YDT7+ca5WtGDIglRsiyCuneocDv3LpohiE2uF/VfL20pylapOtQoSBIzx49j
	 C9UhPly+p/Wwu/i+YLb/4tUttN56X/heo3XaIb4hxAuUGBEOrLaZIowVWeFgP5cMjsl8p
	 r6ypfi2+Hurg7vLebRtsjvOcFdEJG+JyryCig7bNS6bJUJ3kIm8229KlTu2n8YfallsVv
	 MDxLFy2ZaUTepyDoCpFzgEPJGQuyFxte8aDqNmhulpCXJWiHd1R5MiBdXt/mwwdPc9l+i
	 rfmlGHqoA7sBHZlnn8UoBjBMyESe13bHTpKa0EjRUIouf9XgQECGAsElakpJSutt/Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=macfixer.at;
	spf=pass smtp.mailfrom=macfixer.at;
	dkim=pass header.d=macfixer.at header.i=@macfixer.at header.a=rsa-sha256 header.s=sig1 header.b=D1yLRQsP;
	arc=none smtp.remote-ip=57.103.64.243
Received: from outbound.pv.icloud.com (pv-2002d-snip4-2.eps.apple.com [57.103.64.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73F9606A31F
	for <linux-acpi@vger.kernel.org>; Sat, 26 Dec 2026 13:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B73F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=macfixer.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=macfixer.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=macfixer.at header.i=@macfixer.at header.a=rsa-sha256 header.s=sig1 header.b=D1yLRQsP
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-7 (Postfix) with ESMTPS id D78551800B68;
	Sat, 26 Dec 2026 13:14:23 +0000 (UTC)
X-ICL-RepId: 01a2b27c-f619-779b-b5bd-e895400d43ad
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=macfixer.at; s=sig1; t=1798290865; x=1829826865; bh=SpbSbAf94a5M6SKhmULJDYQ7jKWDaYxtlUVk4p2azoA=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=D1yLRQsP5Nfqqd2YqVHXECHnFIV2+YIZZd5YC+DJ/+L8LpcCwk27dofjE+fQJF+37+iSL5cBoW+kmB7oRXr4c+W3jNElMt4Ukak2zsQVggHCtmpPmu3jc9CCGFGxMTEszbDeY8xP6nt8X5gCkoQi0jSLSGyPzBI3jPCgPr778XJQLCx1BytXqDVxcqPvKFGhPg4mRQAFc29Dc6KpX7wNrd1x9B93l0SkKLOdc08/ows6+K0N44nCiob+QuYJ6xtVJ0ixtQwAuRZtomWyMs28VgK2oTFRGFHHhp67yZk+j7ZibNxFJ1hhegJ5sTqJD0mt6/Z2dD5xLzPjQVtH8oNSLg==
mail-alias-created-date: 1649092896769
Received: from heidi-MacBook.telekom.ip (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-7 (Postfix) with ESMTPSA id 6B837180011C;
	Sat, 26 Dec 2026 13:14:21 +0000 (UTC)
From: Michael Kobler <office@macfixer.at>
To: rafael@kernel.org,
	linux-acpi@vger.kernel.org
Cc: Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] ACPI: SBSHC: Fix stalled battery updates on MacBook4,1
Date: Sat, 26 Dec 2026 14:14:16 +0100
Message-ID: <20261226131418.12050-1-office@macfixer.at>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Q_ZztsWzPFa9yYJuGmgB68uneMTf1KrG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1MSBTYWx0ZWRfX/aj7YJvBrZms
 /kI8O6VlvbzmYMJbPu/zNQIvZlwld+DTne9ravpilJ60f2JlsC4Zk87ugIHZzRWd2jWJzDYqMn4
 JFwC3epsPJO3nGMbX7gsxuubPwS/GMc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1MSBTYWx0ZWRfXxVwPB9Myl8ky
 Pl0oR6zrBSnJvy0c4pTUtr4dN5qKJqqnAb/q1aPpFqL8Jh7lJ1konGQMlCMdBDRDnIjOhRNa4cl
 rJqTOnnByvaEGVEVAX7X79u0mdXdt9OV4RYxnK10kSrlCGCIqoph5bQfv0thfm0qb4xXhNMbUcB
 pc52/JV/RspELMyzq8hEVRK5KciY8+6MM9p0/CjTL5usgyYZqQfJl9Ve4ULM4AaXcfNnTtyOux+
 LptzaVwP4xeRcAEzcGuRAQHAijgdKknKwOtDLgMY6wZkdR04riOcBE8mvQtcig0GF9g/wv/hhDk
 QeDcjuJnVtCEDsYbUQ/lJNzW6MBRK8gRIE9OtT4HbXQj0IxLtkFHdVSUiZz9fU=
X-Authority-Info-Out: v=2.4 cv=H7xOUOYi c=1 sm=1 tr=0 ts=6b2fbdb0
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=th0q2FIQvm5gKUiVmdG8:22 a=UQ0qUFWoU5iKOLOPSPIA:9
X-Proofpoint-GUID: Q_ZztsWzPFa9yYJuGmgB68uneMTf1KrG
X-JNJ: AAAAAAABWUra0JELODPl1OBSkRvF8fwYbYNa5ybmFKc1dJwtQXH59M5YqRg0vtr3qohde0
 EVe7vPw1un8MsAd49m1Cd95sy6Q6+RrL4S/IjpQi9Tou5jGCGyjfqY3qG9n/ok1zpFB8kU
 0qz+Dbak2CuGHKWOUP4M0U0ue8IbybNmrwHQgYBGAaaXU7l750cz4vCKJHIMsANPlwMrVp
 uKAfc+dNDtQXaRKYPjtKMv8N9Z3j+FFOHexTTGCJbwfnAsmNNBr6d2tgCORKtuHJBh0J4I
 0CncUQ3i3eRAv972Wvt8RNGXJPwenHghWUYo+xagbpxszUdoOvdpgANLYcY9y0ebFdZln/
 bJjs+kB1Eqejyj+nKt4rSp7ZsFhgmG8G1T6I3xIgAOrfgqtyx1GpOFMKQdAjiBp2NiH9+a
 1gqkbV4aRhMgtZ00x1H6YbUtA88zBVFinBAqTINKckzcx7pXJwyKPo7Bml65wzjkhZ+bVl
 1pI5qOhk5z/Y3qu0fBocSwO0MCIex0/xvm610RgAWkorlydmJtDdQExb0wwH2bwLP1xVJQ
 BoaFXPt+Td+5BtesvQKkCJ3S0N19sCHtXYmJIijiozp3L9YQvF0Ff1ervrfFRNaeb4YJdA
 s3TzHr22yz2CGJKes0IUDeRC46mTA4tcbUZxqzYmTE6oNJpOMFpvlTA+uXGKn6KMDq5fDG
 CRk6GDP8T38+vtCMEhmR6Hd6YyGjggwQPn3oUy9oe7+ovKrU4lT8w1W100tDFGLOFp21Yw
 Vz0soXegJ49P09zZ4LdsOuFVjORggYdO8VG7jncAcTot1q3AP86naQucIPINa4evDVtrKT
 otxztH5R8pqMqxNntM5w40kN+OMmIZcFvIYYsBDzgJDnB6I3t7MrUrroY/jSZfZoVEgNpY
 RtpnxWrlHAkAZiMfDw3ICC8QDlp5yTxUfO54AOrTUWD5A8acPUxqbdpoL/QHH+kDG488/i
 3jO6bFjqs86D+bV9kvGR+2KWU4bBsNfTzllT89SXiHqDYHU/8Mj3WvrSkcFLJpICSa0WD5
 FpwUxQIIHcToPVoQIJ+ke4wxtNVCCxQCDNAmSDix/zbIXrh7u4327AUrUZsyfgmnqxZb/C
 GB8wS3RfO0wMV7s+De50/RFmm9LbybSaMazUH1F/ZNIcRTise30HOhGLbXvV4TYcm7kvIo
 MsherFSrtl5w6kpifFfoNQEqgzDPGoSLGjsOFU1LQMSXyW2vAm+r5q

On a MacBook4,1 (early 2008) the smart battery behind the EC raises
SMBus alarms continuously. Because smbus_alarm() takes hc->lock in EC
query context while acpi_smbus_transaction() holds that lock waiting
for a completion notify that is delivered through the same query
handler, the kec_query workqueue fills up with blocked workers. Every
transaction then times out, battery values in sysfs freeze and the
load keeps rising.

Patch 1 makes the query handler non-blocking by moving alarm handling
to a work item. Patch 2 rate limits the resulting SBS callbacks to one
every 2 seconds, because on this machine each re-read of the batteries
triggers new alarms (about 4600 GPE/s without it, about 31/s with it).

Testing: an equivalent out-of-tree build of this driver (same logic,
built via DKMS) was tested on a real MacBook4,1 with distribution
kernels 6.14 and 7.0, on battery and with the adapter plugged in and
unplugged; numbers are in the changelogs. These mainline patches were
build-tested only (x86_64 defconfig plus ACPI_SBS=m, W=1, no warnings)
and pass checkpatch --strict. They have not been booted on the
hardware in this exact form. Other SBS machines were not tested.

Tools: the analysis, both patches and these changelogs were written
with the help of an AI coding assistant (Claude, model
claude-opus-5-5), working from measurements on the machine
(/proc/interrupts, D-state kworkers, power_supply sysfs values). I
reviewed the result and take responsibility for it.

Michael Kobler (2):
  ACPI: SBSHC: Do not block EC query workers in smbus_alarm()
  ACPI: SBSHC: Rate limit alarm callbacks

 drivers/acpi/sbshc.c | 86 +++++++++++++++++++++++++++++++++++++-------
 1 file changed, 73 insertions(+), 13 deletions(-)

-- 
2.43.0

