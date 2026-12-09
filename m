Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800730;
	b=U2Qu3phn2IKCJ7Nz0sdOCAdkKEzoZnvWNU1An91g4wFQZz+dRi09BlZhOHpTiT2TCeI9
	 O1jVKoUNx0hBAB7kKiRC1U6v8HZQaxaVPWsHyQoWhcBj/f8uYb/EYYMbQe3fkU1RqegJ8
	 3+NRGzQm6vDsvyf7VP2Su5/UdCFBAjfaQICQg+og/stobUw11TqrRhIoEI9BG+duo2FZC
	 AYrd+NZBtlA1/qA6pwSUIkz6VmXva7Lz4QD/iMlqq6O4GDO5akR1OnicnrjH2QsNU44Nd
	 tyYx8vlnGJTGycvV4u9UwntlvpKcS0oH7UhOQgfj3vLapXaCWiHmTkmt4h4Sn1v5XiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800730;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=iINDKAlb2DiKbz/u4Nv+CdbAesH1h5W+JWAbbxWoPW0=;
	b=V94Wlv9gVOeuS/sLRc2Xba27iyBsNBJwwMtZyFkPPHVdZWaUSZNwM5crj51Q6806Eta+
	 3SC2Gv+EBgYH9Pvqf0i+R5/HHE8Ny8jnCmOZYFvcy3FnJ85YHPKqzbvdIXWNCstpOcpRr
	 EY0+LSz/YvyIIhC7ck9gjGgtUmNGiWUk0jv6awO7orSykMs727iGGEtV/7yQr4TbfvoTL
	 0Ant3qi25wh4qInXviZECFW3HhSCeTlFy7Vq4PS+uL+ld6sqxujtXC3lmzR+ExR0cb42i
	 l7NUSeyTAHrBl4J4sJwFfEXL/Mc4RG/ek2mLy/ZDxBssaNtxrg7HdcFi4UPVx3EjTfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JNObWCoZ;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9A2606A31D
	for <xenomai@lists.linux.dev>; Wed,  9 Dec 2026 07:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F9A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JNObWCoZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=iI
	NDKAlb2DiKbz/u4Nv+CdbAesH1h5W+JWAbbxWoPW0=; b=JNObWCoZ/BLxHnpLsu
	zRa30OEJFVp90yaxUXYPZG0cQ/u8g4/h/N11HBfVZziypoF7PivJ6LorvlgyvniR
	OB2ArDZobfyFKhhey4E/+jisQLyWoXye2flPFIBPi/9Fd5O+EhhBzsHGZY6vTATH
	AV9lisNwCGc/pumM8Ytpmwpuk=
Received: from debian.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnh0XKABlrcJD4OQ--.31143S3;
	Wed, 09 Dec 2026 15:18:39 +0800 (CST)
From: Guangfeng Wang <guang_feng_wang@163.com>
To: rpm@xenomai.org,
	jan.kiszka@siemens.com
Cc: xenomai@lists.linux.dev
Subject: [PATCH 1/2] cobalt/sched: Fix double charging of SCHED_QUOTA runtime
Date: Wed,  9 Dec 2026 15:18:33 +0800
Message-ID: <20261209071834.35980-2-guang_feng_wang@163.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209071834.35980-1-guang_feng_wang@163.com>
References: <20261209071834.35980-1-guang_feng_wang@163.com>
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
X-CM-TRANSID:_____wDnh0XKABlrcJD4OQ--.31143S3
X-Coremail-Antispam: 1Uf129KBjvdXoWruF18Zr4xAF4UCFyfCF45Jrb_yoWDtFg_Xw
	s5JrW09r43twsrur12kayfZrnYqrWYgFykuw13Kry7AFW8GF4Yqr1qyFWqyr90g3yI93sx
	AFn8t3Z2krn5WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU822NtUUUUU==
X-CM-SenderInfo: xjxd0wxbih0wxbzd0wi6rwjhhfrp/xtbC3hBVzmsZANDUlQAA32

Commit 05a7fa19f8ed ("cobalt/sched: fix core pick handler for
cascaded policies") moved SCHED_QUOTA to the shared SCHED_FIFO
runqueue and introduced cascaded pick handlers.

The runtime consumed by a quota group may be accounted for more than
once if its accounting timestamp is not updated after charging the
elapsed runtime.

Update run_start_ns immediately after calculating the elapsed time
to prevent previously accounted runtime from being charged again.

Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
---
 kernel/cobalt/sched-quota.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/cobalt/sched-quota.c b/kernel/cobalt/sched-quota.c
index f821f54bd..698d09ae2 100644
--- a/kernel/cobalt/sched-quota.c
+++ b/kernel/cobalt/sched-quota.c
@@ -422,6 +422,7 @@ static struct xnthread *xnsched_quota_pick(struct xnsched *sched)
 	 * group it belongs to.
 	 */
 	elapsed = now - otg->run_start_ns;
+	otg->run_start_ns = now;
 	if (elapsed < otg->run_budget_ns)
 		otg->run_budget_ns -= elapsed;
 	else
-- 
2.47.3

