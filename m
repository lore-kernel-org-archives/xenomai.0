Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278971;
	b=oTDxl0CJds12ccZKeTvflTPRhO/t3aqek0/C7fROXHgyo4mIDPnDLQ7ifBRKivFTR7cP
	 xaWTUP4IPaU76rJDisWm6CkhHevw0FwBD9RkFTmxXn/ZuO9mzF9/NaLvL30YwrISiY2ow
	 abyYmUiYNh3Z8JUQI1M+5y9Secj9WSCpOFUFRS1ok0r3n3wUR3P/g5oA1zfe7WfuopB7q
	 isCA7FP5iSxmJWEyyel3GzTMh8/qWUvsVo1msohxXYdB02eMluwv1WFAS5EwOxyrAdTqM
	 qtN/ooZEX1JlPE2wpnJ/tees4fGVCUf3dZFNs+tvxa/oBnNdAUzIfFsia/vYJZXiThg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278971;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=6bCRw8GBLkH7LSn8VRkUB+U0FGo4TPrm2cqMYBpYIAQ=;
	b=wuA4GxJ050LQB/Or5rPrxP3rEFvW0otPUeDHUB/yf53eYCClPqt6awSHV6DIyeNRbyLl
	 epVs6PmONjelKyh1PX9qKsFtLfZagtIHuBv3X52IwWh08rCr6v3r1hAa2rNlFAbcHf5j6
	 93ZNnWmW9N+S+kDHXWBdekYYjgEPPmakUsj3xy1aY9/5+QA5C/luCYJEYyp/rCckz15JE
	 Kr4HbUipOnTG2UTsZE3xY5/8MlShZ855RLTO4iJ62vL8x1+NDTgcagT2hwQ/u0sFG4K8N
	 xpJS9bdthbdAIoyqGfdYCdVmmfaCweAP7KKv5ZJYea8l2uTXBzPxBIvzr5WlKe37eVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=qEtSL8Nd;
	arc=none smtp.remote-ip=185.136.64.227
Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA47606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA47606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=qEtSL8Nd
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 2026120306224718328e7c5e0002078f
        for <xenomai@lists.linux.dev>;
        Thu, 03 Dec 2026 07:22:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=jan.kiszka@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=6bCRw8GBLkH7LSn8VRkUB+U0FGo4TPrm2cqMYBpYIAQ=;
 b=qEtSL8NduURWtxqlviJ0J2TaaqgQUL6ebpQUFkGNu8xEdnfRrvB5up1ncBWjd6Z74J/e5+
 2pr8hKS5XAbu+/wL2S0JjmvEcQhqcvFOfaDJvLWQzzLirS3jRh8NhEOEnI32/p5UXTl6v1u5
 4BA5BblIcrs8t9+1GBVNBPeDWz1JLX6hdnZcXpayLqqmYZe8fU4oAh9UASFHu5w0Y44iQW8L
 /PZCqqmg9jNjdCb7ZijYZPckvGJnluXG4mMyV05H6uLgCfK+G7Dq3MC5IDB05CKVJLpuQY5o
 A++Ieer/oV0iAeH6Pv3Wmj/NSDDu0gw98uV4If7mEXEZYPBefqxvEWeA==;
From: Jan Kiszka <jan.kiszka@siemens.com>
To: xenomai@lists.linux.dev
Subject: [xenomai-images][PATCH 6/6] u-boot-starfive-visionfive2: Use new U-Boot gitlab for downloads
Date: Thu,  3 Dec 2026 07:22:46 +0100
Message-ID: <aec9fb3580d825dc646246de6dcbf73693645e89.1796278966.git.jan.kiszka@siemens.com>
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

ftp.denx.de is often down.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---
 recipes-bsp/u-boot/u-boot-starfive-visionfive2_2025.07.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-bsp/u-boot/u-boot-starfive-visionfive2_2025.07.bb b/recipes-bsp/u-boot/u-boot-starfive-visionfive2_2025.07.bb
index 199932a..8911d28 100644
--- a/recipes-bsp/u-boot/u-boot-starfive-visionfive2_2025.07.bb
+++ b/recipes-bsp/u-boot/u-boot-starfive-visionfive2_2025.07.bb
@@ -10,7 +10,7 @@ DESCRIPTION = "U-Boot for StarFive VisionFive 2"
 
 COMPATIBLE_MACHINE = "^(starfive-visionfive2)$"
 
-SRC_URI += "https://ftp.denx.de/pub/u-boot/u-boot-${PV}.tar.bz2"
+SRC_URI += "https://git.u-boot-project.org/u-boot/u-boot/-/releases/v${PV}/downloads/u-boot-${PV}.tar.bz2"
 SRC_URI[sha256sum] = "0f933f6c5a426895bf306e93e6ac53c60870e4b54cda56d95211bec99e63bec7"
 
 S = "${WORKDIR}/u-boot-${PV}"
-- 
2.47.3

