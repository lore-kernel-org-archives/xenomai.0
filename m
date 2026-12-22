Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959662;
	b=LjI3aD489v0gO81iYLACC7cFWV7PsA5S5+ANsVhn024kJgVuzRnp6Yz3aLytEKu2I5hF
	 s78kKdAGi5NWrNv6PYeLzFBWVomJ13V/S2T7EN/3BK9K6AlJfq9acPE1AAXGU3laHM6U2
	 0jmTO1bStcnHBkXqsiJq3Lv7to/5wyfunVhdgNyBlKCn9efwVGQ3vG5yLe0f6HQIzMEkF
	 lgu9NKiRS4gp1mD8uxNUZNLlifb9arv+0qxHUT8xCW0WfQobY/miSwV5UH2DTrG8EwSfQ
	 XgOlthYlu4C7w9oTn3OMouzTcXywCDGZ4Dv1bQ8h2sjbd6Hcax/2TT8AtXHMfn4rAcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959662;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Li5qdHOEqrHp4uWp+9AqebE0zIrKRmoCiauGv9+2OaA=;
	b=RfM762qqNrEM9NB3BmLobFAmuJWyTP+hJ0m1+SGl6lKgTn9msCQ2HjnMUu/p5gs2SMdm
	 YdNR3J54RNKBX0SgAWBVmC0PdeE2ZOzCPfQLymzL8aYvC6LweOQM3HmgWgydeWbw3BYSc
	 cbPNkB+WNPi/LiEF2EEpd9TKw7zoTn8c5w30na08oFoJu5HLXARsbu213CjffePpsXLFF
	 byfCh2w4192Cw4Ua6U+W48hM2b6fgzy4mvHvyKJvFGwa6V4685iVLOCQcujbU7jpSNSFz
	 neq2oBVKZbF2LYw85UARc3lkS30lrFw2It1F4XtpBmJz+Q0zL3fCL1IhlYAoH1Z9MhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KQDBAoTT;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93472606A31A
	for <xenomai@lists.linux.dev>; Tue, 22 Dec 2026 17:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93472606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KQDBAoTT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Li
	5qdHOEqrHp4uWp+9AqebE0zIrKRmoCiauGv9+2OaA=; b=KQDBAoTT1mZTAz3EF4
	glWauZBtcxzIJbhYjGHdjonRYk644GI1snxShSFD+8HRm+CZouDlt8FC7tnPEMOr
	yfeB5eAA0WIaI2JEn15VXmpU3a3Qe+q4RB3wh17edpwhRPDk7cQRLCsoS4Hy+ipp
	N9BfNsvMifGH9bAxH/qF8xGFs=
