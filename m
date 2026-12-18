Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585383;
	b=ol041TjnDk/tsePNt7STt6u2HMeR1XbJfL3UL0XbwzsCQN4/N0VjgXbGpHjrxrMTg0/i
	 vV1nYCgG3eORTJQ/kPGyj/Jtp6FjDwsleV/hLSrCDU/w/GmSS1UolSZDbjA3SIpQYz6Lk
	 4TjUnhkK12zU1lx5C/nFm/x1Ss/AkmgseaEe1zYbYBEJcwoGyv8WqM3QF+t2F89STIyig
	 c6ovaaf4ir8/Fv0BxhkVBf51e3p/9CIvZMvGo8odVrYo1ZnY5VPSne1/l/ZGSSgEWMG86
	 uDk/7BGdbPdrrBI1r6Ct1gmGgimWzQ15RIt+gI3g3JYNktHBmWy5GYMp7/CoPPpWIGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585383;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=DyTPvP1VuS/1swn5cQ+/JATbLGmO+2V2IxVKPml9uow=;
	b=Aga0ynIw9X0bTo/5OmLvlcLpfSwHjsQXqt5vTMVelt3uHzQZzjdWGuzEf3/m+iMhxin5
	 SH3p2y9Nt03fpV01ZXIDuCA2vknwcrP/iZMde2nQC4MgvO9K5/AoI4j2uGVMnW2/Jwp02
	 cEkYAsl9HBoaBLdeKAIwvTHKM85duuIVFeOgwT/39wWE8BWA6LEjEpJT6wzo7DEu8bKlb
	 FHXbu6Z0E13XcMLKOGJyGdTvfQdQz+YJ9ujG2nY75c4R+LlDsVX/KXoQHra+C0ssy1PXs
	 3Ikok+T+D9RxtfTgoLP/Km8O+wlJY6DSj772d7eT73+pwTyjTgjGCRjeAOm4ZRqvAMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=GuB8lwti;
	arc=none smtp.remote-ip=217.70.183.195
