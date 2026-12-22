Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959655;
	b=MM1gz62An6R2+L9eUMr6XHAmtpCCQcM1kko22OXlJAZLZDan2piRxd6BoNCz95wNGPx4
	 q1pchQVi+UiKoFQNPbEQb1ysoHXhGYK45OqBKSv3HzLVhywL2QHEH/qtXe//6WIBrl8J2
	 XbdWKH+bDGTInH9jQ247jijJCE476YLSPPC0DkKFqlIcP1kPDbzHlRahSQxhRkucIEZ0X
	 VsXQkW/QoOV2OAKd6AlsLqDudmfh//6sy2+uXKJMsKiHFtIZfsfpXkszplbU5eA6BC0u1
	 wy7TPilvGWdnnqdN43+Fr/skAzriQAw5su+ndKf2x1ObsHItRMcdH8WijxJRzvyhmNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959655;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=K4EH1XKO3XCQN3s6Bj3wxUHzOZ1K/Jmdqtb+E28eACc=;
	b=HHUGCDjcyEy5yd3aW8GWCuX948yR2koKgu+XQA58wbKz+e5p395cDM4odavm3Q8Px2BH
	 OxXXNOJ5qwQmL8jbe4SymStatxxIJbqJbhOnmWfCNlXphBu6td2fqsLsJ8qGGcUgyRTjb
	 5aZ4EVWHReVHx7L0Efq/HodFsqh5pTakYTih1tcNXTfL69XEKV6BUR7a1UDiwUv2bknR0
	 tfY3PcFupD73NZ/IBmrnHBjqYMeF9LkniVOzpI4EXUZiHHqTpuI6UcLVbl3CvYs+X50SR
	 RwWBRi4IOUGXTmI79mnsRmO7GodRKnv9Z5/ndVb1p/yLfNkWNJsiP0UypnKmPwtd7+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="GTwS/WpU";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7848606A31A
	for <xenomai@lists.linux.dev>; Tue, 22 Dec 2026 17:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7848606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GTwS/WpU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=K4
	EH1XKO3XCQN3s6Bj3wxUHzOZ1K/Jmdqtb+E28eACc=; b=GTwS/WpUvoUgZDQBtO
	5+1ByQlHvnf2KzYuix/PdoarnUHapYghPhhUtBk4saKav+ffHkhFKr/E/4AhCUNP
	8forcaFVF88y03x/DNo+QroBqVRnAtZILPn62+DMPiHJxqmaLZNgldB/RpD+6r3d
	LI4etamwtV4TTY4LZdJE9t8c8=
Received: from debian.cnc (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wBXzqHYrypr77ohQQ--.51852S4;
	Wed, 23 Dec 2026 01:14:09 +0800 (CST)
From: Guangfeng Wang <guang_feng_wang@163.com>
To: jan.kiszka@siemens.com
Cc: xenomai@lists.linux.dev,
	Guangfeng Wang <guang_feng_wang@163.com>
Subject: [PATCH 2/3] rtnet: Replace current_text_addr() with _THIS_IP_
Date: Wed, 23 Dec 2026 01:13:53 +0800
Message-ID: <20261222171354.45252-3-guang_feng_wang@163.com>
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
X-CM-TRANSID:_____wBXzqHYrypr77ohQQ--.51852S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw13Zr1kZw4UXryrtryDAwb_yoW8CF47pF
	1DCa47A39rtF45ta48uw48ury5Ja98Gry3KFZ5t3sYvwsxtFyUXr4DWFy2gr10kFWS9F1I
	kr4jqF4Y9a15Ca7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUjhFcUUUUU=
X-CM-SenderInfo: xjxd0wxbih0wxbzd0wi6rwjhhfrp/xtbC3QGJA2sqr+HViQAA3F

Linux commit de0d22e50cd3 ("treewide: remove current_text_addr")
removed current_text_addr() in favor of _THIS_IP_.

Replace the remaining RTnet callers and cast _THIS_IP_ to
void * to match the parameter type of the panic functions.

Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
---
 kernel/drivers/net/stack/include/rtskb.h         | 4 ++--
 kernel/drivers/net/stack/rtmac/tdma/tdma_proto.c | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/drivers/net/stack/include/rtskb.h b/kernel/drivers/net/stack/include/rtskb.h
index 66c437277..174c6b653 100644
--- a/kernel/drivers/net/stack/include/rtskb.h
+++ b/kernel/drivers/net/stack/include/rtskb.h
@@ -666,7 +666,7 @@ static inline unsigned char *__rtskb_put(struct rtskb *skb, unsigned int len)
                                                                                \
 		RTNET_ASSERT(__rtskb->tail <= __rtskb->buf_end,                \
 			     rtskb_over_panic(__rtskb, __len,                  \
-					      current_text_addr()););          \
+					      (void *)_THIS_IP_););          \
                                                                                \
 		tmp;                                                           \
 	})
@@ -688,7 +688,7 @@ static inline unsigned char *__rtskb_push(struct rtskb *skb, unsigned int len)
                                                                                \
 		RTNET_ASSERT(__rtskb->data >= __rtskb->buf_start,              \
 			     rtskb_under_panic(__rtskb, __len,                 \
-					       current_text_addr()););         \
+					       (void *)_THIS_IP_););         \
                                                                                \
 		__rtskb->data;                                                 \
 	})
diff --git a/kernel/drivers/net/stack/rtmac/tdma/tdma_proto.c b/kernel/drivers/net/stack/rtmac/tdma/tdma_proto.c
index 408f92e3a..71c40af92 100644
--- a/kernel/drivers/net/stack/rtmac/tdma/tdma_proto.c
+++ b/kernel/drivers/net/stack/rtmac/tdma/tdma_proto.c
@@ -298,7 +298,7 @@ int tdma_packet_rx(struct rtskb *rtskb)
 				     reply_rtskb->buf_end,
 			     rtskb_over_panic(reply_rtskb,
 					      sizeof(struct tdma_reply_cal),
-					      current_text_addr()););
+					      (void *)_THIS_IP_););
 
 		rpl_cal_job->head.id = XMIT_RPL_CAL;
 		rpl_cal_job->head.ref_count = 0;
-- 
2.47.3

