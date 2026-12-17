Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517118;
	b=mKFz2KUtQLTvlsbxN7bNuqzV31p9F9tzTmdarOxLuV5rPgzrTnYBT99GK+2G54bJe7vR
	 1sgfFN4YtEFJmd/Wsp09go6HbP9XnEWRgGmN3i7Air0atm6BTNRl75T14RDZ3uVGLH3Gn
	 q4yU9vQYlnjk4Lhvm928ZIfk2v9MNVc8/Nj3Gu7JhLdnVXhQu37ZwvBjK8k5/1olVfzw+
	 2YcNVFzAzwEXeAi8ddXiEvmMGMB4EJljgHIXobeF9+yCJg8wv0BVyR2drFICurjUVwClj
	 VIT/SeBLvuPxS7hPG7/IWSzRFcq6vvTuKgKZpxA2+riytGoUg7gZH85G4iT/efmm0Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517118;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=0xSNAVhlVZgZpn3G03WkxTwRUQYEkvKIS7RCAi7JyNQ=;
	b=sg8Vd5ZpMF0G1yuD6K7/QZvtsgzoTklmGR5Kj7anEl9R24Lnsbu3d1zUkHJFM4kqdQ2o
	 zx/EXRUVzHEI3TOz/AcN3n3B1LbJwmu6WhQDeyfd4rGse5zedML4Go0qbLxbhKCx3nzgD
	 HOAT8hY4vRMDv76CNrNXsMJTPo8YuHDY6LcnR+KOC/zl2Dgy9D9yFUD/Jk/LPqkQ+HuYU
	 NlIyc3XoPYlsWHhu2E5/sQPjcnX1poQHHOUQftJen0oJ81tg4/8pSCANlkAF1khdSqlO8
	 GSzr4EM4rJHFbLlVJ8ILJiXU9ShaulfFsaVoSOnBv2rygGsmPNRQAqL6WvwIt+ksN1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=SEZqBNzA;
	arc=none smtp.remote-ip=217.70.183.201
