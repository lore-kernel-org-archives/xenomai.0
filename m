Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139533;
	b=v05IF2S3Ba5t6Vena90r+m0wV4rCnRHyNdHo5xSCP2ik61gi2ghEDNrxk8xfVWjoxnrI
	 NxTis9DANaJo0pPTDPmDk9ionPirC6T/2huJK75HDA3iFvQLGncDPaRuZxEfPEoD20vNJ
	 rPMJ+hNQZLQQAKSFfWhZkZOHcw8FG80Vi8ncmmur9RD+Iz+N5qucRGPgVpbaYJP7B9LdS
	 alNgQ1vV5RhNU/SH05G9XXduv1WUN/L10VQTZ+z8eK0sCaq/1mQaVAZzWAlmphnnykYeu
	 Hea6hs45Jw2wCm6Juq7tfQO2L75hWOtJoF69CrAv/jAwHPHCAtmpULxsFWn6SbQCWDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=feXdh5BG/j0Y016PsfVxfajEITBdGZSXlDNhNLYl4as=;
	b=nXGM29LNTcTNhLB/8iCxS6HHxDRWbdst8mUyNmG4FzrJfz38NhQxmh8dath66ztqWYOk
	 DevlVMxZbDtNXOFLoNT2JSxN/sW9PjdsGrTS5nrikK793UHBQfiXifjVI4sQH5Suu/NOE
	 shTq6WSHsvTlrJPvXH9GY1/k2YKApXbwjNXZFzsOXFYvQBgdfbC7CyEPmJtq15hK9Y3Ly
	 xrm4QPrRDxgjF0K5b+9AjVrAhZN0/w7cX7ZUU3eGgrCVY0a0X8VO9ujZ+eO7dAU7pekV3
	 pSjUwRxcJ2qAiFugeO8NRLAKKPiCibu+Fq3z5lhi2Z/TkQYLR4GVM0gnmxyASmCW0+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=Z93bEuHs;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463C6606A31A
	for <xenomai@lists.linux.dev>; Tue,  1 Dec 2026 15:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 463C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=Z93bEuHs
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so109500155e9.1
        for <xenomai@lists.linux.dev>; Tue, 01 Dec 2026 07:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796139532; x=1796744332; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=feXdh5BG/j0Y016PsfVxfajEITBdGZSXlDNhNLYl4as=;
        b=Z93bEuHsCOKR0mZ888PCk1DFcWveuzaexSYhfZgEYSal6xLFfDjLChGgNI4SsVRsgA
         0RdHTC65hPz5EoFcObaR1mwwiAfIUsht/JpcNccA0Aw1PzQJ03Cu6UaijGxHN83HJNPw
         Zlx/Nudjer/AHV6iiJN+vFNOaxFwGwf5c1YqQptho6v0U4wH+okl1GI8rejPtrtYoair
         vtoaWzGLnWFZyu1QAIIa0zUy+P5O4YGBhC5SGr7rkx47MsV0vP+tjAxSEOfVAxkJ6Iy6
         hO/nUYE6cXllQohUldPDJ+97cfpkYuhbj5TK7T5nCe1AcN61UPkYnRxsuwGk8sQo17CY
         fvTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139532; x=1796744332;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=feXdh5BG/j0Y016PsfVxfajEITBdGZSXlDNhNLYl4as=;
        b=wwU32tlcBun0Hn7X2XmDxDwqhN4WRwqG07yXRbifuf8W1hTrKZgM4jRsnfIqR381g1
         sw4VwB5o7dcWUU0UmGeN7xmKUsinZ82A1w3+B/6dq0Al9BJBQj0I9gKEOQMoAfvMTbpG
         9z2XC8+SDzm+0LFkcSVxjtZomdwP7fPOI/JgPrsarIt6TEjv0nxF3Y6deLSrLCFffUxB
         7wPjyD18PTJKCoPZZKCfRp3lA9yNvFbaMfxoxRI5EnwziOE9RTJfvrEOynKf9Vh6bczk
         /NyjpXwPZo88YJqvodCKggBuDKSmGd75sWXNZ4DXC1O14XEaM9ms/yK+fOh+hUWmlB5G
         qJQg==
