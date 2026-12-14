Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232745;
	b=y3MejMpAE/wrtY2o/uPgFbIXOU/S+ecHB7NvXpXmeodofA68k+LSrBLvF0nrUnSWmfWf
	 6Ve1xINQI6IouCCINtoHuiKiiTqm+XtMWjzf5sYWMI9x05BYDq9FQXDKc5UR1JKIsNdtx
	 kkzWzEZObz7pVJoHSyfUw40ie0P4ls9PAqzwdSGe+OGfTCdudZVQZjSHSb9qEw3vsBmYa
	 gChAUz4XeTn8nKoRy7z9CvPWIUTFeHBpMVKnIyRM29MaW2eS8NXaj7oYZpYCwfpELUSXc
	 VcGwuDvmfPEojlKMiszcAFnneyVxZFopl01L2dvMbFHKWlkKPZixDlZaFU/LE/rO0sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=RNRoJ7spP7IjgDgNq29IsvADh7wZGL+rVfJXlwVFz/c=;
	b=YrNJgSAXVYJtMyq0cRhU0MSxL/5MCRloYeQVVut8/eeh8Y+D7XVTNddvKCJZpK2LxOaz
	 LjTcaOib8NJNEEm+xKUY/H8HyHZqbDmx2P8TSfyI0HIjbtfaVD1q1ydt7uN368SVxu+Ai
	 RkV0DwHQTzY1Mr8nKlfmSF5w8O+K73QwIk1M0Qr9LgtZKG3sJKVrh56WRhG4qS/7RY4IK
	 t2Yx0GOu9MNF1od5g6dz2zXoVYYjUcmy/0bhJtKGK7ACNf7YbCKLYVOzE3JUefv1wPBoT
	 FYch0TA8161IkYvyqeLc3Q6fJM5MN8kIKEx2sRLY6o+jwfM7MLtxlAIPG606KlVSbZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=Ur3OxpnO;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DA7606A32E
	for <xenomai@lists.linux.dev>; Mon, 14 Dec 2026 07:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DA7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=Ur3OxpnO
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so23452865e9.0
        for <xenomai@lists.linux.dev>; Sun, 13 Dec 2026 23:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1797232742; x=1797837542; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RNRoJ7spP7IjgDgNq29IsvADh7wZGL+rVfJXlwVFz/c=;
        b=Ur3OxpnOeEVV3UW4zoDyokTb2zDLV3xKl3RK0emmzfpsq207oimQ/9TOnijqrOCF2A
         pEvilbfIVPxuWznBS2bbgcOTjLYHbsdXrBTDGVPJ/Y7OyQwmQvmVwfayMXOU73UNMnxS
         zN4BMnWEYCjnFrcWrgwBy6Qn0h2WiPlCo+nfxAo+BqUpeuFT6NilAYtbpy7vNRg9zbLg
         dkDbdu1auj8MIPIrUdBEtrY13j/PbCUbZccqzUBsQP8k8pzi5G5crsksr4BkoqbyT9v/
         W/wNINhVcg+NLCX0LqY4n5ecR4VHD+x4FBPJP2lrHJXwiBgaqQUETr7DLXjk5AOGQgzf
         tKDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232742; x=1797837542;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNRoJ7spP7IjgDgNq29IsvADh7wZGL+rVfJXlwVFz/c=;
        b=Qp50epaf4cmzz4yKK8UALeraLHW8bWzFVwh1F48halmUEruMwpiDYIs4107mim4BEo
         H3SWYAIjiYNfFN+DCenEG5ZkxQGLOEOByT70gnBTQmEofezWuq/PepPU6TJ4pOJU4gEG
         Sk69AOp9PSdVb9/qszVQRYCsptdilcvkfGnmhcNGW/s2Ip3lpUO7CT1LBzxr0s5ooZjR
         tOdzgA6IaWo3jQwoYJMdxJUu3HMt83d+NiZO3TryAOeknlM5uuI3EugQ/c0TPl++q5kz
         iiJHcE0WxDOh4R3lKuXCJTsHJ4JIraH7VlNer9Io0RC81O0FASHATQDB70p8hEZkzaeB
         96Rg==
X-Gm-Message-State: APuU4Z+1mlIEeAt8xZsFrfVSLQDzInqsC6Y5yHnDEmI9lesh35eOjUYz
	jLR0sOm2EfBkw31A2+bYXDn1hZ5Ja+PqWjuUefBru8QDk8Ipq424Q0BPmWBgxSWRQhLoC92N61d
	+uzBQ
