Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080217;
	b=mVp8tB9eEytGhRYvD7AaC1SjzAk5syPTyzLjqq1SzYtAFun/BaXoUzQ2XpEWfFtbTYbP
	 sgkjkhBphzqSrfOc2/O8bQ8DrLv9HiDY73xcR4U1SPIP7l5O1lyzgXHaXssQSpq415KqV
	 49RmmG71NsyIjHbyab6pK5iU1uyOrkNWShpt3hu8/e3FVopNVUTtdYuO0s3sl493aJJbA
	 ygSY0rg/4zyADwt0Bwd5sUWWpRTmTV0rsY129fuWJMV4kUUfuBA1l1Lezjp/fj5bi4Irn
	 oxLXNGsU/SopcLIRhJ1FbjfcuuCd16oNSJJglztEjXozYpHK+waZc6nHDqEpyTO7Uag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080217;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=5gKI7v0AdYQMdQvrtlDmryHRRKeBm4IOgFIx7RulT6M=;
	b=i1MB9/VY5Lf91G+xDSDYS6dTQppVvH1iyQ5qFDepHPbNW4nKVDo5IgevS/ZSB3zjW48z
	 FPRKSPu4oe8ZZxjHpbBSWx9wOmE6BSemtsYgAwJMXu8ekiwmute+NBNe6oZ0MBOrYhmLb
	 koPqglmUpND9yLKOzmz97nnz6EqnQlQmrkhRSauJISTvxFHMz9jRJ6JNB+joYpwEJLxf1
	 eT4H1ohINkmAf9juxOOH3qnxyBFMQNjjGpEXKYgkCcv88qJOAFuu4q5QA7V1+d+VTwIqM
	 YjQPBFp3UqvPqsBdzEuzDl7KzX9QQzPNB+qNfHhU7EbVGO5yPml4cR/J/5BW+uN0rzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=rhC+ThFB;
	arc=none smtp.remote-ip=185.136.64.228
Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657A6606A320
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 23:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657A6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=rhC+ThFB
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 20261130231006ff77c1d51900020768
        for <xenomai@lists.linux.dev>;
        Tue, 01 Dec 2026 00:10:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=5gKI7v0AdYQMdQvrtlDmryHRRKeBm4IOgFIx7RulT6M=;
 b=rhC+ThFB//95mf0m/zgNdPIZ1PERO6gwFbegmoNcM64EL750lkPcXcKOEY1zeT5uAZJNfB
 Zvzcs5PNvaPiakjSNk+Q4pywgJc6HWHEkIEUeQAw24YqI+47FKhGVzskHAJ/NEnmCAW5AAJj
 E9sSW0+DgpLlPmfcziN2BODCPFy8CyFwjTMWH8/8hwfAAIeUTy86bQUkCIlu+CCMTxFeCHAx
 mlf2nKbvxVrTgcjYbNg4DMVL38VEe7LtJ2YncO+FaJaCj7ncuF1MGvLYT39BCa14wtnWSDyR
 9s4PxYjCYDo1bP+fPzg7iZssYO4QDt39xhtJULoHxjAsKHXdaD0BV7ZA==;
Message-ID: <7a8b3975d327d77b63c59669d1a1c2e9040ca7bf.camel@siemens.com>
Subject: Re: [PATCH] arm64: dovetail: Allow for fixed-up undef user traps
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Jan Kiszka <jan.kiszka@siemens.com>, Philippe Gerum <rpm@xenomai.org>, 
 Xenomai <xenomai@lists.linux.dev>
Cc: "Kowalsky, Clara" <clara.kowalsky@siemens.com>
Date: Tue, 01 Dec 2026 00:10:06 +0100
In-Reply-To: <5e9c444b-2c99-478f-9340-a7a19369168d@siemens.com>
References: <5e9c444b-2c99-478f-9340-a7a19369168d@siemens.com>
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

On Mon, 2026-11-30 at 16:22 +0100, Jan Kiszka wrote:
> From: Jan Kiszka <jan.kiszka@siemens.com>
>=20
> a26701e265e51 added an early return from the arm64 do_undefinstr while
> the actual interception happened only later in the function. The LLM
> suspects that this hunk was actually meant for 32-bit ARM, but there is
> no prove. ca33f993e tried to complete/correct the arm64 trap handling,
> but missed this wrong pattern:
>=20
> mark_trap_entry assumes that there is no fix-up possible and actually
> BUGs if it is attempted. That makes running_oob is pointless. To permit
> a fixup, we have to use mark_cond_trap_entry, and we must return
> immediately, skipping the mark_trap_exit call.
>=20
> Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
> ---
>=20
> The LLM noted that 5.10 and 5.15 are inconsistent here and said that=20
> 5.10 was bad but the actual issue was mark_trap -> mark_cond_trap.
>=20
>  arch/arm64/kernel/traps.c | 10 ++--------
>  1 file changed, 2 insertions(+), 8 deletions(-)
>=20
> diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
> index c4b29129022fa..306907ece8e33 100644
> --- a/arch/arm64/kernel/traps.c
> +++ b/arch/arm64/kernel/traps.c
> @@ -457,14 +457,8 @@ void do_el0_undef(struct pt_regs *regs, unsigned lon=
g esr)
>  {
>  =09u32 insn;
> =20
> -=09mark_trap_entry(ARM64_TRAP_UNDI, regs);
> -
> -=09/*
> -=09 * If the companion core did not switched us to in-band
> -=09 * context, we may assume that it has handled the trap.
> -=09 */
> -=09if (running_oob())
> -=09=09goto out_exit;
> +=09if (!mark_cond_trap_entry(ARM64_TRAP_UNDI, regs))
> +=09=09return;

Ha, just learned that the co-kernel is able to handle ARM64_TRAP_UNDI
from the oob stage completely. That's the difference to the other traps.

As we are entering over EL0, we don't have to check for user_regs().

But what about EL1? Seems we have a co-kernel notification on arm
(__und_svc) but I couldn't find the notification on arm64.

> =20
>  =09/* check for AArch32 breakpoint instructions */
>  =09if (try_handle_aarch32_break(regs))
> --=20
> 2.47.3
