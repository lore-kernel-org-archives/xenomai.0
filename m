Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995931;
	b=NLrjjflxXCoRgvAqOpXZO3qlWPgAJpYyfXC2NStV+PUhE4CTMV9EMYBy46BcbSZGbZTR
	 h7JheQeJHsWcCMY7552VDwZqgdVh+3Shwu5Vl4YrCBqKfbGqb6tJOSFxFdfwS/LmdbnDu
	 slsjspaukOt3mTAnHvmir26X9OrTjsorUbbWBCliYPA9ugEJLr+diMA0bL53FrDPMZ8om
	 gzycI5lA8QibBUw7lzwmqTAwSq9CKD748vg2um/CrCPTuVQlu34SFK5rMqtDUOnBwfi0v
	 +q3wtwr+Dx7MIyeIH7/h38oV4ilr4ZpWyCmzUdiYeNYvpHBsdAOTvXoNH3KQ+rkes5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995931;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=quDs9iayXiIn709bI6zEH5wX1rOQJ3n1rzr8DdX2XlM=;
	b=INybHIVPMI8yjzjxARBP01XgF29m0n79PMbE+rB7P86MAaBV9N1hrGhiHPUBhRWj89Su
	 Y1wPioLTRzLnVzHSSpPAJAzM6K3j5SzbysuiU9RahEJ+IIoMkWVGgC7hPW4Inm6PS66DR
	 31Flk2MdGX1ukKzBeP35cEptU9XjPtnChWlZQXU8x3aIUcnGHwzzVX4VLW91EBTAV7yYs
	 4gBM0J9xUb4kIHWfq4CGNwFlE1QOJ6/QihDucwwm0P8+HUTjpNsaDgPtvffl+zrpnW5FT
	 Im1BnaijuAjtdzE+RKnoLAdIGcf+jerorXQwCRS6mAxns0L0qyj6mSZNvBic/5DA8nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=DTIVgB37;
	arc=none smtp.remote-ip=185.136.64.227
Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B10606A31A
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 13:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=DTIVgB37
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 20261211133206a177638fee00020776
        for <xenomai@lists.linux.dev>;
        Fri, 11 Dec 2026 14:32:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=quDs9iayXiIn709bI6zEH5wX1rOQJ3n1rzr8DdX2XlM=;
 b=DTIVgB373Z6KBJRBg/YkZ5VcmIJfetCkUtHbaHjA3+3utxWhlia26edVctwqBk8G7gNapQ
 El9OISSHa/m9Z002NHpA1QXbQIOBlIVsUGY//SQAIUyVo+SeqFleuTzmdc8xlqZIcQYhC5X+
 nUkSnO7RPs0d8OX26pbqx060/3e1Ql2TCHR+ietjQx0IUM8Tg5IB4AidYs1+cG9P3AFDq3Zf
 3gjTN6oHWKQoPkIEgQmHUxDp/OFKXNRyC2c/tzlEFyYnmOeLsCaUMzpeFkC0tZVuPx5zySA/
 1/kQAxTXaVOiFvfp97rfMFaAXlswJr1u6LPvfAYF0U9eLr3oVTP0UIuA==;
Message-ID: <7a4e528b7d85722f502dbaa3f8ea5ccdf3989f82.camel@siemens.com>
Subject: Dovetail: Possible inconsistencies in trap handling
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Philippe Gerum <rpm@xenomai.org>
Cc: Jan Kiszka <jan.kiszka@siemens.com>, "xenomai@lists.linux.dev"
	 <xenomai@lists.linux.dev>
Date: Fri, 11 Dec 2026 14:32:06 +0100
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

Hi Philippe,

triggered by the thread [1] started by Jan, and also by some recent
"fixes" for riscv regarding the trap handling, I went and compared all
the entry paths.

Turned out all the archs do it slightly different, but I don't know why.

Here is what I found, handle all that with care, it's super easy to miss
one detail:


x86
=3D=3D=3D
We use the common entry code, which stalls the inband stage. Later, when
calling mark_trap_entry() in the trap handlers, we will enable hard
IRQs, leaving the inband stage stalled.

I assume this is how it should be.


arm (and all archs not using the common entry code):
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
We enter/exit the kernel using kentry_{enter,exit}_pipelined(). First of
all, when entering arch_kentry_clear_irq_state() is called only for
inband, which is a problem in the demotion case. The AI finding reported
by Jan is real. Patch pending.

First, when comparing this implementation to the common entry code: Why
do we skip processing the IRQ log on exit? Is that just missing or has
it a  reason behind?

Second, we never touch any hard IRQ mask, nor stall/unstall the inband
stage. Just missing, or reason behind?


arm64
=3D=3D=3D=3D=3D
Same entry code as x86, but unstalling the inband stage when the parent
context had hard IRQs enabled. That looks strange to me. See
arm64_enter_from_kernel_mode(), which is only called for traps as soon
as pipelining is enabled.

In addition, the arm64 implementation of mark_cond_trap_entry() does not
enable hard IRQs (which the x86 does...), so I assume the unstall
operation has no real effect - besides possibly corrupting/correcting
the inband IRQ state.


riscv
=3D=3D=3D=3D=3D
Skipped for now. We followed the x86 implementation, but a couple of
fixes are pending already.


Input / comments highly appreciated.
Best regards,
Florian


[1] https://lore.kernel.org/xenomai/20260707-wip-flo-v7-1-arm-pipelining-fi=
xes-v4-0-057b8af5a2ca@siemens.com/T/#t
