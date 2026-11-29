Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957418;
	b=yAxH3J/vaeFGjstpzuXDX9cnKZ+2UBLPoaiSVrHqZFAhaMfeNMbWG1lKkpK5nwMZ8UVZ
	 KaJ2CoOPPDKUutdSvbdE2cSQ6zaAPH2ldmDsAGcWZuqXMBu4V27S1TgPtfoa7dMZlqQ52
	 Qps+bK9aXLYzC7tUJ/4mD9WijYO4bxk8M1/hn8zk21Vag43fAW6Ve2JGKId7xi1HNenek
	 jCVXT50WDxUL8qSLbUSUfxXewazuf7TykBun2dfGreIG4Nhvw2BMSYaxynvq3tjRm1W4d
	 2sfrSMgq9WybREhEfwl5A4UoAWAitFxc6hW2dLSj+T20gafvD8mvfLhKtXCDtgTU53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:From:To:Cc:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=cpdWGOsjZ8RpT8UMC6e0EwIv4scgYyRRe8WRQ5CDnGw=;
	b=ARRNwoNKwt7GJC4zWXwLiQ3U4ZU8LhL1/H/10WpQsnpUfP7clkSUifgA0kMDg5ZU2AsJ
	 0yC1VAbMwJ7HHT9mgLV+d6SlNOvfa6gbXgsc4lKlJXLd22UNTsMuTawouXiQTIR9PBhRi
	 vU2yDkEtBZ8/vGU5OZp/DDnBH7mctbUwgxzdoX+stSiLiPSquSuZAXtf9U0pDDyJM76WW
	 JIAT5UbujSt/z8in+6GIr7gua23t2SucVtciDFXdxKO/fERDAd5ieH1TaFteS5lkkwDtf
	 udz9j/br76vTxj+KPDVIMLuAw9CqAFwZ+lEtGJcFH5XJrBzV+FQR+iQQS/4ZbD8zadg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBWsovlb;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8106F606A31C
	for <xenomai@lists.linux.dev>; Sun, 29 Nov 2026 13:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8106F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBWsovlb
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so90188445e9.2
        for <xenomai@lists.linux.dev>; Sun, 29 Nov 2026 05:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957417; x=1796562217; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cpdWGOsjZ8RpT8UMC6e0EwIv4scgYyRRe8WRQ5CDnGw=;
        b=rBWsovlbzGp5Wz2FQXPwIfL/chmEQQ2hmgHBfhsVPO+xzaJiI8twTd2KqRwEd1QGWa
         /m6K7Xbt/+JMSrhYlZQnaOk6qLMbwTcHD9vvWHMNv4h4e/67q8XCx5G2jWCPNTA1PN5G
         NelPg2HveGX85a0yujZntyFZPh4bGBYIsn/VMRMu/DF3qOS32znkXXniqAkyrzWFnA2/
         uBP2oZNaB6F+L9MkHFl66c3TX6nRbVBTAg24d+1u9VPYcaaVEAQyjUMIf2+o86JPgEIW
         o96xY3h4pC05AWU3xXpL3kwmCvLGPCUQ5jkg83w677pudj9FnRC6V9xQl5or209OsVcC
         GdeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957417; x=1796562217;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cpdWGOsjZ8RpT8UMC6e0EwIv4scgYyRRe8WRQ5CDnGw=;
        b=WDU683kCW8s7n04iNTu1oqJNU1UTl6N2iFGVYhrWVNsuxZVMzERAgWaICwdULR5Fh1
         H/VmxMqY4+poW8suEnGUjlIiWf6kK7BBXTfveCXSe0OOB8Lh+KCMCtentGl9JdfV4HGu
         vXa57wT+QuGI2rHId+oPyvTTE1JdVhrZEd6EFnoqv8fYskW1Uzd7gyrK1stYQNmmNSWM
         GkT31x/8icUagK/YwD4rm1g7VbzPON0HXegoNT7yLfUAsz4AwCR8yJHcBFeFtza3VyK7
         Zev+myPFTrZTqGDLwCPS07EjKjOFcZe8KQsftEKYLWGs2r2EoHDN1airYuqwzS+jyl8t
         erYA==
