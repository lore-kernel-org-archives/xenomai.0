Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915409;
	b=cZi1sjDwdfAaQTKeyoOw3Od00N5/qAD9hw71LhU5VaRSF6KJpyrmHbENi7hMRG78p1sn
	 AXCk1BViQrv6xjNhTy3/DW00FcZI90cvyB4EhHJPYBbmPlclzd/ajMQwv9tYaM7cAb+mP
	 8jL6egklJCCjtTC1xPEqF7NWnZbvlbpzhln8k6zxenHLJ7S35pbzwhMtdpgMOECBV25Lg
	 k2uv5xxPmUePUTq16j+ZxVsL4i9dUS7sEaNAIY8eQIWGAFjNvLWK0d7A5WjVeFXA81JMz
	 f9K82/bV5ySsk3WZGq5WV9/kImZ1PDNE4XcSg5F+k8vkvuT6wL/fdRcI7kfxqi11sBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915409;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PUVAYgR4p311VRWssk3zYcKwr9P1iY454fKmlVT+n1U=;
	b=gLzF3k6jrbKqN3W15y4WZ8BNmrVn0ARlrFpCHKVlawuljrPFt+rMVC8yLjJIeKvBKhyC
	 rqa6Udu2V/xT13uKGIa700k6Vciu3KQ/pfAZF43KT9TVxJejazqJU6Ph/nTj5MsEFV/2T
	 Jpj7h0H5T5r0sLqbgnoqyJh9oyobwYWCSN53IWyGeG79yJOdmI6rM/ZC0c+335NLWz8dX
	 x/rEs0QNSBOgS5EzVY21Hpw/le24kQFEYl3Is1HyqL4r+Z8m6St/7rDVmtKwNVq+JfgrR
	 ieF5sY/pInEKp5vwwo/AoUnv2Ckl1U/VwxXtZ/PdCt4awzwGcLYXsOLws7q05XPHSbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bEdz0xIT;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAA6606A31A
	for <xenomai@lists.linux.dev>; Tue, 22 Dec 2026 04:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DAA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bEdz0xIT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=PU
	VAYgR4p311VRWssk3zYcKwr9P1iY454fKmlVT+n1U=; b=bEdz0xIT1x3sVAg8gG
	R/XdP7SRpeuNB0iuFN8uKa5ZoQXgkeYIBVsFOraP/F3yHUCAhGx5mPbM9szJqXGG
	QelZ4szFLEKrA67oIb4drFmFKIQSTe9Fl75lvatd9/QECKv3f9KPZr8wfH0cwTTx
	Ki3jVd9j2emhIrKoiBkpraXzI=
Received: from debian.cnc (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnDxEEAyprP5phRg--.34690S2;
	Tue, 22 Dec 2026 12:56:41 +0800 (CST)
From: Guangfeng Wang <guang_feng_wang@163.com>
To: rpm@xenomai.org,
	jan.kiszka@siemens.com
Cc: xenomai@lists.linux.dev
Subject: [PATCH] rtnet: Fix device reference leak in SIOCETHTOOL handling
Date: Tue, 22 Dec 2026 12:56:36 +0800
Message-ID: <20261222045636.11390-1-guang_feng_wang@163.com>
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
X-CM-TRANSID:_____wDnDxEEAyprP5phRg--.34690S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7urW8XF1fKrWrKF1fAw4kCrg_yoW8Zr1fpF
	4rGay3Zr1DGa92kayUAa1ku343Z3Wvkw4fKa4DAwn5Zr9xCFy3u3WYqr1UXFy5ArWkJFy8
	Kr4UWF40v3WUua7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UhBM_UUUUU=
X-CM-SenderInfo: xjxd0wxbih0wxbzd0wi6rwjhhfrp/xtbC+gkooWsqAwky+wAA34

In rt_socket_if_ioctl(), rtdev_get_by_name() looks up
the target device and acquires a reference to it via
rtdev_reference().

When handling SIOCETHTOOL from primary mode, returning
-ENOSYS directly bypasses rtdev_dereference(), leaking
the acquired device reference.

The issue was reproduced using a standalone userspace
test program issuing a single SIOCETHTOOL request from
primary mode.

For testing, rtnet_devices_show() in rtnet_module.c was
instrumented to display the device reference count using
atomic_read(&rtdev->refcount) in /proc/rtnet/devices.

The initial reference count of 256 consists of one
reference acquired by rtdev_open() and 255 references
held by the RX buffers of the rt_igb driver, with
IGB_DEFAULT_RXD set to 256 and one descriptor left unused.

Before issuing the ioctl from userspace:
Index	Name		Refcount	Flags
1	rteth0		256		UP BROADCAST

After issuing the ioctl from userspace:
Without the fix:
1	rteth0		257		UP BROADCAST
With the fix:
1	rteth0		256		UP BROADCAST

In both cases, -ENOSYS triggered a fallback to secondary
mode, where igb_ioctl() returned -EOPNOTSUPP.

Fixes: 78eaafcd8a75 ("net/socket: enforce secondary mode for SIOCETHTOOL")
Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
---
 kernel/drivers/net/stack/socket.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/drivers/net/stack/socket.c b/kernel/drivers/net/stack/socket.c
index 7deedc964..407e957e4 100644
--- a/kernel/drivers/net/stack/socket.c
+++ b/kernel/drivers/net/stack/socket.c
@@ -325,8 +325,10 @@ int rt_socket_if_ioctl(struct rtdm_fd *fd, int request, void __user *arg)
 
 	case SIOCETHTOOL:
 		if (rtdev->do_ioctl != NULL) {
-			if (rtdm_in_rt_context())
-				return -ENOSYS;
+			if (rtdm_in_rt_context()) {
+				ret = -ENOSYS;
+				break;
+			}
 			ret = rtdev->do_ioctl(rtdev, ifr, request);
 		} else
 			ret = -EOPNOTSUPP;
-- 
2.47.3

