Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975132;
	b=hNNGH6B4JRBXe4wf6qMCe9dTzSYp/yk0vzpwIVULCeZrlvsIyIkj//3M7XDNM0hSEwcD
	 F6FWrju9hBGZoAk1DeVgS1gn+6P94gxK9xhxF9C/gl3xuUu77t8oEiUyI7LaRjssDMV9J
	 40UZl/euLqSH+ggY95MHWPtfyZ8apKKAHiIBlAkcIRUTIw3oziANbvORvztqwz6GOUUSc
	 KFcmUkYKK9mb8CgYJkohBoxJXhqD8oBy3qNHSWNKqCmnE+uAj1DFLogMi9WV2OK8ZMDZg
	 8RVzan2d6YuRxhjKCyBOsP+ZIkqfP6hm9OISkEM+grcjJQBzBAL9c629up43G9tjTBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975132;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-GND-Sasl:X-GND-Score:X-GND-Cause:
	 X-GND-State;
	bh=ekHDVpqlnP7lu5A732LyJhkt5EWw4hfMGpj22YHWcp8=;
	b=e2bGsVCAiY8CjPFWREI2apbVm0XIpBZ+Pp8+2o4PGij3w6wDLNG9ehPd7Vh1aPK1r3b7
	 yV7UKqryC/1LAgN8UnB5DfvwAO0YwR403qCvOVCY4/xhDb1oOosCSUohmJHW6Ao+bM0t5
	 SBoqMleox2EbxMgVpu/Uqdssdzz1o838NRywGsknL1ehdNS/eOfLLn5UlXE2ZvLDpC1Ld
	 PWrVHJiIwkOsqurGvfdcb50Na3Bq5ypMcFKP8U3osauP1/QykI6ns4Koe4PFsIdC1HcEN
	 qexEbhDopjDFTcWNa+aP7e12vsGn3nbflU80Q9dyU73x1eCVuy0vv3XD5riS6zNY39A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b="SZ8PsrL/";
	arc=none smtp.remote-ip=217.70.183.196
Received: from relay4-d.mail.gandi.net (relay4-d.mail.gandi.net [217.70.183.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB369606A686
	for <xenomai@lists.linux.dev>; Sun, 29 Nov 2026 17:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB369606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=SZ8PsrL/
Received: by mail.gandi.net (Postfix) with ESMTPSA id CA3513F5C7;
	Sun, 29 Nov 2026 17:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1795975130;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ekHDVpqlnP7lu5A732LyJhkt5EWw4hfMGpj22YHWcp8=;
	b=SZ8PsrL/V9paWHhQSjTKaY25358DRAs3gmskAuFrWIDyrb+hPJ64impJZDn6KSbz8+hhc3
	SCmpM4adf9+Xm3Xpk1QKIUYWCrSzY/YkbfmsxMlpaeL8QefLAbU0ZzvUH5fEI6xqA8GI74
	2uesfNFyL0g+EpUlmGW+kEsT3rZvtn56wM9Uk/rhsJ8q6wvmPOsguS/gYZpgqw+TeeHDcL
	Z57+uXVQzSyYWYkUYSYyDfxWfx9Iys+sYNiKxqfTKDBICHIzN9ZfhNRbvoym2yybcV59WT
	t9aS1gKjRu4YnNc3m2DKm4Qh79t9WRuepCE3unmmCZ91UBoH5wjnGAu9emF+wg==
From: Philippe Gerum <rpm@xenomai.org>
To: Hannes Diethelm <hannes.diethelm@gmail.com>
Cc: xenomai@lists.linux.dev
Subject: Re: [EVL] Build failure on v6.12.y-cip-evl-rebase
In-Reply-To: <1b7846c1-bc1b-464c-b75c-4b6985618b2e@gmail.com> (Hannes
	Diethelm's message of "Sun, 29 Nov 2026 14:03:35 +0100")
References: <1b7846c1-bc1b-464c-b75c-4b6985618b2e@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Sun, 29 Nov 2026 18:58:49 +0100
Message-ID: <87ecc3frja.fsf@2a02-842b-4100-f601-1469-181b-22db-b4d0.rev.sfr.net>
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
X-GND-Cause: dmFkZTGF2Tqh77IDzND7PXNfq2kH97D9aFuTPr0ClYS6fwEHgt2F7F0vItqnSaIhr//sAKMWO5BHVUafrFTBnLqzfqlrsEF61RLp+dMK7mL8OqMX85tftA2sJGPoH7L2aNbAXD5Emk00goEJv4dREq2gHoFLD0iQxqicXumGIz8OdpFBRs9bmnE5+Mz/2Qmam0DBGOoI/buIJY9NeGiMr3wk+4yvruUamzhRurw1H0TWXjgccIL9qfETiWFciwe4XDqKmaTcKtTwL+zoquR24f9AQl2ucxdQV1COvW3CMUmOCk5vwU0bvYgz0OHku/DDeIInvmy5gHf44gaL8Q40Tb3GEWVHf1axv3vLAQqHtSsb/DKdDEFPhK2x4mHE8eCyUciP7BFpUvCYPAyK7XZXqQ6msbz5dOdCrMApaxTzvxuhZhxeZvv2sTYZx7T1OPFq0hrqrt9sccNx96y0DxCnOXE8ZNdcGI0z3CcB7iWVSGBa5g2c5FJtlUJ/MOP2JdvpwRRU2gBIxyq+SJ9tQ++uEs88R/a17M6ZNp3PCqxp428ojhXNG/8qu7HEpT5E4KoL3p0BddD5817MhW54w6o9kzbkt+meW6HL8TcSCu5g1f3gigbXpwHB36CNv6QTwO42GzKTedTyddAq9Z7++vt2frDnCE/OleYzF/XckVOkDHfrFKu68Q
X-GND-State: clean

Hannes Diethelm <hannes.diethelm@gmail.com> writes:

> Hi Philippe
>
> The build fails with:
>
> drivers/net/ethernet/intel/igb/igb_main.c:807:13: error: redefinition of =
=E2=80=98igb_destroy_oob_pool=E2=80=99
>   807 | static void igb_destroy_oob_pool(struct igb_ring *rx_ring)
>       |             ^~~~~~~~~~~~~~~~~~~~
> drivers/net/ethernet/intel/igb/igb_main.c:799:13: note: previous definiti=
on of =E2=80=98igb_destroy_oob_pool=E2=80=99 with type =E2=80=98void(struct=
 igb_ring *)=E2=80=99
>   799 | static void igb_destroy_oob_pool(struct igb_ring *rx_ring)
>       |             ^~~~~~~~~~~~~~~~~~~~
> drivers/net/ethernet/intel/igb/igb_main.c:799:13: warning: =E2=80=98igb_d=
estroy_oob_pool=E2=80=99 defined but not used [-Wunused-function]
>
> It looks like the commit "igb: flush current oob pool on (re)configure" i=
s partially applied twice: 5123147cdadd and c56f20697365
>
> Reverting c56f20697365 fixes the issue.
>
> Regards
> Hannes

Merged into evl-v6.12.y-cip, thanks.

--=20
Philippe.