Received: from relay8-d.mail.gandi.net (relay8-d.mail.gandi.net [217.70.183.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D394606A31D
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 14:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D394606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=SEZqBNzA
Received: by mail.gandi.net (Postfix) with ESMTPSA id 0ECCC3ECE4;
	Thu, 17 Dec 2026 14:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1797517109;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0xSNAVhlVZgZpn3G03WkxTwRUQYEkvKIS7RCAi7JyNQ=;
	b=SEZqBNzA4vmCFec4TTXbjvisX3G9g7GqNnkxH1UPezPIlTKrEVvysrRSEt9iaXKumGkQax
	rWMq7etX9E8zPFd16Z8N1eQ/F8Fxv1K9AzuhFGp3RHGl8HFEYcsaRTIta6yytgosIhMWoy
	x+fFe3i5HDCXYVK8IOEHWssMYxeDH9f2i6cqMP563fzvMaj5HTlBHARqfi9+p2ZFvT86Ew
	2CPbdj99GEf5Np76p2wqc8nGTL4SdmuBdTuvx6B3EMKZHL4qCe4ACGDCiH1zI8m7SDOjxV
	CfqNuW7VqUDl0gEoaQVXt76pgJiNU4enVXsK70aFd4PWwW97qeAsIXjUy0RIwg==
From: Philippe Gerum <rpm@xenomai.org>
To: Richard Weinberger <richard@sigma-star.at>
Cc: Jan Kiszka <jan.kiszka@siemens.com>,  "Richard Weinberger (sigma star
 gmbh)" <rw@kernel.org>,  xenomai@lists.linux.dev,  upstream@sigma-star.at,
  upstream+xenomai@sigma-star.at,  Richard Weinberger <richard@nod.at>
Subject: Re: [RFC PATCH 0/5] RT throttling
In-Reply-To: <NFwj8YvVRvGAqF88qhPkMg@sigma-star.at> (Richard Weinberger's
	message of "Mon, 14 Dec 2026 11:07:14 +0100")
References: <20261201141207.2876277-1-rw@kernel.org>
	<87qzfroe1d.fsf@xenomai.org> <87ik13o924.fsf@xenomai.org>
	<NFwj8YvVRvGAqF88qhPkMg@sigma-star.at>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 15:18:27 +0100
Message-ID: <87h5gcyor0.fsf@xenomai.org>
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
X-GND-Cause: dmFkZTFQriIHZ2eqH2RgyDogr8/crI0ejXWoeNaVyAqKwtp9rjNpzp7c4xarn15F9TKRXI9eQjDT1CKbbTNAAEK6tarboJ9i4wXC66T7zkG+0U2ka5HmWWHR40NWI7wtb4txsFc04UXUZ2jrF3gqmAA1a0UvlXqsdmAKaVwBituklpzEfB8sEAXGUPB3i2eaPbj/MZxlR+foTop9oBoN3AeQqzCjJTZnvFbOhgDmPYoIg/uWzaJ6CLe2ZDLzFjQM9BS+bf7JzJO2wMgEn8sQ4ysRuC7DWO2qZVd4HhZG66nmjRhXz+dl0N0zGTvpjVqGK+ab7wrVkLBRLe36ppvPpZkfdILxiqAOrEh+kpG0gJLW4RQkhAaxwdQWlyI/ITR9TQlkKYKwdzvV0T9wYfY9yu4MpT7ITwzCYIdRd9JjoSqh3ovt40IX7aX+79qMH0u6+bGM+RVlxNjycS7ueFQ5DJmh9zZpdA6lDkawjkuPdKwxdboJSBFszZJHX0Rgbq+xc/5vPv/sEee3SlzYxWM5jXqRYJ7OMsMsVd290Tg8rgpyB/E2Cyh2dkaw77AVhb2OHaNSEGJzS3CAxMO3UeHXJh7A+b66rZ3NZBtF7przuzkaikAVddQJESYjr1vCN+oLUxISGkRW0l84hMBpdalBTMwJyBCMyjwsbCyYp7LVsnsmg4HRYA
X-GND-State: clean

Richard Weinberger <richard@sigma-star.at> writes:

> On Dienstag, 8. Dezember 2026 20:40 Philippe Gerum wrote:
>> Philippe Gerum <rpm@xenomai.org> writes:
>> 
>> > Jan Kiszka <jan.kiszka@siemens.com> writes:
>> >
>> >> On 01.12.26 16:38, Richard Weinberger wrote:
>> >>> On Dienstag, 1. Dezember 2026 16:36 Jan Kiszka wrote:
>> >>>>>> We unfortunately still have to fix the quota scheduler first. Then the
>> >>>>>> test case should operate over all scheduler types.
>> >>>>>
>> >>>>> What is broken about the quota scheduler?
>> >>>>> I have never used it TBH.
>> >>>>
>> >>>> Everything. Still in my backlock to finalize the fix qualification.
>> >>>>
>> >>>> You triggered that finding back then via the SIGSHADOW analysis. ;)
>> >>> 
>> >>> When it's broken all over the place, it has likely no users, so let's drop it?
>> >>> 
>> >>
>> >> It's part of Xenomai 4 as well, probably fixed there, but we need to
>> >> qualify both anyway.
>> >>
>> >
>> > No, quota is not correct in x4 yet. I'm on it.
>> 
>> Specifically, there is a truckload of conditions created by PI handling
>> which happily break the logic in several places, and all schedulers but
>> FIFO may be affected. SCHED_QUOTA is, definitely. These issues predate
>> the latest rewrite in many cases, although the new sched_switch()
>> handler adds more to the bill.
>> 
>> I'm fixing them piecemeal, so that backporting each separate commit to
>> x3 should be a tractable task.
>
> So, how shall I proceed?
> Reimplementing the watchdog feature on-top of the throttle makes a lot of sense to me.
> I'd start with this.
> In the meanwhile you could work on SCHED_QUOTA. I don't see SCHED_QUOTA as
> a hard blocker for this feature.
>

Stating the obvious here: since an rt application is deemed to deliver
correct results only if its schedule plan and timing requirements are
met, throttling its components would make it basically useless. From
that perspective, what does a global throttling mechanism would buy us,
compared to neuter the offending thread(s) like the watchdog mechanism
does today? The application behavior is neither less correct nor
incorrect in the latter case, and the system should be preserved from a
total lockup the same way.

The issue with the current watchdog implementation is its coarseness,
the "observe for N secs then demote" approach is obviously crude and
could be refined with a more fine-grained policy.  But that would not
require to insert a whole sub-scheduling mechanism inside the scheduler
core, with the regression risk which comes with it for scheduling
policies when throttling kicks in, then later on when they should resume
in normal operation mode.

IOW, could you explain why the specific use case you mentioned - which
you could easily solve with SCHED_QUOTA once properly fixed - is worth a
fairly invasive change? Wouldn't fixing SCHED_QUOTA be a better
approach, possibly refining the watchdog policy next?

-- 
Philippe.
