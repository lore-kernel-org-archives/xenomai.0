Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968540;
	b=0vDn9N13BjvqW7rKTU+2Fa4ibrf88sQNO8L0RR1c75IbC3sD7ymnX+W21RYtq3snhure
	 R2txBRkXOjcu/uT4T8sH9viHjsIXOVULorFIC5apbgRF/lypj+Cd5miRe9KtCqW5Q45NV
	 98SaIaIqO59//qPd8v4nSKhAMFwsGudOcVVHSPN9rkptGGcq/8cfsRgIaVBjkJ+/aBKki
	 ZR8ccXnMmkbERuCktiJmlAW/PZ4TC+HLuK5xujc4EMplkshElM09n99AeLkznYcOAdN9P
	 4BPMV1WFS6aIQWhs0c5TUEYNR8wwt3fOvDCPiUJnCdz4FlcpE+q5OzmyNlQ9IQQGjYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968540;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=P2twRH4uiFgaYxu8KHYxeVESgK02sdEpAUABzN57cgY=;
	b=S296nA6BmLAreHoz5Y2+nIlZisGnvJLZBu8lVLa7CZGQ+40IBTPn8pREsl48H8FlZstH
	 z3mP81cO0iLAkKSJVEfaVtosJXItnPoi0vXIWn67ydfPZceZBELqLyzFRNoW4R5dJ5OzF
	 t4CmAAFCpqtdSuas5NNANghzUfHl+2gRgP/maLTUvq3TwGlX/tSpRo9YZ5udvi7xHfDz7
	 Xu1Q9ZR8OEeoK+1LNXwvxvlcByy7jCJhAOcpIUeO7uVcxPEi4oeSZM4k67Ziy6x9Y5khZ
	 V0uKvmu2E94klAtXq7TYY5Q20u2TgwdpgVcTWjWJ73umPRFEpSY5Q4v2rGvh2v1C1Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HGB0dkWU;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5C1606A325
	for <xenomai@lists.linux.dev>; Sun, 29 Nov 2026 16:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE5C1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HGB0dkWU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=P2
	twRH4uiFgaYxu8KHYxeVESgK02sdEpAUABzN57cgY=; b=HGB0dkWUwqgu6yGgey
	EZK1QTtCheEocdEZ0oCQXJeg1V5JJNoGD61HKIlTLE62NkdBU2Erq3oupJjwA88s
	VhovTNpT/euumXIBe8uKCeO79HFU0vcX/1+wAjkSX58vfmIcTV1aqaYkmZXxV8l4
	m9TR/LV0OYtVJmMy4HgpaJMkw=
Received: from debian.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBndnoJTgxrtdLNHw--.29147S3;
	Mon, 30 Nov 2026 00:08:52 +0800 (CST)
From: Guangfeng Wang <guang_feng_wang@163.com>
To: jan.kiszka@siemens.com,
	florian.bezdeka@siemens.com
Cc: xenomai@lists.linux.dev
Subject: [PATCH 1/2] smokey: y2038: Fix false success in run_thread()
Date: Mon, 30 Nov 2026 00:08:40 +0800
Message-ID: <20261129160841.37966-2-guang_feng_wang@163.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129160841.37966-1-guang_feng_wang@163.com>
References: <20261129160841.37966-1-guang_feng_wang@163.com>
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
X-CM-TRANSID:PCgvCgBndnoJTgxrtdLNHw--.29147S3
X-Coremail-Antispam: 1Uf129KBjvdXoWrZFy5Zw4kuFyrZw4UXFWxtFb_yoWDGrbEkr
	1vqrs7Jw42ya17G3W8AFnFyFWYk3yUAryfXrnagF9rtFW8XFyDWr4kuF93CFZ8Zr43Cr9x
	Wr4YqFZxJF13ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1wvttUUUUU==
X-CM-SenderInfo: xjxd0wxbih0wxbzd0wi6rwjhhfrp/xtbC3RR272sMThSoAwAA3G

When the actual thread result is zero but the expected
result is non-zero, run_thread() incorrectly returns
success despite the result mismatch.

Return -EINVAL when the actual result is zero and does
not match the expected result.

Verified using fault injection and regression testing.

Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
---
 testsuite/smokey/y2038/syscall-tests.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/testsuite/smokey/y2038/syscall-tests.c b/testsuite/smokey/y2038/syscall-tests.c
index 4318712cc..594c9e323 100644
--- a/testsuite/smokey/y2038/syscall-tests.c
+++ b/testsuite/smokey/y2038/syscall-tests.c
@@ -157,7 +157,7 @@ static int run_thread(void *(*thread)(void *), void *arg, int exp_result)
 
 	res = (long)status;
 
-	return (res == exp_result) ? 0 : res;
+	return (res == exp_result) ? 0 : (res ?: -EINVAL);
 }
 
 static int test_sc_cobalt_sem_timedwait64(void)
-- 
2.47.3

