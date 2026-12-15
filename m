Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300661;
	b=YJDZAHoLFhbKfGEqvboSvgVj9mSP+IULX85Etl6tRlI4vjjWc4lBnG2tp1VQMqPpyUrV
	 6hKhFrSP9bcmubq0hDAhn3/xPwfTngzcUxU9MhRVy6btZsg/eY3Sq5t+2G975I3GNn92N
	 96BRwwoWjEzU4fWxAuofta8Vy491mwuG1mjjh8Cfnpd+RJOQiCGbPnMKbhSJH4LuOWuIB
	 Q+yHRh3fOYjUcsd4ot2oY2U/M17LhU0YrR3laHvgoJOVvcYxzD/P/M7EbF0/GUMPq2p3G
	 GXr/isOVy5GoEtbr19Z0pQJxWe2b49n7GSdqpkf1iGsfAOvGV3AA28+cWWKpIebrGaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300661;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Subject:Mime-Version:
	 References:Content-Type:Date:Message-Id:Cc:X-Lms-Return-Path:
	 Content-Transfer-Encoding:To:From:In-Reply-To;
	bh=KvmLpbWMFugFIvCq8nJvCfYh8pGwVZY9vQILz89wnyU=;
	b=Ffc6oqASCiqkwPgtS+sM1TBynPUBybd23sQDQrUukFzL4ndRO4n3MlbJPLQNWPKkMOJK
	 4wYBZko1k/MiK0jdlE9ZcLfQ1BbbiBrBABVO/0w8uBsQEZzaZ5oiwJqn+st+IXaX185r8
	 QFSK0mkgWmJ/HuJ9TMp9yfTfw+zgPd5AXvfbjaPQIj3kYby654FK0/QMuLQzPklXL/762
	 8FhWQz3JciB4HE75fmc/OgcNOln/9Mb0lF17aVFEoV6bFAQ41hdD8e9eo8516uqotvw/c
	 /gdepQUf9ugkEGP5jVL+PZxj05FmZ03wtfK4LLTJDrURwrOjczGUPf+zFLZtu1UkCFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sinsegye.com.cn;
	spf=none smtp.mailfrom=sinsegye.com.cn;
	arc=none smtp.remote-ip=115.124.28.149
