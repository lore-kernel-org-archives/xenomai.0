Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638299;
	b=fIPv93UvSJKxUrEPxbOfZO9BO+jKZEAckctvgyPRxk27JenIbv1KhNaRGAY1+S5DiI+C
	 cSIaOym0CnfGSErTVnf20vmB2AizYpccn/Wy8lV8AZKA+bbv10UsNqqlBSz3ZU4IgBTZa
	 gfIOeeaPt4LkkedhxP9Qxvh8jcxuJY5LPiWZjXI5xPQn1LnUYmRhdi5uy3EFWEHeI+rUD
	 HMIlZ6QoLgo68Lkkkij6Y3WIbJwoS5ICYry6KX51ySUofDuaK9fGAdw8Vck274C4mplDA
	 j+m8rW2JDaAVw1gWCqNnbfYV/udYxg8QmHauqqQrN8cIIIXL/U5FWd2mP2uiuhT5wgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fbupk+LmZ5D7eI2lMEDIa+RYUeKGAC25l04LAI9BEno=;
	b=esrMHNXkGt5imOU7n648+Ih/seOGtzUtjp+P/E6Bak3UEpZXtPKKFVLGML8LQvkecTRh
	 l7idGPVT26JPCjdCtLQq64p/8BC4qcgpvRIC7R2jNbwBwvo/cSajDLmJsXbK0i90O4sH+
	 7EgBkEv8xDec5NJyEO0w2fkeNRILXtmOfy0EWx5FaKt2XK/k5PPWf/OXPbnj3aw8+x9hF
	 ymC68VuT+nVwChYqOqWP850xUPJ/Fj0WUzIssFoVmiIP/At0qnYiBU+ZYp6JH8OPOasqW
	 S5pqR8IxQ+L6YlJ22/fPpjQ5CkPNqnei/b0PDUCpw+mlU6EoxUBlut9bkCk7O7Wxw6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=p0QPbAH4;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4A9606A32D
	for <xenomai@lists.linux.dev>; Fri, 18 Dec 2026 23:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=p0QPbAH4
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso2475148a12.2
        for <xenomai@lists.linux.dev>; Fri, 18 Dec 2026 15:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797638298; x=1798243098; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fbupk+LmZ5D7eI2lMEDIa+RYUeKGAC25l04LAI9BEno=;
        b=p0QPbAH4fWb1000/QlnN7TLYK15ZFV1tZLN8CjFTGXo2Ov8RquRclfduWoMpBKsgad
         xylZjqNghR2k7PeuzX6pYaTQyxi3BpzsAbv94rYhe0BC1BwZ9VTdt7ziKElzjTIULghh
         VdPJTfeVofLYf5C91+Q6WPKmp15fJVrsVBESqlYAyGh8nZYN/henSHVCJTtoIpkzymm8
         h/GXo0sjCbx3R8wcOvHaUb7j3bpwoDSFB+/ZomePj9uTKx/8HYcyxIImi2yTfGqt6z8x
         NVkReq+sBivslcXEDVp0ayLJJ96vIcBu/FG7aKbOkLUK3aZDdJ9Y3m6hZ3iMQMWm/dug
         8dCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638298; x=1798243098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fbupk+LmZ5D7eI2lMEDIa+RYUeKGAC25l04LAI9BEno=;
        b=1qGupshyMuMHsCWIUerA8Qi6Qg/GfljZgoaw2OyYO9ZChPkfAcjQYu69y4ev0+UtMe
         vFJujoPfllmay0b8QGQ69FL6cu/flsv34GE3LbUxq0c+wKBbiKlj2kwoMj71xOT7BA1Y
         ObnfoCWwhZ0rFENfJgx72HnxZF0TBYVdziulw214btYdHXglibULAXfGlgGZYvKwOFqu
         G9e0ndtYetyQjK7J3Xdnm+BHAIco/koMSLXIkyPs/UiOUtlUV2NgvmAXRMG5yxqOY9wJ
         1rEY+B5deNTfFF45YCZcdsXecbCJGbm1zcasyWCuhS6pCSXHFb4Fr3wROQnjADR/7IBR
         qGUA==