X-Gm-Gg: AZFdTZeyuTMmUy5+eDJEXNGsuMQ2e0YxJbq1KlKfiYka3KFgrWHEW6BEpYndca67IZb
	1YM+9cLgzv9mr+iicHYFTa+tcuZ3iiOJV0Uqz/67q7nTI5bQBTEb5M2hbEM+Gezqd8bOS/Rrewa
	fXIsLpcQQaL5c3wcqFyoULAVoppWDAgISMCmQcYtGBcsG9hdjkmExWLmmoB+1Elupsoc3bPpjcy
	ZFecLFSmkgqGb2U2i2RBBPxCKtCyBFMwqnitCHoyOV175SbfEb9YI1TSI1B9BE2PGmcczA/cMhN
	xOLtE7DYFAu/Tr/mUO7qvVXLj5J1cxPwqu+757N3c3GjLZ3hvoEscDdnVWJvnq424KW7u+ybos1
	KqFLLl2hb6NRdH1Qo/FFOrHcOiAmJsytg6MzEKscyZMLuENCSndOt/z5OdZGcy16FGleXsvhsjV
	L+v0ym/QO/7W0tHWcNhsWoZ7Egshk/eGQy8jVf/8B9OLBEsMdobWUopnSwQn9pXPlPrl1Lm8Qph
	V1Xe+NnWredipKrTEpNcfwQE0Ij2RSe+TGJi94S+wCPIpzOYkdf9LdKAYBRltkuflsnsoyxbBU3
	Zj2w6IK2WgJVDnY4p0QGvTa02qFQQVQQEST3
X-Received: by 2002:a05:600c:6748:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd8377c31dmr23266985e9.4.1797232741859;
        Sun, 13 Dec 2026 23:19:01 -0800 (PST)
Received: from somecomputer ([2001:4bb8:142:1a56:5bb5:1642:f25c:2fa1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d91cdsm8971082f8f.23.2026.12.13.23.19.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:19:01 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: xenomai@lists.linux.dev, Florian Bezdeka <florian.bezdeka@siemens.com>,
 Jan Kiszka <jan.kiszka@siemens.com>
Cc: upstream+xenomai@sigma-star.at
Subject: Re: Teaching Sashiko Xenomai
Date: Mon, 14 Dec 2026 08:19:00 +0100
Message-ID: <405KO2uaQe2wQmDMBkaP4Q@sigma-star.at>
In-Reply-To: <71ac7844-ee47-4b80-9264-10a8c87c7e45@siemens.com>
References:
 <vYMOW02GReWwHMO_bsAxYA@sigma-star.at>
 <71ac7844-ee47-4b80-9264-10a8c87c7e45@siemens.com>
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Montag, 14. Dezember 2026 07:28 Jan Kiszka wrote:
> And do you have any stats? Both regarding correctness and efforts (tokens=
)?

Well, nothing scientific.
It correctly identified the issues in old commits. But that's also the data=
 it
was trained on...
But in general I find the reviews of Sashiko quite useful.

Speaking of tokens, no, I just glued ChatGPT Pro subscription to it and did=
n't care
further.

> > So, please have a look at the prompts, I bet there is still room for im=
provement.
> >=20
> > If you like my approach, I'd ask the Sashiko maintainers to integrate X=
enomai.
> > As a next step we could try getting Sashiko on the mailing list.
>=20
> Well, integrating is the one thing, and there are some non-kernel
> projects already upstream [1]. But the key question is who will sponsor
> the operation? I'm not seeing any progress with QEMU [2], e.g., only
> many concerns that costs will kill you if you are trying that on your
> own (heard that offline as well).

Why so pessimistic? Xenomai is a Linux related project.
Rust4linux also has it, we can at least ask.
Especially since Xenomai has not much patches floating around.

> At CIP, Ulrich was working on local LLMs and tuned prompts for backport
> reviews [3][4]. While this would likely require quite some additional
> tuning effort and implies certain hosting costs as well (unless everyone
> runs on their own notebooks over night...), the approach may provide
> better control and long-term stability. And it's much greener (to the
> degree AI can be).

Sure, I hope the Christkind has this year a fancy GPU cluster for me. :-)

> For my recent dovetail reviews and backports, I was using Opus a lot,
> spending something between 200 and 500 token-dollars last month (token
> economic forbids to let you know who actually charged what and to whom,
> specifically when working for a large company...). Advantage: only
> minimal prompting was needed, no fancy agents.md etc. But this does not
> scale very well to other contributors, obviously.

Yeah, Opus and Fable help a lot. Especially with Rik van Riels kernel skill=
s:
https://github.com/rikvanriel/kernel-style
But from my impressions, Sashiko finds more.

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


