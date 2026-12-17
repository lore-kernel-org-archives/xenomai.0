Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542552;
	b=vu6qWYK5VIphH5NU7YFcHybfskLA22bIMqUPqnkrFxUhht20IautzL5g2FU2Uem4PEcT
	 t/4+djcbVas2VuSj0UhyPBb+M9AQfYkI47YK45JInA0+Rm1vovcd2Yr1dNlyhLQQzadwx
	 fB7LbvCNtlXI7ZC7Q/fSKyN+w4br5u7b8I/WNzz66z/lvPdrb7OQT5eQhr8fWNM2QEXBG
	 7ZaGYv0uQ5Qkp9nPxQiZ5m1751twF4CKVdm95WtGZodZLsaU0LohSP1NZ7Nvd9/nOfaBo
	 xhE5d6roz3ch794KGpTwMxesEYII31lJF7gefgEXPTl9cvnj91knVlQHySY1lrLt9kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542552;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=qQ45K4MQuCjh16PsDkpmVibnGlCInuFN7WlIbzPOh/A=;
	b=EbX7CIifSOg7yiFAoOnN2RMcOfLuHwHdVsYU8kaTYajkf3Ie4Km690RhR/PTbaag04gz
	 AqiIikaCgENa9nGXzd/tFh59NgzlTGF93l21UUugvPzugJsGzzX85v2NKMQdoMgX5XMBd
	 1x93X/wc6dsDNg43c2mQhgVAL6Kk++GRYoPzLlTSyGJQ2VzZXzaykMrdVNjJllHMBRQa1
	 DaTOQsJVIJaog+4prTL4X3WYgWvZ6qWtIxcTyaB47zfCyMbgEGIhtmZRosrPue+MqtBNg
	 vZdgT2KmFOBFAJJMDH+w8edq/uKki62bxpBEfQgyEWIJm/f3JkbY6NnNh3UMPB1LvAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=GglF3tBL;
	arc=none smtp.remote-ip=185.136.65.227
Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA181606A31D
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 21:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA181606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=GglF3tBL
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 202612172122276137100a2300020718
        for <xenomai@lists.linux.dev>;
        Thu, 17 Dec 2026 22:22:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=qQ45K4MQuCjh16PsDkpmVibnGlCInuFN7WlIbzPOh/A=;
 b=GglF3tBLfLob3ZygR+oa5vPQMhp7s9Svd0Ih/jS8Hc5+mGk3kDfa5eZapweaMtgvW+VJXP
 3tjLS3koQmjssiuiJKiyUVAvpUlPRMKNeJkwYsKx46U1pA2I6sJWaJVoV9lQP4Hod2dPl6XJ
 2+buFSlXDEKy+DJ8FSM5V+Qn2sxZZTXbd66QUdtTKVR7S7Wo/PFNfRg6gPHkfJHvEvrSqbEh
 iHyAlKNCdm9n1x0bpsJ+AM8cwtDkrSxIMP0M30FzSX2YfT0Wtdh16xOjw4HNcZJ8x/1B1zax
 sFxKH2fy1a7LjLUE7clxUmmvxqf3VXRZ6wREWR2BKoB4lILCwhwbItVA==;
Message-ID: <e06abdf67a57c12f29d5be15a629b798628181e6.camel@siemens.com>
Subject: Re: [PATCH] entry: irq_pipeline: synchronize in-band irqs on user
 exit
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Philippe Gerum <rpm@xenomai.org>, Xenomai <xenomai@lists.linux.dev>
Date: Thu, 17 Dec 2026 22:22:27 +0100
In-Reply-To: <87a4m3yg7a.fsf@xenomai.org>
References: <87a4m3yg7a.fsf@xenomai.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-68982:519-21489:flowmailer

On Thu, 2026-12-17 at 16:01 +0100, Philippe Gerum wrote:
> In-band interrupts may be logged while the in-band stage is stalled
> with hard irqs on before returning to user mode. For instance, the
> core may turn hard irqs on from its RETUSER handler, with the in-band
> stage stalled.
>=20
> Synchronize the log on the exit path to user mode, the way we already
> do on return to kernel mode.
>=20
> Signed-off-by: Philippe Gerum <rpm@xenomai.org>
> ---
>  include/linux/irq-entry-common.h | 24 +++++++++++++++++++++++-
>  1 file changed, 23 insertions(+), 1 deletion(-)
>=20
> diff --git a/include/linux/irq-entry-common.h b/include/linux/irq-entry-c=
ommon.h
> index 5e91fbc60d502..1cc43d1cde3f1 100644
> --- a/include/linux/irq-entry-common.h
> +++ b/include/linux/irq-entry-common.h
> @@ -179,6 +179,22 @@ void arch_do_signal_or_restart(struct pt_regs *regs)=
;
>  /* Handle pending TIF work */
>  unsigned long exit_to_user_mode_loop(struct pt_regs *regs, unsigned long=
 ti_work);
> =20
> +/*
> + * In-band interrupts may have been logged while the in-band stage was
> + * stalled with hard irqs on, play them back before leaving to user
> + * mode.
> + */
> +static __always_inline void sync_inband_log(void) /* inband, hard irqs o=
ff */
> +{
> +#ifdef CONFIG_IRQ_PIPELINE
> +=09if (unlikely(stage_irqs_pending(this_inband_staged()))) {
> +=09=09hard_local_irq_enable();
> +=09=09local_irq_enable();
> +=09=09local_irq_disable_full();
> +=09}
> +#endif
> +}
> +
>  static __always_inline bool do_retuser(unsigned long ti_work)
>  {
>  #ifdef CONFIG_DOVETAIL
> @@ -216,10 +232,16 @@ static __always_inline void __exit_to_user_mode_pre=
pare(struct pt_regs *regs,
> =20
>  =09lockdep_assert_irqs_disabled();
> =20
> +again:
> +=09/*
> +=09 * Synchronize the interrupt log before the work flags are
> +=09 * read, since an interrupt handler may ask for rescheduling.
> +=09 */
> +=09sync_inband_log();
> +

If I'm not mistaken:

syscall_exit_to_user_mode
  syscall_exit_to_user_mode_prepare
    __exit_to_user_mode_prepare
       sync_inband_log

At least in this call stack I couldn't find a running_inband() filter.

Only looking at sync_inband_log(), without following all the call
chains, maybe we can express somehow that this function is only called
over user space, and when running inband.

Callers - maybe except the one above - seem to take care about that, but
maybe a WARN(), BUG(), ... would help to express that.

Florian
