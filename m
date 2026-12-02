Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219902;
	b=j94ppGgEoA4CHueYr6ZFii8Xgrmu+dWhcIBYh3rVhXOKO1f9RTdWzzyzn7bDkQ2KIKHU
	 zIt808pV/sx8LHlAiqnSkJ8Sfma1fZ1CETgB2INTcRcgdKKRp65Nya92dfg6S9Cc83Xg6
	 YfG3wlihtat72VCckXouKgThV0HspMCTRH8EazTr5ngCRH7yg4OWM/YnfRNg9aPiwfpIC
	 QGm7wW0aA3EoYfZyH60rv7M1Ppncgz4GowHMTjCZ6ara5rIiCgrFQV//4UlrVSRlzBh6f
	 7v6ofyOnOFMMxYXdfln2je2C2O+clPT2SO0VF1fSIfBeP6G1mnfjL1HgCbziQktSyzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219902;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=IhXTopWsJtNU/gNoemMhNNDFpy4zRR4QT4juqbxifac=;
	b=ezPz9T36DrNdPv7133LY4AFKSh3ffdqglC1pQPOaVlTgsZfwqJoYsvi/60ihvrof9EPX
	 hnutqM063H62bSAQ3CzUgvRlggmdPicrtxSzmDIq99iNsMb4wMl7eXkbM0gqiz9hpfYN1
	 xeUo65QcF4hLC9VQy46N7uM09TjGGnqjO0gd+RDx+soUNGZizkwA/b25pdQ43Mit/adon
	 hIHYrXw/VUJ+oL53Dnp9GNz8EQSj6D1LWxtzpTqUV3ugyaU55GWN9vbRIMYsBy5QCkIOu
	 9hbQX5hEV/0krb8728nKJA3XFVRwCD0k3GNReBTyKZTM2RXZgkew3yYeiVvZYyB44zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UehFGKx5;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875E6606A325
	for <xenomai@lists.linux.dev>; Wed,  2 Dec 2026 13:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 875E6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UehFGKx5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ih
	XTopWsJtNU/gNoemMhNNDFpy4zRR4QT4juqbxifac=; b=UehFGKx5s1zCdgjmo+
	NYmdWFpbmeAdBFa0I4AqLn7w8CTEnySpKX9OftsiCKQFywrIsucTl8oKGanVTppq
	uMGccDZD61x1K50nmRqGDvj2iVG4VBMPx2HoqTGUSLSFDOAwPQWDMMK8Qhi7O9ze
	jS9ffoYEp/rllXwHgRRSUnEJs=
Received: from debian.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3_yjiIxBrwOytLw--.63731S2;
	Wed, 02 Dec 2026 21:58:12 +0800 (CST)
From: Guangfeng Wang <guang_feng_wang@163.com>
To: rpm@xenomai.org,
	jan.kiszka@siemens.com
Cc: xenomai@lists.linux.dev
Subject: [PATCH] rtnet: Fix getting IFF_RUNNING in SIOCGIFFLAGS
Date: Wed,  2 Dec 2026 21:57:53 +0800
Message-ID: <20261202135753.4223-1-guang_feng_wang@163.com>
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
X-CM-TRANSID:_____wD3_yjiIxBrwOytLw--.63731S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtF1UJFy5JrW3GF4DXF1rtFb_yoWDuwb_uw
	40vF15Xw10kF1qkFW5Ca1IgrW3t3WjqFs2vwnrtFWrX3yxXFy3tw4kuryfX3srGrZrAFn7
	Cr1rtwn3A34SqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRRf-P5UUUUU==
X-CM-SenderInfo: xjxd0wxbih0wxbzd0wi6rwjhhfrp/xtbC+RXkXmsQI-U7LAAA3s

SIOCGIFFLAGS checks IFF_UP in the user's ifr_flags
instead of the device flags. As a result, the reported
IFF_RUNNING state depends on the input flags.

Use the local flags variable initialized from rtdev->flags
to determine whether the interface is up.

Fixes: 7db2935bff29 ("net/socket: ioctl: remove direct references to user memory")
Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
---
 kernel/drivers/net/stack/socket.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/drivers/net/stack/socket.c b/kernel/drivers/net/stack/socket.c
index f030663be..7deedc964 100644
--- a/kernel/drivers/net/stack/socket.c
+++ b/kernel/drivers/net/stack/socket.c
@@ -298,7 +298,7 @@ int rt_socket_if_ioctl(struct rtdm_fd *fd, int request, void __user *arg)
 
 	case SIOCGIFFLAGS:
 		flags = rtdev->flags;
-		if ((ifr->ifr_flags & IFF_UP) &&
+		if ((flags & IFF_UP) &&
 		    (rtdev->link_state &
 		     (RTNET_LINK_STATE_PRESENT | RTNET_LINK_STATE_NOCARRIER)) ==
 			    RTNET_LINK_STATE_PRESENT)
-- 
2.47.3

