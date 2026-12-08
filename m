Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752371;
	b=HUisOZqBs8I3XEti4fpDWsTRKooXwTTbLbMtwh14f0WytKWud6LbG050aQehlhpEZYu2
	 9MGDvKWhVx/09XB7gbsUNhkiGh+rI7RVWeuz51zVGTwqApjr5jJm25I7uvFKcslHjZ/xl
	 sSeT/YPAs5N4AYjkVj/NKrsDqtBlsFKAImzNEjvpJkAogyhw7g/N17P5f0NJAgil+yuag
	 bYSMxNeo6wuiwRudjSFD+qj+JKoJdRVgExZXmwBXMQLUQSeeMBgqCewdVz3Tkfs9ycDCn
	 APmNGcazmvrjJaQBNFMWwStau29SBDG9x4LKzHFGAYUOB9KSH8T1T6UMYzmoaJ7Ng2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752371;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=8T4UXpw3wXPhDnxNIuXMImZh2e+S65bB2yKomv21CgU=;
	b=q4r1l+vCIDZ3qA2/YU6VZG2ylXN+c7TXPEEENqUlz0jgc6OUqiXqimwTwwwO+iXjLDCZ
	 crVlMfJjHgRHk6yj7HDHCjc5BR0HgINxvLrsWWMMhVlVpF81iy3R8e4x/PKPrvI9zl6di
	 +X3fPxlfrAG+tEi8Yd+gaqXnqbz2LeZtOrn+cpZDTJIozs5Mn2KnhzKCYbTLgjfoYncq3
	 LNfCLKhFWq1R7xQ7a56WBWLihLXlIqVhZDRt77JPd/adDSEiGFXnRBMXXIE9hx13zqmQ2
	 9dpIHmmSHfvWfM1xv/ajBtNvq+Z2ubtC2wNTlJt1ORhGmnhXgbSz2kpeNsQmOKhS+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=ht9yXHsq;
	arc=none smtp.remote-ip=217.70.183.193
Received: from relay1-d.mail.gandi.net (relay1-d.mail.gandi.net [217.70.183.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A31606A31D
	for <xenomai@lists.linux.dev>; Tue,  8 Dec 2026 17:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=ht9yXHsq
Received: by mail.gandi.net (Postfix) with ESMTPSA id 5AFEB41CE8;
	Tue,  8 Dec 2026 17:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1796752368;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8T4UXpw3wXPhDnxNIuXMImZh2e+S65bB2yKomv21CgU=;
	b=ht9yXHsqYjnOFMg0dn1ocsMndhyDXuj+QsEO2xL+N6O4gaK1SxJJrq2lE/YWnTYxikwU7V
	7N6XRQLuj9woUHUz49D3pJNGKushX/E2b3D/Uq8JQxMbn0MfATcfrOsUZzB78PSmbax9+r
	5iyzvJ4MWBoZpGb9fvS8Ie8r9qrr6+FXjIVak2BJf1/7Lau3YWSQKNCfVbt+y/1Dx7fcOC
	/u+JhVSvlYUMuojwiwPmLcZnOrxsxCq8UpbNGX3M+b4BOe5+TtJrg3tqa442qJLxrlXeWm
	Odooaj8aE2UGjwY8KmIIidX2E84nE6xjytgrsjlyyEViJJrtiFBYUjbXty+V7w==
From: Philippe Gerum <rpm@xenomai.org>
To: Jan Kiszka <jan.kiszka@siemens.com>
Cc: Richard Weinberger <richard@sigma-star.at>,  "Richard Weinberger (sigma
 star gmbh)" <rw@kernel.org>,  xenomai@lists.linux.dev,
  upstream@sigma-star.at,  upstream+xenomai@sigma-star.at,  Richard
 Weinberger <richard@nod.at>
Subject: Re: [RFC PATCH 0/5] RT throttling
In-Reply-To: <ab307502-acaa-4ef1-b8c4-b52a10b85842@siemens.com> (Jan Kiszka's
	message of "Tue, 1 Dec 2026 16:40:13 +0100")
References: <20261201141207.2876277-1-rw@kernel.org>
	<FbjCFB5SSKylA6hCNmvZPQ@sigma-star.at>
	<f7c9e248-fd02-4e09-be6c-7090987e724d@siemens.com>
	<6diQ66-0S6KsQCaHNeSI5w@sigma-star.at>
	<ab307502-acaa-4ef1-b8c4-b52a10b85842@siemens.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 18:52:46 +0100
Message-ID: <87qzfroe1d.fsf@xenomai.org>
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
X-GND-Cause: dmFkZTFSAujpYhuXIzV794t6QfjKJWhDJf5pcu1b5Glw1MxdQwzDVmiLJer0c+n5H6DQ5UoUn7Y6rLO42Z5YGhq690BJskxINzbH6ao6Kt/a5JMgN5a34l9q6yi2+9t0vB05F9lCf/AH6pn3Up2rjqFRiCNTfZ84N0sVkoSwG8XLLb85OaE7skkpBvODLuNq1Yn39UG1gjbtQhhhoJUUbYaKn81XLM1ypgaGzUtYujInjrBdk8LhPkdZmhjt+fUy23taoUaVEzR/JW2zErBQ3Hg9RNKZ/pR9Y9Y25qOJlngfYW35gihkY9x4Wx8iUm3fChCf6+MSQ1VdP0jUWiWuQ+yG270URFWa1jGBkxf9i2cBMg+r7cA11RBNVjxpeDdFwI/k+Js+mUvP2eWmuD7bb5VxgGm6OFL7V0U5UMs/9DewVrPHKDtYLgEroTsgv8W3OHuJt9+9/Sd2jk4wxNtwz5I66HZk8NRnnE6iiWHtt7h5TWu+fXHCsR4SkpU6XM0uFQ5B7wRtd10iHRafpv97YoCgVpDUKD3Qv+HCAy11WsonCsEtphl+I7LXis14wCdanAkFn8gwauQIOcoTv66sBks0u1FVscdELM5X5BGdbHXVUHOvogNN2a5JxC9oXwrpuUgg4JLYXCzoYRxf7FPRlzm3C4KeEFihtoL4kMAvilCGd+Vhpg
X-GND-State: clean

Jan Kiszka <jan.kiszka@siemens.com> writes:

> On 01.12.26 16:38, Richard Weinberger wrote:
>> On Dienstag, 1. Dezember 2026 16:36 Jan Kiszka wrote:
>>>>> We unfortunately still have to fix the quota scheduler first. Then the
>>>>> test case should operate over all scheduler types.
>>>>
>>>> What is broken about the quota scheduler?
>>>> I have never used it TBH.
>>>
>>> Everything. Still in my backlock to finalize the fix qualification.
>>>
>>> You triggered that finding back then via the SIGSHADOW analysis. ;)
>> 
>> When it's broken all over the place, it has likely no users, so let's drop it?
>> 
>
> It's part of Xenomai 4 as well, probably fixed there, but we need to
> qualify both anyway.
>

No, quota is not correct in x4 yet. I'm on it.

-- 
Philippe.
