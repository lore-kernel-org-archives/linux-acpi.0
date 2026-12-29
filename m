Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554950;
	b=IrSLQAnf74l+qp/YIXF8xQc21tTpoocHsS2tkWSJHFlJPzBo5m6tTfCFqVaFmxpLHUAF
	 3yOmLhG2vOk/oIr8mRa/jNwknItQUfj1+N5SFShid6i+NNlEA8dqgNPfhu3sbUP77tnAK
	 baBtX03Fo8Irru09b2rY/8g8e1mDRlV0QFMQ5Fy+3FdlWsR19kHG32B0A7nrRYHwnXWOn
	 /YZaNkJXm40kJ40C7dlSL3nORsFqqkb9MGFbpwFlXhElulJQ+wKjhC1OjwnJ51dFzLwsC
	 ltUD2Ezcc5+xxONiFc8lKiOiZLWUvAPGC9aGXGo8Hh09BP7QWpZYPFJ/T//gKyAgSqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554950;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=7p5vBD1Qm+DdJ6uxVlKWzAzeTeHQaeCGZ+fJShvpOL4=;
	b=Kn+Vzll/RhOBDkQISEhh6pU0NxC2QVGOm2zfuyIboG6pPOvvcGjRy+8tHIn4flM6d9u7
	 6NqIUCww4eCeEIa6Dw5NV3Yk7MMPRKjljM2sLnTRkmW9HQ28QBAXASAqWQ5gTfpFVozPH
	 6SHwjOWDABokgN/wbfJpYeVDXZreh2Bx++iv9UW0Sqqkx9yIvGeX9BUGxvcl9VhooG6Pa
	 iHCFEnWTL+hoRge6p+mn65s7VQNOtBTRkuiWVXBD0XfhAy9I6BB4bjGdCeYYNYay5KfLE
	 d9iqTix9sLtEFSLMXac4oDfEtHnTnnP/7e0LUJDhJR818nHFEVVVFsEe5hIhFXYs93A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=XTrwpofC;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E8C606A31F
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 14:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14E8C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=XTrwpofC
DKIM2-Signature:  i=1; m=1; t=1798554947;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:m6bxfM/pbg4LkTQUamRMQ4RHObhf
   N+4iBZIyXFLb81MDlbPWgR6UkkrpCmsXm3YJCX1j1vyQ+mq5sb4pVcSKrj8FF+A9wGxvRow5lUe
   tAiHHgUdLMhGmP/Ebvdtq5KP5HXxnAk9DdOqer35DtP+iR5Np9VFSxK5LQQgsLv+Zs71Tmm3OUk
   ytT/cHjg/8/Bj3vZJ0V9IzqEoK3QVKU13eudPCF52EvA4e9G8tlruo7t/PNzwTFhWPBijYqcM+A
   n+RSbo+Cis2KKb+/vg1mEmEMs/y0+uBNi42uWlgbmvXbfai0sM6+n9fscEFC0daZ5IcqBlcIzSd
   UrAabLE9o5DkRA==;
Message-Instance:  m=1;
 h=sha256:
   aRakAD1y/VchX6vZwj9GKSYqEu9X7miXP1Bcr66crAE=:
   kjv9q/HfENUniNPqUiveuyJ3AuZLwDpttz8Q1N/2EH0=,
  sha512:
   +1DSpNHUh/oVKW/Q8RkV9zYwQvFZntgpKozsyXK2CscHkU+xqgETl62bbgKfOj3safImuNJYV0sVkgzTRcJEkw==:
   yIxHS0OzrxfVwOgEFJ3eL06Me+nHtlQ5KVrXKNoETJN5XK5rtRvf0M7Wz3+M0UQkmtvXRhIe44XzOh+Uej0orQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798554947; x=1799159747; i=w_armin@gmx.de;
	bh=7p5vBD1Qm+DdJ6uxVlKWzAzeTeHQaeCGZ+fJShvpOL4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=XTrwpofCA7MLIS1BQrOmQ+2DWNse6Ntp/eFAN3J1GD/HFlZ0IHP/1OqPxnenDaM3
	 R5jQZgNSAH5hjhrQE3Tpm3OJXImPrtTLVs2vGjnS9J0G5F+g6sJNwPuAbb5KR3d3z
	 Sof8ugfaky7v+xT1LCi5n64fSqStAnFFas15njf9WolwT1vIk0mMstXhCkqzFLSVu
	 1YABVGQ+Hvj1HHLIKNsddwkegerZpxbignusoXdz5AsHhdhYNu9AK07o3v0dTVqcY
	 l1Ch7m2P4HmqQLN1TR/8l17xhbM07LoHpRc/Tqx4t/RLRuzq+m5MvmMU3quMhMwbf
	 6DqO4JN97Aaj695nEg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mz9Ux-1yTw821j8t-00zQvW; Tue, 29
 Dec 2026 15:35:45 +0100
