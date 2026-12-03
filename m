Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278976;
	b=SpVBQAuaqm51/L2L1/ZqnoPZtQKU2NhepisePebi0gpPkYkCRpM1ud4MvARZR4WRnBwZ
	 k6Il5T9GRPkXkoW2pHzjM48nqQ14K+QAa35BPWGQpvSxtqT05tzIx7M95UQ/DvheOj8Fc
	 mug737nhr11CAc5soBo3yFiuUTE4j/3IfjnmTkbg8zl9TGfbuEJqJqRS3zgGFnq7cNoal
	 BCU+kQhBewbHCAJ46ICXzXpK5Bu0fi8rghV2C1jEPNfFzkElMsHZRipxEINUEOwWT3qnM
	 XD3skoTswOBW+oL52ZPDg5C/N1/OXdwv7pniFl8CLllipxSDND2c3XEWYPrFOE7jRFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278976;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=+Q5+r7LPtKHGNgSoTCFEkzLOeAA6W1XxNbe9iVJacv8=;
	b=JQjXxkKSexK3U5uRMGqEO2ii1s5zC8nLFHIEowkg4Ska+8p4SBCaQ+M894XUWqGIpxWg
	 7sbSAS9Y/NgJs+xAJDcc322D5nf22LTGAMtugaZVngGelLGxuYyJW8nPeJijF1URm970X
	 k1ftb1VbKC5edRwVy3AMGL8cRVZmV40RY8WhHnMpLPMt3ty+EdI5BiMXD2GY6DvigbeJE
	 PjwuReiCMjS3PK4Wvflv6laNPg+4JqyZxIrXJlf6ECtJpM+IxVQpEee/z0Xv332U1ydjg
	 i3W2wS4vs6E22pvEdFIX3Bet5R381zDqPgzHYO/rsW2au21FSTl1p8mNSojLXlnJRCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=rjH1qrUC;
	arc=none smtp.remote-ip=185.136.65.225
Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E78606A32C
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70E78606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=rjH1qrUC
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 20261203062247aba405f14d00020713
        for <xenomai@lists.linux.dev>;
        Thu, 03 Dec 2026 07:22:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=jan.kiszka@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=+Q5+r7LPtKHGNgSoTCFEkzLOeAA6W1XxNbe9iVJacv8=;
 b=rjH1qrUC4WM0RHiA2md3Qh3kipAK0+lA/kWoLruhhnjWBGL+mEarKkNZrDm7KpVlQVuD5g
 TkiDw1IdoWpQUkUY63ebjzumzMJWrvY2lagkBKKX7pxBpoOZKurHVAurhGzz61cS+7A0LtOb
 WlQxSHRShbwVsDsYlAG1Fni9UTTYsvF1Sy5L7kWYrfWiUtsbjtscnGg4LUEiDpVJmF26db89
 CB61hhyPXehBIpQhwd4krzVchum9J75XEm1qbqEtLgD8lW6IDcEINTfibN2mLrcWZ8po+KLr
 ha2HCc7FqeT6zHSvq72pay0ZcZs2o+SunVbaGFJaDKsvyEh7hV813i9w==;
From: Jan Kiszka <jan.kiszka@siemens.com>
To: xenomai@lists.linux.dev
Subject: [xenomai-images][PATCH 3/6] linux-xenomai, libevl: Update to latest releases
Date: Thu,  3 Dec 2026 07:22:43 +0100
Message-ID: <7c1249639cef5aa0f3cc05a3cf68084315199841.1796278966.git.jan.kiszka@siemens.com>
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

Fixes stable builds at least.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---
 recipes-kernel/linux/linux-xenomai-4_6.12.bb          | 2 +-
 recipes-kernel/linux/linux-xenomai-4_6.18.bb          | 2 +-
 recipes-xenomai/libevl/{libevl_59.bb => libevl_62.bb} | 0
 3 files changed, 2 insertions(+), 2 deletions(-)
 rename recipes-xenomai/libevl/{libevl_59.bb => libevl_62.bb} (100%)

diff --git a/recipes-kernel/linux/linux-xenomai-4_6.12.bb b/recipes-kernel/linux/linux-xenomai-4_6.12.bb
index 249b485..b862c09 100644
--- a/recipes-kernel/linux/linux-xenomai-4_6.12.bb
+++ b/recipes-kernel/linux/linux-xenomai-4_6.12.bb
@@ -11,4 +11,4 @@
 
 require recipes-kernel/linux/linux-xenomai-4-evl.inc
 
-SRCREV ?= "v6.12.85-cip22-evl4-rebase"
+SRCREV ?= "v6.12.96-cip28-evl2-rebase"
diff --git a/recipes-kernel/linux/linux-xenomai-4_6.18.bb b/recipes-kernel/linux/linux-xenomai-4_6.18.bb
index 10fe5f9..7961c40 100644
--- a/recipes-kernel/linux/linux-xenomai-4_6.18.bb
+++ b/recipes-kernel/linux/linux-xenomai-4_6.18.bb
@@ -11,4 +11,4 @@
 
 require recipes-kernel/linux/linux-xenomai-4-evl.inc
 
-SRCREV ?= "v6.18.22-evl5-rebase"
+SRCREV ?= "v6.18.29-evl5-rebase"
diff --git a/recipes-xenomai/libevl/libevl_59.bb b/recipes-xenomai/libevl/libevl_62.bb
similarity index 100%
rename from recipes-xenomai/libevl/libevl_59.bb
rename to recipes-xenomai/libevl/libevl_62.bb
-- 
2.47.3

