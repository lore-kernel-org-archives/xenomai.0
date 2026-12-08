Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726725;
	b=yQgrr8DXnRR7uQ7eI/L2fXxliX4iRjPxwroGmvVDwT8HSShPFlWXJ8vOzj86Q61pBwqi
	 wfB3C6UNjnD0051OIAJY6L023R1q5yOwutSFFsBc0rLC1X49kHo9FVGq3U0qnh/AgEYUP
	 DTrhkpk+UkRQUXgCeoa4xadO7xzE5Zjwq0tuh5It4hIhYJIia5IIUq98QMYni1mVm8oSX
	 pc2npO+x8BGHqr/JChxiohU5WLphCbiwPwjDkhmogLFD+Bnkait9u/HEhlidHjTfDILAz
	 mtO5urAu0LGEyBvOrOY8nKxGHmBVd5oXU56/89bV2zW3YDUJ4yKb+PXdJ/hA7oqiJsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726725;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=WqzHAL0KcYnHYl3NKt9mLHuVFFeROlzYaKORUpbhl0c=;
	b=BOjo7aXRE+B1N1lhiVQIOwVBqY6s9yUW/KlYjpqURWeD9roWPqcRE+FMJgwvoeaxdlw4
	 p8OF0oR/43gcGOqkZxhs2k6x0L1VmKfgjTCGcsVkGK3umgqDyrwK00/mBaN1diuAjvAWE
	 dB+SEgQ//CEcLZ/Kn4eYp3XFpnu4jAvH8zNMJHcm+lRrnmMTOw/iSJIeeT23bgASuvtP3
	 LiJKn9MG9CYk2pxBY1q3SshOXRvKcFm1OXaWZd6nD4aGNmrPQUdEPiVTQ9gTTvPn3iuy8
	 JpjIoSMan37K4g9F40YBoIrn4d+QLdW0xxls8LpXbXdjmT8P+3LIpcwRMnknsHdfdBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=EUHw9Nvi;
	arc=none smtp.remote-ip=217.70.183.193
Received: from relay1-d.mail.gandi.net (relay1-d.mail.gandi.net [217.70.183.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26D4606A330
	for <xenomai@lists.linux.dev>; Tue,  8 Dec 2026 10:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26D4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=EUHw9Nvi
Received: by mail.gandi.net (Postfix) with ESMTPSA id 4AE783EBEF;
	Tue,  8 Dec 2026 10:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1796726716;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WqzHAL0KcYnHYl3NKt9mLHuVFFeROlzYaKORUpbhl0c=;
	b=EUHw9Nvi/qw3f3G25RJ+n8CMQ10xBlr3CdkkBboJ156geo12TRligcEnAGnWOZ/TXfJLeU
	4Lp4+NBG0WBPP9LwqMYz7Cz+5OvnOUSZo3ygwiAHlHu8SNf90a2IQQyR4TpaNtafYR12zs
	wQ6IGvF6+4J24H9gDGG48DIL8b/Y/RVx7dHvydq1+26YwwYtsUXtEUYOy80bsmSl8b6dWv
	bpgUlezpgg/NoDtAQPq+xK1YuezYztNVFoUhIS1nWxUysdVDqPwXo7faqd9mQTkpOyvwm3
	ubRToKxZ0Upcbf+std+pISjcP4aSltAHCFKYKxTbGJjt3g23ei+SVWOUO2I7Dw==
From: Philippe Gerum <rpm@xenomai.org>
To: Jan Kiszka <jan.kiszka@siemens.com>
Cc: Xenomai <xenomai@lists.linux.dev>
Subject: Re: [dovetail 6.18..7.3][PATCH] sched: irq_pipeline: make migration
 check oob-aware
In-Reply-To: <59fdd057-e4b2-481f-a4ae-8ea3eb93e475@siemens.com> (Jan Kiszka's
	message of "Sun, 6 Dec 2026 12:46:51 +0100")
References: <59fdd057-e4b2-481f-a4ae-8ea3eb93e475@siemens.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 11:45:13 +0100
Message-ID: <874icooxty.fsf@xenomai.org>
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
X-GND-Cause: dmFkZTEI9/PFv4m9xuHsA11vunIDTHkOC5qK4FUjRPfYhbufboy/nQ7nEPbwZgcPipOg8KaduY8GFf3ekT6JVVEhfS2zd2kmODftrtKSDgiJVUe3u+CaaKX2ePB5+2c3fsl2DM7SusHmtD9355zNwkULQb803FrMFvUd1c31cxywKKFMrXJjhPn6FptWQdUn1dRxTGo5C/rXHokCsefM0Vc6ZWxnKr2cNKqGgW7pb2TH82i2zgsVgNqrQyKCvhW12MAvmzcjNMVXQiQ0GxvH44uukQ/xFYjqotXV2ehVYCmZOO0IrOmnYd0MjK8Y5p8ZujbZs1ee5wJaOVt7piehev7BSrSNP785k7HAGJO0zXzbwOzwWjTxW2Y9eKSa41oh//GhVxr60FGpVwiJI1JbFBTZhPIGAChYvQtOEnARgJuJCGv06vMm/5n0r7+pRC1M5vvQ2yQ740hEkpzLF8wANRuHdgiBUt87Ujcf7I3l4Pt1vZmCWOavH+if6/+ZrScK4jmg0zuy+rtKwhZHPkIQaB910PBN3MnQz3x6dLY5pt81wxjUhk9heQMDw+iCu3MDTDD472BIZtnKZB/rAv7mpI8u3aXKJzuEtx9eE5g1da/k0Zh5f2NNe3jp8EOCZvamKvH7lCLuoR4iNVtqJhV5+RNzAuNKsUZItwjFOaqLmc0C6zuFcA
X-GND-State: clean

Jan Kiszka <jan.kiszka@siemens.com> writes:

> From: Philippe Gerum <philippe.gerum@exail.com>
>
> Signed-off-by: Philippe Gerum <philippe.gerum@exail.com>
> ---
>
> The LLM says: "__cant_migrate() lost its oob check in the v6.17 port". 
> Let's restore it.
>
>  kernel/sched/core.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 919cb0e775143..74c457a3e3c18 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -9381,6 +9381,9 @@ void __cant_migrate(const char *file, int line)
>  {
>  	static unsigned long prev_jiffy;
>  
> +	if (irqs_pipelined() && (running_oob() || hard_irqs_disabled()))
> +		return;
> +
>  	if (irqs_disabled())
>  		return;

Applied to {dovetail, evl}-7.x. Thanks.

-- 
Philippe.
