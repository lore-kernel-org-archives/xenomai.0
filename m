Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052589;
	b=BgkB5S41U7Gsa9gA0idbWdup/Ks53c1+5qXnYQ+Y5DnOM/eGhrUOYY7DDBlSy7/8Hnyb
	 Jm1dTuQGhJ63sDAx2yBcCD34PRuIT9FpS8MXUqpCd/MmfMvcFqKDym4HL+PLogdoEanft
	 RNo5KaCen8cgfs9cGfX+ohRfhW4pWFfHhkhyoNyr347mY8Fbl+e1s4De7Vdz0KBwHEgpW
	 p4J2D15WBAGIAhPQK87C8I0Wnxzv0w38lbB6m4CiUs2g9pwS+zFLzlFOFwcn2cMjL1Ehj
	 vapDKOyLE7+ZU717FXmLhR2PZG2JF8Wvkth9cdmUbHPYp0gikYvEJjxHOypIbmeDyzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052589;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=31KhzmQ+kq/EpigKX44TOZMiz8+SxgN0pgo9b2UGdNE=;
	b=pMtAC7DPm9EDBllnVCp0bYPNLSjEwhVaqPSf5c0+/xaukUpNgZ17AA/012D0l/H6zXVb
	 kVReFy0stltQD1zgmfeG4tJvtN+xq+aNBjcBybtMhLcUXY8ikal10H2hJ5EFbFl0fk2JI
	 EV2OxuXmyHcEdvH+BHeZki05vzhWTk7cboIbl+zZNYkvlj5+PTyQCw/hFKmaQkH9kqcNp
	 hI00tsVbKhHy+qAF4vtQZvcC4kD2OHjJdhFcculZLtq2End7ijc4X47ZrP1OmIqG60Erf
	 4eVJDC4dJ+wl2attWmWgyc/wB2KZuf2TQ+45iN1GMl7OO01vFk/ZmQThwerKn5ckmoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=iIECyOMp;
	arc=none smtp.remote-ip=185.136.64.226
Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D50A606A31C
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 15:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D50A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=iIECyOMp
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 202611301529401332220d260002075b
        for <xenomai@lists.linux.dev>;
        Mon, 30 Nov 2026 16:29:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=31KhzmQ+kq/EpigKX44TOZMiz8+SxgN0pgo9b2UGdNE=;
 b=iIECyOMpgpOljXQ1VxmII/PxSDmwm0pNMRONJ3bi4rZIvj+OfKJ4k0RuponYzfg2lxaSo6
 Es+Yf43nrayKM6EPe2cyd9uCvyh/uw3/GOylpiRH5bT2EyYPLMT8jdv3ABHJr4Flr/ipfJv0
 tIYEXvWWleEy3r8wecyJSrm51X5XUHKGnSvRKTpKyYsQFfNGKS36HFYk2fPjiIoMh46uzcMx
 s5DTCwer86Y+/Y2hW9AeaX9pYapsFBruw/tFSutRRg/29nrnwwaYLM5e7DKCdrU8IgqiQh3v
 GdxzMv0mWLpeuIBHCMYBP2+1nyPRaOcJ23aR8vk0b6NfkKSu0788pGYw==;
Message-ID: <86836b8ccc06aaa8784ac7e481225e7a14dc7a8d.camel@siemens.com>
Subject: Re: [PATCH libevl] lib/ring_ptr: riscv: do not swap entry half of a
 cell alone
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Tobias Schaffner <tobias.schaffner@siemens.com>, xenomai@lists.linux.dev
Cc: rpm@xenomai.org, jan.kiszka@siemens.com
Date: Mon, 30 Nov 2026 16:29:39 +0100
In-Reply-To: <20261128210852.1175429-1-tobias.schaffner@siemens.com>
References: <20261128210852.1175429-1-tobias.schaffner@siemens.com>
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

On Sat, 2026-11-28 at 22:08 +0100, Tobias Schaffner wrote:
> Each ring cell is a 16-byte pair of entry and pointer. Enqueue updates
> the whole pair with a 16-byte copy and swap operation. Dequeue only the
> swaps entry half. The SiFive U74 does not have the zacas extension and
> therefore has no 16-byte copy and swap operation. As a result libatomic
> emulates it under a lock.
>=20
> Still the 8-byte deque is running native on the U74 as 8byte copy and
> swap operations are supported and therefore do not need a lock. The
> libatomic 16byte operations lock but that lock is not used on the
> dequeue side.
>=20
> Thats why the dequeue can slip between the two libatomic operations on
> enque. Items get lost and ring-stress livelocks.
>=20
> Update the entry with a 16-byte copy and swap of the whole pair instead,
> also for the dequeue so all writers of a cell take the same lock.
>=20
> x86 and arm64 have a native 16-byte CAS and their generated code is
> unchanged.
>=20
> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
> ---
>  evl/include/evl/ring_ptr.h | 26 +++++++++++++++++++++++---
>  1 file changed, 23 insertions(+), 3 deletions(-)
>=20
> diff --git a/evl/include/evl/ring_ptr.h b/evl/include/evl/ring_ptr.h
> index d938b8f..76262b0 100644
> --- a/evl/include/evl/ring_ptr.h
> +++ b/evl/include/evl/ring_ptr.h
> @@ -108,6 +108,27 @@ static inline lfatomic_big_t __evl_ringptr_load(_Ato=
mic(lfatomic_big_t) *cell)
>  =09return pair;
>  }
> =20
> +static __always_inline
> +bool __evl_ringptr_cmpxchg_entry(_Atomic(lfatomic_big_t) *cell,
> +=09=09=09=09lfatomic_t *entry, lfatomic_t entry_new)
> +{
> +#ifdef __riscv

This is true for all riscv systems, not only for those without zacas
extension.

This likely needs a build configuration setting - assumption: compiler
does not know about available extensions.

> +=09lfatomic_t ptr =3D __evl_ringptr_pointer(__evl_ringptr_load(cell));
> +=09lfatomic_big_t pair =3D __evl_ringptr_pair(*entry, ptr);
> +
> +=09if (atomic_try_cmpxchg_weak(cell, &pair,
> +=09=09=09=09__evl_ringptr_pair(entry_new, ptr)))
> +=09=09return true;
> +
> +=09*entry =3D __evl_ringptr_entry(pair);
> +
> +=09return false;
> +#else
> +=09return atomic_try_cmpxchg_weak(__evl_ringptr_array_entry(cell),
> +=09=09=09=09entry, entry_new);
> +#endif
> +}
> +
>  static inline size_t __evl_ringptr_map(lfatomic_t idx, size_t order, siz=
e_t n)
>  {
>  =09return __evl_ring_map(idx, order, n, EVL_RINGPTR_MINORDER);
> @@ -206,9 +227,8 @@ bool __evl_ringptr_dequeue(struct __evl_ringptr *ring=
, size_t order,
>  =09=09=09=09entry_new =3D hcycle | (entry & 0x2);
>  =09=09=09}
>  =09=09} while (__evl_ring_cmp(ecycle, <, hcycle) &&
> -=09=09=09!atomic_try_cmpxchg_weak(
> -=09=09=09=09__evl_ringptr_array_entry(&ring->array[hidx]),
> -=09=09=09=09&entry, entry_new));
> +=09=09=09!__evl_ringptr_cmpxchg_entry(&ring->array[hidx],
> +=09=09=09=09=09=09&entry, entry_new));
> =20
>  =09=09tail =3D atomic_read(&ring->base.tail);
>  =09=09if (__evl_ring_cmp(tail, <=3D, head + 1)) {
> --=20
> 2.53.0
