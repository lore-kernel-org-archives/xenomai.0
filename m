Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968545;
	b=RXo2fHASoi9WMB0JxcYnmeuj2An521l0GnB1sm9UC+d3TF+7aX7OEzbLQuMNPeGgzR28
	 HwjkMSjFvQdxF+ACOwZTwnUtxPtMtzGFun5s8YMgH8EgtZYar6wqSG6dajCR1kCMqHMTd
	 87opx3S5iNQCvh2E+kE1iar1+ZhEGNPQ+HZtERBtQ6kE69Sg44GPWCqGrRmB8RW/qq3cn
	 t55iPIRS9gNN5I+JOhm6ewbvLKfVbxGQp8O8LylQ9olkJNj7+dg3hRqiZYzMTfO31a/i6
	 w1vWMK3P5bI32A1MDC3htFHQWp6pjAq6zKV/vSpzQFakNIZigCaGSYSlxPkiAOrnmbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968545;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=rhlqECN1pqUeg0V5he3jy9E7+TpUV4VXYVSGy8yOcm0=;
	b=OmF3lUnSa9/1xxqcPvkwb+KgUVhe5HE0GybJS1aIrdrz6w7aw4hAChSnw8VnzDlHlXcX
	 mZD4THhgsY6YNdcceBBF6IWG2PY5OqXf8RC8e3MqMVDLval+E3+QT3aRcBYZilNOXyxp7
	 OWLDt2CHrEZITGtWeRUOXW3y5NP16sOpLrL94uxIW55+md1cnIAl1TlQK69mLRoK6shBl
	 ShlxOA1IcMbSXlMWudFzEnQH1CWwj9HfyuND7cUniXy1egO+kSHPjeLw7JkS4iqsSLLkc
	 l96TQmiDHUXd5gD/ckv/eJ3ExWAgNHU0AWQpcd8BtXiDi+CXLkUDQ00nYbka8Alh6xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q2PlrQZV;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D25606A327
	for <xenomai@lists.linux.dev>; Sun, 29 Nov 2026 16:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D25606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q2PlrQZV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rh
	lqECN1pqUeg0V5he3jy9E7+TpUV4VXYVSGy8yOcm0=; b=Q2PlrQZVroYJHPjzAe
	i9R1lKdlWi5m9w0rfODiXVWEj0ifpWCt2l7p83tbyB7tKD+DkeT6pXCe2OU2I+wQ
	8PIMORcFALw++m+uKiiUqEJ2HbZ/vYggANvIUcrLzy4ODrciEJX7kTim+j+a5Mkm
	46BOSLBGsA2SLgrTMqRIio0HU=
Received: from debian.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBndnoJTgxrtdLNHw--.29147S4;
	Mon, 30 Nov 2026 00:08:53 +0800 (CST)
From: Guangfeng Wang <guang_feng_wang@163.com>
To: jan.kiszka@siemens.com,
	florian.bezdeka@siemens.com
Cc: xenomai@lists.linux.dev
Subject: [PATCH 2/2] smokey: y2038: Fix false success in sigtimedwait64 test
Date: Mon, 30 Nov 2026 00:08:41 +0800
Message-ID: <20261129160841.37966-3-guang_feng_wang@163.com>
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
X-CM-TRANSID:PCgvCgBndnoJTgxrtdLNHw--.29147S4
X-Coremail-Antispam: 1Uf129KBjvdXoW7XrW3CFyxXFykWry3uF4xtFb_yoWfKFbE9r
	WvqF4vqw4jya1Iq3W8AF13Z3ySk3y7JryfJF1vgF9rtFWUWr1DCr4kZFykGFZ7ur4agrWa
	gr43CrZxAr4xZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8Y2NJUUUUU==
X-CM-SenderInfo: xjxd0wxbih0wxbzd0wi6rwjhhfrp/xtbC3hV272sMThWLfwAA3a

When the timed wait unexpectedly returns zero instead of
-EAGAIN, the assertion fails but the test function returns
success.

Return -EINVAL in this case to propagate the assertion
failure to the test framework.

Verified using fault injection and regression testing.

Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
---
 testsuite/smokey/y2038/syscall-tests.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/testsuite/smokey/y2038/syscall-tests.c b/testsuite/smokey/y2038/syscall-tests.c
index 594c9e323..49903cb3a 100644
--- a/testsuite/smokey/y2038/syscall-tests.c
+++ b/testsuite/smokey/y2038/syscall-tests.c
@@ -798,7 +798,7 @@ static int test_sc_cobalt_sigtimedwait64(void)
 
 	ret = XENOMAI_SYSCALL3(sc_nr, &set, NULL, &t1);
 	if (!smokey_assert(ret == -EAGAIN))
-		return ret;
+		return ret ? ret : -EINVAL;
 
 	t1.tv_sec = ts_nat.tv_sec;
 	t1.tv_nsec = ts_nat.tv_nsec;
-- 
2.47.3

