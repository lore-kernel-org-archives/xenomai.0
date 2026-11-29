Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968543;
	b=B7oNew5At7IN7jsxg3LtHaJY+Sy02QToFbLf9ZKRKOdYDMrEm4sRr4XdG/F81MJsDuS8
	 x5ALNdD+f3f94D9TciABAFYRDQFTBVX4MebJX/Gr4fnUYC2QuS8SIBxboW/+S5q8qEBkO
	 VWuvk6SI7lyJ0QGpwHQjf7gD4uKX+H4aib2RnW4LST4StwVegBEnnyYHrfZQUGKgArrlW
	 B6USlwylH0JpP9tRicrNclqmDiGMUe54VkOsf4wEP/QiB7OnqWiNfC7u2aCUcGFpouea9
	 wAoRWTFpaorr0B/6kL+8CyUl50UJ9EtKvNzAlBALCS2ObtEK6LV8WbnkA+p+9PtLsQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968543;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=zteh5Mpu140AuandQ0OW9bMsFcQ9EcktCbYywhnGuKE=;
	b=VtHZgbODXJ5S0x9HnZjW1L6tXd8lod6SrgKDffpqhoe5+Rc/FVf4Jz9UCOzVZHYcCq4A
	 Xu6HKDKe1kqkDwfYM5PZCWHsP+hiJ2LwvxdJNfDw9JbrYy+VyUg/x145QzaAV5DMcc1kj
	 51dCdMhdmynYd2nQWD4+by5GGfcSVILdHH3pQaxvxa0Phwry+P7ZkxIaAbAZPKnkKEo3s
	 Dnom/DeBn2vrE61Rfo5S/UJhj6ZkRt1yRoBgjlYQwBojgbV5VI9p6OKugUvfOtTqSbxcE
	 RZwl8ByvamGoAA7Xat5W3R0M9sAwTcHZ2hxdXsEweX6M3c/8bV5zMmNxaZOBgfeRSEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jOTkef+B;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD206606A31C
	for <xenomai@lists.linux.dev>; Sun, 29 Nov 2026 16:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD206606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jOTkef+B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zt
	eh5Mpu140AuandQ0OW9bMsFcQ9EcktCbYywhnGuKE=; b=jOTkef+BRIAv3v/sbd
	IACahzgJ8DGBvHxuiI7TCICo/eFjeF+oIVsnEWqOJXriu3ZjtbPW7DBbVdWf0TpZ
	M/qwd1uFAY3P14e6r4uuOId8mEKt5SgPeZeaaAH1YkcZ1xsmJjpWXE9kp3KcDK0a
	rzz568vRYkshhL42uw5SBFFGg=
Received: from debian.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBndnoJTgxrtdLNHw--.29147S2;
	Mon, 30 Nov 2026 00:08:51 +0800 (CST)
From: Guangfeng Wang <guang_feng_wang@163.com>
To: jan.kiszka@siemens.com,
	florian.bezdeka@siemens.com
Cc: xenomai@lists.linux.dev
Subject: [PATCH 0/2] smokey: y2038: Fix false success in syscall tests
Date: Mon, 30 Nov 2026 00:08:39 +0800
Message-ID: <20261129160841.37966-1-guang_feng_wang@163.com>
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
X-CM-TRANSID:PCgvCgBndnoJTgxrtdLNHw--.29147S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XF15uryxJFyDXF13tw43ZFb_yoWxKwb_u3
	4xZF1kWwsFv3y3Aa17A3ZF9ryrCFW7Jr17JrnYgF9IvrWxCF98Ar1vgrZ8AFZrCayUury7
	tFyYkrZFvw1j9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUbb18JUUUUU==
X-CM-SenderInfo: xjxd0wxbih0wxbzd0wi6rwjhhfrp/xtbC+hR272sMThSxPQAA3G

This series fixes two cases where the y2038 tests may report
success despite an unexpected system call or thread result.

In both cases, a zero return value is propagated to the test
framework even though the actual result does not match the
expected result.

Both fixes ensure that an unexpected zero result is converted
to -EINVAL.

The issues were reproduced using fault injection, and both
fixes were verified using regression testing on an LP64
Xenomai Cobalt environment.

Guangfeng Wang (2):
  smokey: y2038: Fix false success in run_thread()
  smokey: y2038: Fix false success in sigtimedwait64 test

 testsuite/smokey/y2038/syscall-tests.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.47.3

