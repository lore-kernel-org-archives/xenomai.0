Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278976;
	b=NuJIZfqXWvyXagwnS/8wo1tWbA/aPShKDyxuRiGIlMg4o3Fet21O1x0RDACf7f3WBfU+
	 bWoKiCxC4b320oBgZAXgwOvtFM78qsJ0gac7gWaqf0HasS/3ITz2T/75KudJwSlkSNCfT
	 7Qq9km6qF4l4BZynd4KAErRgRDwq5HqEm+4D5o6t9VlDrRNJlkLY35TE6AJCYTu9vumdx
	 ZAN/8NBwg6gtDllOoRx84scGWi/7WRqF1omyBItRmxnkS0UeE7B5rtFZTkd6FZGFmiVCX
	 a8TAtuwIT6At6pFZpmjUh2gFUnRrBAlYarxRGuL8QIwBZBFw1wFeYiJJAIV8TloaRqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278976;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=PeEb8smmWMi5H5xx6DiT1k1X3419mMpCdlsNXTgH2zA=;
	b=FcT8Qe8f66mRVGsYdyk5S62mYjSgAP5yYxdjfiLSv1EuEvu7+kuCl/ltsCLFzacfXBYk
	 WCzVy+PqDP4yd7waXXFkZxxpYNDmC1CUkvzwg/GeuzDHCXBBQFs155qvhf/IaBNYhVDlY
	 kXcplV6UQPlZGtle2lsMIPp3sDslTvDJsbgbSuwJKgWS6P2Dghaufpr4tp3HG79qdRMhy
	 2wUwxSVdvLKK1vhjG3aLuqhKzxumf1v+9UkQXNrgcyVa7elqCaMi+0lOmi5nbb+85gZ22
	 9HnfpECFmTJT8k51W+pZGRbczIi/1f0yaNOnZo0S0qfJ8rcLNKBixJNyoAfeZnnA2ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b="Y/iaCOiZ";
	arc=none smtp.remote-ip=185.136.64.226
Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AC5606A32F
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AC5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=Y/iaCOiZ
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261203062247ad10714237000207e4
        for <xenomai@lists.linux.dev>;
        Thu, 03 Dec 2026 07:22:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=jan.kiszka@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=PeEb8smmWMi5H5xx6DiT1k1X3419mMpCdlsNXTgH2zA=;
 b=Y/iaCOiZ1CDfvvEx4Yi+pO9Zel8BkFmiLwD/MZRrr7nYlYZQMJbH8cCfdjRKh0j3FbyNmo
 KF0FCy+PNwI6AONDRjfMJTWgpIw6JdRCeClD8jPoSz4B1JUE3pUb3L7s3EJi+aycz8aDiF0i
 K8T7dfI9uD2L0VF+9fH+OLXmTfeB1MluujYMNx01ycZE6QWa7DseIvJYP5GGe4I2YZN8NsID
 5tzcdPcdlqHWjKD4c+uHJNTkwftV4QSTQLabJVpHXK0mbuc8GfbfyBw2WloV21bACTbhLE1N
 WCDheg1GD6pkROK7zCpglpHfjCZl6iRgYVgN5olYG81L3vuDk5zzzVYQ==;
From: Jan Kiszka <jan.kiszka@siemens.com>
To: xenomai@lists.linux.dev
Subject: [xenomai-images][PATCH 5/6] libevl: Account for new POSIX libraries
Date: Thu,  3 Dec 2026 07:22:45 +0100
Message-ID: <63a4ed8802ff23d525bb311692ecfe5780ecea95.1796278966.git.jan.kiszka@siemens.com>
In-Reply-To: <cover.1796278966.git.jan.kiszka@siemens.com>
References: <cover.1796278966.git.jan.kiszka@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-294854:519-21489:flowmailer

From: Jan Kiszka <jan.kiszka@siemens.com>

Simply install all libs which also keeps the rules backward compatible.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---
 recipes-xenomai/libevl/files/debian/libevl.install | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/recipes-xenomai/libevl/files/debian/libevl.install b/recipes-xenomai/libevl/files/debian/libevl.install
index c29a82d..7b06827 100644
--- a/recipes-xenomai/libevl/files/debian/libevl.install
+++ b/recipes-xenomai/libevl/files/debian/libevl.install
@@ -2,8 +2,8 @@ usr/bin/evl
 usr/bin/oob-*
 usr/include/*
 usr/lib/*/pkgconfig/evl.pc
-usr/lib/*/libevl.a
-usr/lib/*/libevl.so*
+usr/lib/*/lib*.a
+usr/lib/*/lib*.so*
 usr/lib/*/evl/evl-[!t]*
 usr/lib/*/evl/*trace*
 usr/lib/*/evl/kconf-checklist.evl
-- 
2.47.3

