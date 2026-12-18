Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598800;
	b=mpoZain8WcVL/hJcxxNrCHv9ixlDRdhMeYrsWkRHFewkAstNLjgH6c/iw6eP6vG/qMmy
	 A5T3WYA5yX3/THSixgN+DgmmrO2oAkISwqVecpYRWeCq5H771eYVVt3NoY/+FvutI8lgy
	 5ChSdvVnepHEEV8IfMTiKkC3An41I3Ye8tfhgNVkuNlXylyJLZfUPT8MPl+T7nzWvnX6m
	 YTYrPgZUTQ0QFkD/49SuNxp+tmWD/jaxeTmypPW2ijiP5gLK0jhfGpFkDA837nQwHADTM
	 5OSu4HfxfuV+3IC3rE6nhXEpt+FKS9O6DsvX4RxqTQOWPVkCqqMcV1uMybQcfVDGDcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598800;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=l0SDyx0OMyOavokA33bay0pqVPdFYbNlfgXzkjPRdyU=;
	b=FGZgbavYG9fhDGUlxVFxHr5hPsvvRnKVFAdDXIbA5dSDpMJe6D3Lj+n6v8LZhsczfBbs
	 rRCnB9vKlziXLyBeSpuuc07N5wCeu6Bc/2r5lZ6XzEhHMk2n03SDwt/KEVeq8kvgUKrcR
	 vq/v2N+L51QX/8ezCPdR04HPlv1MnoqgPhuQbAML7gDARWA5/Ym2cQRbbw+zP0wgVvjrP
	 ZiZlaY28qrVVA+lw8iUEj76zdocrFH3yEUcE0dnaK6FLzmi9fyM+J6upLKTSFyAWC4Igq
	 QKxCibnRsrrFRSsMB80wKNTi7dluXjcdMLOLD2ObZP5SqfNMl+tLm9218mFNb4k9TIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b="bAF8l/oB";
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065E9606A6AE
	for <xenomai@lists.linux.dev>; Fri, 18 Dec 2026 12:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 065E9606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=bAF8l/oB
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261218125949e843486dfd00020777
        for <xenomai@lists.linux.dev>;
        Fri, 18 Dec 2026 13:59:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=l0SDyx0OMyOavokA33bay0pqVPdFYbNlfgXzkjPRdyU=;
 b=bAF8l/oBCqtgX75URntK34rIKko7KPNMC95kjR1JNnIzw62vuM6iDffxaB3NeFs6TDvoml
 kLfohHlZx1IY9AqETzmD1gSelyTxSVe7nqfkkmD7jOFv3Jbn7MhnFRnVB4UlEqhFP69TIFvc
 jqwWB+kMjloYRSqI96xs7k1Mm4noa28iMbx3Eesqpl+Gsj8cJ2hshGWfHnv0z+jHs9q5Sz4N
 +Z6+T4PAuNm6lidBXeWw3XZIha+88ziBinviMMKRasTHlzDEdt8OTKMCvWBL3vmjXnfbB6Mn
 dTs/ptVFu+SkyEXzSZwd9IX8adc3am5ADldjqXNGPJtB8lzEBtRoJQkw==;
Message-ID: <6346b3d3d3d5901e4cfcd0cafe733a59d7885577.camel@siemens.com>
Subject: Re: [PATCH] entry: irq_pipeline: synchronize in-band irqs on user
 exit
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Jan Kiszka <jan.kiszka@siemens.com>, Philippe Gerum <rpm@xenomai.org>, 
 Xenomai <xenomai@lists.linux.dev>
Date: Fri, 18 Dec 2026 13:59:49 +0100
In-Reply-To: <7bb5cedf-4ea4-4233-9b55-311e345bbd0b@siemens.com>
References: <87a4m3yg7a.fsf@xenomai.org>
	 <7bb5cedf-4ea4-4233-9b55-311e345bbd0b@siemens.com>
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

On Fri, 2026-12-18 at 11:19 +0100, Jan Kiszka wrote:
> On 17.12.26 16:01, Philippe Gerum wrote:
> > In-band interrupts may be logged while the in-band stage is stalled
> > with hard irqs on before returning to user mode. For instance, the
> > core may turn hard irqs on from its RETUSER handler, with the in-band
> > stage stalled.
> >=20
> > Synchronize the log on the exit path to user mode, the way we already
> > do on return to kernel mode.
> >=20
>=20
> So, this is addressing [1], right? Can we leave a comment on which archs
> might have had which issues so far (impact of bug)?

Nope. There is more to come. Just another finding.

Affected: x86, arm64, and most likely risc-v (it should use the generic
entry path as well, if memory is correct).
