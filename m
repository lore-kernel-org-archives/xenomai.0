Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238003;
	b=3RGbnzPYG4VjoAQFzmburYgWlTOBCzrilmyfo4szcY52zcAUdd8+JDP2dvDBZMUHWhJF
	 jKclGiEXpID6Sd/xoI5cJyyEqHQjz9NfM9pe8doXJd6egOFsSuuhW3CkHY8eu59xiqG+T
	 pYvRcFAmwDf5m67X4oyKLs0x87YOCxqzfphUzH3ttypOy2d911USklinHgKhhwA5BU44a
	 tDvnVKOOM39KPfTBj/vc258EddpBIlUUh+T0MCMPhVlRmamHkN/57FZVYpVwFY/kowxHo
	 T8K8Ex3QqmHU71+pALnSan+mXYv84YhhxdfwOspChtxB7uRe31I5H+gJCe8OQ0NWvKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238003;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:To:Subject:Mime-Version:
	 Content-Type:Content-Transfer-Encoding:Date:Message-Id:From:
	 X-Lms-Return-Path;
	bh=YOed0W4k21UaGPxcYzOf9WQvpqC/CH+Gb7AASevreuY=;
	b=Itb89LJnfH+FdMi0Y228viKjoLYXu/I/Pspp4kpUtsAMAx9KkfCL1f4o9eLylQF70Klk
	 ZezLDZqMIV692VIQOS9jJvUoWiohPZ942LYc1zS+miD/nrzz6dxrA0LCE7uH/WpwVkVhi
	 ea+y9amkMQYg9U7tWZehRRwcyhdrSYArk1bSqKmJKCrOPxHqELE+hp6JGXhVTnfYSwvNa
	 IQhLwpwHzU9qO6xNSiD1KHFvCeseJRimfmIOzPWRs7PUvxhHwWwkQo72PsyYJsV57sAW+
	 lUY74Et6E1EcpHIfxIJF94nGMoRQAz+/HtcMmFlGYw4WS4TjRxQVFlyuMUfuySQzHYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sinsegye.com.cn;
	spf=none smtp.mailfrom=sinsegye.com.cn;
	arc=none smtp.remote-ip=115.124.28.129
Received: from out28-129.mail.aliyun.com (out28-129.mail.aliyun.com [115.124.28.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F43606A31D
	for <xenomai@lists.linux.dev>; Mon, 14 Dec 2026 08:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sinsegye.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=sinsegye.com.cn
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08165181|-1;BR=01201311R191S11rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_news_journal|0.00721985-0.000995287-0.991785;FP=17028527083546854705|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=liuyang@sinsegye.com.cn;NM=1;PH=DS;RN=1;RT=1;SR=0;TI=SMTPD_---.kNNR5Qf_1797237990;
Received: from localhost(mailfrom:liuyang@sinsegye.com.cn fp:SMTPD_---.kNNR5Qf_1797237990 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:46:30 +0800
To: "xenomai" <xenomai@lists.linux.dev>
Subject: when enable rtcap the latency growth
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 16:46:27 +0800
Message-Id: <ed7c43ef85386e7d9b7bfcd2895307dc2948cb81.2fc0a92f.aedd.4806.9b51.cf29d91f1949@feishu.cn>
From: =?utf-8?q?=E5=88=98=E6=9D=A8?= <liuyang@sinsegye.com.cn>
X-Lms-Return-Path: <lba+16b1face4+286a31+lists.linux.dev+liuyang@sinsegye.com.cn>

Hi xenomai:
=C2=A0=C2=A0 =C2=A0When RTCAP is enabled in the kernel but the system does =
not load it with modprobe, we observed an increase in task jitter on the In=
tel E3634 platform. After applying the following modifications, the jitter =
has been reduced to some extent. Is there any potential issue with my modif=
ication?

=C2=A0=C2=A0=C2=A0 kernel/drivers/net/stack/include/rtskb.h | 8 ++++----
=C2=A01 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/drivers/net/stack/include/rtskb.h b/kernel/drivers/net/=
stack/include/rtskb.h
index 66c437277..e476b18aa 100644
--- a/kernel/drivers/net/stack/include/rtskb.h
+++ b/kernel/drivers/net/stack/include/rtskb.h
@@ -782,11 +782,11 @@ static inline void rtcap_report_incoming(struct rtskb=
 *skb)
=C2=A0{
=C2=A0=C2=A0 =C2=A0 =C2=A0=C2=A0 rtdm_lockctx_t context;

- =C2=A0 =C2=A0 =C2=A0 rtdm_lock_get_irqsave(&rtcap_lock, context);
- =C2=A0 =C2=A0 =C2=A0 if (rtcap_handler !=3D NULL)
+ =C2=A0 =C2=A0 =C2=A0 if (rtcap_handler !=3D NULL) {
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 rtdm_lock_get_irqsave(&r=
tcap_lock, context);
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 rtcap_handler(=
skb);
-
- =C2=A0 =C2=A0 =C2=A0 rtdm_lock_put_irqrestore(&rtcap_lock, context);
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 rtdm_lock_put_irqrestore=
(&rtcap_lock, context);
+ =C2=A0 =C2=A0 =C2=A0 }
=C2=A0}

=C2=A0static inline void rtcap_mark_rtmac_enqueue(struct rtskb *skb)
--
2.34.1

Thanks
liuyang
