Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524816;
	b=R4YqUmbMaJvw/2ZAB7MHTC2WUb1foiqTcgteLZQ2ZTBLstSgpOjfpkWg8p6j5GMhihle
	 iF06Ytkv3h2GcK3vc8K0JfmYVm56KDj4JkVbIitoOx3zIS8hH6uW4puM84uA5//7H24wd
	 N9hUOTxt4zOJqyAhHSuPsr620pA7mpnbxLpSr+EcDoClVYxSnEY+bcRl91c5lMotCqBc3
	 98KyYo1TgR0nSY0uySJ6aV2Aru8FOfg1YNJ+DXfraF5T2BAxVnjH+6GE12uYkjiqS8eoS
	 xAg1UfbhkdIftI1TKtz5Ev9fDqSzNRpQk0EcFftefe/d4JcCcRmQcZfzudfSUJm3C4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524816;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=rtFZdSCuLBBuD8WBXtlqMuEUjLsDVj3upR9Hcj0OKyE=;
	b=fHQnhXW+60pKM6qO9yALPP3G6HtNkFiio+ATgmJRr8m99RwqH6PpXYKkttHQbh1jHePR
	 zNr0ahIMlpx4t2pnh043qaIiq/M26Un/SBSEnOo3y6cSdi7BFk3HyIPKe5pt1QwVZnYzX
	 3ciXzPW9r+A0cS+DEuUggYPvnic6oZyeKJQ9WLY+beJPTRyni/Jl5GKqEyfb56D/c//ef
	 QJs5Jba8z3p1X4yPpImRBXZQ9gWOe4h3ZPUAEAGrQCYZzAAF7HEmkc/scE/fPcPFsH55l
	 bxgSvARPde+xfRmUxsz/5wDM5XG6FaIPmIb6miez7ptvZSrWKkgEJvW48d92QWcVCTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=B5ziycGl;
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42984606A31D
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 16:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42984606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=B5ziycGl
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261217162651aeacdf9af800020767
        for <xenomai@lists.linux.dev>;
        Thu, 17 Dec 2026 17:26:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=rtFZdSCuLBBuD8WBXtlqMuEUjLsDVj3upR9Hcj0OKyE=;
 b=B5ziycGlK2nPPfuFSo2Zyr4v1c/7RY8nptYozDVpSEEZ9kSeCfCLlJzXmIk/xHkh7JsIcS
 WJ5J2bQRd1yzwDrZ/GHDS9VrdgT3qwffnjpqOz4bEl0dwDAhOez52tG25MOVd9OyhK0hU+X0
 pCWKQVmX/vaPD3d1Ie/52+V8hxEVWr07dd2TpsU6TPDVKznZAAigdhAWISUAvozKGlFIAW3X
 VA/u5hR2VByEIDpaUJBqfrKN6GvQStzkvfFcxIPOpaNfWy2lGlfJt9pYZMcPKUiN43k33Mkb
 2/EeUgZUc2FIzaXjFDyae10AY7jltYn7mUM9Zr2hbicQD3uksjwJpJag==;
Message-ID: <a3ec7927f902dfd0a49d0c613fb9adc5d4e4f1a3.camel@siemens.com>
Subject: Re: Dovetail: Possible inconsistencies in trap handling
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Philippe Gerum <rpm@xenomai.org>
Cc: Jan Kiszka <jan.kiszka@siemens.com>, "xenomai@lists.linux.dev"
	 <xenomai@lists.linux.dev>, Tobias Schaffner <tobias.schaffner@siemens.com>
Date: Thu, 17 Dec 2026 17:26:50 +0100
In-Reply-To: <87bj6kyn1q.fsf@xenomai.org>
References: <7a4e528b7d85722f502dbaa3f8ea5ccdf3989f82.camel@siemens.com>
	 <87bj6kyn1q.fsf@xenomai.org>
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

On Thu, 2026-12-17 at 15:55 +0100, Philippe Gerum wrote:


[snip]

> >=20
> > arm (and all archs not using the common entry code):
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> > We enter/exit the kernel using kentry_{enter,exit}_pipelined(). First o=
f
> > all, when entering arch_kentry_clear_irq_state() is called only for
> > inband, which is a problem in the demotion case. The AI finding reporte=
d
> > by Jan is real. Patch pending.
> >=20
>=20
> Yep, saw that.
>=20
> > First, when comparing this implementation to the common entry code: Why
> > do we skip processing the IRQ log on exit? Is that just missing or has
> > it a=C2=A0 reason behind?
> >=20
>=20
> It is missing. dovetail_fault_exit() should re-enable irqs
> (hard+unstall+synchronize) if we were running in-band and unstalled on
> entry.

Should it be in dovetail_fault_exit() or kentry_exit_pipelined()?

I think - not fully tried it yet - that it should be possible to make
mark_trap_{entry,exit}() look the same on all architectures, when the
exit code would do it - means kentry_exit_pipelined() in the arm case.

It might be possible to get rid of dovetail_fault_{enter,exit} at the
end, which is arm specifc.

Be careful, that was just a 5 min compare between different arch code.
Might be that I missed something.

>=20
> > Second, we never touch any hard IRQ mask, nor stall/unstall the inband
> > stage. Just missing, or reason behind?
> >=20
>=20
> reason: bug, see above.
>=20
>=20