Received: from out28-149.mail.aliyun.com (out28-149.mail.aliyun.com [115.124.28.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CF2606A31D
	for <xenomai@lists.linux.dev>; Tue, 15 Dec 2026 02:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7CF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sinsegye.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=sinsegye.com.cn
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07441932|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00757516-0.000612419-0.991812;FP=12425848230010160241|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=liuyang@sinsegye.com.cn;NM=1;PH=DS;RN=2;RT=2;SR=0;TI=SMTPD_---.kO5-O5E_1797300653;
Received: from localhost(mailfrom:liuyang@sinsegye.com.cn fp:SMTPD_---.kO5-O5E_1797300653 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 10:10:54 +0800
Subject: Re: when enable rtcap the latency growth
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <ed7c43ef85386e7d9b7bfcd2895307dc2948cb81.2fc0a92f.aedd.4806.9b51.cf29d91f1949@feishu.cn>
	<e9de94ee-e36e-4cb2-9fa9-b967d79d02c4@siemens.com>
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 10:10:50 +0800
Message-Id: <ed7c43ef85386e7d9b7bfcd2895307dc2948cb81.218c9255.dfc0.4130.b486.6b58d2c17ffa@feishu.cn>
Cc: "xenomai" <xenomai@lists.linux.dev>
X-Lms-Return-Path: <lba+16b20a1ab+fb129e+siemens.com+liuyang@sinsegye.com.cn>
Content-Transfer-Encoding: quoted-printable
To: "Jan Kiszka" <jan.kiszka@siemens.com>
From: =?utf-8?q?=E5=88=98=E6=9D=A8?= <liuyang@sinsegye.com.cn>
In-Reply-To: <e9de94ee-e36e-4cb2-9fa9-b967d79d02c4@siemens.com>

Yes, It effectively implements a =E2=80=8Cdouble-checked locking=E2=80=8C p=
attern to resolve the race condition

diff --git a/kernel/drivers/net/stack/include/rtskb.h b/kernel/drivers/net/=
stack/include/rtskb.h
index 66c437277..71ef21881 100644
--- a/kernel/drivers/net/stack/include/rtskb.h
+++ b/kernel/drivers/net/stack/include/rtskb.h
@@ -782,11 +782,12 @@ static inline void rtcap_report_incoming(struct rtskb=
 *skb)
=C2=A0{
=C2=A0=C2=A0 =C2=A0 =C2=A0=C2=A0 rtdm_lockctx_t context;

- =C2=A0 =C2=A0 =C2=A0 rtdm_lock_get_irqsave(&rtcap_lock, context);
- =C2=A0 =C2=A0 =C2=A0 if (rtcap_handler !=3D NULL)
- =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 rtcap_handler(skb);
-
- =C2=A0 =C2=A0 =C2=A0 rtdm_lock_put_irqrestore(&rtcap_lock, context);
+ =C2=A0 =C2=A0 =C2=A0 if (rtcap_handler !=3D NULL) {
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 rtdm_lock_get_irqsave(&r=
tcap_lock, context);
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (rtcap_handler !=3D N=
ULL)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 rtcap_handler(skb);
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 rtdm_lock_put_irqrestore=
(&rtcap_lock, context);
+ =C2=A0 =C2=A0 =C2=A0 }
=C2=A0}

=C2=A0static inline void rtcap_mark_rtmac_enqueue(struct rtskb *skb)

> From: "Jan Kiszka"<jan.kiszka@siemens.com>
> Date:=C2=A0 Mon, Dec 14, 2026, 19:00
> Subject:=C2=A0 Re: when enable rtcap the latency growth
> To: "=E5=88=98=E6=9D=A8"<liuyang@sinsegye.com.cn>, "xenomai"<xenomai@list=
s.linux.dev>
> On 14.12.26 09:46, =E5=88=98=E6=9D=A8 wrote:
> > Hi xenomai:
> > =C2=A0=C2=A0 =C2=A0When RTCAP is enabled in the kernel but the system d=
oes not load it with modprobe, we observed an increase in task jitter on th=
e Intel E3634 platform. After applying the following modifications, the jit=
ter has been reduced to some extent. Is there any potential issue with my m=
odification?
> >=C2=A0
> > =C2=A0=C2=A0=C2=A0 kernel/drivers/net/stack/include/rtskb.h | 8 ++++---=
-
> > =C2=A01 file changed, 4 insertions(+), 4 deletions(-)
> >=C2=A0
> > diff --git a/kernel/drivers/net/stack/include/rtskb.h b/kernel/drivers/=
net/stack/include/rtskb.h
> > index 66c437277..e476b18aa 100644
> > --- a/kernel/drivers/net/stack/include/rtskb.h
> > +++ b/kernel/drivers/net/stack/include/rtskb.h
> > @@ -782,11 +782,11 @@ static inline void rtcap_report_incoming(struct r=
tskb *skb)
> > =C2=A0{
> > =C2=A0=C2=A0 =C2=A0 =C2=A0=C2=A0 rtdm_lockctx_t context;
> >=C2=A0
> > - =C2=A0 =C2=A0 =C2=A0 rtdm_lock_get_irqsave(&rtcap_lock, context);
> > - =C2=A0 =C2=A0 =C2=A0 if (rtcap_handler !=3D NULL)
> > + =C2=A0 =C2=A0 =C2=A0 if (rtcap_handler !=3D NULL) {
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 rtdm_lock_get_irqsav=
e(&rtcap_lock, context);
> > =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 rtcap_hand=
ler(skb);
> > -
> > - =C2=A0 =C2=A0 =C2=A0 rtdm_lock_put_irqrestore(&rtcap_lock, context);
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 rtdm_lock_put_irqres=
tore(&rtcap_lock, context);
> > + =C2=A0 =C2=A0 =C2=A0 }
>=C2=A0
> This would create race condition where rtcap_handler is read here as
> non-NULL, rtcap_cleanup is running in parallel, voiding the
> rtcap_handler and unloading the capture module before this function
> completed.
>=C2=A0
> But we can optimize the configured-but-unused case safely:
>=C2=A0
> read rtcap_handler
> if non-null
> =C2=A0 =C2=A0 take lock
> =C2=A0 =C2=A0 re-read rtcap_handler
> =C2=A0 =C2=A0 if non-null
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 run handler
> =C2=A0 =C2=A0 unlock
>=C2=A0
> Jan
>=C2=A0
> --=C2=A0
> Siemens AG, Foundational Technologies
> Linux Expert Center
>=C2=A0
