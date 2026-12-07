Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663365;
	b=r25fOSO4DB/BhTDPW5ST9MwE7p79Adp7WG5/FYZtybIZG7hDgX1fsYX7Kxx+dRhtYs8B
	 sLBx10I0KizbgHdLPZRAnNVC3PspN9HZ/ozAiFpMX17mphDKmGzdIuISn8zJi/kXZpu6F
	 1lmSBKlvA30U01IdHUu9dAMDJGQuvXSAE9LbtqaVk5iFi6HITDZTON1ubRywjWRHgP473
	 r44Mg9vq5TCnpPv29bvo99Lu6N9dodPZ8WZ6vlS4CdEBqQXDPaSOAPw4YZx4tPCX8rMYC
	 8595D1xOcGANkrkEBCc3PVUi9x2lDckVkfuQzk6oBptkbEDBaRg1e/N40OugQg3Gh4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663365;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-GND-Sasl:X-GND-State:X-GND-Score:X-GND-Cause;
	bh=d+XuRgM++VYJDqq2QxhTy3gpAtKNBLjz1peIFU61TmI=;
	b=Bo9deHyKrakBfy7hh4aq12W0lKbYKJTrEe6HBMUSxuZg12r7zW8EKf5bT9XgAID7NjEv
	 9qsFiId8RWomkBWD5ZmHPANLggJWEn73/1Tw3pui93qptfPJ9KwrgeNGvAXIUFGvWELrM
	 eT+FvdYrS9wWCWPOojObaKytPZQEI6YFfHWbeLEOQzlkleJYLYx7TEb56/IjV1ynblycA
	 O32WXh/aN/g0CIeygcO756je6HMwVYBo9JVbXeN4XOr4Ym5+8OSq+4X/vJq9kjfc5RIfT
	 w1hpUXEvqscbGayLFLdMofLf6QNEBdnE0TwS3fHwkSClIrUjLKj6JEe3+XwddX+nGTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=EPAlzkPf;
	arc=none smtp.remote-ip=217.70.183.197
Received: from relay5-d.mail.gandi.net (relay5-d.mail.gandi.net [217.70.183.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A77606A337
	for <xenomai@lists.linux.dev>; Mon,  7 Dec 2026 17:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A77606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=EPAlzkPf
Received: by mail.gandi.net (Postfix) with ESMTPSA id BA9843E80A;
	Mon,  7 Dec 2026 17:09:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1796663356;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d+XuRgM++VYJDqq2QxhTy3gpAtKNBLjz1peIFU61TmI=;
	b=EPAlzkPf4FFa2J8PKYbgdg1JKrKQczS3jx2DVRg00x4lt6aQ99Y93c40nxn+zvZMCm5+Qi
	JdVVLeaMj/n8kDfdhDxwlI9KGb0UZQ7WlAHrNic8q3Bm+jdWf5jkYjUPdkeArZYKeaHExl
	rOsCaKyXuiGaQjxvDKnEHMPywNQClZVv4YdcPl5cFqQzPjbGcDFwrxQZ6EwC39skzGGyff
	3u3F/FfUYTHTu4iQMEA5PTdMgvpnxbc8n7D5Gl/q64egcUdKtl8s24x2CaKuYP59WpMsL3
	QmHt/Gtu8I28EzlCaSHxAN1ITlX7lHkAmbSd6DwiOmNFppWYsoP5beVQnIoAgg==
From: Philippe Gerum <rpm@xenomai.org>
To: Tobias Schaffner <tobias.schaffner@siemens.com>
Cc: xenomai@lists.linux.dev,  florian.bezdeka@siemens.com,
  jan.kiszka@siemens.com
Subject: Re: [PATCH v2] lib/ring_ptr: riscv: do not swap entry half of a
 cell alone
In-Reply-To: <20261204152811.1483298-1-tobias.schaffner@siemens.com> (Tobias
	Schaffner's message of "Fri, 4 Dec 2026 16:28:11 +0100")
References: <20261204152811.1483298-1-tobias.schaffner@siemens.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 07 Dec 2026 18:09:14 +0100
Message-ID: <87se092f2d.fsf@xenomai.org>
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
X-GND-State: clean
X-GND-Score: -100
X-GND-Cause: dmFkZTFcch+aTdr+mzLl5Y3yPWVefpXAQGlmXIz9bqTn38N98ayZ4ay8AyYa18lCRc1tDqnj0g/OKVjUN/ZhZQD9a1ZGP6lR4siz8fCLF8ZC3cbAyrU7zau9tV1IPKSvio4DgQuJr2TS4VcU9o+n/OWU3FcjbQhqcH76WYd4oRwzOGMRAkkUmYMg2gfSdLJTZwsdo9iVPF9HlRbe+XOon7+YOCRTFVZuBzuyfm097SYzfXSEhrAScxHiCFHZ8Wf4HCSn9J3l8m9rDZS+Dw66rSIRY8uGc2Vbyu+mfeAmoClb07I8ELglMMJ6UxsW06eomM1eUthT8qlaJ8JdiJv9hYmnT4EOD+s+7db+mvPFiQFPDTGofIkx4Om/QdlsAGdL6KHt0w+sJzDGhmpD2ASRhEUTTvmGVOArtdwoMX1+FmBKExbBCKeQfr8jJZnrNy1QFww0JBCPQra3v/5G97SIBARvhW7zNOTh/330PCeW1f9hcsAtxlo+N3hB5zT9w1jOb+nSqQ4sGcssGC+NdTm6IoMYEaH4f8XewahsfqNy64cm6cgvHZx8gSBrGFKXZ2GIuiQYHSGKsRtfxbdqwFPmHhWn9gUyVHKPLuafxELJvqxPAWQupimdtggfrU+KO9VVXhYVAPwzVxEVtjdi7nac18gjWwfkGiNn6WRzDjDxE/rb35HJ0Q

Tobias Schaffner <tobias.schaffner@siemens.com> writes:

> Enqueue updates a 16-byte ring cell with one CAS, dequeue only its
> entry half with an 8-byte CAS. On riscv gcc and clang always call
> libatomic for the 16-byte CAS, even with Zacas, and libatomic takes a
> lock the native 8-byte CAS bypasses: items get lost and ring-stress
> livelocks. Update the entry with a CAS of the whole cell on riscv, in
> an arch header which is installed along with evl/ring_ptr.h.
>
> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
> ---
>  evl/include/evl/ring_ptr.h                   | 20 ++++++++++--
>  evl/include/meson.build                       |  9 ++++++
>  evl/lib/arch/riscv/include/asm/evl/ring_ptr.h | 32 +++++++++++++++++++
>  3 files changed, 58 insertions(+), 3 deletions(-)
>  create mode 100644 evl/lib/arch/riscv/include/asm/evl/ring_ptr.h
>

My CI says this patch does work and fixes the bug in the current
implementation.

However, this uncovered a more general issue with ring_ptr: because C11
has no portable way to do a double-word CAS, on most 64bit archs
compilers may call libatomic instead (arm32 inlines instead).  On riscv
(always) and on arm64 with gcc 12's libatomic (AFAICT, most likely
earlier as well), libatomic uses a regular pthread mutex under the hood
to make it atomic, which is obviously a no-go in a dual kernel context.

I don't fancy going for asm helpers all over the place to work around
this, especially since this would not fix the issue with riscv64 CPUs
lacking Zacas support anyway, and we cannot detect such support at build
time either.

So we are left with two options: drop ring_ptr (the sole dword CAS user)
entirely, or emulate it over a couple of rings, with the pointer being
the payload. I'm inclined to go for emulation ATM.

-- 
Philippe.