X-Forwarded-Encrypted: i=1; AL+hErG1fApujhWcacrG+9NCyHdB3WcL1IglmU2/FfQt5U7/yQiye0uvEvF/aPFYey+bOiIaGFgZaTEU@lists.linux.dev
X-Gm-Message-State: AB4q+uHG4gBxNlAQ8ozZnM5CKIpx+T/PddlRqrJfTN2JjQBNo4VxhTzc
	MDYYLA7HIkinCr5osqXZH6wSNdy1Xx7WhYn73VPyuHRu4Ir+jHh7S7ai
X-Gm-Gg: AZFdTZf3x3/eXyVwcGvRWaJZdVI4cF0AU6mycU590FoxgJjBKaYBNtR7Wsdd590BTR+
	lIVebke4hpruCtRXkeAGFLCrrM1QQePNMXbSZiKpN1t7YI/011kfVQCujrddeWcSCrOgIrlrjsl
	SkpYty4e9P1sqh12WHV0vaBaIkThGZxnvXbLUxm8Asyf7LBl2hwuHTREhzs2wL7qhJFuAqxD6vQ
	msD0yJKUoDaGatZnVHKn95OhE07N7wob+36GI+JO8Qqt0/jB6Oiijx0e2Hf42ZXC9vW/6dR5Nvw
	lwjrGQ8lbODtkztSIezEpPumIQnpNzpt2j4ra/t6iek6oM/pwSBXn87UZkp7YnO3XR/hsU4bxUr
	I18gtPTyn/flksm4byrBnPCrwcdq7F2cb1CeA0GagKbVRQgVcxCS9HsE/GSvFi+BCRfcwRmycze
	JutNZZlOo1HfAyamiDl8E712rXZBssempETLVtVEfqTK8R08p8dcZgZRiHt5fjFrIfbPp8oWtlk
	WKHDg6aKtFg/45mkJ7wTptfw0LMXfKxY/ve+jECJIt5drSlzZf5/uIgTmmAT+Q8vvglDoQG7FwY
	oQKvFFXGAMt18iQCmPjJnGy5l1wEjNytu3Ot/q3vCKq8exO4TXkaAzSdmgnOkW43TVsJ8RNZeKP
	XURK568NgU4pnuAbFZQouUHMjhBOVfaQWK00aKQmFPrg0GT2ejxY=
X-Received: by 2002:a05:6402:1e91:b0:6c1:e2ba:70e0 with SMTP id 4fb4d7f45d1cf-6cb3576d43cmr4505595a12.32.1797638297618;
        Fri, 18 Dec 2026 15:58:17 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de. [213.209.99.202])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60b14sm22775a12.10.2026.12.18.15.58.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:58:17 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: Jan Kiszka <jan.kiszka@siemens.com>
Cc: Yegor Yefremov <yegorslists@googlemail.com>,
	xenomai@lists.linux.dev,
	Florian Bezdeka <florian.bezdeka@siemens.com>
Subject: Re: [PATCH v3 0/5] Cobalt build and time64 fixes for uClibc-ng
Date: Sat, 19 Dec 2026 00:58:16 +0100
Message-Id: <20261218235816.2290071-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <f0ff8b21-e6a4-47ee-a46c-c83407f28c71@siemens.com>
References: <20261130094412.1802041-1-yegorslists@googlemail.com> <f0ff8b21-e6a4-47ee-a46c-c83407f28c71@siemens.com>
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jan,

On 18.12.26 14:47, Jan Kiszka wrote:
> Thanks again for this. Lost track: Where are we standing?

Florian reviewed v3 on Dec 3. He wants a single define, XN_USE_TIME64,
that replaces all __USE_TIME_BITS64 users at once, with 3/5 and 4/5
folded into 2/5, and he questioned the select() fallback. The same day
I asked him which meaning XN_USE_TIME64 should have [1]: "time_t is
64-bit" (__USE_TIME_BITS64, which is also set on 64-bit glibc) or
"time64 on a 32-bit target" (what the __TIMESIZE == 32 checks are
for). I haven't heard back yet. Once that's settled I'll send v4.

1/5 (__OPEN_NEEDS_MODE) and 5/5 (ADJ_SETOFFSET) don't depend on that
question and still apply to next, so they could go in now if you like.

[1] https://lore.kernel.org/xenomai/20261203154733.2377095-1-yegorslists@googlemail.com/

Regards,
Yegor

(Status summary drafted with help from Claude.)