Message-ID: <55c925e0-6163-4afc-998d-f30ecdc01569@gmx.de>
Date: Tue, 29 Dec 2026 15:35:44 +0100
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] ACPI: SBSHC: Fix stalled battery updates on
 MacBook4,1
To: Michael Kobler <office@macfixer.at>
Cc: rafael@kernel.org, linux-acpi@vger.kernel.org, Len Brown
 <lenb@kernel.org>, linux-kernel@vger.kernel.org
References: <fc3e226b-fb2a-4030-abed-607081a1e85f@gmx.de>
 <BE7E2161-BA8A-41F5-AC2F-A48119DC20BD@macfixer.at>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <BE7E2161-BA8A-41F5-AC2F-A48119DC20BD@macfixer.at>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:YNRTQUYISVKxwEbRyTWK+jnbjUtWM32wYG5jLE5G28cu+N6Af89
 3FfWx+ZWorlQVfAz1nb8V37wgKB3Tv1Y5mkr+nRQzB/xQIYSZKbbgzIBTWOIwoQyEhrxnBy
 qyGbblL+ZmZlaQuREpXv90j+Vtbedkf+8oDl6IWU9MrCSatOIptbXs2WDGxvOJhyvTMq1RI
 dcmxL8JFDs48ToXwSZzvw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:p6EEeDsNm/A=;JBXpeMw/1ibr+chSoqEMTM2medM
 CGBmLtaHBrG9Z0Nwj+DxSionkilhL6uA4I7tAfwjM4yGBq5JKNFVSze8AesYmCSWu1JAMmsZM
 bszvO3sw6aWLOac/qDjjpl2eQFwaNfLcbmX3fmYad2TyP8mmHgrUc5V7Kxn6YHZKgK+cFZYK1
 HN3iXWNHu36kG/xTXHyuKldvCosdFbiVNYsBxSt0Upz/TznE7OjrlS2Cj70GebG4hS+U79L3W
 TINPeK/lTXbMStNJALHyTasitjbxViNd/YNqjaCtxH60ZmL586zDr7MeHIu3BzAewM2UgXiJE
 Y3kebzxQ3PwzyS/TOr5GfU5SR2jn2stTqlzYtUAFFF3CWUl3LEkBN0bc2fpFbgLEaSx+P9eo/
 BqgS2or9H1EkLyOZxBFU6yztey+wwGML5ncgpvKRruz1cnKLHmPVg6Ko6myZpptSIcKYa6fq/
 2TaXJpOcFvOeYPayce8DBQxrHtw8GB1hrlHxMDp93WKJlay5qCbmJncsBdhIGLMdssCPQaN6T
 AyykaWVdBIWEF+OHlC44vC4+l0paWxZig5P+anGTvaUJ3fr0fF57y8zr4LFd7D2gXQVe1wCKf
 lG5qNG891oe3YUYsjolRbAHmpa8EUyapyJnu50xp4KmacOQMY2GlkwwUTdQpiRad5tBRy9AGX
 yG/vzbibRweSi1SEq92qubFzGn7AvCZSK4dNjgSYNAGMK3fdiLTfSKGw5GijbCYBS3rIWSP+Q
 9jYL5OV/dznd6ScD4g185DNzh/ch2qk1yNDAzldH3Il1rYPQmqjO0o61eqljEidCgVvtJgo12
 39cYhIsKhcBOvyKqzCGVuReTQeJStFBBfi+6PvUMM5oQCKaV2J0mrF16w+CHqxlPiD3MNecv/
 sm3KHYa/hFFZn/Y+IHCuIAKR0iYaz/qcV24klMA7nHmtJx0QC8JeL/js40kbL0i/5RUoDA9r5
 f9MTueOZ93/3t1EPZ4mJ4yoBxj+eoxdSdKBG96FdW0uJZDZv1x8MSupEnULkby+QyhnvQgO58
 3HPw33/tg+JOql7pLYj39pWk4NlnEjaS4SmmlqRr7vQC21yX4McXiN/WnVxiqoPFYbq9wxLT+
 J7jh/yehdJB2B/bijyv4MUmbUdQPPPFIbCBnTp0ZSL2BgvFtFnd1fCHu0X8ga0BJqulCQSNzG
 Qe/LFQV3XPfH18tF6TQdSmCePoHrwwKeg7BJsw5eiijnGDGsbBGgDc1Xx9qL8A+00B9k1Ghti
 PWnpF71zZKvZ4ihj7s2JGB5Vmr6EO+h9JALrUadfamvC5uu1JHcnT9WOObGAPqofqQDKmA3Sn
 9JUUQJvFrT0S9dKBn9AgaGpwf2ss2zUIDI9Enewi6/evdrgFCJ9dy1w40UzTAfLr3xLsPuEJX
 IbL5KLgL+U7wSsuwjZhewfII576DODfvmFt138OFu+IOeQdH2diCNWl+SHFooH0WJOIqtQqZL
 EEinZ2qlLRLDBpJcJHpHHgLSf3xm+4Rm8pxRyfACkwe2PdWTDNRy4cAqbmazd8LkT4Lx1uQPP
 i0HOoSmC936x0dfWFISneO70C0qObdTMyAhf/90wOf5D3Z5sUheYa+67tS0EuOfY7ACAb2dWp
 v0gFhARGoRaF6+z3+U90/+GJFeZqowcZUETKMerQAwP1NK/NWUBrc035NSvSK/mOlqO2Faa13
 fXJCFFC0pCjmoK/jd7vJXDWe+0Td8bfMoDKqwN/e+orH67IBCsHPMYvPb0Te0gjqI1BCGSSod
 zrs3N1E+eeaPi6pmLl093FsXvUdRvuCnmbNScfIp+te8qsccb89IG5yxmMeFA4OUZXtYrW9Dl
 Dg53r8DbavbEYXiKCGY4JExkHX3rKipMuvZp4CfZomk8PzYESUcYWpxCsw1ZkuPtmjC3jCvFI
 FkE8/7E8fuc6ale/56jKELWZ04mPU/jrLCV5rwcsRR48noGc0rYxOKxrE7xkWLIobSs70ZQiN
 E49mcS9Cd0K77MKRninEw9oVlmANhf1B5Mm8ikIvcNcUvy39UTYgOLoi2esooTHlOM8q3RPYI
 0eAMhQ9xEX7uzlViXy9Bxip5qY58HeYe3QAiJTjGnnzAOcy/lATqAXdgHdRDpCBfHosn2ShnG
 dQgq2oKCVoSfg0i3lrojkGtK6lOoe6WkmQ7mDniMPc65nJgowcO12KMKY0RPp5vLqHVLoCQPW
 WTaI8D0+on1X6GQYgv2UJiemrGqnIUGDFmUGNBYAuMetQ9qE1lIdSGMcx1+PWWvdyr0qblqc+
 hca7Blbb+FU2pGmBXZOqsb4b1qF2O+dz/kfckVzDGJ9W++cojXocMcK+sMWsJHSx4tI6H5lo2
 +IUMuxKNZ2LMtb375ZEd1bWySBiA1/RL6YBUMrJnd7/+v/bOBWZ3LnmZ8wG54F/0T/BINfdod
 YVK1ELHvLS9JbFCmFXNHFvhuRMm49Y8ql807Sri9ITBxveeGMtz9J1iqgZO+/WCXaDuvZjGWZ
 q4Rt7xq3oTV/PNLQx7KhS/6DaTCx10c6e2XFgnjKszMlKtlX6c8/b++6cIdynWUTcTH4d6+sm
 RWswAA45PBoitMRAOgNYIzxFpundSzw8fDaITAmtbR7kmT2IilsvXzFpLCAoKNENBiL+BcJWm
 Detdb14K2Oshcp/6S9CT9uc3OHc4vlXpJeiW7g7tG/TbFsq+Q1uq5GnPGo8Q3QdQSj1MhoEDk
 5QTWKXFEy3VPUo5JaANcjcBEIdqHj4cIeMFykKTzkdYjM/I1XXy95ZlD1p0zd6ucjEU9vtnxG
 Zx43nCI28P5ARb4i0FfIyNNZ7BsWUQZJtnhqy12vFg0xIr4zZ4D2Eiv6MnBA08nwRVph6kFsh
 uXIxcxMkX8biLR4EFFttJ5994Mk25QU4CwsOJSMiqyq1IoOqOfT6A4TSL25HFpVmEu1Rb6fcP
 jU5oF5GAW0I8FeYn0cKCgExgToQaE2mqtMZDQJkrW2PeuEP9KFtzEelABLPcQRJbaKpgLVT/P
 JBb5kYqZ7uBDXXwI2+nm4ARs88R08ko+5PIWnmPAssNK6HfZ1N5+I5Ni2F4e/dkTuOZU1GF0c
 NjHsjseBCz/nVHRb6cNaEyLYM2tELa+hZ2Vk+cOglFdDO1R4b3A8hJYIR4jXhpw8FQasWuXut
 gxE/nmHnC/jHcfk25JU/wm8+Ij8GBkcb+DHI6gEFRXxcgsXHRGBzCstHNTfRseSffj1hYG698
 80jICrRc/sB3xzllHsrOVSJJZ8z8hQmWJZSprxqkR5Ci5x2ujT9VOfpcZGIKYLqJIvAXgqhYp
 QYVXoLUu0spMCLvzTuwKAnEa41gifdJy8hdwRiQz0ErO/tE3rAFKhZz33l7OtoSFICZ0x5Lh3
 Wd9Vhu9g1qlwcdvnD1Z0IH41c9sME1hP16li3biK98JgF1GjARfuxLBLy16HHoCblBdZL8Vlm
 ZLGlIL0eWd3Qv0QxA4Hk8ip/ojz+Z3aJOxhMfxcfwTJIvk1HTQBm/PBrLMpf0yW3vO2pCm4+3
 pXz7Jp7kOa9D30rxAYkWRSe7Iu0J1fN/vA7cbctI1IOgJjjSoNAodj/jNX3UzyTVCFVPQzs+X
 GxKNLK0tIjUgzRtEuqPHCXLwkHuxtyKMq7es7aImGvEHkybOpGUM7gAifXEjZZ0Z3HtVuXc1b
 yXDFBM8T4U6ZjZfRQZXqlb+3YWBP0x4DAGnJ8EPA6BHZkv7BpJDY/rrKkS75kAHtQCOfN6oiq
 lnNNzyrLEOyhcNUVs6ffvRqvHt+qH7cOaYXOxqrWy+iwvNuKZWCboX5BeMgcRex2avkjrKS4Z
 UZM3FXjOwpHDM2mS0A7c6LXu4Tr6i4oqnCplYA2mKKjG+QlGPv0ooUjkfPKzQd3+E5m6PtfUd
 TCWsv5KIACSSMtQvefCPUNRx3H4kFnEYOhcSsGTyaYMAdD0BRX/EkZDRWL6z+zp1mjrc5J/Rv
 ah0fYP3huU0/Q/r7K5HZeZCBuY+kIE6JeafZPqIbyeHjNxVC3JrIaSkoTmym/csALT4h0Eucq
 Nsa77SnBqNMX8n2cfcICTffzWkn4P+z3M+WoDWJvdAiadRQjbPmkl3KaSBm9Dj/6A6izhvH2J
 6tA+joVc1VlG8X3EMfEDQEdUWaANLVWdKtfRXchcdCAfc5IGKsOnc3UY0c4LbiV5cOOHONkmt
 1xCIWsBxjkIMjunHZ31tPrNMZ805FMp5fH1zBWyp67+9RW8yfkLHGrYe0MM3/qDHd2s9Gl6YF
 wt1uW7P6w2fsAs8kvZ866fw+sz939BGTCtJ4RIBP6UPJAYqbME/xp0QDp0iWiLamPJ+Xtza8e
 FIJMEhiNrDBPwmBEeaePSjP1ZG8GO8jQnBCJV3P7nYMjqDsrGbiqqOcrWj1H13tWjj6Lwqrs+
 GJ45mGB9BQrbiD3O2fVtQr46sUx4Jowq/yLiXcjYRMZvBYOUXa2Up7m2sXmV1BmQInx/Uwzr/
 lO72MVgz6oBWWuvIpFEUDCpbS+yZcyz3TMeu20gY/cHzO5HHaaqKWvFLnnzIl6/MweqqCFfE0
 AFoZZe51Mp1MOHLSCHncWEkMKUE9LDVrQl7fqyrtT/kpbcX6EDW1Zbl3/m7GDkkzXMSTyZcKF
 mmZ9MMmuZXu4UpSjiksGYm9L9mAPovINcQKeYaQcriQE6NsPGjhpVUvZ5c28WIEIBmpmMjn7i
 E0i9JHENQTZdypFgPuOEDaaiOSWr/Ul4OnKB5hJoBDNBck7pzUVEqhOGsud6pJ8MacXp4iOiq
 tT7Ztv+u8ZrVlCpPrFEOSxMJCCBcrQRrz1FN742DzwOvjQIjYoCXLl+qdn1Hy37TMBTGBtiEw
 ibL/OIzeiM0DF/jBJ4ctnelTXgTZ2FA+FZAaDWUCyAVtPEzIafh0A8anor7yq8AUmnmCNQDKj
 dphWYF9agnrtn6NU3hX8RuMdUtuHdXdWhvFfs6/a4VDKe+r/+GOh62ugkhYi1nhHMlI6MvsUg
 eRTcrVIg+9/MpB0ryVm9HLATHH9B8EQNQtsJwQd474yHJ6NJVReQZmBuqfaNIYeIALnKxL53+
 VHEKHNZQ60p1PFb7Bd+gJcklP6rsbkNI6Mt6cShJOIvQKb2ZlzY84lB93bV2xbv8oAPGTyzwl
 9JEorLrPlZtDSEAMPVm4AzEkrfVZGLWSL3zuq423ho2qrwAjLwc+dEFWHdfcVYh3six8Zza7g
 fVNH+lMFGA2AS9YNylaFBygMOv7i2BdnxFuxsJ3QYCRxvOe2ySYZJsGDwLziTdrio/mON2jbR
 PRY0hE19lRIOKny5ifvfqn/P7tUY1FOdKD56i1+JR3WBpg092dq8z0bkrhr2esoDDMrlCTz7C
 lUgbzzGuW11VlZ+/7BNlJfqB/fmC9IuVmNrLMPwdtGgUrER6UCxefeym50MpDq6Kws67hzGT8
 lNIlHDXkwF8vPZxTTTFHC23FfWXn9VcfSbryxhLFUaQOMr0ga9D30LChZDjnm0Npf3Gl1TeHW
 XIgT926l6bhiOH9pMh1JSS1VsrNOP2SWuHwi5OrQyRFaNgWAyPLUw+U4mM5vCBx23gOY82l0Z
 F9WyrhufiY6ua6C/vFl2h1B4adQgkFq9KZeK7kYtEKp3bqDClxaIygBOOTM34tsAv+ZIV+y0k
 +SoOULo7xz0bNrYFepIPnI32TgujVeCvgy/h6mckiWflV2t70+yLmq3IVKPqR5y6hG5AIHbZO
 a1DANpX6RDoOxjeVN5gIJCmD/a0mGqLBNocZWrDPGmoSbZRX7xia0gAnmexvBh9JsLms77ggZ
 FD6Q8y8K51/aK4Sszsk3sw0dJlq1+SvnN7tOMAYagLY7giqGmD/6TEV8L2PF6/QXKbYgWcSzc
 JdHQZ17kIkxGmi68EILVf/T4XaFUlZU/s5F3OYJW2v2O3PXhYvZ9h5tYMC4SwGmJiPgPg5Txz
 jo7EUxh+8FDTuRzylj0/czDtpGg1wHDEJK/qfjp0X1fUmUkruZ0iswDJL3rM3ww3IuJpQbGsG
 BaStZfzSB82e/3c6xgoRulBHP2C0Q3623mlw8nSFxKATJ96017o0zNtD+zAjUgk9Gbq3Zjwam
 F6nkHFcMPWJuzp5hcvbHjZfghuFiZ4Qw8yJSdLAaWZtk05rfCciqvRl5Kn00A/73v1fJkZPzb
 fGhCRLFLvWv6UN+6uFxIhQLaj5qhuxq8fvjgOI5DKLs2N5fHlLem9zupgSLtPRljgz8JtDldw
 2oBXEwHeAyoACI2tnbduKO/NVYy51Qccj5CUbfmN5QjL5vWg8m68loH4OmtAT+atl3snv1pfQ
 U74DU3HUIIJJ4eqCz5PKcFTIIqiNd5GyD9diK/CyyiSzPD6jMQDqM5t+ak+IptQFQGh9os2Cl
 KyOCXjzQhZswKY7iIyukeyw+QTNmz90sCFNHPDFumoaO3TOf9DM3SuiXV/hPpvObpzBQPQA/N
 BcEAlsjtYL9W6ivPRiDe7w3GZQartJP+M1ucZHeqRmvkcKlEcsYHtsyL1oJ5GOFnGjXF85jby
 0mjZwGR3pamQfeQ0CCvAl6aNk9tL/p9eoOnqt7ye11eTNpfQ7syIHpdWBf8MmwCpYYP9yl46I
 O7IH1kmpP1Pi6n8F2Gpr8a6Ked6bpqF/fT4vM3cjH+PBygM6upGGsOUJILUSlW6oKmwPo+bKZ
 L4PJOWGgRuUqxmpalShUZ8CglilXYANlHK+WyS9O7dJca5LLzSOQMNgSMTj+k8xDE0x1HvFAJ
 zhRyqr0m8GRz5qBwg67MfOBmC4ch00wMs6RyR0BDAXp6DylL8RTY7Zi2Bvc/djALCvfvT0IKJ
 VCZc4hqBKUyRwYbvl/4zzs3F92DjfognAungtukE0eT7qQTlE7tTBV1OMR5Yvnj6A/oITdwnP
 38w8rk3AzxIBPK1GGllmQFjbkPxpU41n6AN/Xh6Tphl6JyQvhVQNqOfU5V5IhixhfJU+rQVgC
 F4Bh3u7wToPiA6fDdbW9+RlJjOp7cHph5vzRzShlKtyhAFGVDpig/ehKaRb89jWgjlt9vljZ3
 M5h3CsjuPgxBxGtNtMV5BWIdGcyRBdu7b6YE8s0w9CRZ6Ddt96oVhtfkQUyNiM1qhO/V8bCt8
 4ju/zw1aecFichC2w4um2WpdBuFh80tnQqmdvYFmrk/EYSGZDEjdcnf+YbMp67R5pf9IE9gc7
 DOHDyhwO3sRYC+N9dY+HWwHQ3nGps/WXACPw54MPRXc6qa6gjJ78lL8Jx0vd8MYaaTwVGp/n7
 piMOEJr0JxnU7Mjhty6wDugP84t4xc9jRGu8f39fX9tUXhO2tWmNgV2Yqin0mzoZ/cDn/UT4t
 qUqjQzO+W52mS2e2h0zeUF9ZxIp8Q3rI33IbpIQlAYPBxCW9+/mDVSQ==