X-Forwarded-Encrypted: i=1; AL+hErFlf8S1oI93Rj3AxzfohkJocqPQXeGmK75rqCcQCe0Il4oVSN1qVODIoTQnNfvOYFrmVC1R/rdh@lists.linux.dev
X-Gm-Message-State: APuU4Z9OJejc2j76kfNWZP7EEXx/wpS79TqidkcrkLPKTtlFpcSUQzOB
	GryFQzYLpOKmuLqjLouZ5LmGClhr5ZTqpBaouS5NrpTTwuroysU67AHY6y3hDVdJT64=
X-Gm-Gg: AZFdTZf9OFGMNG+KpDEXaor4oPfh4an1tq2hTGz9sSFb8vA9Por6Kpg8J1lEQW0pn6i
	1yx62AenC11ksGGskaMiYtZ+UcRSCVsuy1fCz4qvqpwTzB2172ZUQwcZYLnQJ6SuI452vW+RNF4
	wTcUKDa/DYS1wW5iAdXSRPv9Atkr62ftVeOTVwFD65+Pcd1H5DdrN77wIz/9QLzKMz+Hj4PO2Hj
	R9tNCSCYaQafO71rPc7daKM3Gi5fNacdpLg5m2G+s5QtI4ah7itDomrIVFEL0rdvLUXC6k/fbfd
	5K3/pvqwuRYeS+Xy0pO+7xdH9lqBwiy3Y/BUEveZEXJAAD3Fj78NCJEknP4w3tJWHJrRirwzC5i
	z8wEVS0GejGx3cm997QAuypmoKDHWwkLCys1q88dBi2/hyHsP44BnujvnJtzPZAuaFhIR8TAFg7
	nGnVS0IP/GWikOm3zUImjR8j6DSdHubul0KicLT9mDbLSzkxyFTiYT/l7uX5bpx115fVOfCZfPg
	mN5eN+MGnYn94GN96CLNPRxIym9Fdjlvz2GMiu77Mk7d61YK7rH8tsbsFV7xZ15zj5A8e1n4RQT
	h6hVk1//2R0c
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr695424475e9.26.1796139531396;
        Tue, 01 Dec 2026 07:38:51 -0800 (PST)
Received: from somecomputer ([128.204.144.132])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm73637638f8f.58.2026.12.01.07.38.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:38:51 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 xenomai@lists.linux.dev, upstream@sigma-star.at,
 Jan Kiszka <jan.kiszka@siemens.com>
Cc: upstream+xenomai@sigma-star.at, Richard Weinberger <richard@nod.at>
Subject: Re: [RFC PATCH 0/5] RT throttling
Date: Tue, 01 Dec 2026 16:38:49 +0100
Message-ID: <6diQ66-0S6KsQCaHNeSI5w@sigma-star.at>
In-Reply-To: <f7c9e248-fd02-4e09-be6c-7090987e724d@siemens.com>
References:
 <20261201141207.2876277-1-rw@kernel.org>
 <FbjCFB5SSKylA6hCNmvZPQ@sigma-star.at>
 <f7c9e248-fd02-4e09-be6c-7090987e724d@siemens.com>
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

On Dienstag, 1. Dezember 2026 16:36 Jan Kiszka wrote:
> >> We unfortunately still have to fix the quota scheduler first. Then the
> >> test case should operate over all scheduler types.
> >=20
> > What is broken about the quota scheduler?
> > I have never used it TBH.
>=20
> Everything. Still in my backlock to finalize the fix qualification.
>=20
> You triggered that finding back then via the SIGSHADOW analysis. ;)

When it's broken all over the place, it has likely no users, so let's drop =
it?

Thanks,
/richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


