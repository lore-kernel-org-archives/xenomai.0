Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959652;
	b=UOuXqblLh++WxhIWonjRVymbI1Wqhv6uDatQFXFpjhAGfgpZ7+oL0+sPepOs4rANt/Qd
	 /banenKQIvv0G3H2V69gOULJ1G3TtvBg3pf2wAjl7ZwYr+4hROzj6G3zrH/isZ1Zp8cOD
	 /OU/wOHnybpzGWej8wA4vQZS7kYrTF3NOMB6fHaJ4hTIFmVWjSmOdm0YngZYIskPo834Z
	 XtdXJzg2dDuAsdUcehIMvSgqZbWhPajaElTBmGjNO1/W8pE+1jM6va6J34GPKntO/edgc
	 3/NIBvqc8qbxl4gEBqMCSRKsfzfbwEqejTAwStkXWOLgvS4zdcCfFjb0h40a2NOmiWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959652;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=q4gz2NTIF4A6t+PA2/cj9/o21RKcu6r6HCTrV2c+3J0=;
	b=QqwoVU1G9QSXYJMnq9FTf1LlqpnRHvh/i/qI9qLzPM68ScCJoBWpoNsbHTeJs102+3RP
	 9bY/Fpgy8xY+Ah7mq2zPhY7hp+NGcxntGDdT1B9tZyPpLNLu+WxEYnxPE2L0JMrLjPDRZ
	 Ik+xwZ0+/L4zyfXZOF6OlKdcUHUcF1eHEfi+LZzdH3tF6B3GUTvOewvx3F3xw4v9I9DCi
	 VTc+Vg5zuha81qR8TxO3Azx61pwl2T8lSPYbGlwc9Rwpg/BN3w8hER6kWgRWjWOuZlRGX
	 fIjMUqu/7/1vGHOjU+OF0pkAA0LecJCWTT0sLA6m7ywkJ99auW9dz8m6766TrnZQ/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BVzAJz9t;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C6E606A683
	for <xenomai@lists.linux.dev>; Tue, 22 Dec 2026 17:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C6E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BVzAJz9t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=q4
	gz2NTIF4A6t+PA2/cj9/o21RKcu6r6HCTrV2c+3J0=; b=BVzAJz9tBk8qBT+dIq
	3XElvbeT/I4RtzYVETPqUrwxyos+Z3+m10AKPpZ6o0qe8TSYZC4sqbLBvOVioomU
	bIOZhMXgCwlVtO8CgDPSRAyYG/nmN11/iCvSiICYhiLxhB+Jo539CpE7+g0lij/O
	F2IVk3c0P6hh8OVdUZCxfucVM=
Received: from debian.cnc (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wBXzqHYrypr77ohQQ--.51852S3;
	Wed, 23 Dec 2026 01:14:06 +0800 (CST)
From: Guangfeng Wang <guang_feng_wang@163.com>
To: jan.kiszka@siemens.com
Cc: xenomai@lists.linux.dev,
	Guangfeng Wang <guang_feng_wang@163.com>
Subject: [PATCH 1/3] rtnet: Fix reference count assertion in rt_unregister_rtnetdev()
Date: Wed, 23 Dec 2026 01:13:52 +0800
Message-ID: <20261222171354.45252-2-guang_feng_wang@163.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222171354.45252-1-guang_feng_wang@163.com>
References: <20261222171354.45252-1-guang_feng_wang@163.com>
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
X-CM-TRANSID:_____wBXzqHYrypr77ohQQ--.51852S3
X-Coremail-Antispam: 1Uf129KBjvdXoWrur1xZrWUXw1UAryxAF47Jwb_yoWkJrX_Wr
	yxZa47Ww1FkF4qkw1UCFWavrW5t3yIqrWxAr9FqFZaqFy7Gr9Yqr4DZryDJFyDWFW7ursx
	GFnYgr93C34S9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sREGNt3UUUUU==
X-CM-SenderInfo: xjxd0wxbih0wxbzd0wi6rwjhhfrp/xtbC+R+IAmsqr9+zvgAA3Q

The assertion in rt_unregister_rtnetdev() passes
the result of a pointer comparison to atomic_read()
instead of the address of the counter.

Fix the misplaced parenthesis and add the missing
semicolon after BUG().

Fixes: 723087689a11 ("rtnet: rtskb_pool changes (2)")
Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
---
 kernel/drivers/net/stack/rtdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/drivers/net/stack/rtdev.c b/kernel/drivers/net/stack/rtdev.c
index cc112acf6..39cffb70c 100644
--- a/kernel/drivers/net/stack/rtdev.c
+++ b/kernel/drivers/net/stack/rtdev.c
@@ -631,7 +631,7 @@ int rt_unregister_rtnetdev(struct rtnet_device *rtdev)
 	mutex_lock(&rtnet_devices_nrt_lock);
 	rtdm_lock_get_irqsave(&rtnet_devices_rt_lock, context);
 
-	RTNET_ASSERT(atomic_read(&rtdev->refcount == 0), BUG());
+	RTNET_ASSERT(atomic_read(&rtdev->refcount) == 0, BUG(););
 	rtnet_devices[rtdev->ifindex - 1] = NULL;
 	if (rtdev->flags & IFF_LOOPBACK)
 		loopback_device = NULL;
-- 
2.47.3

