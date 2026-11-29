Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974381;
	b=2yqoSudAKzkURRD2WzrUPKArScJdqLSe0sNIujmNvxhj4smjZCRBjiS6km1k6ySPUKh9
	 9IUY9unLVK72nf0i45c8ioPyEF6dyaGoL1FRyja9JLo2zwn7Dcd3OwI1YGMEZFmGZexTF
	 CNRuUedgVVMuFSAc4Om0qc2tu0bWi1OwJ7z7REDFH7VAblmNIu7NITgBPN3a4mcQAJxgJ
	 dwO7Wab0/GnIL3vw42KwldPAqFbwhzWASct+GNxEOoG30lMr5jCFkiRZTqBY3ssbBJxrY
	 zO7QjEerSWPrmx0UhXNn6dcj396FIieyZL2BDPtlpRedu2lofEZObtcEWqbpvYKpZPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974381;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-GND-Sasl:X-GND-State:X-GND-Score:X-GND-Cause;
	bh=ZlOoXVJZV2iC4DV+nbLOCF2edk3UPDItJlf5dNr4tKc=;
	b=MjaZfL0fL5AwiUl3upvlYHaaQEN9ispXScYAJDuoDM/e5ROLyLjxsj5NIZqf2QJhOdmT
	 mkx8NMLMJS+Wot7V8sLaQnaZ6ed5Eph+QCNNztvxcPLR1MTd2e0BcNy2sz+6BWIPnu2dz
	 bFXSDLMCaJdN3+jJ/k4PdxyS1KYdFuAeKCsNNBNhKXETirbTt4t0GhKbJQv52DKHePHuk
	 YLeEumJRDd7jiNRNMnm0Pv/Lcfvj/3XJ9VktIBm39plejAbPh0Q38ZzaUf00qXAStRDW6
	 5z5Ip/KVlz2Ey0lKzll99yAedDpVfNmeSqZFYMJ2sZk6gtLXvb1Z4IneeFEbhTPucFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=XCAmuaJi;
	arc=none smtp.remote-ip=217.70.183.197
Received: from relay5-d.mail.gandi.net (relay5-d.mail.gandi.net [217.70.183.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276B0606A31C
	for <xenomai@lists.linux.dev>; Sun, 29 Nov 2026 17:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 276B0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=XCAmuaJi
Received: by mail.gandi.net (Postfix) with ESMTPSA id 2EE833EBCA;
	Sun, 29 Nov 2026 17:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1795974373;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZlOoXVJZV2iC4DV+nbLOCF2edk3UPDItJlf5dNr4tKc=;
	b=XCAmuaJiZyr6vhZD9q1AnUVgYy/QIL1gPFWhHGx1MWNTZp6SYB0qkSMqS6ACfrMiJH3xcd
	UW4vCZG4UB7+cytcb2FWseKWbH6dRBOq+X/VwKr0hounu2abS3Y5pEGb4CeqKUIis8s+/y
	e7kkbcVkO53KTEzSfKJ0WWlK9ZdVsjPw8qwpTkmCgRjhE+8bE6sIi1nhEP456hROhHUq6s
	8EdvQd6hCZG/I1mWDWF/D5y+7ot0Wq5/t2YJKbaosx5AhbYuGHXsqabv0AQ/KAQXsOF4LP
	9kbtaKHoaxq+HGZNyshFDS2aX803dBUZ14QMkd4w9b9JqoZxy9M8Ca28SW2ROg==
From: Philippe Gerum <rpm@xenomai.org>
To: Jan Kiszka <jan.kiszka@siemens.com>
Cc: xenomai@lists.linux.dev
Subject: Re: [PATCH][dovetail-v6.12.y-cip] Revert "igb: flush current oob
 pool on (re)configure"
In-Reply-To: <87v75ffsa6.fsf@2a02-842b-4100-f601-1469-181b-22db-b4d0.rev.sfr.net>
	(Philippe Gerum's message of "Sun, 29 Nov 2026 18:42:41 +0100")
References: <87v75ffsa6.fsf@2a02-842b-4100-f601-1469-181b-22db-b4d0.rev.sfr.net>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Sun, 29 Nov 2026 18:46:11 +0100
Message-ID: <87ik1ffs4c.fsf@2a02-842b-4100-f601-1469-181b-22db-b4d0.rev.sfr.net>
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
X-GND-Cause: dmFkZTGfbs7cc5yHKj+yjzwj5OGvdZ7v4Rdsm2c+95ipa8Vlwbz6IFeCWbpKoZJutcUefIg5kTkVYx2SziFTZSMyvP+4fFFpc7lpq/fT31PQlX9X+vjUoKPzTEhKdI921PXjPUNHFcg8w4iN5/LlWtQMBmBYh0SmfVqXJsTdpkkxwyAEYo2mfDhTbDm0XpjZMqLfQsgU5c1k7ECgtQhyuBlF+wmuL5bCH9yd/g+VfPVd/I6adPqvg1ZPMVIrn9v2BP9GeVSUVdM479LLK37KMK2DR2wlHQ1RhhEhSgZiOgAELZbwolFv85sz2MDDD38vQtuue7EARmnkK7zRYWgM1t7GkAZCT6ENwcnneXalyYwOeBEiWMFE3FSzR31dizfWJFfPfOTpCyBKFxjhYedNL4yIV8fISqGBUD6iPiXaFrsYxWkQ0onr8hRE0CJZUoGDH+xoacOWEIfgHIX6yhHGNKsTVHUumLZHau2S/KjqqhCnqmUGVqzU9+qqC7sTW2VH4J2+Ol2vAq9qBi64ndntWL5wK+imKKKkMah/BzvgR9zbajv7o6PPy3cWkrZ3MkCCyZZQ67+qVtkpdm0W2b+a5UnWBimAQCOmJrULZo/tJ4E+ekmmqOW61gMpwkxGhoqpCQ4sF/I97pdw++yp8XPFoXjF2ivtlogmWg6gJUQeixjmBYDABA

Philippe Gerum <rpm@xenomai.org> writes:

> This reverts commit c56f20697365c1dbc992b4c0e47177871a37a0e7.
>
> Most likely a mismerge causing a double-definition of
> igb_destroy_oob_pool().
>

Please drop this one, this was an EVL-specific issue. The dovetail
branch is unaffected.

-- 
Philippe.
