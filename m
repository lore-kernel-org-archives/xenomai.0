Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059828;
	b=jAnjSr96AxTnv5rx4MlycTP2Et/2yCsvOlbqDuhKGOQVwLIoOK/NLsgRcRA+g4BvXEiD
	 czQRnJMk3tauXztFi2iZmc2KyNqGjEFs+2sgRUqMIGzJgFUglUrr6C5a/5JYnFXC9Wg0v
	 TQ3ddBmtUnsXc8kh+2zvCgp36eI6Z4L5SynkABrwUHKYkKnFghFzNnw1paw4Os+Uk2m7b
	 /c2fy8Md7gdx/YBJM7iLIIskoprmCPFNFjVTxq73uyh57Jhov9CD72Y7H6U2BezbNlR78
	 w5pSWPKX/+nqtazSZtLmo3of9bD5r3TfwfgLILiZULjbnnNrEW+JUTGj8UFQKFRqYqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059828;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=rcE2cQ6stxRH0Oo4bdfGWlC+JgqqxQOSs+NjJVa+5vk=;
	b=OcYxjrrVqHtpk0gB4Cc2BnYVaLHBCcZt8k8s7u29X5VcaUpa5z6FgIYBfgtq6E3PzWcE
	 5U9GhMcc6Ny2LUFH/6dZIGE+7FsFymtnoxkXrSMHKW7Sxm3Jmt0uMomheQDv6JCMtR8Qc
	 o2cBvI5w4gRZ1fuJkWrg+pE9FKfqfVNjjhMtOYe/IsFe5XAXQL0445b5+KvC/UKWPa7xe
	 Bj7LlVdfxPZcql7W18MjXeoSRQ3eRx7qnAXEpxHXRMUKT+j+hPgVHL9PQcVQCIdGW5V9v
	 KBuBIX1SlzTkJo7YkOzrsif/E3hm/pjTYQ6vg54PCAYgiwrn8AA98xafRPaZYzv09jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=CwcxZdiL;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED0B606A329
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 17:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED0B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=CwcxZdiL
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261130173017b66a7ac40e00020780
        for <xenomai@lists.linux.dev>;
        Mon, 30 Nov 2026 18:30:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=rcE2cQ6stxRH0Oo4bdfGWlC+JgqqxQOSs+NjJVa+5vk=;
 b=CwcxZdiLJHjbE1wRlwnEW6duIagSDmPg3JZI6kBF0WCT1OUXMb6CVPyee1QCC2f71N3ZMi
 yXtrjpK+v5ggBQ1oJsF2vjkyvKl/VDMZdGv7HHCCi/IQRfclfj5uhVW7CWaHLZhu/ZUYWvn/
 q1c8nnxpta5FyJc+3YVF2TBwN/3owZ+a/a8yctVBDN+mK087VJj9gIlF0eCHgW8kj0IEycdQ
 Ydoq/XDamrNMuU0yR74eRCBAaFoBPiA/MrBl2bPz4ufSh9cXFsI9UBCwe9xL5OXObK2cS10E
 wiQ4woU27dMaGLyBTxgVXdk4PQoL7mfkS+Imp4xLreUmpTGzkFWGtDDg==;
Message-ID: <cc65c4621aea999eaa795c657e9c82266a1e88d7.camel@siemens.com>
Subject: Re: [PATCH] arm64: dovetail: Allow for fixed-up undef user traps
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Jan Kiszka <jan.kiszka@siemens.com>, Philippe Gerum <rpm@xenomai.org>, 
 Xenomai <xenomai@lists.linux.dev>
Cc: "Kowalsky, Clara" <clara.kowalsky@siemens.com>
Date: Mon, 30 Nov 2026 18:30:16 +0100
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

Nit: Missing Dovetail tag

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

Which version are we targeting now? 5.10 or 7.3 with backports
afterwards?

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
> =20
>  =09/* check for AArch32 breakpoint instructions */
>  =09if (try_handle_aarch32_break(regs))
> --=20
> 2.47.3
