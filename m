Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008461;
	b=Th8jqRtMMoFIdgTBMkuHcxLGtP/VgdEPuC7vgAyhY6Xt7mc83gseDE2aPZSbPBTvIWn8
	 eLvS4URKyGb7/oxoAAF/1PTlPeNKC9sUWQjvwrWOhqXnF6MNgg/ae2MLecL5P2RC7kIWi
	 USm++3StnrnI5LmCrzg5oZt45222qpPVuG/oUhMXKDMfKD9cqvg82nAiBt0PCLmQAZKGR
	 iOHlxi+xWCpD2JIV4U7zYS5J1+1D3QMxI2EuBsfP3nQeGrl5Be2fa0skmq0lA5a1xtMoR
	 56457R9/JsWGrsV6rV7GJ95zUKSkgZSXJNebxxhLQ6CHwmSBeyQcG+Vel/r9+eI+2yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008461;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Z9SG6GxVVYEy+LK80rFeGjfFeSrFREUHcwaMoiyjnMI=;
	b=WpBhgRYZZyp7rFXY4a2jcUK59zkxhxcdWlad9nsFhs9XZq7JWpDAf3T+ZrX0zsDdwBRE
	 BOwAqf+bEYIXD17P7fcfp1vIyLJSVz/zqc0QQLxLAXTbIK7VxNILwb8Q2jd0gte5EgXUf
	 +eUCoualFReEwHDRtaMALc7O5YLTNqLxqMZQuHqfWS/iU5Gk6isVRN2pMapXRMuEU8sbV
	 wjj6PF4gwDFbz1tFE5Yfhyqv/kLPeTepM6CeLS2hA/EwsMrwF2ARwICvbY+5U4k/9ylRk
	 eXQAvdaQcCgiYi/R9AmWDRBgFbw6zrhFKqoEygVTfgLfdotc1KSGRtlGh6gMlSj7Mxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sinsegye.com.cn;
	spf=none smtp.mailfrom=sinsegye.com.cn;
	arc=none smtp.remote-ip=115.124.28.102
Received: from out28-102.mail.aliyun.com (out28-102.mail.aliyun.com [115.124.28.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6583D606A31A
	for <xenomai@lists.linux.dev>; Wed, 23 Dec 2026 06:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6583D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sinsegye.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=sinsegye.com.cn
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08119144|-1;BR=01201311R101S07rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0185218-0.00363866-0.97784;FP=12421617304639915057|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=liuyang@sinsegye.com.cn;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kUF4lmw_1798008448;
Received: from sinsegye..(mailfrom:liuyang@sinsegye.com.cn fp:SMTPD_---.kUF4lmw_1798008448 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:47:29 +0800
From: liuyang <liuyang@sinsegye.com.cn>
To: xenomai@lists.linux.dev
Cc: songjianwei@sinsegye.com.cn,
	liuyang <liuyang@sinsegye.com.cn>
Subject: [PATCH] rtnet: rtskb: skip rtcap_lock when rtcap_handler is NULL
Date: Wed, 23 Dec 2026 14:46:56 +0800
Message-ID: <20261223064656.984856-1-liuyang@sinsegye.com.cn>
X-Mailer: git-send-email 2.43.0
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

When RTCAP is enabled but the capture module is not loaded,
rtcap_report_incoming() unconditionally takes rtcap_lock for
every received packet, even though rtcap_handler is NULL. On
latency-sensitive platforms this adds measurable jitter to the RX hot
path despite RTCAP being inactive.

Signed-off-by: liuyang <liuyang@sinsegye.com.cn>
---
 kernel/drivers/net/stack/include/rtskb.h | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/kernel/drivers/net/stack/include/rtskb.h b/kernel/drivers/net/stack/include/rtskb.h
index 66c437277..71ef21881 100644
--- a/kernel/drivers/net/stack/include/rtskb.h
+++ b/kernel/drivers/net/stack/include/rtskb.h
@@ -782,11 +782,12 @@ static inline void rtcap_report_incoming(struct rtskb *skb)
 {
 	rtdm_lockctx_t context;
 
-	rtdm_lock_get_irqsave(&rtcap_lock, context);
-	if (rtcap_handler != NULL)
-		rtcap_handler(skb);
-
-	rtdm_lock_put_irqrestore(&rtcap_lock, context);
+	if (rtcap_handler != NULL) {
+		rtdm_lock_get_irqsave(&rtcap_lock, context);
+		if (rtcap_handler != NULL)
+			rtcap_handler(skb);
+		rtdm_lock_put_irqrestore(&rtcap_lock, context);
+	}
 }
 
 static inline void rtcap_mark_rtmac_enqueue(struct rtskb *skb)
-- 
2.34.1

