Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758828;
	b=WsbANCRpV4nBUZEFcXGybgdmk1Jq7uxQOnbDs0ZHLOsblRnbz7VRubBd7XbPMAmBV8Rf
	 8KPHadl7hTNRlF+bpqhYl6ZAn7wT1k46/kNIQNo/xHjPy/B2EAajwSjYBcM91bodw+jB6
	 kNDOjKrMdFK8CIfP9Wh3Mwb4VI4uNYm0civHd0oAdS4QnyCqnB7DA8Lqg+B8vXAgcnMnu
	 BGLqbpOH73QjKjeCAoJlcBqtb0dishowlfqskL2zC8bCgD1urm7WYyG+3bgI6ZpPTnQLj
	 8tqTedihiYy9LPrdjDvRDB+kzm83DUGbOaaJRzQTRY4cmTtvz8GEcW+49PG+TOjrhVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758828;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=31v9cNXoGWH2j28XyB1X9b4rtfxlC0vuKi2P8KrMbCk=;
	b=uSJMHcXq839Am9s9IpEyhNZiqLXOQGaKuP5PejN9XZioCv+8IjtWT9veDqsvcKcgVMBD
	 emLvSexi9NhRh0r15EGMqlKx9xBAXKOAOgT6dVNVdIr+hrCmF/64HVhzZBE7VhWc/QCuh
	 TxvvpfE0KGJl1vEC0h5Kp39afvvD95HTNM4i3wcrMXbl66QA9EwA5ewOfcNDuMY/VZlx4
	 /Go5fb7qz4skzBlDHj2theZFafLPFi9YyZR9/brUJNFHyZE0XLJsDxWfDqLldsNe3F/lK
	 6pUxLJX3T2uvNKIv/4amZ3yefqMWQnyZOtJf5sLB1ToZiTwSvnbGoxFfzkY9yYOT3AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b="WKeo7/xa";
	arc=none smtp.remote-ip=217.70.183.201
Received: from relay8-d.mail.gandi.net (relay8-d.mail.gandi.net [217.70.183.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B82606A31D
	for <xenomai@lists.linux.dev>; Tue,  8 Dec 2026 19:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=WKeo7/xa
Received: by mail.gandi.net (Postfix) with ESMTPSA id 7BBF83ED11;
	Tue,  8 Dec 2026 19:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1796758820;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=31v9cNXoGWH2j28XyB1X9b4rtfxlC0vuKi2P8KrMbCk=;
	b=WKeo7/xaagziKckGpc2Zx1xGGzNKV1v+FEKkdWZ7SQSiUnTDX/JSzMP21ye2pRaKUh2p+v
	Kt61riekrHLZBu9GAfHSwi1YOsIS5XQCfrSZ1pXuQ90kpyKDtU2SxqpC0KgQX2VoChjrwZ
	0TTL7gNnMU5nCBQBWIWnOQQYZmoU+JXhwv+1XOfJ5oLfxD/zjilcyAvM2pkBs7JB8BXO0o
	rjWMWYPn3DWmxFu2picPT8QmaDybyEDWRtfPZyQoegbLsYyOu9GOiZ2ZJhxXehlGjh1oCU
	UpgRSq84wuTimxEi7zR7p272DnW2V90mLCa/nHqrMDfXe7Sf0BqJRRjUmJwEvg==
From: Philippe Gerum <rpm@xenomai.org>
To: Jan Kiszka <jan.kiszka@siemens.com>
Cc: Richard Weinberger <richard@sigma-star.at>,  "Richard Weinberger (sigma
 star gmbh)" <rw@kernel.org>,  xenomai@lists.linux.dev,
  upstream@sigma-star.at,  upstream+xenomai@sigma-star.at,  Richard
 Weinberger <richard@nod.at>
Subject: Re: [RFC PATCH 0/5] RT throttling
In-Reply-To: <87qzfroe1d.fsf@xenomai.org> (Philippe Gerum's message of "Tue,
	08 Dec 2026 18:52:46 +0100")
References: <20261201141207.2876277-1-rw@kernel.org>
	<FbjCFB5SSKylA6hCNmvZPQ@sigma-star.at>
	<f7c9e248-fd02-4e09-be6c-7090987e724d@siemens.com>
	<6diQ66-0S6KsQCaHNeSI5w@sigma-star.at>
	<ab307502-acaa-4ef1-b8c4-b52a10b85842@siemens.com>
	<87qzfroe1d.fsf@xenomai.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 20:40:19 +0100
Message-ID: <87ik13o924.fsf@xenomai.org>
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
X-GND-Score: -100
X-GND-Cause: dmFkZTEOt5tMBLLxXGZzDyPNAm303TNOZi1y0vJlMz8+XDsyTKdOOwmd3K3+IWi7ZoR/+WuWGR/9rBnf48oMUmmcY4CP2PdvpVCSkridF1JEf9ZmM/OUdC2B62OA9ajpQQbB3eocEYMlfcSSiKJ2nq9zjQuPhoefPLyJo9oO/9oLw/BYalunYoJMRd1SjvSMwl8d6/oG1pTxrsNOVKZaTnh0Xphhe2/1bOX1v5PB0JWwvGSaim3oNiYIiQCP0nm2rQCxvdxeJQ5ycOeh8Ll+HBD5xuhwZ2v0SKGWyB85f4jCuIgBuCQbfA7vDG9J7/+kT91k3tMMR8MsQJOkBBVfKYgzWyB8kKdrELHVIyzGjdUjcl1yptInJ+OUWMbbLw+jvrCht+D3tl0HKxl8nElfs9vWK8j6m1ZXPWEaBi3qPQCHwLULy2RxgTw4AYOVf0qYgUAJys7PCIEH4ADOy8iJNmpHvA3HZN+5RlYVZIWlSrvGL1uS5k4eS10W/w8tbB8CYTtjhoB2A/u+0+9/kPEOwKiLRcI4Tn/kbm0NhxHZKxO5pGsSKS+m6zNnV62Aa408xirf2DkBXtf8MlcpsGBVhIJtN8iCxRK50w1TVG7wOr3b/FZoT9JCchYHhfQFGnoTLH0J6qg1p3EB2KZbFvLXIYXmopLikqFNwFQww7cX/67SDdtYmg
X-GND-State: clean

Philippe Gerum <rpm@xenomai.org> writes:

> Jan Kiszka <jan.kiszka@siemens.com> writes:
>
>> On 01.12.26 16:38, Richard Weinberger wrote:
>>> On Dienstag, 1. Dezember 2026 16:36 Jan Kiszka wrote:
>>>>>> We unfortunately still have to fix the quota scheduler first. Then the
>>>>>> test case should operate over all scheduler types.
>>>>>
>>>>> What is broken about the quota scheduler?
>>>>> I have never used it TBH.
>>>>
>>>> Everything. Still in my backlock to finalize the fix qualification.
>>>>
>>>> You triggered that finding back then via the SIGSHADOW analysis. ;)
>>> 
>>> When it's broken all over the place, it has likely no users, so let's drop it?
>>> 
>>
>> It's part of Xenomai 4 as well, probably fixed there, but we need to
>> qualify both anyway.
>>
>
> No, quota is not correct in x4 yet. I'm on it.

Specifically, there is a truckload of conditions created by PI handling
which happily break the logic in several places, and all schedulers but
FIFO may be affected. SCHED_QUOTA is, definitely. These issues predate
the latest rewrite in many cases, although the new sched_switch()
handler adds more to the bill.

I'm fixing them piecemeal, so that backporting each separate commit to
x3 should be a tractable task.

-- 
Philippe.
