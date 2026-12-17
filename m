Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528213;
	b=Slii8IRW5+ZBzDGZEY7MzEx6SPjmTfVgrzXRZbArP2N63u4ZOl35gMshBw+G/mODrnTD
	 I4mKfMv5Ejgf49UDxbOZJVooMAxFenIs0w3uuVUWl49raqQnseW0Qj+G1PWEU8WC65FjV
	 sJ77SvEWuVvKJOLS/OttvEiPiTye3eMBxKLzExuuxkJfceE4efoZqU1sZ6lwlqml395Fu
	 c+sFWWXWCM7XepOff4UYqaz3DDg3wNWfebaf/IXKCK/ohh2P8KM9DP+kPaCCekHATFZXn
	 z6qDEvuMuppfF33qgvDnPcSAeK5W9YNfRF+Bz1XMpaDhFFas/0H7lbvbQrpqVoXF9nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528213;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:X-GND-Sasl:X-GND-Score:
	 X-GND-Cause:X-GND-State;
	bh=wuyEv5ee6SwkXHOV19byps1tlgk3HYEqG7PLhRlh/As=;
	b=bnhwjVp70oSrG8QdfZ2HJ1S5hzMmtCaEqOhNFlJwugbWZezDIGWRcXB6MSt5tiymf3/f
	 xvEmlp1vf3Jxonfv+cVd/sxGAf7hEmLZdgEz34A/DbwXYd9p/jBiDx9Mn3wkyVuRqjZWB
	 coeyI96e26efjEprPajRs7R61+KiMrEm4zQg9qnd5lmezHdwt4c2an8Jrs8x28CljSssz
	 BcLE5Jm0Uy0F3IKSYU08JSIIMFzf80LwIyeaQEnIh7FfHFZ3RPIrrjic5hnuZAMCtBPWD
	 CJOg83YYbMo+4lOn/XoLVrxb/7WMlIfGjWNjm06V26BWVnVWnQS3UbvdjeT02f215vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=X31aUAwN;
	arc=none smtp.remote-ip=217.70.183.201
Received: from relay8-d.mail.gandi.net (relay8-d.mail.gandi.net [217.70.183.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A874606A33B
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 17:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A874606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=X31aUAwN
Received: by mail.gandi.net (Postfix) with ESMTPSA id 0F8BC3F50C
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 17:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1797528211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=wuyEv5ee6SwkXHOV19byps1tlgk3HYEqG7PLhRlh/As=;
	b=X31aUAwNTWh/qtIo/ucNc/dkalbPbEd9emszCmPbhULDiigtzVtl4le0Y3il+KleQ+IhIC
	Gf+P1m59p72L7aU5TUIZ1KyZHu5p6Ss3IGnnBFBFkhWYNkWFbCirTRoI3bzZuQwmIa2OnK
	axj+K3UDJLjQMLkfqwSa0V5rUqL+MuoN6vcVfXxHh8odb6SbfM9Gu6PSEX29XQDhemBTes
	t9VfYY2WcGppxwv3CVKFRXA2r2QyAXfK+VBdex7S9ZZm8Ste+ZeG9le4vqCkr0qpmcthH3
	RGnOuey6v2FIkzf2LqaRnVl+c+hY5LMN0jEA3bcJI2yBzKaDQDvsTTcgTz7TJA==
From: Philippe Gerum <rpm@xenomai.org>
To: Xenomai <xenomai@lists.linux.dev>
Subject: [PATCH] entry: irq_pipeline: don't check in-band state from oob
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 18:02:40 +0100
Message-ID: <871p7fyg6l.fsf@xenomai.org>
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-GND-Sasl: rpm@xenomai.org
X-GND-Score: 0
X-GND-Cause: dmFkZTE3Qw2W/zMR/fjNcVFMQ+F8CMr2TaiY4MMSEc21rsoEcxlf5GXccufePVws3Ui0t3HIjncKcfg2OjBQUFnvn5m2RSXdS7Kq43bTsf2tRydK6ppmCQRHspqdnJOuxaFW+iI7SWA3zukM+g6Em8fgcLDafBKZQp8jojBsJ/bPp5SHZ2X2gTEHihKqOytZWKJEcdeVS+MKYGIRbF68pUp9haYl/hiyWEf01l92QhPomojx2YcRxLdp8MjhVem/8uGj1Mu4ll2G3kU1a5N3k5EpcQUaA+F2FG2ikg3G9aXHaZvDFk3KPBd+Drqx7kKZF9lKUqapbAufALYgplUf8STiducLO9jGsxZ/Cv7fVHsdPh7pIDs3RQunoPxd6QVRX04BgR45mtPosVXVyC16eo4h/aQdKHmamAC5hTI02tPXeNAOYs6XVIW8zPHvkUkYc7dCHjK7q/51GQMB6Kcuc6aeQ5dJiCTHFfVCOetuXDs6UhG2tawolgTVD0HJ3WOWWpEka9v+T5LjB8Fp8CllD2zcxNu35MmTIcsEUVRyXtihPOyQHXwEEzmn/hmPHqN0hPBzOw08UQ0J6SVWybezdIxd0D+UDbMfg4VoGXfTH3vyDx01RwWEztLyaW57bMsgM/UnaDcrlg/58G99pL/izUlKfQ4qfOw9BkUIefWzDASLuuI9BA
X-GND-State: clean

This issue may cause false positive on user entry since the in-band
state is not relevant in that case.

Signed-off-by: Philippe Gerum <rpm@xenomai.org>
---
 include/linux/irq-entry-common.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/irq-entry-common.h b/include/linux/irq-entry-common.h
index 1cc43d1cde3f1..eb1720d6c75a4 100644
--- a/include/linux/irq-entry-common.h
+++ b/include/linux/irq-entry-common.h
@@ -337,11 +337,11 @@ static __always_inline void exit_to_user_mode(void)
  */
 static __always_inline void irqentry_enter_from_user_mode(struct pt_regs *regs)
 {
-	WARN_ON_ONCE(irq_pipeline_debug() && irqs_disabled());
-
 	if (running_oob())
 		return;
 
+	WARN_ON_ONCE(irq_pipeline_debug() && irqs_disabled());
+
 	stall_inband_nocheck();
 	enter_from_user_mode(regs);
 	rseq_note_user_irq_entry();

-- 
Philippe.
