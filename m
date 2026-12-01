Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134341;
	b=RkWglLHuwJmqH/Cf00fy/5evFp/BJae8nxEZSwN7R7zvh8EKUuQKhhJt5jtxIpl39W5d
	 GrcbxSs5Tx30/oWX2syUdDmjieWabVV9pyEUAyVKKWosuvmp0ZpcJTOXPEuoLShCITf5q
	 JcMZKGDvzQ9XQmFrxpX/JgwkhcWcLcMBVDSk2EiuPGVDpFRSvbewIMso88IKSA0DfTPXt
	 RzdOLNA2M5B2Lg6dboK1/V6zcJmoTnxUGbDJJi2f38s9KQRCKgrlgD8b7ycXXmlQ02f/i
	 cHM/yjYHzHWi9mThyBXZf5zmNIL9+iwnkejwPVmqQNMaaC+qLkom52xR5CIHrRoTTtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MEm50sR5GVVAgFrvVe7O/LIzyyLK9PUmZdYzSvlNC14=;
	b=o3EkeZue0txtxPOpKsseBCUReH9CxhCnI5qgr0v8GegkwIh1AuoWcI+ui/Y1y2W9GM9r
	 xuhwxWHXgTypg+1+Ti8usFeETnUXETs5hDtcnD/LvgBAYKRQgWq3hjayczoSm+9F77cTa
	 xUarN8DstsxRRiSMiBd/DxK0cFWSXKxDqoaNpHImsyOMs1izvwiTNTAiHioMHSwE9ULLJ
	 OPBxv9KKiBjLTgPCcN9hYY4EX8diz4SSBhU04cgi7MnYz5ClIbZA4GW2+dWi6y7ojQU1o
	 XPJju4VSzmCwMY/SgRlpWrZesA0gS8NVKRzJzjaLSoLADd5Np96hp2kRt8weOls0xFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hl7JNxSv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F533606A320
	for <xenomai@lists.linux.dev>; Tue,  1 Dec 2026 14:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hl7JNxSv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE2E1F00893;
	Tue,  1 Dec 2026 14:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134340;
	bh=MEm50sR5GVVAgFrvVe7O/LIzyyLK9PUmZdYzSvlNC14=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hl7JNxSvDe4QzyT5url+tTxUr7CTlaiIh2HD9p7T7J4qamljQw/4aTQshveyuSIOR
	 EhiC5rhFV9oC2uEXwM0stn9X+Dcna1l0vMWxOuf0renwgLpHJ+3BYMkfSKDAML0XqO
	 kwmD3psVBNX6frr/xkMydcC1tphZPUOvP6HaGx8MccxXF81ivPhejE2Gx5guGizOve
	 yeKR2RH3aLb422ie+KhYoihhE5fFlAAjx5CVWXY0nN2IX+RprFdwtUyNmCQcyg/JWL
	 gRWt8gc4cm9/J0r27ueoKKarKfh96+w/mjGL4WCFE7WUuOAUQQ8whMZovYe5RmOHQn
	 WA+hUj+xIwlRw==
From: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
To: xenomai@lists.linux.dev
Cc: upstream+xenomai@sigma-star.at,
	Richard Weinberger <richard@nod.at>
Subject: [PATCH 3/5] cobalt/sched-sporadic: stop budget accounting on RT throttling
Date: Tue,  1 Dec 2026 15:12:05 +0100
Message-ID: <20261201141207.2876277-4-rw@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201141207.2876277-1-rw@kernel.org>
References: <20261201141207.2876277-1-rw@kernel.org>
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

From: Richard Weinberger <richard@nod.at>

When RT throttling switches a sporadic thread out, sched_pick() is
bypassed and sporadic_suspend_activity() is not called. The drop
timer keeps running while the CPU is throttled, charging the thread
for time it did not run and possibly demoting it to its low priority.

Implement the sched_throttle hook to suspend budget accounting.

Signed-off-by: Richard Weinberger <richard@nod.at>
---
 kernel/cobalt/sched-sporadic.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/cobalt/sched-sporadic.c b/kernel/cobalt/sched-sporadic.c
index bec8dcb53..78687bf92 100644
--- a/kernel/cobalt/sched-sporadic.c
+++ b/kernel/cobalt/sched-sporadic.c
@@ -395,6 +395,12 @@ swap:
 	return next;
 }
 
+static void xnsched_sporadic_throttle(struct xnthread *curr)
+{
+	if (curr->pss)
+		sporadic_suspend_activity(curr);
+}
+
 #ifdef CONFIG_XENO_OPT_VFILE
 
 struct xnvfile_directory sched_sporadic_vfroot;
@@ -549,6 +555,7 @@ struct xnsched_class xnsched_class_sporadic = {
 	.sched_declare		=	xnsched_sporadic_declare,
 	.sched_forget		=	xnsched_sporadic_forget,
 	.sched_kick		=	NULL,
+	.sched_throttle		=	xnsched_sporadic_throttle,
 #ifdef CONFIG_XENO_OPT_VFILE
 	.sched_init_vfile	=	xnsched_sporadic_init_vfile,
 	.sched_cleanup_vfile	=	xnsched_sporadic_cleanup_vfile,
-- 
2.56.1

