Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881091;
	b=c18m35eKCES5VWgUSS0pLWIEncWmO77q4MwN5eOCEf8a4LlKSNiB4AyXVUD9xekzJeau
	 4HaPujS/FZWw+YnrQFqdwG78qwpE4S1O+dHT9BiO2in+5NQSubPaiHjVHHnDV+4uudCmj
	 n5NUEry1opQh7oWthcAA2DdCivi6RnBq1v7EwfJhZKBpKbE2qc6uqDFAqKa+p1Mb2Tjqp
	 0qGGja0stJA0o03vJ45PRbiRUzPQwNxjV18VYHHOOjUcWSV755mXvSZoK6ngRVnZ8gPMr
	 1jAMHISObEC5kQe98d7VP4buOxw9dC+jzUCGlQyqtTPVmI4uCbuALsnpJf86vM1fE1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881091;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=J3pTGdtYCCPTT/vdMtL4yVQEIFJB4BgnE2Ujj23KYJo=;
	b=QqcCKDPfGWBSj/4W3adBar4PJLKlClXihFHt9cWJIcMWeIKufDvO33zh5WyPbMc5N+75
	 123TfsiCrFFpU33Da2yB6phPrChyN2X9k8eycuqbXqNY31c0OM+IHjS78eve4BqXQTXW8
	 8uRq/Yxt507TcaKA7F2GSrFmVTitFkT1qehxu+6kXFJZ/qDcav8qHcAjQEJCKKIAheYXj
	 r6qbVh4kTspm/uvbVx8ru8MpX78fYSuSzsIVNnQXKBJokOMdkGEpls0FO11x4Jq+3eTQQ
	 h0YWcjk2L2cdrlxQRfuh1+b9Uot9joEI4mNFgl78vmfoWOAlUIZdDYBJMO62VacxXug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=ZzSz9aGZ;
	arc=none smtp.remote-ip=217.70.183.201