Am 29.12.26 um 11:07 schrieb Michael Kobler:
> Hi Armin,
>=20
>=20
> thanks for looking at this. You are right about the alarm handler, and
>=20
> your question led me to the actual cause.
>=20
>=20
>> I suspect that the DMI check behind this is somehow broken on your
>=20
>> machine, can you share the output of dmidecode?
>=20
>=20
> The DMI check is fine. From dmidecode (serial numbers and UUID removed):
>=20
>=20
>  =C2=A0 BIOS Information
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Vendor: Apple Inc.
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Version: =C2=A0 =C2=A0 MB41.88Z.00C1=
.B00.0802091535
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Release Date: 02/09/08
>=20
>  =C2=A0 System Information
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Manufacturer: Apple Inc.
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Product Name: MacBook4,1
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Version: 1.0
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Family: MacBook
>=20
>  =C2=A0 Base Board Information
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Manufacturer: Apple Inc.
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Product Name: Mac-F22788A9
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Version: PVT
>=20
>=20
> So the manager is ignored and acpi_sbs_callback() only reads the charger
>=20
> status. My description in the cover letter and in patch 2 was wrong: the
>=20
> callback does not re-read the battery, and the battery does not raise
>=20
> alarms on its own.
>=20
>=20
> I traced the driver on the machine today (7.0, my out-of-tree build with
>=20
> both changes, on battery). Practically every SMBus transaction completes
>=20
> with the alarm bit set as well: SMB_STS reads 0xc0, and the alarm
>=20
> address register reads 0x14, which is the manager (0x0a). In 30 seconds
>=20
> of idle there were 29 SMBus reads and 29 alarms. A typical sequence:
>=20
>=20
>  =C2=A0 0.4451=C2=A0 acpi_smbus_read, address 0x09, command 0x13 (callba=
ck)
>=20
>  =C2=A0 0.4494=C2=A0 smbus_alarm: SMB_STS =3D 0xc0
>=20
>  =C2=A0 0.4509=C2=A0 alarm work: alarm address =3D 0x14
>=20
>  =C2=A0 2.4919=C2=A0 acpi_smbus_read, address 0x09, command 0x13 (callba=
ck)
>=20
>  =C2=A0 2.4965=C2=A0 smbus_alarm: SMB_STS =3D 0xc0
>=20
>  =C2=A0 ...
>=20
>=20
> So the callback feeds itself: it reads the charger status, that read
>=20
> raises a manager alarm, and the alarm triggers the next callback. The
>=20
> 2 second gap is only there because of the rate limit in patch 2. With
>=20
> patch 1 alone I measured about 4600 GPEs/s.
>=20
>=20
> Since the manager is ignored on Apple machines anyway, it may be better
>=20
> to also ignore alarms from the manager address there, instead of the
>=20
> rate limit. I have not tested that yet. I would first check that
>=20
> plugging in the charger is not reported through the same address. Would
>=20
> you prefer that approach for v2?
>=20
>=20
> Patch 1 is still needed in my opinion. With the unpatched 7.0 driver I
>=20
> saw 29 kec_query workers blocked in smbus_alarm() on hc->lock, while
>=20
> acpi_smbus_transaction() holds that lock and waits for a completion that
>=20
> arrives through the same workqueue.
>=20
>=20
> As with the patches, an AI assistant (Claude) helped me with the
>=20
> analysis and with this mail.
>=20
>=20
> Thanks,
>=20
> Michael
>=20

Actually i think that ignoring the SBS manager address will not help,=20
because it seems to me that the embedded controller somehow refuses to=20
clear the ALARM status flag in the SBS_STS register. This means that=20
once we receive a single SMBus alarm, the status bit will remain set,=20
causing the driver to think that a new SMBus alarm has been received=20
every time the alarm callback is executed.

Said callback is also executed when a SMBus transaction completes, so
each SMBus transaction will get confused by the stuck ALARM status bit.

I checked the ACPI spec and found something interesting:

"OSPM must ensure that the ALARM bit is cleared after it has been=20
serviced by writing '00' to the SMB_STS register."

Currently the sbshc driver violates this requirement by only clearing
the ALARM bit inside SBS_STS instead of clearing all bits. Maybe the
embedded controller ignores all writes to SMB_STS unless the new value=20
is 0x00?

Please check if replacing smb_hc_write(hc, ACPI_SMB_STATUS, status.raw)
with smb_hc_write(hc, ACPI_SMB_STATUS, 0x00) inside smbus_alarm() fixes
the issue.

Thanks,
Armin Wolf
