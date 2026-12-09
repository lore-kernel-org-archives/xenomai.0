Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800727;
	b=2Ewd0xivK6TwBWZhN1bAkzYwSe0tH7PPOEJiYGAVmddsf0uJKTVClq99LgdpaywWYjXc
	 jSoRjXC5caGLRScNlU3dN42RHPTItFSxLau/SCcrPNXNHTzH/Ly1+m4yNFwMmywr3+vVA
	 pDsagMNs4oMhU4cg1Rcf8vXsRlYODCbKDJvdl8BlOR/n/EtePPhTnEKyTEwZS+oLgyWHQ
	 jGRWt/b4MmZvyjoGioDNsSzlDUhjNLEdG66lbzGWMtwdRwFOjVLrnN9oq9TklV2ENM9os
	 edJwET3IQqK+yKtKHGbaCSZFIy8kDZWquWilQYsvZrfpVrlIAXR6KdVsGsJc6dDAvww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800727;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=f8AKhCgl+tXU7jLu7pJdfa/2GcnVRO8F3qoxECkCu7Y=;
	b=kLobmETSm3fPKbrL+A61vHV0MJAK3Uzt3NrG4T5ONKA1c16SHgoUnVYgvPcXMMBJkxrN
	 fncQOSrHFYjeAdF3QkUa07HIURi9CfTnr5zutFvxttpFu6bdVNPfpWXbSjchM9Ransjie
	 2p0rKgiRA02d0L8Bf7EuSssp03Ytb84tsx4VbDQPJ2F23gSTifRcUlLvq+oDtZAgfllh7
	 kchaKkXfstW48+GIE7AIwwxTzwKpXjJYYw5L8CJpSHfZWbDRqsq4svgIbOcdb5Dm4zyT7
	 X9fRWz5IuOkk7MFc1sunWQSfJF7MaWY6ml/LcTrU9PaW7z36h5f0spyp4CEiOgLqLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RnELt08W;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D085D606A32D
	for <xenomai@lists.linux.dev>; Wed,  9 Dec 2026 07:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D085D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RnELt08W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=f8
	AKhCgl+tXU7jLu7pJdfa/2GcnVRO8F3qoxECkCu7Y=; b=RnELt08WFxL4JEc3e9
	tbSIfeJtEwgGNpdlzzS1N0229di/2x4SXy7CibJ3QWKIHOwmm56oRi4tfd0/GX/E
	li60+FobcV1Boc1raOkuN/01pfvbwXo8y2r8lxVx+W2rBBGtHdxHa1YPt5fX3OzT
	w52O49BENDLNzpL2dOUFShTl0=
Received: from debian.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnh0XKABlrcJD4OQ--.31143S2;
	Wed, 09 Dec 2026 15:18:39 +0800 (CST)
From: Guangfeng Wang <guang_feng_wang@163.com>
To: rpm@xenomai.org,
	jan.kiszka@siemens.com
Cc: xenomai@lists.linux.dev
Subject: [PATCH 0/2] cobalt/sched: Fix double charging of SCHED_QUOTA runtime
Date: Wed,  9 Dec 2026 15:18:32 +0800
Message-ID: <20261209071834.35980-1-guang_feng_wang@163.com>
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
X-CM-TRANSID:_____wDnh0XKABlrcJD4OQ--.31143S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUF38nDUUUU
X-CM-SenderInfo: xjxd0wxbih0wxbzd0wi6rwjhhfrp/xtbC+g9UzWsZAM8j5gAA3U

This series fixes a runtime accounting issue in the SCHED_QUOTA
scheduler and provides a test to verify the fix.

Test results with a quota of 60%:

 Kernel     Baseline    Observed   Result
 Unpatched     59.8%       30.4%   FAIL
 Patched       60.0%       60.0%   PASS

Patch 2/2 is for testing purposes only.

Guangfeng Wang (2):
  cobalt/sched: Fix double charging of SCHED_QUOTA runtime
  TEST ONLY: smokey: Check SCHED_QUOTA runtime accounting

 kernel/cobalt/sched-quota.c                |   1 +
 testsuite/smokey/sched-quota/sched-quota.c | 381 ++++++++-------------
 2 files changed, 145 insertions(+), 237 deletions(-)

-- 
2.47.3