X-Gm-Message-State: APuU4Z+bEOGVSVyVBkvPcePuWIYe9uabUr10+hLhsBfe0yNdUgyph3OE
	8F4aII49BaaXiOAgsjXxG5e+T9DXbb+J+bk3g/EwmrDzMEpOORzrT7e9
X-Gm-Gg: AZFdTZe3etKh+iPCEUynO93lC0RgtAlecR9SvBfXPgfGRpxLihTD4ms7qI7P46hTR+G
	fjIu7MtA01Se1Axm7eg6hQCoOIo1piAdO920E+XFUsQzCk/8nMhxMx5/+goE+qfWC2cyuPfaHzz
	RE4JdAyhlTPkKPD5zyZr+xKUGxXjiqUPHJ5k5x2lNyydATzEDGPRQ18p3iWSv8W7yRoptFarEGO
	B6+q5sZ0h79hoHe9yqvnuquFxyeqj9VQ0bZb2AY/JGQiqyxlFBSZhN9PD9YNmpXr9POqPgjRnen
	1RRW9Z/vlmiK1BSMZ9adL1Cl5e/OButEV/VqlOCEU1wvD1wIpMR813KR63crWYPxVjf5wFk0qTb
	go3GNkmqIZkjK37pQUAhKxwDlD8t7osPCRsluRqL7/1b1tNR+Osrsem6kRyYRL2HVmUBifcFp8J
	JF5MzIG9K1ESeUCFwUpjiWZPdgH8W8TVgjWfRASQslS3/K6CF8O/3ofTkROJGC2GPuc3lKD7m7D
	a2kGZw6Y1NMq+Fts5DU2e+gbDTfjlKHOaUUHYaLK/iKxIxOz36aSQHPYElqvZpUdqOn2j3xR3bI
	hmCwrwOh6m9/L99x6hkFlBhTsuniGukqOt8m3OkSZlk0+RWB2LyVjckw1w==
X-Received: by 2002:a05:600c:a08e:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bb887e0682mr621640435e9.4.1795957416653;
        Sun, 29 Nov 2026 05:03:36 -0800 (PST)
Received: from [192.168.1.3] ([213.55.168.64])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442995sm900371725e9.2.2026.11.29.05.03.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 05:03:36 -0800 (PST)
Message-ID: <1b7846c1-bc1b-464c-b75c-4b6985618b2e@gmail.com>
Date: Sun, 29 Nov 2026 14:03:35 +0100
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: de-CH, en-US
From: Hannes Diethelm <hannes.diethelm@gmail.com>
To: Philippe Gerum <rpm@xenomai.org>
Cc: xenomai@lists.linux.dev
Subject: [EVL] Build failure on v6.12.y-cip-evl-rebase
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Philippe

The build fails with:

drivers/net/ethernet/intel/igb/igb_main.c:807:13: error: redefinition of ‘igb_destroy_oob_pool’
   807 | static void igb_destroy_oob_pool(struct igb_ring *rx_ring)
       |             ^~~~~~~~~~~~~~~~~~~~
drivers/net/ethernet/intel/igb/igb_main.c:799:13: note: previous definition of ‘igb_destroy_oob_pool’ with type ‘void(struct igb_ring *)’
   799 | static void igb_destroy_oob_pool(struct igb_ring *rx_ring)
       |             ^~~~~~~~~~~~~~~~~~~~
drivers/net/ethernet/intel/igb/igb_main.c:799:13: warning: ‘igb_destroy_oob_pool’ defined but not used [-Wunused-function]

It looks like the commit "igb: flush current oob pool on (re)configure" is partially applied twice: 5123147cdadd and c56f20697365

Reverting c56f20697365 fixes the issue.

Regards
Hannes
