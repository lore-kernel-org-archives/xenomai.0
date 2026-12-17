Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526727;
	b=K/DxE5agoQNiPMBeFXeXky1WnDPqnImwNu8JCEqJgHWLGN7rLSuNr/L4dzXlcj3mmm1m
	 ZndUeQStfj6/gfC8+kaFPGs9NXlMyFqRc25Vjxcf0bRsDfd0KBHmfrE3rzxR6MsprCjIj
	 /Sjt8GmidcF+6Fdh0ljfsEnsppegDit3gkgHa5nTdri0DcYx4R1ylOzTeSJIAXXEqcY3n
	 rw7hZlT4ecvy8bhA+9vq+fGcRl722PyIjYXCoQSiV6+MHmurDqYCxnOjBhgHNFVn05OKd
	 JeefRhsa5DJ15KU0/ZrNTDgpJ1SBUMmnQVmM8Y1c+LXdd5Sjt6vWlxVOswt2ZAIzvnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526727;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-GND-Sasl:X-GND-Score:X-GND-Cause:
	 X-GND-State;
	bh=Z/1r30uRVZ4oGMS18wU4wdvDmpLCRVTaCyV5SsCuydo=;
	b=0eCGec2y7JnzJ/gYGR/Gr9PwR+IJaETyFe0US7EM8n6U2MOLNOWUxe09zNnpummVEwla
	 09tSoIS2IsrjgQAWSnHmintwRxuBq0xKc8ZixJyxFPg0bXxpf0uRibkEusy0rbUJ5CX7O
	 PeM3z5EGEzwlq0LXdHmNBiQltdG8AQmLCHS+VTF3qJhIcTr6T6CNizbomVtOqwlozyt0N
	 sEHKYVYLQTUXeUGHEsKG5MyNzGBTaaghncSG4CH8FFS361Tbe4LpOfvAVFdBkpDHd909p
	 I5DUwl2eDjms6rHXmIHDU3ZPse020QzCYggKxj3vFi/OUj6miToFMZvAAUB5WtM3uWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=XffGacgF;
	arc=none smtp.remote-ip=217.70.183.196