Received: from debian.cnc (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wBXzqHYrypr77ohQQ--.51852S5;
	Wed, 23 Dec 2026 01:14:11 +0800 (CST)
From: Guangfeng Wang <guang_feng_wang@163.com>
To: jan.kiszka@siemens.com
Cc: xenomai@lists.linux.dev,
	Guangfeng Wang <guang_feng_wang@163.com>
Subject: [PATCH 3/3] rtnet: Fix configuration symbol mismatch for RTnet bug checks
Date: Wed, 23 Dec 2026 01:13:54 +0800
Message-ID: <20261222171354.45252-4-guang_feng_wang@163.com>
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
X-CM-TRANSID:_____wBXzqHYrypr77ohQQ--.51852S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFW3ZF1kAF15uF47XFWxtFb_yoWrAw1fpF
	4DCa43Zrs5JF4jq3y8Ga18uas5J34DG3sI9F90ya4rZa48tFy8Xr1DtF13XF1Igr48KF1I
	kF109r429an8u37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziAhL8UUUUU=
X-CM-SenderInfo: xjxd0wxbih0wxbzd0wi6rwjhhfrp/xtbC3QOJA2sqr+PVnQAA3R

Unlike other RTnet Kconfig options using the XENO_DRIVERS_NET
prefix, Internal Bug Checks was introduced as
XENO_DRIVERS_RTNET_CHECKED.

However, the RTnet stack still uses
CONFIG_XENO_DRIVERS_NET_CHECKED, leaving the checks disabled
even when the option is enabled.

Keep the existing Kconfig symbol for compatibility and
update the RTnet stack to use it consistently.

Fixes: b27d15bb77bd ("rtnet: add option to enable debug asserts")
Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
---
 kernel/drivers/net/stack/include/rtnet_internal.h | 4 ++--
 kernel/drivers/net/stack/include/rtskb.h          | 4 ++--
 kernel/drivers/net/stack/rtnet_module.c           | 2 +-
 kernel/drivers/net/stack/rtskb.c                  | 6 +++---
 4 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/kernel/drivers/net/stack/include/rtnet_internal.h b/kernel/drivers/net/stack/include/rtnet_internal.h
index 73f48c7a5..5e2ad9d5f 100644
--- a/kernel/drivers/net/stack/include/rtnet_internal.h
+++ b/kernel/drivers/net/stack/include/rtnet_internal.h
@@ -31,7 +31,7 @@
 #include <linux/mutex.h>
 #include <rtdm/driver.h>
 
-#ifdef CONFIG_XENO_DRIVERS_NET_CHECKED
+#ifdef CONFIG_XENO_DRIVERS_RTNET_CHECKED
 #define RTNET_ASSERT(expr, func)                                               \
 	if (!(expr)) {                                                         \
 		pr_err("Assertion failed! %s:%s:%d %s\n", __FILE__,            \
@@ -40,7 +40,7 @@
 	}
 #else
 #define RTNET_ASSERT(expr, func)
-#endif /* CONFIG_XENO_DRIVERS_NET_CHECKED */
+#endif /* CONFIG_XENO_DRIVERS_RTNET_CHECKED */
 
 /* some configurables */
 
diff --git a/kernel/drivers/net/stack/include/rtskb.h b/kernel/drivers/net/stack/include/rtskb.h
index 174c6b653..bbb38944f 100644
--- a/kernel/drivers/net/stack/include/rtskb.h
+++ b/kernel/drivers/net/stack/include/rtskb.h
@@ -207,7 +207,7 @@ struct rtskb {
 
 	unsigned char *buf_start;
 
-#ifdef CONFIG_XENO_DRIVERS_NET_CHECKED
+#ifdef CONFIG_XENO_DRIVERS_RTNET_CHECKED
 	unsigned char *buf_end;
 #endif
 
@@ -274,7 +274,7 @@ extern unsigned int rtskb_pools_max; /* maximum number of rtskb pools      */
 extern unsigned int rtskb_amount; /* current number of allocated rtskbs */
 extern unsigned int rtskb_amount_max; /* maximum number of allocated rtskbs */
 
-#ifdef CONFIG_XENO_DRIVERS_NET_CHECKED
+#ifdef CONFIG_XENO_DRIVERS_RTNET_CHECKED
 extern void rtskb_over_panic(struct rtskb *skb, int len, void *here);
 extern void rtskb_under_panic(struct rtskb *skb, int len, void *here);
 #endif
diff --git a/kernel/drivers/net/stack/rtnet_module.c b/kernel/drivers/net/stack/rtnet_module.c
index 287ad1620..02f869011 100644
--- a/kernel/drivers/net/stack/rtnet_module.c
+++ b/kernel/drivers/net/stack/rtnet_module.c
@@ -168,7 +168,7 @@ static int rtnet_version_show(struct xnvfile_regular_iterator *it, void *data)
 			      "no\n"
 #endif
 			      "bug checks: "
-#ifdef CONFIG_XENO_DRIVERS_NET_CHECKED
+#ifdef CONFIG_XENO_DRIVERS_RTNET_CHECKED
 			      "yes\n"
 #else
 			      "no\n"
diff --git a/kernel/drivers/net/stack/rtskb.c b/kernel/drivers/net/stack/rtskb.c
index fde421b36..526ccdf96 100644
--- a/kernel/drivers/net/stack/rtskb.c
+++ b/kernel/drivers/net/stack/rtskb.c
@@ -116,7 +116,7 @@ void rtskb_copy_and_csum_dev(const struct rtskb *skb, u8 *to)
 
 EXPORT_SYMBOL_GPL(rtskb_copy_and_csum_dev);
 
-#ifdef CONFIG_XENO_DRIVERS_NET_CHECKED
+#ifdef CONFIG_XENO_DRIVERS_RTNET_CHECKED
 /**
  *  skb_over_panic - private function
  *  @skb: buffer
@@ -148,7 +148,7 @@ void rtskb_under_panic(struct rtskb *skb, int sz, void *here)
 }
 
 EXPORT_SYMBOL_GPL(rtskb_under_panic);
-#endif /* CONFIG_XENO_DRIVERS_NET_CHECKED */
+#endif /* CONFIG_XENO_DRIVERS_RTNET_CHECKED */
 
 static struct rtskb *__rtskb_pool_dequeue(struct rtskb_pool *pool)
 {
@@ -383,7 +383,7 @@ unsigned int rtskb_pool_extend(struct rtskb_pool *pool, unsigned int add_rtskbs)
 		skb->pool = pool;
 		skb->buf_start =
 			((unsigned char *)skb) + ALIGN_RTSKB_STRUCT_LEN;
-#ifdef CONFIG_XENO_DRIVERS_NET_CHECKED
+#ifdef CONFIG_XENO_DRIVERS_RTNET_CHECKED
 		skb->buf_end = skb->buf_start + SKB_DATA_ALIGN(RTSKB_SIZE) - 1;
 #endif
 
-- 
2.47.3

