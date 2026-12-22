Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959652;
	b=3BX4H5PzQ89zvlpbzWNy8xbObp12xye3bKvUI5CbcmwLlxychFo9P3qoVkbSqQki4gDY
	 BM2KDCWHeAn4UhTCMgJEs2U2Eg1GpF82c2mkqNR4iXv0B66G1LepstQ2f94Byw1ls2ie/
	 UupHVjyPzPkUFGPd2IrRLRlLTjtuOjNW/z8b0ge0muMsfsLdEx40PFycTWChO+DWB7YNH
	 scnV5dWu+mMXe1QAEya3yAjzoMlDKuWP9Q2z/oOGt+I24WBG6+wypdn+WTlJdWRhUo3dz
	 Xmu7nPdiZ90rd0Hbm0xg3pytsI2ZnDv90Sg8YS/x+Vn/VKDK7H3qvNmpm8slzbKz27g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959652;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VNMHMm9u7byXPhD8OlzXeDvQeMyUObAcHt9Ni0Xq/D0=;
	b=Uq88/7l31dk2M3rDKSPLb7QG1cw12FjoHJxGnOUbXTWrzVoWUrVqu4DlIw/gLJhhzOFu
	 tZhfAXQw6AkpjWC8yHFaSPgCvvkGOOCfRvS9tRnD3JbcpYNg4rvMU4KFm1vu8l5evYhpH
	 TSGCKC/3B59v/0rtzXCNtmxQiJsBlQH/u65GnFUs+DS9QVv/7NMePb9oBYpbHPONu0ozN
	 I/xMW38uOJhCe2jmu8ZNFTjbR4ON6OSdk6ZpyNcLxP/iqlFo9Kf3SUZJ1VjcE/e4D9Ziw
	 fekLwtig646Of9C431lLeMmlmPanF2dom531hXXwCEBvF1B9OBVMDbgfT4N4aza83SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EzosZO92;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9724606A68D
	for <xenomai@lists.linux.dev>; Tue, 22 Dec 2026 17:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9724606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EzosZO92
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=VN
	MHMm9u7byXPhD8OlzXeDvQeMyUObAcHt9Ni0Xq/D0=; b=EzosZO92WlgxewhHug
	ns1YNI2TvnMZ24FLTrHBR+Owhm6yERIJ1PZAl9KYvlG50qpFFibCmNpZFS93fsvk
	etYAaqVvRfgNZTJU5WAn5ZwqmZYzYNEqiBzy7M7mfoE+clWjnR8zA07IrerwK9rS
	mV5ae+4ydA40N75huAo2Hy5Rc=
Received: from debian.cnc (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wBXzqHYrypr77ohQQ--.51852S2;
	Wed, 23 Dec 2026 01:14:04 +0800 (CST)
From: Guangfeng Wang <guang_feng_wang@163.com>
To: jan.kiszka@siemens.com
Cc: xenomai@lists.linux.dev,
	Guangfeng Wang <guang_feng_wang@163.com>
Subject: [PATCH 0/3] rtnet: Restore internal bug checks
Date: Wed, 23 Dec 2026 01:13:51 +0800
Message-ID: <20261222171354.45252-1-guang_feng_wang@163.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBXzqHYrypr77ohQQ--.51852S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur18JFWkJFWfCrWxGFy5twb_yoW8Gr1UpF
	W8CayfZr4DJa15t3y8Jw48Za45XaykGrW5GF1Dt34Fvr1YyFy2yr1jgFyavr1IyryvqF1S
	qr1S9FnI93WDu3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUj388UUUUU=
X-CM-SenderInfo: xjxd0wxbih0wxbzd0wi6rwjhhfrp/xtbC3R2IAmsqr93VRAAA3o

The RTnet "Internal Bug Checks" option has been ineffective
due to a mismatch between the configuration symbol defined
in Kconfig and the one used in the RTnet stack.

Although the current CI configuration enables
XENO_DRIVERS_RTNET_CHECKED, the corresponding RTnet assertions
remain compiled out.

Correcting the configuration symbol exposes two existing
build issues: an invalid reference count assertion and
the use of the obsolete current_text_addr() helper.

The series fixes both build issues before restoring the
RTnet internal bug checks.

The RTnet stack was successfully built on x86-64 using a
Dovetail-patched Linux 6.12.90-cip24 kernel with
CONFIG_XENO_DRIVERS_RTNET_CHECKED enabled.

Guangfeng Wang (3):
  rtnet: Fix reference count assertion in rt_unregister_rtnetdev()
  rtnet: Replace current_text_addr() with _THIS_IP_
  rtnet: Fix configuration symbol mismatch for RTnet bug checks

 kernel/drivers/net/stack/include/rtnet_internal.h | 4 ++--
 kernel/drivers/net/stack/include/rtskb.h          | 8 ++++----
 kernel/drivers/net/stack/rtdev.c                  | 2 +-
 kernel/drivers/net/stack/rtmac/tdma/tdma_proto.c  | 2 +-
 kernel/drivers/net/stack/rtnet_module.c           | 2 +-
 kernel/drivers/net/stack/rtskb.c                  | 6 +++---
 6 files changed, 12 insertions(+), 12 deletions(-)

-- 
2.47.3

