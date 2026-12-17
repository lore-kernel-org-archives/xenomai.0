Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519322;
	b=zyhaTcJ+6OL98o79cg6Uvmy3jozHqzMTsHDgV2onlQxTr5SeYoVm5PqJBMKen8dS7394
	 g7WQn+thr/J5gVPg6L/hpx40F5979Pg9BvJE4gWHgaTi+hAN7FPZ09neugOFIg2w1PVGv
	 ihqKEhquNTgRwnZ0BCqOf5if6pbS/x5d490/qa1NnGvQ+Kn97wYQbttyB4iQoc4feXxC5
	 6DSe5FSPkBeX7tEPQ/cLCUgWNWTQ5Evll8IZiLBFv9hLedu+ZLWc4kSS4d7NBluaVaAfz
	 AYa0fTYmsqMQtYnMvfYGrfwCAnVDTzZJQ5CM+Cwes/f5FxoG7+Iwp4kqjekzYWjeNHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519322;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=yGKg9D0qpgOS5zn+bHVc31JjVgRRllTYuNEaAD6gRUY=;
	b=kWtG0AOwMF5PIXMSuep4dealS5oKUfl+LV42peKKzaIo9H4rSenDSV/op48HUZ9ScVgZ
	 VjcVOJS09awUjMFET+Io4CNUeGGNPpidCJYiRH98R06Td2zSCS7gxKjNkG4uq1OuHc1XM
	 yP9rZW862Pn3N6x6HC7zwtLg5qOosOVigNEVKgZdyGYJqDDUEaOtjXBU0jKgTXn2DmQWl
	 rmueSVOPlunQUDJYtuk+zijFn9YtjsTLruo9hVlLhd8Hv4Y62mF5rMgAK0rfNvJo2VXkC
	 Rpw69RIoHQwJ0Vs8nFjKoOEETesOWzqKeppcVtZusM9MU9bvQeYDnmCBaa3BXa/WyEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=lbaM+oXV;
	arc=none smtp.remote-ip=217.70.183.196
