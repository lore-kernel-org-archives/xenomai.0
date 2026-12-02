Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.128.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227659;
	b=PdO2biGkP+WZ0ycahHsTLyrHZtsbqfLVRptO0wWQiCgfaPxqpRNSqGWCu0kyFH52NRdW
	 nqxD8gn4reMNtvoMCboTWJOCrQyKDfTbSQr26GSfUMflHu3XTg6ifMf1XP7PIxj7ILQU/
	 D0CAq9bYvxZ0swceEipnsXE9HXSJ6Fxy8MGfImYHxVzOg6yukNTYYhtXMXYNQbUO2Hhu6
	 i3Yttxk4H7tzzPRFPZnEm1qMtDyKpgiLLsnG7hAuPXDqGl9X1viGnzGZmw+zqJXzzFAJ2
	 lx48NiCBOh8qfTQR93kzEJjG2FQ//v14JsL5cxrCom9BA4B8YaMIHzVMUbdocS8r/xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227659;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:Message-ID:X-YMail-OSG:
	 X-Sonic-MF:X-Sonic-ID:Received:Received:Date:Subject:From:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=85ZaZf9+BBClvk71D8F3AcP3Ek+LIOd5UyVr4yRlA74=;
	b=W273a8c6fbAawb1R1W2sPU1zRF+rGX591pEAxQmLdyp6Tubug8otWR9KUmr8VUTQ66MT
	 sOCg7Lj3pISo2Iysw9cjD7W2w71qUJa/5FHGMLA2Yd6cxQTzephwU8EMniTfx8i9lmeIY
	 YGZNRS2Y32FaMMaQ4wkjAt9b6Znku4bHioE3lYuCOTytX62iOKJ5FejudLGgcCdMAOdp3
	 OrKsf2boBANitiBqOyW2ur2lTLdbMntIYYedE6PVgm0ef5xSZirAxE8lYLzY3p25VgIRg
	 tWv4BlzVsxLcRLKK6V7aYzcF2T+uekfAEL1df2v/ZsmqgyjzQ3/eDeteA0CypprgPEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aim.com;
	spf=pass smtp.mailfrom=aim.com;
	dkim=pass header.d=aim.com header.i=@aim.com header.a=rsa-sha256 header.s=a2048 header.b=duMsFISz;
	arc=none smtp.remote-ip=74.6.128.83
