Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.55.232.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134476;
	b=Lrj028UqIw+ftmKMOBx1jPzzPG/CmPq3+0wy4Wz7pW5sKL5RMYmB2jYSR8o/bLOZVMhP
	 aQPf3pzd6dcBiB7laG6+2SZkLxF/XzEf6B7qyYqrd8BR9/dUjPyh0duvYSa3SVYnX+wNE
	 Du9IzwO6WML3bLdXPKBI/+6PTI726IWtDPyqlKYNtvsFL0eVekxffwugmk1QTk7Bv73Td
	 mw8Ttf8VqbnMJSPo5vPb4X6JIrtiZjnK/d4lCLgCMRcSDxFHzGCs/0sS8vLQuG0Eb2dCV
	 fGtOuYuATx4rpDZKHiRZTR5euijmPmSRE//MxqJ6A7r2AVcp0E5Q1Zu58RDl5EJSMZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134476;
	h=DMARC-Filter:DKIM-Signature:X-Mailgun-Sid:Received:
	 X-Mailgun-Sending-Ip:Sender:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2+vo1GJWCYLYkF5zYlOo/VYrlOEq1T/NJ/DEEf6ACBo=;
	b=2Bt6Ien5gykC3K9LAm61M00Hv1USeiv8dZSjH9/5uc+nlEzXma9pTBZcFq66HwRbS62Y
	 0sBi9S+ndh81q5m9Eh62XLaVh8euHZrPoylOFZuSju7OOLPLql1mCtXLZ4GXKkUigzy5p
	 bi/Xyx7ycz1jdjCgl+KEyON54rmor8utFp28IB4assvM+pn2aGuMVjjJahxY3PkSVEOwQ
	 dgT2jOkwNwcV/o/eZYm6ZB/ySt8agr2Ay968+BuXm8geh9/TJRlD/E+aSd1oSmunuFmjP
	 gNFa52D6nFDYnzPzpMzszUC0io7AuyggaM7gKRF9Y4pbFAwfGLHixpSvucTb5Y49oew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=elijahmock.com;
	spf=pass smtp.mailfrom=elijahmock.com;
	dkim=pass header.d=elijahmock.com header.i=@elijahmock.com header.a=rsa-sha256 header.s=k1 header.b=RF9JBr8Z;
	arc=none smtp.remote-ip=143.55.232.4
Received: from v54.v5f06b487.use4.send.mailgun.net (v54.v5f06b487.use4.send.mailgun.net [143.55.232.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E5CDF606A31D
	for <linux-acpi@vger.kernel.org>; Sun, 13 Dec 2026 04:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5CDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=elijahmock.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=elijahmock.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=elijahmock.com header.i=@elijahmock.com header.a=rsa-sha256 header.s=k1 header.b=RF9JBr8Z
DKIM-Signature: a=rsa-sha256; v=1; c=relaxed/relaxed; d=elijahmock.com; q=dns/txt; s=k1; t=1797134474; x=1797141674;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To: Message-ID: Date: Subject: Subject: Cc: To: To: From: From: Sender: Sender;
 bh=2+vo1GJWCYLYkF5zYlOo/VYrlOEq1T/NJ/DEEf6ACBo=;
 b=RF9JBr8ZGM2Odv3ZawRr2IdfcJtJceZQalb1lw0SaaWHW+NpdsrequqYvV0QkyAvUwuqqoMJRgPrzAEGEOq6ZbDPpxNVfOwJpnalFjMD/a1mZ4XGMf+kklWDM/Tp/ypnW0z2/gX1j7OJgC0yQHNRmrG6QOndVmAYRZ9JwGnDT9Q=
X-Mailgun-Sid: WyJkMjhkYyIsImxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3JnIiwiMzdlMTdhYyJd
Received: from MENTATL04-3 (syn-065-025-192-120.res.spectrum.com [65.25.192.120]) by
 4cdea590ee1feae897e21779f281f4849cd905616c199d166c184a9ae6cc4c77 with SMTP id
 6b1e188ad82a8aa79751f354 (version=TLS1.3, cipher=TLS_AES_128_GCM_SHA256);
 Sun, 13 Dec 2026 04:01:14 GMT
X-Mailgun-Sending-Ip: 143.55.232.4
Sender: elijah@elijahmock.com
From: Elijah Mock <elijah@elijahmock.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org
Subject: Re: [PATCH v3] ACPI: button: Disable ACPI lid wakeup on MSI MS-15FK
Date: Sat, 12 Dec 2026 22:00:57 -0600
Message-ID: <20261213040057.9929-1-elijah@elijahmock.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: CAJZ5v0gNuARmNAcRuwd7WTAmQOTWOeVDVEYqwEt7KDmCVkOUVA@mail.gmail.com
References: 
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

On Fri, Dec 11, 2026 at 20:21:44 +0100 Rafael J. Wysocki (Intel) <rafael@kernel.org> wrote:
> please see if you can make it not complain.

v4 sent out; no more complaints from Sashiko (https://sashiko.dev/#/patchset/20261213034713.7552-1-elijah%40elijahmock.com).
