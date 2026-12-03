Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278976;
	b=T6qoRKok3sMU7qFcoPxddsR/B+snTtRnmx1riy3OwNPepNRf+khoJOjyGcuoHqyveQep
	 A0b8bzMrVQMa4JXwv2KQyZKHz0otR/2RYP9HlbyMIkPou3YAddzjoYSK/3V02n+Z5VIWQ
	 vRnWVKSxJtPXBVuO/6Lq4ASjx23Pl3/Jlka7/PDx/Lm0sJK+UNkLIh3qelmAmdal6TNHU
	 9j7JuelXV8SYW1H/TxoKZfPzWt9Z74Zgic6PL1JjNQHcUGee7QPKMU+8y00Qikz/gikT3
	 gq3PA2d+y9TODIJ0jRpLnlk0Mur4ovbsP64yXClAHYmcEWhM+tfDR2IlhmMHxuVyQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278976;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=/RAb4P3n7asvcsdrwQlLJ3N7WBCmEWlcjO8zqmPLJII=;
	b=EWA+EzFgeeEIpR3ltDewc5hLM7p1RjK2DaIMyLv2xa6s7ZZYsSUQ1vpO6c9qVDz4h2rD
	 WAy40C4RfNCJ3LEqNzGfBEnrUpyUl/agxlrrYbRFgPeUqyi3c5Yizle3oM9w3/YQsXMjH
	 UkYxq1BwMYCaROd3zYO1ghLhNWdOQXQ+zmBtNB9yGhLVs74LnODT7ElEqYOBZFO5B3ntV
	 SxhzZYPyZOjRA/ULO4Vk6S6HFsvUtNcijfoj7io0IEJcKiEDpeaaEr8LnrI8AGzYhoaEL
	 1OXsh81GoHywlZZWWBLV41IzcasG4bhmk6DbaeqHut/LaqmGUEAxX8AD5Bg/PfV8c5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=I2fJk1HS;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F62F606A330
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F62F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=I2fJk1HS
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261203062247a7fdfc560500020710
        for <xenomai@lists.linux.dev>;
        Thu, 03 Dec 2026 07:22:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=jan.kiszka@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=/RAb4P3n7asvcsdrwQlLJ3N7WBCmEWlcjO8zqmPLJII=;
 b=I2fJk1HSJtqOnDqjuLTwHcmYpWvEcIxElhn4OX6bV+RAWwmh5iVK83VLgIwGSo37sWxRos
 rwbvS/QXXQiqfKhDay6p/OMZQpRAQg7XoyQqUJYiT2tPPjkSAB+KVjuxm8BvE42UAviRdqi0
 jMak+7glyA1zxF/SJ6BySsIGV64PKNbQAt1zpOa6orBlRyXwpYXxPZ0xZwqwNf7KPkqPPGCN
 UVbfgHefFtcZi0OIQuGCfAuq3i++A4AngNpy26ZOeacVxIjrNeVWst5WR/JcahZIxXDXIQs3
 v9I26C2YFBENv1jacP4WxIWrK30vN6W+d4x/bawduj9ZgyBvey3Hf3qQ==;
From: Jan Kiszka <jan.kiszka@siemens.com>
To: xenomai@lists.linux.dev
Subject: [xenomai-images][PATCH 4/6] kas: Fix xenomai-4 version selection for linux-head
Date: Thu,  3 Dec 2026 07:22:44 +0100
Message-ID: <f1fd6075d44c1d4c43231138844d9c26ec9f8127.1796278966.git.jan.kiszka@siemens.com>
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

We weren't building the latest EVL kernel due to this missing selection.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---
 kas/opt/linux-head.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kas/opt/linux-head.yaml b/kas/opt/linux-head.yaml
index 795f8fe..720b254 100644
--- a/kas/opt/linux-head.yaml
+++ b/kas/opt/linux-head.yaml
@@ -1,7 +1,7 @@
 #
 # Xenomai Real-Time System
 #
-# Copyright (c) Siemens AG, 2022
+# Copyright (c) Siemens AG, 2022-2026
 #
 # Authors:
 #  Jan Kiszka <jan.kiszka@siemens.com>
@@ -15,4 +15,5 @@ header:
 local_conf_header:
   linux-xenomai-version: |
     PREFERRED_VERSION_linux-xenomai-3 = "9999-%"
+    PREFERRED_VERSION_linux-xenomai-4 = "9999-%"
     LATEST_GIT_BRANCH = "latest"
-- 
2.47.3