Received: from relay3-d.mail.gandi.net (relay3-d.mail.gandi.net [217.70.183.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2695606A33B
	for <xenomai@lists.linux.dev>; Fri, 18 Dec 2026 09:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2695606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=GuB8lwti
Received: by mail.gandi.net (Postfix) with ESMTPSA id 76F091FCF0;
	Fri, 18 Dec 2026 09:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1797585379;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DyTPvP1VuS/1swn5cQ+/JATbLGmO+2V2IxVKPml9uow=;
	b=GuB8lwtixraIVAWuIkGevboRxBCwxYXpjWAFZxoOPVKAjpAxqS+ADXi2CfMs/OwA7o6S3v
	Z7KK3a1nTkKfkaKRad8rnh4wB1YHoPxTSN44MvOzXCtfNVcgsUG8dQy+47CWLiqP+Dv2vo
	Zy5v6YLxysu/67vvvSwjuoh9u35rMKu24MDH83+ViZaLhfW/DI9WG+GtYrmA3MIyzCGbaB
	lGDXlHTuJSG8cswVH8inpAaTEK95UJZ7SnHO0udqtmOU5yFzITUopRtpn8p2UO9P3PyAR/
	HO+kcBFDli3Ha7GV4hx3t+0AegV5IxB7mUzWodMHrob4e/nX1mzrufOokqi8HQ==
From: Philippe Gerum <rpm@xenomai.org>
To: Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: Xenomai <xenomai@lists.linux.dev>
Subject: Re: [PATCH] entry: irq_pipeline: synchronize in-band irqs on user exit
In-Reply-To: <e06abdf67a57c12f29d5be15a629b798628181e6.camel@siemens.com>
	(Florian Bezdeka's message of "Thu, 17 Dec 2026 22:22:27 +0100")
References: <87a4m3yg7a.fsf@xenomai.org>
	<e06abdf67a57c12f29d5be15a629b798628181e6.camel@siemens.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 10:16:18 +0100
Message-ID: <87v74r2bkt.fsf@xenomai.org>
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
X-GND-Score: -100
X-GND-Cause: dmFkZTGny6N6eWfC0W8fyEhUdOpPE8+4na6rd1/Xeh5IZICl7ctORNh+ewOmO4wLWNsh3S53/YUCvE45cpi5xKe8BOfaFxBFJ7sZzrt1//9gJB0CeZRcNk7dmR+Uj6EL6fIIimx1/ayMxOO5pd+wuOVUUrZ5dSdeM4ASiJxhYyy+HCC23c3YOioaKdVp0UqBl8VERmAFd5fawGg7e54pIleT/4ujALtxRyzZeF5kdp52xfyteyvY/wAwn1DkOCfVbIlvV7qvuebXoZb5qGvPN9PBvG7Y1vrCx2bNSdPQJ803qlqbisnC0CtDyXMG4Dx46QRN4yVvFC6UqQL+2r1dac/SkBNChkKD6bQ2s0gcFvxP53GE1augjFXHsyoDfQ8SCKOCeYQT6mDggY6zfJcw6HM0gZmFQ4ciajpCy4/jaTa4g/DWGJcfYOOBNha2rG2kOGw1pLbdk4S5iS/aoKzKTX1oEk6uxtgQL5i41fL6bh3aP9wj359OV8yZ50XJMWL4NE4x5E6i9LeW+Mxyqo1rjoVfvzg7tgxAj+lWXZ37tBIPMEx//FcbVrJKfUcNHbHgTx5rvp5nNhvAIASaA4CutfAI/oB1ZPUlYEmVg4KpsXAhtStNtYDy0adibYtGcziNqG0cs3oTYUryDsch0EtWwdN47DA8gOhz3C7l4R8J23cOBc/FHw
X-GND-State: clean

Florian Bezdeka <florian.bezdeka@siemens.com> writes:

> On Thu, 2026-12-17 at 16:01 +0100, Philippe Gerum wrote:
>> In-band interrupts may be logged while the in-band stage is stalled
>> with hard irqs on before returning to user mode. For instance, the
>> core may turn hard irqs on from its RETUSER handler, with the in-band
>> stage stalled.
>> 
>> Synchronize the log on the exit path to user mode, the way we already
>> do on return to kernel mode.
>> 
>> Signed-off-by: Philippe Gerum <rpm@xenomai.org>
>> ---
>>  include/linux/irq-entry-common.h | 24 +++++++++++++++++++++++-
>>  1 file changed, 23 insertions(+), 1 deletion(-)
>> 
>> diff --git a/include/linux/irq-entry-common.h b/include/linux/irq-entry-common.h
>> index 5e91fbc60d502..1cc43d1cde3f1 100644
>> --- a/include/linux/irq-entry-common.h
>> +++ b/include/linux/irq-entry-common.h
>> @@ -179,6 +179,22 @@ void arch_do_signal_or_restart(struct pt_regs *regs);
>>  /* Handle pending TIF work */
>>  unsigned long exit_to_user_mode_loop(struct pt_regs *regs, unsigned long ti_work);
>>  
>> +/*
>> + * In-band interrupts may have been logged while the in-band stage was
>> + * stalled with hard irqs on, play them back before leaving to user
>> + * mode.
>> + */
>> +static __always_inline void sync_inband_log(void) /* inband, hard irqs off */
>> +{
>> +#ifdef CONFIG_IRQ_PIPELINE
>> +	if (unlikely(stage_irqs_pending(this_inband_staged()))) {
>> +		hard_local_irq_enable();
>> +		local_irq_enable();
>> +		local_irq_disable_full();
>> +	}
>> +#endif
>> +}
>> +
>>  static __always_inline bool do_retuser(unsigned long ti_work)
>>  {
>>  #ifdef CONFIG_DOVETAIL
>> @@ -216,10 +232,16 @@ static __always_inline void __exit_to_user_mode_prepare(struct pt_regs *regs,
>>  
>>  	lockdep_assert_irqs_disabled();
>>  
>> +again:
>> +	/*
>> +	 * Synchronize the interrupt log before the work flags are
>> +	 * read, since an interrupt handler may ask for rescheduling.
>> +	 */
>> +	sync_inband_log();
>> +
>
> If I'm not mistaken:
>
> syscall_exit_to_user_mode
>   syscall_exit_to_user_mode_prepare
>     __exit_to_user_mode_prepare
>        sync_inband_log
>

irqentry_exit_to_user_mode() explicitly filters on entry. OTOH, callers
of syscall_exit_to_user_mode() are expected to filter,
e.g. do_syscall_x64() [done_inband]. If any, I would add a guard to
syscall_exit_to_user_mode(), protecting syscall_exit_to_user_mode_work()
from oob calls, i.e.

diff --git a/include/linux/entry-common.h b/include/linux/entry-common.h
index 9147156c70895..c91a257002a68 100644
--- a/include/linux/entry-common.h
+++ b/include/linux/entry-common.h
@@ -355,6 +355,9 @@ static __always_inline void syscall_exit_to_user_mode_work(struct pt_regs *regs)
 	unsigned long work = READ_ONCE(current_thread_info()->syscall_work);
 	unsigned long nr = syscall_get_nr(current, regs);
 
+	if (WARN_ON_ONCE(running_oob()))
+		return;
+
 	CT_WARN_ON(ct_state() != CT_STATE_KERNEL);
 
 	if (IS_ENABLED(CONFIG_PROVE_LOCKING)) {

> At least in this call stack I couldn't find a running_inband() filter.
>
> Only looking at sync_inband_log(), without following all the call
> chains, maybe we can express somehow that this function is only called
> over user space, and when running inband.
>
> Callers - maybe except the one above - seem to take care about that, but
> maybe a WARN(), BUG(), ... would help to express that.
>
> Florian

-- 
Philippe.