Received: from sonic312-21.consmr.mail.bf2.yahoo.com (sonic312-21.consmr.mail.bf2.yahoo.com [74.6.128.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885F6606A31A
	for <xenomai@lists.linux.dev>; Wed,  2 Dec 2026 16:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 885F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=aim.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aim.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aim.com header.i=@aim.com header.a=rsa-sha256 header.s=a2048 header.b=duMsFISz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aim.com; s=a2048; t=1796227657; bh=85ZaZf9+BBClvk71D8F3AcP3Ek+LIOd5UyVr4yRlA74=; h=Date:Subject:From:To:Content-Type:From:Subject:Reply-To:Content-Type; b=duMsFISzFneb56gKbKIWX3HsLs7jLFO+HJU635x3vh73/pIlUHbOvFcJ+PPiPNxcGZEVtE/QLSjPCRN59N5aTqvTO9NFXys+Er7zy5mf9+b3WQ6hhTxx1DK/88Ds5GFcvf34znu0uQMLdYuJuoidslVZmh/xFTcbv1P6kBnKyq+nGK0onqEPLVSTLYUyRG4L8AKlectLHvctkl7IpZTEMAOeklNvNstLGGrfAK12FHTiYqsUP5tIL+2erXXlROGs6zN9m/v0dcf6b73O/BCWCzmb8chkQ85RQ7P7jcKYnBk5VEGM90N6Yj9Qh5ryvfh6qqe3a+gzUR0K8fQ1oOh17Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796227657; bh=4roYmMpyFtC9lPSycOQQrJGYaB/136hUlRZpg5pyniv=; h=X-Sonic-MF:Date:Subject:From:To:From:Subject; b=gWFfFnQmrMfT6dsYaxegu5f22oy8Qs83BssYKHDyEuHPzCzzEZis/r/n214QIbk73A2X8zQQQQM05llBel6GPHeJTU6Eo12J8a193IS0bkQmeXbcZRhkJT/ILaIIDjXlSseG8B2p13IkVYSRpeuYc5WuSEpO2wknpz19YiQ8CNYZzqEYNMYwxpXVfO3acDEQ5P05+GYcYcwiH5Q/1qIuXSAPWNQS145p87/GnURov2Uk/0f8RZeYU9ME57+wiboM6tlOYdzEQwcmECaSaIBkGgF02SMbE65tlNj7MYKCby7zvtZADUAXckzGCyKSBV6dTjaFFZSS3kQ52df/MhoYBQ==
Message-ID: <1142265850.362231.1796227657252@aim.com>
X-YMail-OSG: 1gezodgVM1mE6K3P_d28gcA_7PUSNHTRcbnLtjLxN3Bv0M8yIxUCAuqrGS6p3Od
 lCoA8pOVoy3BdTJs8tPQPBF.CSuPMKqpgzPu6AB6rBn1nbwZAHKl61TpLk2PDhFBH0kEwl_PMZg3
 0nsXA6GupyOOW29fRs7G5iwZ9ovhz2C_PPuFDXdnME7iKZPkzHbE.iRAaFP6iKUUM1.ERXFC0e5D
 dOfDYXg8NlxXa.Ouv6NLxzQ1IPRoS10Edo2JrbyYKFo4MO.AXU5qPpgyY0Sp6.sgJWPVNW2YaYGa
 2S4LyaA0B0JF1_j7U0zm_zu2shri6FyezcRb7dekVyk.d1hCVf97vpNwrZ7JwWFjuBtoARWA1vEa
 wW1vJR4d7Uc.9rVqdDvWNnhVl8tQrI5gf3ogGR97pgCsUzExJhXtqEwx0PxrdqqKg_5scFbl0eGo
 aya28fc_kGMIdtsziKHqjNcyF7kUFB2mp3ilWdbGc_l9tsq0rK_d2uJg7TkAeJSY0t6f4P_wOq7B
 m.Xi_qN1bCqJRFhHPEDpav1h4C0BtPwX6VYGA4BJDjeAYR_N_9qRt7Td__vCoPdWlc4NEwXPx5_m
 SxpvKL8yf24nIWKKKQ_BJ_M_Km_Z9drlQaSUttZ9WTKmcSncVh9a1Ym_m.6Wqw54QBHmghqqs6bc
 TQt68ezjEvOZwGvDXK2ZjWzE1Ztafw7UOyXl6DEkyoOSswjYMv.ISB_EqwZ2bH6gyDIoIY3pGFpH
 XvFxaGiBR8ex3TAkCumhDUZJSMRUJfUwzB6P3GxuJvB4RqaRFCRaz4DiegKHxKI5Xw9Ue18NjpeY
 W5lgqZUElM7XFP0WWSmLCerte6UB7oXQAN_bd9U0G54aJscRJ21Vp54DS3FB1noQoNhM9s3AwS0m
 IoMJcDaRPK6e2PUvCYZe4CNNtBxwobgB9FvzvpdPxlJe__h0c1lspnB2xYu26dZ2uT5NKaV7CU65
 IDyTMQ0jSwtLhprIefkPat9OvUgeInExanzjbJVXB94MnM45cKjbvrvQKj7aPwcdGtHjoV2Xoiok
 2k2MfWjVo6KsnMcpRoGLhD8A8.StQu1XQVoSmOiDdaZA7e8P9i7TiP9z7yjjMBB2eTmAkIUS.dnP
 6i0BpPmbJY3GC2k5iTI5kBprFQFuBxYn8Zeic2kfR41OCh9MkMdxFSxwJHnmbsgb.qYx9zGymrj.
 GB5b6oha8av0M_L.eRbeYkTjIsxk9aAfrBm2MjuV5m9Q1pcoLXjSXhi8TGYgHar0f.1hyJMj57cX
 2axe7UgCofv59YLxfWOtju7AKl56mFCC4ifyzen3E7L2bar6WvVE_xkUcgj6QO.jZVAnUno9NE9G
 StQF529xhEUg6jw54dTiCkFhzYFtdYMXgtWBZZGpIhoGJdQW3Ksvh.aA5.ZL0SSW8eRukI_LU3i3
 Vgj9Lt71kL3pgwKlWJcDR5VHoRGSTdv9MJwxqThzC416in8BA8oag4yAgZXwYN.uFIQaGk6i6ehT
 PMGqKNoE0hp2cngoMSQ6iz6YzqY6TrsgY7XgOKkdJK5F2Mw7zAq0OMQvuVrdPwTRPnHQcT.xupuM
 jW8s8suYpcaysy4U7QyWAxFIr9KKCaOFktGPSIt9wpiybrmnQXzdMqGGTX55HHpvESZ8co7BrgtZ
 cxKdBwMsmiEXcXcdxfay_iLq3E2RSYik23MmIN2VSoDx0rJ8nZoYMk09r_GeJksFr_l7JdL1Au34
 mM_qWMnIgppVKiIefxAzb.XEmvFZ2385V_JoZ7LANwrUx85_5G_wHTLL3A.CGQJ38.ac4iLH5VTY
 4iMOnnOETp5tqHY80tUGxh7ThmTzRajNUeKfMj.LFZ1iUchmLrtxH5XwiRkt.kFCgAEAbwmMge._
 fq94R_L_Bz1GajCD54VjSEX.hVivEzifUA5bgUY1ZukYinXXJPYLGFNA.MiXXezJHq_NgxahyoU3
 9ggi0WCmv4yioLwGX3s.Ww2c7F2moiV8vgePC6E7pvNXrNkjj19wm600Ju8ETxPZZxft7Bir3Vru
 03cjGdV54Hwfv3wb.32fkVcoUdDenehNSPpgClHZcbYLp5j0J5XMQhSDoHgUx1bOQcT5kUlxCBKu
 6KaOkIxGn0optF9YneZsr5GDZDNWNUSMXhmQts2p.qZ6etdLwjU9V0YTABkuSqT3qVrfCww.kS58
 iV8m27W5.s9sHOw6kJPnVN_8hIw.0bARg4.wN57AQggPF54opIvq3RBwvY.TNgTFXZywr7jDxIHh
 _9KDFiTcIXE7VxNnJioN4B2_bnGqd070t4xQ2Pc0lVNNMdt2z4dRZbFkEzYBzQ1CTPw9ijkDZYdG
 2uDUOrgmVP3k3Zg--
X-Sonic-MF: <mazenarakji@aim.com>
X-Sonic-ID: 34c5728e-dfb6-40d4-81fb-3728fc93cdec
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.bf2.yahoo.com with HTTP; Wed, 2 Dec 2026 16:07:37 +0000
Received: by hermes--production-gq1-7c58b65db6-fwb6x (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID e8d9b75b58ddef0c863b0d351632ff61;
          Wed, 02 Dec 2026 16:07:33 +0000 (UTC)
Date: Wed, 02 Dec 2026 08:07:10 -0800
Subject: Patent Infringement Notice
From: Mazen Arakji <mazenarakji@aim.com>
To: info@digitalresearch.biz, dev@nuttx.apache.org, support.us@keil.com,
 questions@rowebots.com, evidence@pec.it, xenomai@lists.linux.dev,
 pr@nxp.com, shark-announce@gandalf.sssup.it, info@px5rtos.com,
 info@intervalzero.com, mail@miray.de, roberto.bucher@supsi.ch,
 tradecompliance@arm.com, niisi@niisi.msk.ru, contact@siemens.com,
 lorenzo.dozio@polimi.it, infoibm@us.ibm.com, info@weston-embedded.com,
 dz@dz.ru, office@tron.org, contact@phoenix-rtos.com,
 kingstarsales@kingstar.com, info@highintegritysystems.com,
 devel@lists.zephyrproject.org, inquiries@windriver.com,
 info@blackberry.com, ecos-maintainers@ecos.sourceware.org,
 info@altreonic.com, info@sysgo.com, alalias@avaya.com, info@ghs.com,
 info@microware.com, info@enea.com, inside@lynx.com,
 csiroenquiries@csiro.au, admin@evidence.eu.com, dev@mynewt.apache.org,
 info@tenasys.com, canoncustomersupport@cusa.canon.com, info@freertos.org,
 nokia.iar@nokia.com, press@juniper.net, support.intl@keil.com
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: base64
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol

RG8gbm90LCBpbiB0aGUgVW5pdGVkIFN0YXRlcywgYmVuZWZpdCBmcm9tIGFuIFJUT1MgdGhhdCBk
b2VzIG5vdCBwcm9jZWVkIHRvIGRpc2FibGUgaW50ZXJydXB0cyBpbiBvcmRlciB0byBpbnNlcnQg
YSB0YXNrIGludG8gYSBjb2xsZWN0aW9uIG9mIHRhc2tzLgoKCklmIHlvdSBkbywgeW91IHdpbGwg
b3dlIG1lIG1vbmV5Lg==

