Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223390;
	b=Pho43/hrj8fSYrQyQT/QL8eBxOrCDab7RvmiPAyGOm/X8b0Z+q021VMUp+5ImM/as/R4
	 x3uL/PHX0fbNdA0PTOTeHrnzEKJiv2leRv6X30VB2OzZqTWhgdkP2sOG+2eQvNZwdyRtb
	 fVpfM5xnHqN3XDIlraLVhmRJblumlGp9hnly4ydlXLeETHieAOcgnsc76bLkMHoUo2fPY
	 VvfENQspCt6b/98bEDP8Z7oZtFqVq0mpRttXIqrAAa/51Ja1qGs65w9wE4HqkFr/CTTdy
	 WxBwMBiYTp1meyOkAVBaNvrNuFa3xRn5fBpOHM/yQbkyjsYNO/kRm9L61AeG6G9pDpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223390;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=HNxXpqex5t5TjGRZPvq4g+vWIlK50PESFoh7mHMQ6dE=;
	b=3BHvgrL+qhpfyZwzpdrSRv9HwwScV6czCovh96MIOHqGf/9aVQOAS+cxbCgxLZGSY862
	 BvYEQtslhAsBxArZGnbncoh2UJS/acqv1y9CU6sA/fMUv7dcNkUC6xDaRCXF2VUGKjp0s
	 UiOvzqv/HgDTB+yHtEVhOES91mUQz88VKqGtrUOHz7zZddwHXJoVQP2pQuXOPwMkO4ql0
	 PNjFRwDYwBs2xFrA5z/mR8llFenpup0Q2PCOxGZNwTqrJLn4dAVZQ4itqeSimhq+ELRPD
	 x+Z9a8dSDerOE0DcNnIFpoD6ykjMXcOSXK1YrMloJ4zqwgrb401awAgsJbR8g7pwdYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=EasH+hqh;
	arc=none smtp.remote-ip=217.70.183.201
