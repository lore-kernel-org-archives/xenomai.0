Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530865;
	b=veFegZxbkkkr5I9aHknUTcJIxscTqffTs7JwdzmDMGW/2yqBVs90NbmauevIJpvy+iY4
	 pi45P+WqaJmc+jlsnjXWOnlRyAqhPZX2oKSCJVQVZkosaDHnqyPAkGWmp5M1xnOMdSbwD
	 rZf/7tXqoteVxbCTWHPUrm8a4hYAJqUfXAfF2wcVncCwopiDZTxY1hsNmOdkn8N0BAZ0h
	 ZJ5VGE958A/JxH8zsY/CorI/1RHr8nbs/MlgxhS7f0OeLM3lJ1L20b+dAZHGIhIGzTA4f
	 h0sxOd9Hon3QxjnPncBKgYntMChJASpg1z6yU7TZoBjAr/wPYze8Ny2nmLqoXTzpioQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530865;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-GND-Sasl:X-GND-State:X-GND-Score:X-GND-Cause;
	bh=XeoEYx/r2+xA5H68fxRpgvnfby1+wxuRLAFcHw3Bjwg=;
	b=5kT0gG+cuwqmO+lt+0/bqLALH/Z0FyRBhHYmO3fYAZtoKXAhwSkXJ20+Eyl4+lY7GOn6
	 q6ZZwzXLZj14C3XiomRSTbKGuv1yDbHWl7RECdLG7OAMs9fDg5fbmdDAt87RvfrUCmLa6
	 GZPwTlKFIfagd8PP/BLE+Gae3S0bsMMh+lnhvPWQqa7VVsh1GKBEprOHr1DdnG/WKbdiD
	 WofQuafa5DS97XAIeziqBw4/8N2JpTRH3JLhFUjNj3V5V/k+fR1Z+nj4C5GDYVFnHam4f
	 7ou3OgkzRI41oO4qQCXG/0mwnfJld7+GufQkJ1Ou7hW4Rcd2JAS0r/ldxGWHhjRrfSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=Q065ejGz;
	arc=none smtp.remote-ip=217.70.183.200
Received: from relay7-d.mail.gandi.net (relay7-d.mail.gandi.net [217.70.183.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B938606A31D
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 18:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B938606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=Q065ejGz
Received: by mail.gandi.net (Postfix) with ESMTPSA id EA2DA3F463;
	Thu, 17 Dec 2026 18:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1797530856;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XeoEYx/r2+xA5H68fxRpgvnfby1+wxuRLAFcHw3Bjwg=;
	b=Q065ejGz/nzYK6DlMXo7NjGLrg11x/oIO7tga7/Z2xoEGOoJGDNrxtjN35xM4ZwYWFukwf
	8InJ/Kineq+eq92WuFsQ32fY11VdF3ofq2hjnKfAIbiy0GflaB8JaUAvYXoigNL4zlkQlq
	+VVzzRFwY++phtPgo9P1Fkv+KpR8kiomvOO+tD/17kKnibKOW3DZqdK3C4vCiczUC8gY/w
	nbLxa5qktqqJBtyJ5Km3LpG+u5AMHgkJg077QwVrO5Wp+w8ceB+S6OeMSDw6gLeGZR+XRM
	xVVL9nTt3ES2DOKqcXz0qI9Cnw/ppxclNd/XB8GmMT/pWkFmc/e5AT2Qd5RMKA==
From: Philippe Gerum <rpm@xenomai.org>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
Cc: xenomai@lists.linux.dev,  upstream+xenomai@sigma-star.at,  Richard
 Weinberger <richard@nod.at>
Subject: Re: [PATCH 3/5] cobalt/sched-sporadic: stop budget accounting on RT
 throttling
In-Reply-To: <20261201141207.2876277-4-rw@kernel.org> (Richard Weinberger's
	message of "Tue, 1 Dec 2026 15:12:05 +0100")
References: <20261201141207.2876277-1-rw@kernel.org>
	<20261201141207.2876277-4-rw@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 19:07:35 +0100
Message-ID: <87jyl7wzko.fsf@xenomai.org>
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
X-GND-Cause: dmFkZTFb+US/e1fG55ICZ9IQLCkRC2lUjCE24HUsXcVr0jK9ou72r5k5+pEBP0B1NwpuA4JezvjsT/hV+7ura7DOSRtc3Oj3nuy6QJY2b3HJWoRYe/ze0PK3oTK8RZntBRJqJ/0iV2zwSV9bHjj418+FyejptpZ38sw/sw04c7TO7/OljUnvlZdK6N7AmpY0Vc3L8htFga7G436K/4bMM/4yHBUlqWQDcfsIxt74+JNLFZikAL3185KGYRNp9UPvBX8d83lMJb/xRlynQGxGDYHt5WAffdhm7zrpL32bWLUI/ytrt0ZDYL4tl72YHLIEQlkqG4lLlxQcSKi8Ljcez5501cv7CSJygYm/1s5RkbmTNw+TIECGCGUqzvElW9dUi/oRqoPynsqmvaypji33EJzUiUC2t1RpPsb4xo5Ew1X7gWdb2JHtXosl8Ym4Wb4Q7qWFCJHO7lED+fACaWY7TKUvtBOJzF7qI5XXbAIAWzHvQKGuonC85rc+4ZgM8sOnq9JO5tDmDEUEVOcQy+MSaPqYfUpN2tg0/79FFqjuFDstacXK/kcY04/9fsTBQCquflwSAXjDprevs3VtT62EZ5r3c/lkBRvAy6rta6YGHW9uF9ks9W0etx52H/WKSyYMThIZHoV7d72RfcJDv2z/FT0b8k0cpEmYZTQyCUbSGjh1Ed9JtQ

"Richard Weinberger (sigma star gmbh)" <rw@kernel.org> writes:

> From: Richard Weinberger <richard@nod.at>
>
> When RT throttling switches a sporadic thread out, sched_pick() is
> bypassed and sporadic_suspend_activity() is not called. The drop
> timer keeps running while the CPU is throttled, charging the thread
> for time it did not run and possibly demoting it to its low priority.
>
> Implement the sched_throttle hook to suspend budget accounting.
>
> Signed-off-by: Richard Weinberger <richard@nod.at>
> ---
>  kernel/cobalt/sched-sporadic.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/kernel/cobalt/sched-sporadic.c b/kernel/cobalt/sched-sporadic.c
> index bec8dcb53..78687bf92 100644
> --- a/kernel/cobalt/sched-sporadic.c
> +++ b/kernel/cobalt/sched-sporadic.c
> @@ -395,6 +395,12 @@ swap:
>  	return next;
>  }
>  
> +static void xnsched_sporadic_throttle(struct xnthread *curr)
> +{
> +	if (curr->pss)
> +		sporadic_suspend_activity(curr);
> +}
> +

This may not do what you want it to do: suspending activity in this
context means planning for a budget refill right before yielding the
CPU. When the replenishment timer goes off, the thread switches back to
normal priority if it was lowered. I'm under the impression that the
generic code which calls the throttling handler would expect the policy
module to actually freeze the target thread in its own way, which it
won't in that case, but pile up runtime credit recharges instead.

-- 
Philippe.