Received: from relay4-d.mail.gandi.net (relay4-d.mail.gandi.net [217.70.183.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C70F606A31D
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 16:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C70F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=XffGacgF
Received: by mail.gandi.net (Postfix) with ESMTPSA id D08E43EDF1;
	Thu, 17 Dec 2026 16:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1797526724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Z/1r30uRVZ4oGMS18wU4wdvDmpLCRVTaCyV5SsCuydo=;
	b=XffGacgFu0qZuDMbPALSgJGDlxpv4t2+MpJhPAPRLlcy5D0gDkuiEdoh0CYT26VSy4gp6Z
	SGO1Ki3/d+8lPq2q0+5aDltubyvxGYS8TRmNqPzwe8iuuzUscLHKmDakEoGF9c9ikwbFDs
	CrTpwZcXGNws17CPFP1ayHBQFbHR9DaofMLfQ+1OtMcu9g6+JPaILI95lvA4FJaHL1mqMG
	oxdsMo+6NaI//NLSi5I1bMObT63qQHFiDsEfZHVvsyutjUC75p/zj03HsfSGvd6E1u8BQ3
	5jQNZrl8t+Meq2EEi6jkXaVfQBiwC2GAf/zvjy85W6iWCZeUg3DWi0dNCPsNOA==
From: Philippe Gerum <rpm@xenomai.org>
To: Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: Jan Kiszka <jan.kiszka@siemens.com>,  "xenomai@lists.linux.dev"
 <xenomai@lists.linux.dev>,  Tobias Schaffner
 <tobias.schaffner@siemens.com>
Subject: Re: Dovetail: Possible inconsistencies in trap handling
In-Reply-To: <a3ec7927f902dfd0a49d0c613fb9adc5d4e4f1a3.camel@siemens.com>
	(Florian Bezdeka's message of "Thu, 17 Dec 2026 17:26:50 +0100")
References: <7a4e528b7d85722f502dbaa3f8ea5ccdf3989f82.camel@siemens.com>
	<87bj6kyn1q.fsf@xenomai.org>
	<a3ec7927f902dfd0a49d0c613fb9adc5d4e4f1a3.camel@siemens.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 17:58:43 +0100
Message-ID: <87wlp7yhbw.fsf@xenomai.org>
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-GND-Sasl: rpm@xenomai.org
X-GND-Score: -100
X-GND-Cause: dmFkZTEW2P5bt2YIFobzNI3UFk0M/xeb2xCKIVMgKIOIiQrU1fo9g3MDzZuKDRoPGfCKij0XlEDPlIIYFZ26XCHtT9doU/8CKJ8/rLcvBm5kXzDpLwDkLjskyyA55+DFgVOhtrqfCZps12ZXX1mOnjUMD0Dg0k40dwANf+E2BfqKKvmCaaozIfuiYn2RP+gQXhgg3HMArDhF7KcxksMixIZMhOGeLO336E5Mi47zf1mXbhXYisCzRN2S+Jq7GZIGIVKIA4b/roBgbU80IFuFNGc1Ubccw1QWCQRBE/vE2mCM7d/b2dCv8kLvedRKaAJ1XGZf9f2M5SDtOpxjH4KVAS8PBqGmhVVk+ijcxTOksVHxhXWrD3EUW0pvKoWgrbGR+/pxy3bncgiXF8hs0PzT0NQdJYfsRqj8HcyYyHTrTjpF2+HLLvftWTpYv4WRYivBGpUtXm/X++lmh1fY8oTGQ92WwxCRfciFVehEgXSiccP4Ak742wGh1DVK3eZWpAbNyWbcfjXVEy+qonKlu6FLeFA499u0m/jiAo2CrpkZoqyPx40lOYAzmNmesEOWjUQyZSTxYBzjj7tKVYLxhDrUNL7zl1G01Za324sQC4jOqzY3TJSYsOwG4giq9e+6tnsF9hqbKyB4zRHeLnGdbygKS7dxBRN/PSFPAJkgDO9BBqX3mxNR+w
X-GND-State: clean

Florian Bezdeka <florian.bezdeka@siemens.com> writes:

> On Thu, 2026-12-17 at 15:55 +0100, Philippe Gerum wrote:
>
>
> [snip]
>
>> >=20
>> > arm (and all archs not using the common entry code):
>> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
>> > We enter/exit the kernel using kentry_{enter,exit}_pipelined(). First =
of
>> > all, when entering arch_kentry_clear_irq_state() is called only for
>> > inband, which is a problem in the demotion case. The AI finding report=
ed
>> > by Jan is real. Patch pending.
>> >=20
>>=20
>> Yep, saw that.
>>=20
>> > First, when comparing this implementation to the common entry code: Why
>> > do we skip processing the IRQ log on exit? Is that just missing or has
>> > it a=C2=A0 reason behind?
>> >=20
>>=20
>> It is missing. dovetail_fault_exit() should re-enable irqs
>> (hard+unstall+synchronize) if we were running in-band and unstalled on
>> entry.
>
> Should it be in dovetail_fault_exit() or kentry_exit_pipelined()?
>
> I think - not fully tried it yet - that it should be possible to make
> mark_trap_{entry,exit}() look the same on all architectures, when the
> exit code would do it - means kentry_exit_pipelined() in the arm case.
>
> It might be possible to get rid of dovetail_fault_{enter,exit} at the
> end, which is arm specifc.
>
> Be careful, that was just a 5 min compare between different arch code.
> Might be that I missed something.
>

kentry_exit_pipelined() is taken by all svc entries, irqs, syscalls and
traps. Only the latter might leave in-band irqs stranded in the log,
other paths are fully covered I believe. So technically, adding it to
kentry_exit_pipelined() would work, but the check would be redundant for
anything but faults taken in kernel mode.

--=20
Philippe.
