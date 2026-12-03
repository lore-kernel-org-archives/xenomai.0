Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301904;
	b=G0Af9bNyXsYI5Hbm5lxeChiiicPTa+vueD6/ZKoZcz73+Mq+jhrb0aMO0BRb1j6mYzuF
	 vn7pKiLru0vwt3QUL/pEjb2DIJVRGxyY/ZNHmP1H95g4anWjKkgk6Am6b7FvETqRuu4Fk
	 RW2I21NExxUL64hDzlTBBEYqZTEhyf+SmGe0MlcOF/EKCJn392FYM9D7vecMrm/HEotFM
	 yz3V0Tbmq6Jyis9KyfKC9eZw+QeM91kbXAQaeDsQ2A9z0KC+JmjhfFE7zsysUZfYyiix8
	 V9vsMhgFEzQus9YeyNZTWiO1IdkZNZRxr7V/8FYoZmkW2pOtej9a+f19MU7cQA+X6PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301904;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=6NsoMjcDHS6sGdFTe6r1ATn5ZwlGfyfjo77/XIJWBXY=;
	b=Z9WzTI7iaybOrImLDUhM9N8fcfdp+Ne+bSerzotfzUnPQJfrXSh4nyOx3k52nJlzo3Ms
	 GTbDNEpATo4y04dHm/TM7srcSgyZZPNk6Fj9jsC4jswTSK/0BP5eaeew9O5EO8DBFSoCh
	 40MfXl0BQ1n1W0mBy1yb81CEgIAaRzLerhKqOFGTXKLA73JyGlD00bL76UwRffLlLBcvZ
	 kWMgOBuvbmQBnjVhO3QtdbipP0H44pffqKdmCwx5I6d8lZaDUczolGyGK4aMlllWiuA9S
	 3PCrQHzTEGaXfTIBgHaIYVPcwmbZG40T9MR5k50djhGfru4h5jKy+w+lIsPQWA53+uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=LdJ6irJX;
	arc=none smtp.remote-ip=185.136.65.227
Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D2E606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 12:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D2E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=LdJ6irJX
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 20261203124500a1ef940b33000207eb
        for <xenomai@lists.linux.dev>;
        Thu, 03 Dec 2026 13:45:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=6NsoMjcDHS6sGdFTe6r1ATn5ZwlGfyfjo77/XIJWBXY=;
 b=LdJ6irJXwLyBqcyhdNGHaR4Wt1o5dfMiUjHgLUYyuav6J8UtgwRs0WD18lnAXK6AjUpdXn
 CT3ROXEyfd11/ZGKWW8guDbR3TAzdpTyI/lQSPgB9FsUEIzF9AK+hKrQX0hdIG6nKjjp51Yh
 SBghSb1TS9tMjVkJNqMGISgtXTZsy928bR779kheCNLq5MnQF1hjSsyBTG9x+C2CpIhXjfKu
 7ihRiEGlkaYfWAKUf2b/wlas1cZqTLaF4/wAn9TzHcbyq5csaLriWczwij1CtGC8saFofdPJ
 BdrnodVyOqa30tncduQVq4LGASbbZkPnIvSBayHaPomJgQkEUkLDfhxw==;
Message-ID: <b7db81a6ffaaca4a9a47c55c05baa4635de148d3.camel@siemens.com>
Subject: Re: [RFC PATCH 0/5] RT throttling
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>, 
	xenomai@lists.linux.dev
Cc: upstream+xenomai@sigma-star.at, Richard Weinberger <richard@nod.at>
Date: Thu, 03 Dec 2026 13:44:59 +0100
In-Reply-To: <20261201141207.2876277-1-rw@kernel.org>
References: <20261201141207.2876277-1-rw@kernel.org>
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

On Tue, 2026-12-01 at 15:12 +0100, Richard Weinberger (sigma star gmbh)
wrote:
> From: Richard Weinberger <richard@nod.at>
>=20
> This patch series implements an RT throttle like Linux has.
> It allows limiting the total CPU time used by Cobalt threads,
> if the limit is reached, Linux gets the CPU.
>=20
> That way, misbehaving applications won't kill the system and
> will only get throttled instead of killed by the Xenomai runaway
> thread detection.
> The main reason I need this feature is because for a rather specific
> use case, I need to limit the total available CPU time for all
> userspace, so Xenomai plus Linux.
>=20
> I'm curious to read how much you'll hate this. ;-)

I actually like the idea. But: We would need something similar in EVL /
xenomai 4 (first) to have a migration path available.

Is there something like that in EVL already?=20


Florian