Received: from relay4-d.mail.gandi.net (relay4-d.mail.gandi.net [217.70.183.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AF8606A31D
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 14:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=lbaM+oXV
Received: by mail.gandi.net (Postfix) with ESMTPSA id C50F53EDDE;
	Thu, 17 Dec 2026 14:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1797519314;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yGKg9D0qpgOS5zn+bHVc31JjVgRRllTYuNEaAD6gRUY=;
	b=lbaM+oXVMciEQBa/b5tea6IlSp5Z4397orpksqjshtuucasCDw1zF9vXeSJ6flRDNnpllW
	h8/iRnyQLi4Mc+Pbd4MOxrdAzyGV7Yl/1LSlJ6VtmfpOStCJwmBgxqTh+/uicm6phucOio
	0huojkT98TbUlrxLsGoPy+q3p12YKB5AWv2qx4etlRMkCoMByNQWcLnBYGzM2waVP2Nuu4
	tHTDHvudWbV+NYiUe05pht7DGQC2iI+NDHRx06n3KwSRSOpa0HDkd3bFYCLwLGI5haTTQ+
	+3HHBGaewaEQpyWMM/hGngNqXxRSZRKnQG7+mU4Zs/wvgJBGka4zJ51+Fsd3Nw==
From: Philippe Gerum <rpm@xenomai.org>
To: Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: Jan Kiszka <jan.kiszka@siemens.com>,  "xenomai@lists.linux.dev"
 <xenomai@lists.linux.dev>
Subject: Re: Dovetail: Possible inconsistencies in trap handling
In-Reply-To: <7a4e528b7d85722f502dbaa3f8ea5ccdf3989f82.camel@siemens.com>
	(Florian Bezdeka's message of "Fri, 11 Dec 2026 14:32:06 +0100")
References: <7a4e528b7d85722f502dbaa3f8ea5ccdf3989f82.camel@siemens.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 15:55:13 +0100
Message-ID: <87bj6kyn1q.fsf@xenomai.org>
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
X-GND-Cause: dmFkZTFPwyvZaZmnriB6Pv6BrWo14q7Uoq3WH+EFtrzGI3eTKVs89R4aFIoid41Hbpl1j7l5175qtqDdunYzu/EDN6nhSAJEJLTQzLubXPUKDoxJiTd/nMmzez6SnqM9qosAIsjrkeWPrF5Pvwy8vjWruNaeLWDZ7fQnUIEL7RtB0enBrAV7DcARJgQiH4qAO+OJ2Y5SwP0FthDKao0xm74DHKSudZL9WWsAiWA1bUCK+Fq61SkBFuDKIOPf9gvP2l8xBo/di4Pno/L/bu+2wEY4Jm5OJ6q2dU3X+PDTPLJYFi+fJghUZYoK91Gawg8ELi1G96cpnTJ3vX7FxDBlg543IbuaCAlOxqKGhdm0w4Ud9SR0yszFbkF4C/PhOYKFjcyIRF4rOwfgTQtv3mj8I62i9tws5ad7QL4sxna5igo7K2iBjj1Sjaj2SYgWJjyrAywoLTwQoiVWKeYkg+34wp0xXPhJrbCae8wkf8IkcJ4jO1D0OFZ+jzP7dGd0fwkX6n51pbaMZUymhgaKOD9vWcNzC/BHwBRZYEjiNq4A+XWX8pLhjsjbIJaytsTMr4WHwlsc9cVxvcDD/03qwCZmdvRdXr3J3gUZZS94bY2suHtPvCKSk5TTVW2LF9S3gBqYBxRY8kJIe7E+Dc3ChBnimE3/RCgdyq828XoT2tKLuKQAmN7hxg
X-GND-State: clean


Hi Florian,

Florian Bezdeka <florian.bezdeka@siemens.com> writes:

> Hi Philippe,
>
> triggered by the thread [1] started by Jan, and also by some recent
> "fixes" for riscv regarding the trap handling, I went and compared all
> the entry paths.
>
> Turned out all the archs do it slightly different, but I don't know why.
>
> Here is what I found, handle all that with care, it's super easy to miss
> one detail:
>
>
> x86
> ===
> We use the common entry code, which stalls the inband stage. Later, when
> calling mark_trap_entry() in the trap handlers, we will enable hard
> IRQs, leaving the inband stage stalled.
>
> I assume this is how it should be.
>
>
> arm (and all archs not using the common entry code):
> ====================================================
> We enter/exit the kernel using kentry_{enter,exit}_pipelined(). First of
> all, when entering arch_kentry_clear_irq_state() is called only for
> inband, which is a problem in the demotion case. The AI finding reported
> by Jan is real. Patch pending.
>

Yep, saw that.

> First, when comparing this implementation to the common entry code: Why
> do we skip processing the IRQ log on exit? Is that just missing or has
> it a  reason behind?
>

It is missing. dovetail_fault_exit() should re-enable irqs
(hard+unstall+synchronize) if we were running in-band and unstalled on
entry.

> Second, we never touch any hard IRQ mask, nor stall/unstall the inband
> stage. Just missing, or reason behind?
>

reason: bug, see above.

>
> arm64
> =====
> Same entry code as x86, but unstalling the inband stage when the parent
> context had hard IRQs enabled. That looks strange to me. See
> arm64_enter_from_kernel_mode(), which is only called for traps as soon
> as pipelining is enabled.

Mm, that looks fishy indeed. If we took an IRQ in kernel mode while
stalled but unmasked, we certainly can't pretend that we have been
running unstalled so far. It's almost certainly fallout from adapting to
a major code churn in the sysentry path that went upstream last year.

>
> In addition, the arm64 implementation of mark_cond_trap_entry() does not
> enable hard IRQs (which the x86 does...), so I assume the unstall
> operation has no real effect - besides possibly corrupting/correcting
> the inband IRQ state.
>

Enabling hard irqs before calling oob_trap_notify() is useless because
the latter turns them off when forwarding the trap event to the core. At
best, hard irqs were already on and this would be a nop, at worst irqs
should have stayed off, enabling them would open a race window we don't
want.

>
> riscv
> =====
> Skipped for now. We followed the x86 implementation, but a couple of
> fixes are pending already.
>

I had some issues with the riscv port (qemu) while working on
SCHED_QUOTA as well, all related to the interrupt state on traps, I
guess we saw the same. I'll wait for your patch series then.

-- 
Philippe.