Received: from relay8-d.mail.gandi.net (relay8-d.mail.gandi.net [217.70.183.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7B7606A31A
	for <xenomai@lists.linux.dev>; Mon, 21 Dec 2026 19:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=ZzSz9aGZ
Received: by mail.gandi.net (Postfix) with ESMTPSA id 417AE3F53E;
	Mon, 21 Dec 2026 19:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1797881082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=J3pTGdtYCCPTT/vdMtL4yVQEIFJB4BgnE2Ujj23KYJo=;
	b=ZzSz9aGZoZD8ZU0z7yk8CFQOBSLskHBgFz3EfYAdUZE+shzRWAKEb2XGSEfZ9oSY59I8EU
	/UEDLwQ5KFdccnh1/QuKqWeBYeTT/Bok8gB5G6M5RJLsyLxbm/1PXZVThmX6dizDp5JLg5
	V/DYcLH1nReo9gPfHbdFqAwDCEGD2CAn/XMXOvAHT0lFYMJG7wkGcHgE2TlHlwCIz/4mdE
	yZ19PVeTj5NfL61hbve5kLIAiNRAIcVB9Ls/0grHoSjTWh7KP47qMBw3+JXuZLnJcuoTmV
	7r1wKrp5PWPafvwn33/TR8E63LnohqPPJCYGOfly6cb+6l/QBxxnaRfEn/gN5A==
From: Philippe Gerum <rpm@xenomai.org>
To: Tobias Schaffner <tobias.schaffner@siemens.com>
Cc: Xenomai <xenomai@lists.linux.dev>
Subject: Re: [PATCH] riscv: irq_pipeline: fix endless trap on oob break
In-Reply-To: <831dfe55-0b83-4b13-8c0d-ba7d82411b7b@siemens.com> (Tobias
	Schaffner's message of "Fri, 18 Dec 2026 12:56:00 +0100")
References: <87mrq32ar9.fsf@xenomai.org>
	<831dfe55-0b83-4b13-8c0d-ba7d82411b7b@siemens.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 21 Dec 2026 20:24:41 +0100
Message-ID: <871p7axwqu.fsf@xenomai.org>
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
X-GND-Cause: dmFkZTEfrUljp1QOtJNDHI5crwK8MWcRdAZ/hkvYdVzOJUERHD8fxI29Xq8I9XPV6f0jVAnj9I3/tSn+GEPjL4ast3GiOrA8z727U4cm8u9EuvdylIrE65+7DYhBCZnYlKb0VnlxJQiwyoA3ynbQlv2Mm9JXnon+aJCA3MLr0Kf/1wyPWxnZFWYJsaOALjRGqKjEYJWWVD4ZjToaCUdLJKkpEz34rjbLVMDwasXn5VcEwObaV714rgCi4V6cF2uT7FBAYFmM4T1NZl7wGl9o0Jekqn1Xdybla0OoO6lxMKyWW29CDer3GY6/TqSdL2O4kdS2RQT09/vuWCwrU6cK8KtyQItbBeeisNz0ULEO4kJZQbOICVHVVaGrBTdsNJGLfg4YlBZWERmwmyh315oH5gOKbqu6f9NmZozV88YQaiNMcOEE/LIYLp+x45GL3fRsjJkKRQIp5Xi6F/BKcfSLesTKv29JqIedPWSYktuSK+UVNSXlurZhi+BfASarrl2k9pMLUCFKCfrNW1hRkBuJP2OH4HcZ3xm9RS/Lz9WiYNGzvjX2mpAsF4lute+M7V0Sj5UBid3m+imi0uzFmcq1CWvurvkXr6N72HCoHkKKGhwJp83GiUfP7LHMou7crdxaavuYYeVxoQs03q02y06lysf8dS14/Al/haF7tqnofXp4sbkB0Q
X-GND-State: clean

Tobias Schaffner <tobias.schaffner@siemens.com> writes:

> Thanks for the patch!
>
> On 12/17/26 17:39, Philippe Gerum wrote:
>> A failed __WARN or BUG assertion on the oob stage locks up the CPU,
>> trapping forever on the same break instruction with hard irqs off.
>> do_trap_break() runs handle_break() only if the companion core
>> switched
>> the current context to the in-band stage. This never happens for a
>> kernel trap, which is handled as an NMI, in which case the core denies
>> the switch. As a result, the assertion is not reported, and epc still
>> points at the break instruction on return. The same goes for any other
>> kernel break on the oob stage, e.g. a kprobe.
>
> This is different from x86 and arm64 right? They notify kernel breaks
> outside of NMI context so the core can demote and run e.g. a kprobe
> inband, aren't they?
>

x86 and arm64 indeed notify the core in an attempt to flip the stage,
but arm64 breaks on WARN() with DEBUG_DOVETAIL on, because switching
in-band triggers a warning which nests indefinitely. BUG() on x86 enters
an #UD loop AFAICS. I'm still to check arm32, but I'd say that the
WARN(), BUG() and kprobe handling over oob may be broken in a way or
another on every arch ATM.

As a corollary, in_nmi() not returning true when running_oob() does is
another problem we have to look at, because at face value, this looks
plain wrong logically-speaking, in_nonmaskable() should not even exist,
simply because the oob stage is merely an NMI path to the in-band stage.
Now, this change can't be done in a snap, because the blast radius may
be significant, although this would have a clear upside as it would
close non-NMI paths for oob contexts which they could mistakenly take
today. Some portions of trap handling have such paths.

>> Report a failed __WARN assertion directly from the oob stage, then
>> resume past the break instruction, the way x86 does. Die from the oob
>> stage on any other break.
>
> If I do not miss anything, any oob kernel break that is not a WARN dies
> with this patch. Including the kprobes. Is this intended?
>

Yes, but not as a final implementation, see below. Bottom-line:
considering the following matrix, not every arch is doing the same
thing, some crash, some recover gracefully, some enter a dead loop:

- Event: WARN, BUG, kprobe, other breaks (KGDB, notify_die etc)
- Stage: in-band, oob
- Originator: supervisor, user
- Action: demote or stay oob, splat or not, oops, kill current task

Preliminary tests show that cleanup and alignment are direly needed in
this area.

> I tried to address this in in patch 2 of my series [1] by running the
> handler anyway. But that would mean kprobes run oob, which may also
> not be what we want.
>
> May I ask you to have a short look at [1] to help synchronize our work?
> I would repost the series only keeping patch 1 and 4 for now in favor
> of your patches.

I'll have a look.

>
> There will still be some open work on the riscv pagefault handling as
> discussed with Florian following patch 3 in series. But I would do that
> as an follow up.
>

I believe that several of us may be hitting variants of the same core
issues related to fault/break conditions handling while working on other
topics. This patch was merely a crude attempt on my end to bring this
issue up for riscv while getting a clear report when the condition
triggers, as debugging SCHED_QUOTA raised breaks.

I'll be working on fixing the whole break-over-oob mess for arm32,
x86_64 and arm64 soon, once SCHED_QUOTA sanitization is done - which was
an interstellar mess as well btw, and I cannot even pass the buck to
anyone since this is genuine mess of mine.

-- 
Philippe.
