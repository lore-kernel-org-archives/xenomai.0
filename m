Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496306;
	b=rz7y2mKyC0t7Agk16zn7HSLAr7nCGoEWXrOqvxev3i3FpO/0fHIRd64gvA05VsbeUKgn
	 H0KDlxN93llboO/66osdmJhABxsUX8JaRHN4nh8MEwH6ZziXVUtjGc7/Q4IXksoRHL/Tp
	 Z++4DfFUs7L2XiP/WrN/g4pypfOvXp9GBRnmWJDKk6AOP8lb2uaczz/LZiV/8L96a0q1X
	 Xi+f8XiCU+pEthOBI/YG9afFUQGXASO+DSkLjwks/60gIljxs3tHpbX+hNq+3toNfqUiK
	 +CgbDte3k3Fc4Jfkig0h/UoLgJaHoZWmDJP5gYTHI43dMGuPpoNjPLzHHmi57HLsLIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496306;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=DgpcvJ3V2FybQf0d7WRrSbd/h/7/CzNw2hOqKaqt/sM=;
	b=ETFXaUWkjP8fmKBEVoGn3qssXYQo8MwAZgzhqZv4UxrrTOEi8pbVtqC2lLIEmBBY2OGd
	 n2GlwB9+N7N+oyRkgWeQ1LfkPAc4wfTQk995E+OQUlyDbYDcFKtQbtXR068jUCr2xEIUI
	 fVqrA6R9jH0f+PH1zf/IGHKf4N9Iy+wtb5iLRXYq6kk49JK3jLQxJ8WeAMfbKqKAdQgf3
	 8rGHTexemwF9YBNhYls1bQx4JmS54yyicnGne6cx3/16tUTW2+wcA/dqGnusfFDVB0jVF
	 GuukW0ykaXSGb4fl8gdCmg/49EGjE8DwOsWe25Ngv4N8g5gqkjAFChEwXF+o50HM16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=JytrqTfe;
	arc=none smtp.remote-ip=185.136.65.225
Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AAB606A32E
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 08:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28AAB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=JytrqTfe
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 202612170831353fe067f760000207e4
        for <xenomai@lists.linux.dev>;
        Thu, 17 Dec 2026 09:31:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=DgpcvJ3V2FybQf0d7WRrSbd/h/7/CzNw2hOqKaqt/sM=;
 b=JytrqTfe6tiTlLVvrKMMT2g8ZGv/4ZIYYItpdszXGr7yYOkS5nxOye/n1CD8ehyRcaVDdx
 fDEHv7NzN26RtiTPCxjhSTFZznIsdPeXj3k6fgOZ7PVihVRoc7J6xQZATKmPqvzM4UDdoefY
 MRyqcbxJD8otsoYbjJrbjDsBEinqSimHKWq+oaXCuTJ0x3uX1/Tk7Ky02l3dXD/LMLqvaitL
 kZzyHHaeFtrgHt08s+3zDjQ+Oa5OiD5JWYEnwJ2y6HCOGRs7npSeNCUGYyTL9IZCJgF+X93x
 lfR6JfXs8g1POVehLMOPgQrru2upgpJLasfgNG2blHLcY5zJNUaKjlfw==;
Message-ID: <46061f390507043587b95b14d637902ff86387da.camel@siemens.com>
Subject: Re: [PATCH v2] x86: dovetail: Disable hard irqs before returning
 from faulting 32-bit syscalls
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Jan Kiszka <jan.kiszka@siemens.com>, Philippe Gerum <rpm@xenomai.org>, 
 Xenomai <xenomai@lists.linux.dev>
Date: Thu, 17 Dec 2026 09:31:34 +0100
In-Reply-To: <01c74398-bff4-4e17-98b3-f5e1278651a5@siemens.com>
References: <01c74398-bff4-4e17-98b3-f5e1278651a5@siemens.com>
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

On Thu, 2026-12-17 at 07:30 +0100, Jan Kiszka wrote:
> From: Jan Kiszka <jan.kiszka@siemens.com>
>=20
> The 32-bit syscall may stumble over EPP fetching from userspace and then
> returns via the swapgs-iret path. That one requires also hard irq
> disabling, thus local_irq_disable_full, to avoid corruptions via
> interrupts hitting the window between swapgs and iret.

The exit code must be called with hard IRQs disabled. Clearly a bug.

Reasoning: What exactly is EPP fetching? All it needs is a hardware
interrupt, no?

irqentry_exit_to_user_mode() has the necessary lockdep check, so would
have been reported correctly.

>=20
> Reported-by: OpenCode:Opus-5.5
> Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>

Reviewed-by: Florian Bezdeka <florian.bezdeka@siemens.com>

> ---
>=20
> Changes in in v2:
>  - massaged subject and commit message (was too late yesterday...)
>=20
>  arch/x86/entry/syscall_32.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/arch/x86/entry/syscall_32.c b/arch/x86/entry/syscall_32.c
> index ed0324198676f..59a04d86aa1cd 100644
> --- a/arch/x86/entry/syscall_32.c
> +++ b/arch/x86/entry/syscall_32.c
> @@ -330,7 +330,7 @@ static noinstr bool __do_fast_syscall_32(struct pt_re=
gs *regs)
>  =09=09/* User code screwed up. */
>  =09=09regs->ax =3D -EFAULT;
> =20
> -=09=09local_irq_disable();
> +=09=09local_irq_disable_full();
>  =09=09instrumentation_end();
>  =09=09irqentry_exit_to_user_mode(regs);
>  =09=09return false;
> --=20
> 2.47.3