Received: from relay8-d.mail.gandi.net (relay8-d.mail.gandi.net [217.70.183.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4406606A31A
	for <xenomai@lists.linux.dev>; Fri, 25 Dec 2026 18:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4406606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=EasH+hqh
Received: by mail.gandi.net (Postfix) with ESMTPSA id 7EE6F3E80D;
	Fri, 25 Dec 2026 18:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1798223380;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HNxXpqex5t5TjGRZPvq4g+vWIlK50PESFoh7mHMQ6dE=;
	b=EasH+hqhHcRY9m7mv3jB0+IZjYQlOx6z8RoWtYCyB/PtbTz7mWHFP1QFYXDcrT7hLLUG7r
	bo1+eL3KXfPaaWfCsSVeDj6RsRWAQg/UIY0oLTibBjm8VIKy6KvrUjkzzzjDIzntVZF3ty
	cM5ILnxbTB8pzs81kyfxBLq4gAsnmdF2axRKP3jUEiwyH10d2QLWT/Jg2Bfb0R7bIDyROG
	Dwf1oxXXGgbgYxG62fw3kIioTInEwWGq8X+ChQbqw0Bmb3HmFXgQh1UPFVBfs0d59hwr+C
	nixFWaT7ub12/aPcd+a8Wxwo0uyrSMnn6QnpqDCAEwu5fwjUi0COOD3JVp9tQA==
From: Philippe Gerum <rpm@xenomai.org>
To: Tobias Schaffner <tobias.schaffner@siemens.com>
Cc: Xenomai <xenomai@lists.linux.dev>
Subject: Re: [PATCH] riscv: irq_pipeline: fix endless trap on oob break
In-Reply-To: <871p7axwqu.fsf@xenomai.org> (Philippe Gerum's message of "Mon,
	21 Dec 2026 20:24:41 +0100")
References: <87mrq32ar9.fsf@xenomai.org>
	<831dfe55-0b83-4b13-8c0d-ba7d82411b7b@siemens.com>
	<871p7axwqu.fsf@xenomai.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 25 Dec 2026 19:29:40 +0100
Message-ID: <87mrptw6wb.fsf@xenomai.org>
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
X-GND-Cause: dmFkZTGZVw3NjKkWAFIXcEXjPmufJJ/dJ2nnP352wmk4CJgKB3wtXLjsjiH21UySPl0g0bjFiLmD1p621Mc8mo9tgl4rotzzdtlU4LbnitHhh7Ixt1c8/UIXXi0F/pNUKR1fYHWOkbVBxyCBHZ/tuDPAtbvwpdnK42Y9oR8p1rkfvGAFCeOw75m3HTcpRGsPWbCd+4mcQ6h368a92yAMZA9y5q8GH+D6V+14RA1wFdvyx77CjfeUE2vx5SnsAZVEkFQOjoIfKKORzKDO6lNJvIX8Ym4WV8PtfO9ZwYLlHPYygJzpTT0HthEv6tFN8n3Aj93FLlbIUNOMuw34nvbtH7KE22m5SP3RCCq51o8wAlHFGkUvN4ApLvU4MsqoL4GSUiBaTyAelRJx6roC0Xiy+k2XM4mtklCh4yBG4UFdBUmMowvrVDundpre9ZrYQQFOyOki6WMWfTYRhJ3BkDM3rfnAAR5pXUz9wZlbTDh/VEpuMt5ccmuX5vsNN2V+inPwsEfMsgrgSrxsJcpmdpYARtC43ukwFDTmJSHDADIFpd7Au/C077pnh0OQAOEC3jJFJ7OcDfJBCDi/D46S/d770yKGeJtGBJcMu9f4DHynb979Y56poG5F8XO+dqYUzvKcxzLNvhvEFLUyRESJdd4W3OVsYvgIxRoJkWhvCuGS+26gMcA6rg
X-GND-State: clean

Philippe Gerum <rpm@xenomai.org> writes:

> Tobias Schaffner <tobias.schaffner@siemens.com> writes:
>
>> Thanks for the patch!
>>
>> On 12/17/26 17:39, Philippe Gerum wrote:
>>> A failed __WARN or BUG assertion on the oob stage locks up the CPU,
>>> trapping forever on the same break instruction with hard irqs off.
>>> do_trap_break() runs handle_break() only if the companion core
>>> switched
>>> the current context to the in-band stage. This never happens for a
>>> kernel trap, which is handled as an NMI, in which case the core denies
>>> the switch. As a result, the assertion is not reported, and epc still
>>> points at the break instruction on return. The same goes for any other
>>> kernel break on the oob stage, e.g. a kprobe.
>>
>> This is different from x86 and arm64 right? They notify kernel breaks
>> outside of NMI context so the core can demote and run e.g. a kprobe
>> inband, aren't they?
>>
>
> x86 and arm64 indeed notify the core in an attempt to flip the stage,
> but arm64 breaks on WARN() with DEBUG_DOVETAIL on, because switching
> in-band triggers a warning which nests indefinitely. BUG() on x86 enters
> an #UD loop AFAICS. I'm still to check arm32, but I'd say that the
> WARN(), BUG() and kprobe handling over oob may be broken in a way or
> another on every arch ATM.
>
> As a corollary, in_nmi() not returning true when running_oob() does is
> another problem we have to look at, because at face value, this looks
> plain wrong logically-speaking, in_nonmaskable() should not even exist,
> simply because the oob stage is merely an NMI path to the in-band stage.
> Now, this change can't be done in a snap, because the blast radius may
> be significant, although this would have a clear upside as it would
> close non-NMI paths for oob contexts which they could mistakenly take
> today. Some portions of trap handling have such paths.
>
>>> Report a failed __WARN assertion directly from the oob stage, then
>>> resume past the break instruction, the way x86 does. Die from the oob
>>> stage on any other break.
>>
>> If I do not miss anything, any oob kernel break that is not a WARN dies
>> with this patch. Including the kprobes. Is this intended?
>>
>
> Yes, but not as a final implementation, see below. Bottom-line:
> considering the following matrix, not every arch is doing the same
> thing, some crash, some recover gracefully, some enter a dead loop:
>
> - Event: WARN, BUG, kprobe, other breaks (KGDB, notify_die etc)
> - Stage: in-band, oob
> - Originator: supervisor, user
> - Action: demote or stay oob, splat or not, oops, kill current task
>
> Preliminary tests show that cleanup and alignment are direly needed in
> this area.
>
>> I tried to address this in in patch 2 of my series [1] by running the
>> handler anyway. But that would mean kprobes run oob, which may also
>> not be what we want.
>>
>> May I ask you to have a short look at [1] to help synchronize our work?
>> I would repost the series only keeping patch 1 and 4 for now in favor
>> of your patches.
>
> I'll have a look.
>

In short, agreed on #1 and #4 (v2), I'm about to follow up on a separate
thread about handling kernel faults over oob.

-- 
Philippe.
