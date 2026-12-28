Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798442300;
	b=GCzCm9vYZy31TTsmpVHRkGmhx3sG6xDVTs7Szd+n2174nH9ff8lHkntIC64Rch1TTqrE
	 //RrOzxD5cnmcUXFo8EHcWEhHuPvwA5TQm/1rqujWjXbFOe6s1zsMb+1GixXwtAtJY+07
	 lhsqQcr5cFK36BxQQ/QzusfqbRmKVKtSrmCv7OSM73P/JkxInz7ckWZl/R+xE6OpGJcGy
	 sdwUTHb27/kkGSichxr1UH+OI65Ja8C4X8N+1YnKX5AOWHb8BbKjvaFOGypuXZLV3nQJI
	 PRA7dccYrHKJf6VXdN43Kv0vO4IA0LWP9ZQXVzGRWEZTw4udPRY3bCugZCQE4qwZCuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=jl16N2MhEJ49GmVaGpyvUr7Nkudio/9bkuBVxnrp+Tw=;
	b=KSAzpoRcUMXlCrx28v1qw0I8dt8W2Rq6nx4aBs22txvxAvtCUsbTq0q8TTHpkTT0b/hj
	 9J54Z/Fip006QXTGE3OVf9+qH0ye8JI4eXpWFvoh6I1ZFIl7XT5OnPqpdu2Vory4hU1ZR
	 SzZFzSNKp+1FsDXsWgEtrWd3dXw/IQ4gJzDmqHSkdigKC8J2w+TKsUuV2bMikuBD5WRQD
	 7EC8uzm2R93hpTwJUD4N/WNTWNOU/JlzLwwSIisCR881Eq8NHfYXkbtU0L7sJ2JQH109m
	 D4eNwBNuIQLiiJz0alxKsp8HWYt6r2dGMaEckM26FS1MsLdvYCudbAMhXS7RLWjguFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lmi3d.com;
	spf=pass smtp.mailfrom=lmitechnologies.com;
	dkim=pass header.d=lmi3d.com header.i=@lmi3d.com header.a=rsa-sha256 header.s=google header.b=PQcrdOll;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6EE606A31F
	for <xenomai@lists.linux.dev>; Mon, 28 Dec 2026 07:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lmi3d.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lmitechnologies.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lmi3d.com header.i=@lmi3d.com header.a=rsa-sha256 header.s=google header.b=PQcrdOll
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f715bcb8fcso29902915ad.0
        for <xenomai@lists.linux.dev>; Sun, 27 Dec 2026 23:18:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798442299; cv=none;
        d=google.com; s=arc-20260327;
        b=LGy+TI8BgIj5W5M9o9dfBlZsnQYLwe2xiAhXxxIjlxnCyjrHwnwDFCmivOogSb2f53
         1nO/ee7E1xHIV1lMhiKoTdH9SAkUYpdtcoUM1tT7kAqbdpC3950+kLy1C92SR+b07YzL
         20MLr6mwRe36wj/6dMz6QRHDpVF/vLY8vaDyVYaIbMzdje8U3TIRGt/Kh+uOK42OtHbK
         oI++MWwhTIBdHhaA3pTjL4ZM58+IowIGh0Di3oc7jpB4fP/thscIASbjzOruuRYpjqzU
         3LCf+s40PhiE//Y0hwVmJKSA6J32veFrmg6f8ooBGTRQAiUbJSbLCZFdRsJygQMSoreS
         tV7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=jl16N2MhEJ49GmVaGpyvUr7Nkudio/9bkuBVxnrp+Tw=;
        fh=ly6+C9wtFrQnqaJOjc9FvWDeDlEeEke4W7V4WMwy4EQ=;
        b=ZwbJFzAeaRTD4I2eqnT/87g5mi2KkWC2Ws+hms7u9mdg0mRkgiwgzGG/Nqt+3olBGN
         aZjn3K+nB3CnNDTqL2WZj2pDJJ7NDXvawVeGV3W7krhIhNWnkCdbj1pfdLGbcuuPPtc6
         chMCV7l0mkNWEnJ2nafJTsgiSBZiQDcXOcrBA969V8wdHgmZ4JdTiMIud5an5KwsiYHH
         YwRXrmHn6HlwmfXynRWpIs77pUENvu6u3WM9h2gmsr4WcC3RGFWlWjNUzrfRv+SqamyO
         UcuHujC2HDbM63ZNlNezIMQf6szFdRKi/xOoCvosNF+K92vIsd/o9ksHF9BR4yEBB3Hz
         p6+w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lmi3d.com; s=google; t=1798442299; x=1799047099; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jl16N2MhEJ49GmVaGpyvUr7Nkudio/9bkuBVxnrp+Tw=;
        b=PQcrdOllQu0j1jaO5bUDipSHcCz6WxJG5UBwWltHQjw+K8Kp+dzYFekPbooGXpy4o6
         LieB7qGmTfqdEir3KbCsi/hsjW+Ues/kv5LqmV/Be7DIJ1ehTgVs1/bY8RMs+CPC7o4+
         gnGi6ywEn5wcGigqpX1549MEWeHNQK2fVDVvg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442299; x=1799047099;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jl16N2MhEJ49GmVaGpyvUr7Nkudio/9bkuBVxnrp+Tw=;
        b=p+/vIxod9jKrJs58QitvXM1zI94lmOgcDnFwxaJcGKFuWFwh26N1XkfMezc/5PGvwZ
         Qy75TJVSpfAZPk5SHqwbdFXIDt2ZQRvwhQ3l3ZJpBo0XvQuN4a19bDAppF3dKDu3/TWf
         Mlmi0RYCi6cUo6ig6L/gbpvRh5d7/Aak2C0/KjqoyTo6INoGGSD7Tj/D2joNfUUQ7qC/
         PAqlYV+TjoGr1/u7hEqRSnNvvXXglqbLTuLuxdVUjXe4wkBsWUzE4UToaqhy9mkhJE+4
         S3aeQIQqteWBCHBUwuorB0R8vuw2HTHvKgsSA3pmAjVpW7fO/soUlIoNap3Acpm6veYA
         Z12Q==
X-Gm-Message-State: AB4q+uEVb0EpmGAVt76G0xwJELsBmtn6fxQlv6o2rkOcqxw6hEij7Ryd
	q/7CkSXPgYGUpZpeSR+h9clG1xYzsMXkGkIMSbrlXd1wu7mjRBLYCqvhWGN4fwJnQ7wbPvGTVqc
	SqhUIuo/rmSmkSPbKVPUiTwR3f8AkBwyD0GjXaIjmbSsd4WOJYjvVxRFGc8tXFEVcV92P+3Gkpz
	nU/wqj481IKp8GxzHMMmJ87R3FtPjJndAJ8lQshyp24YSL8zfvCngWkKA1EqUwzSOCIlqHHvk62
	0QyaFv8UpEpYJXdx4MmVLMLKX2F+bfYNf892uE/T0ZppuYiVA==
X-Gm-Gg: AZFdTZeIyyZFVbyCbDhRuGfIokOw5fqXQ5KcKB8EyaYh/oWimf8g1lac5WDEnfe361a
	6kgdRJSNN1jwJsqUxNP6c+WuxUW9e6u4/hXZ8gYwnpgxvymIW6GhGCPanDgjeVPwDPYTsrpraFc
	PHsZMJyavj8u1LkQrzK0mmXvQbP7ZaGanDWZ160+octpB0xHGow59bdqbcrSWXuYjpXs2KQ1hxN
	7MmTHiJEJJIsA97AEfL7ffOaoF8UDOgxaz1Kk2OJsQds4t6PR13kbxZFq0mv1KSFfZLIvAwxv5c
	BBwd9ho29cbQfYBf7zOknrv1ydiSLXZC/wFtuQAJ4M5Fhwbdwq1IaSFx8SjIbK88WjbeXALD61n
	XfJp7uMdnf5SjB00hoRkok7W+yl3NmW9eBjBe0W8xO37yJJPcKREvw1IBbGnlpZX6ceI6aWMoP/
	XqYPbnWxpqfYVyo8dMffdgI41JubtrChrh7tZk8H3jErTGvhs09mEDrMPP9W7VeP5jMc0WGZDu6
	6lF82P/kPRZ/78Xp5Gwa7u7M++RLOBHIh189LCZRI4QsXD5B12/hLg=
X-Received: by 2002:a17:903:3783:b0:2f7:77e7:aae3 with SMTP id
 d9443c01a7336-2f777e7ab1bmr219206775ad.51.1798442298833; Sun, 27 Dec 2026
 23:18:18 -0800 (PST)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAKndYJH_7sxwDj9ohgGmrZwx12=imUUP+7j7GWxmOe+z65k86w@mail.gmail.com>
In-Reply-To: <CAKndYJH_7sxwDj9ohgGmrZwx12=imUUP+7j7GWxmOe+z65k86w@mail.gmail.com>
From: Gerte Hoogewerf <ghoogewerf@lmi3d.com>
Date: Mon, 28 Dec 2026 08:18:05 +0100
X-Gm-Features: Aa3M54qR9XYoLWf7-ugQfzog9qiSDfBCyePTqLdoyeOc0rpozgen1DDVUzJ7ZUs
Message-ID: <CAKndYJG+CmF71RLK6YggLEcpZufQo5WXiT+31qTMmGXMvO-GsA@mail.gmail.com>
Subject: Re: vDSO: two bugs keep user-MMIO clocksources unused (ARM32, CS_RAW)
To: Xenomai <xenomai@lists.linux.dev>, Jan Kiszka <jan.kiszka@siemens.com>, 
	Philippe Gerum <rpm@xenomai.org>
Content-Type: multipart/mixed; boundary="0000000000005f2dfc0663ac7ae8"

--0000000000005f2dfc0663ac7ae8
Content-Type: text/plain; charset="UTF-8"

Hey Xenomai team,

Perhaps this slipped through the cracks.

The changeset is small and benefits us and potentially other users.
I've now attached it as two proper patches (git format-patch, with
commit messages) against v7.3-dovetail-rebase
(5039167fb6ca). Both bugs are still present there.

Any thoughts, or do you need additional information from me?

Thanks,
Gerte

-- 


This
email and any attachment(s) it may contain is confidential and is 
intended
solely for the use of the individual(s) to whom it is addressed. 
If you are not
the intended recipient of this email, you must not take 
action based on the
contents, nor distribute, nor expose any part of the 
content(s) to entities or
person(s) beyond the original distribution list. 
Please contact the sender and
delete the email if you have received it in 
error. Thank you.

--0000000000005f2dfc0663ac7ae8
Content-Type: application/octet-stream; 
	name="0002-lib-vdso-dovetail-fix-CS_RAW-clocksource-tracking-wi.patch"
Content-Disposition: attachment; 
	filename="0002-lib-vdso-dovetail-fix-CS_RAW-clocksource-tracking-wi.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_my6y189g1>
X-Attachment-Id: f_my6y189g1

RnJvbSAyNjJjZDJlZGEyMjZlMTEzODcxYTViYTUzNjAyZjA4YTY1OGY4NWM5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBHZXJ0ZSBIb29nZXdlcmYgPGdob29nZXdlcmZAbG1pM2QuY29t
PgpEYXRlOiBNb24sIDcgRGVjIDIwMjYgMTM6NDc6MTkgKzAxMDAKU3ViamVjdDogW1BBVENIIGRv
dmV0YWlsIDIvMl0gbGliL3Zkc286IGRvdmV0YWlsOiBmaXggQ1NfUkFXIGNsb2Nrc291cmNlCiB0
cmFja2luZyB3aXRoIGdlbmVyaWMgc3RvcmFnZQoKV2l0aCB0aGUgZ2VuZXJpYyB2RFNPIHN0b3Jh
Z2UsIHZkc29fa190aW1lX2RhdGEgcG9pbnRzIHRvIGEgc2luZ2xlCnN0cnVjdCB2ZHNvX3RpbWVf
ZGF0YSB3aG9zZSBjbG9ja19kYXRhW10gYXJyYXkgaG9sZHMgdGhlIHBlci1iYXNlIGRhdGEuCkJl
Zm9yZSwgaXQgcG9pbnRlZCB0byBhbiBhcnJheSBvZiBwZXItYmFzZSBzdHJ1Y3RzLiB1cGRhdGVf
dnN5c2NhbGwoKQpzdGlsbCBpbmRleGVzIHRoZSBiYXNlIHBvaW50ZXIgYXMgaWYgaXQgd2VyZSB0
aGF0IGFycmF5OgoKCXVwZGF0ZV9nZW5lcmljX21taW8oJnZkYXRhW0NTX0hSRVNfQ09BUlNFXSwg
dGstPnRrcl9tb25vLmNsb2NrKTsKCXVwZGF0ZV9nZW5lcmljX21taW8oJnZkYXRhW0NTX1JBV10s
IHRrLT50a3JfcmF3LmNsb2NrKTsKClRoZSBDU19IUkVTX0NPQVJTRSBjYWxsIHdvcmtzIG9ubHkg
YmVjYXVzZSBpbmRleCAwIGlzIHRoZSBzdHJ1Y3QgaXRzZWxmLgpUaGUgQ1NfUkFXIGNhbGwgcG9p
bnRzIG9uZSB3aG9sZSBzdHJ1Y3QgdmRzb190aW1lX2RhdGEgcGFzdCB0aGUgcmVhbApkYXRhLiBJ
dHMgY3NfdHlwZV9zZXEgYW5kIGNzX21tZGV2IHVwZGF0ZXMgbGFuZCBpbiB1bnVzZWQgc3BhY2Ug
b2YgdGhlCnZEU08gZGF0YSBwYWdlIGluc3RlYWQgb2YgY2xvY2tfZGF0YVtDU19SQVddLiBUaGF0
IHNwYWNlIGlzIHBhc3QgdGhlCnRpbWUgZGF0YSBidXQgaW5zaWRlIHRoZSBzYW1lIHBhZ2UsIHNv
IG5vdGhpbmcgZWxzZSBpcyBvdmVyd3JpdHRlbi4KSG93ZXZlciwgdGhlIHZEU08gbmV2ZXIgc2Vl
cyBhIHVzZXItTU1JTyBjbG9ja3NvdXJjZSBmb3IgdGhlIENTX1JBVwpiYXNlLCBzbyBDTE9DS19N
T05PVE9OSUNfUkFXIGFsd2F5cyBmYWxscyBiYWNrIHRvIHRoZSBzeXNjYWxsLgoKTWFrZSB1cGRh
dGVfZ2VuZXJpY19tbWlvKCkgdGFrZSB0aGUgcGVyLWJhc2Ugc3RydWN0IHZkc29fY2xvY2ssIGFu
ZCBwYXNzCiZ2Y1tDU19IUkVTX0NPQVJTRV0gYW5kICZ2Y1tDU19SQVddLgoKTWVhc3VyZWQgb24g
WnlucS03MDAwIChDb3J0ZXgtQTksIEFSTSBnbG9iYWwgdGltZXIgYXMgdXNlci1NTUlPCmNsb2Nr
c291cmNlKSwgY2xvY2tfZ2V0dGltZSgpIHRocm91Z2ggZ2xpYmMsIDFNIGNhbGxzOgoKICAgICAg
ICAgICAgICAgICAgICAgICAgYmVmb3JlICAgICBhZnRlcgogIENMT0NLX01PTk9UT05JQyAgICAg
ICAyMDYgbnMgICAgIDIwMCBucwogIENMT0NLX01PTk9UT05JQ19SQVcgICA1MTcgbnMgICAgIDIw
MiBucyAgICh3YXMgdkRTTyBhdHRlbXB0ICsgc3lzY2FsbCkKICBzeXNjYWxsICAgICAgICAgICAg
ICAgMzk3IG5zICAgICAzNzggbnMgICAocmVmZXJlbmNlKQoKQWZ0ZXIgdGhlIGZpeCwgZXZlcnkg
dkRTTyByZWFkaW5nIG9mIENMT0NLX01PTk9UT05JQywgQ0xPQ0tfUkVBTFRJTUUgYW5kCkNMT0NL
X01PTk9UT05JQ19SQVcgZmVsbCBiZXR3ZWVuIHN5c2NhbGwgcmVhZGluZ3MgdGFrZW4ganVzdCBi
ZWZvcmUgYW5kCmFmdGVyIGl0LCBvbiBib3RoIENQVXMgKDEwLDAwMCBzYW1wbGVzIHBlciBjbG9j
ayBhbmQgQ1BVKS4KCkZpeGVzOiBiMmFkNzA3NDBmNGQgKCJsaWIvdmRzbzogZG92ZXRhaWw6IGVu
YWJsZSBhY2Nlc3MgdG8gcmF3IGNsb2NrIHNvdXJjZSIpCi0tLQoga2VybmVsL3RpbWUvdnN5c2Nh
bGwuYyB8IDggKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDUgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEva2VybmVsL3RpbWUvdnN5c2NhbGwuYyBiL2tlcm5lbC90
aW1lL3ZzeXNjYWxsLmMKaW5kZXggNmExMTdlN2I1M2UwNy4uZDg3NmRmYjI5NGI5MyAxMDA2NDQK
LS0tIGEva2VybmVsL3RpbWUvdnN5c2NhbGwuYworKysgYi9rZXJuZWwvdGltZS92c3lzY2FsbC5j
CkBAIC03NCwxMSArNzQsOSBAQCBzdGF0aWMgaW5saW5lIHZvaWQgdXBkYXRlX3Zkc29fdGltZV9k
YXRhKHN0cnVjdCB2ZHNvX3RpbWVfZGF0YSAqdmRhdGEsIHN0cnVjdCB0aQogCXZkc29fdHMtPm5z
ZWMJPSB0ay0+dGtyX21vbm8ueHRpbWVfbnNlYzsKIH0KIAotc3RhdGljIHZvaWQgdXBkYXRlX2dl
bmVyaWNfbW1pbyhzdHJ1Y3QgdmRzb190aW1lX2RhdGEgKnZkYXRhLAotCQkJCXN0cnVjdCBjbG9j
a3NvdXJjZSAqY3MpCitzdGF0aWMgdm9pZCB1cGRhdGVfZ2VuZXJpY19tbWlvKHN0cnVjdCB2ZHNv
X2Nsb2NrICp2Yywgc3RydWN0IGNsb2Nrc291cmNlICpjcykKIHsKICNpZmRlZiBDT05GSUdfR0VO
RVJJQ19WRFNPX0NMT0NLU09VUkNFCi0Jc3RydWN0IHZkc29fY2xvY2sgKnZjID0gdmRhdGEtPmNs
b2NrX2RhdGE7CiAJdTE2IHNlcTsKIAogCWlmIChjcy0+dmRzb190eXBlID09ICh2Yy0+Y3NfdHlw
ZV9zZXEgPj4gMTYpKQpAQCAtMTEwLDggKzEwOCw4IEBAIHZvaWQgdXBkYXRlX3ZzeXNjYWxsKHN0
cnVjdCB0aW1la2VlcGVyICp0aykKIAkvKiBjb3B5IHZzeXNjYWxsIGRhdGEgKi8KIAl2ZHNvX3dy
aXRlX2JlZ2luKHZkYXRhKTsKIAotCXVwZGF0ZV9nZW5lcmljX21taW8oJnZkYXRhW0NTX0hSRVNf
Q09BUlNFXSwgdGstPnRrcl9tb25vLmNsb2NrKTsKLQl1cGRhdGVfZ2VuZXJpY19tbWlvKCZ2ZGF0
YVtDU19SQVddLCB0ay0+dGtyX3Jhdy5jbG9jayk7CisJdXBkYXRlX2dlbmVyaWNfbW1pbygmdmNb
Q1NfSFJFU19DT0FSU0VdLCB0ay0+dGtyX21vbm8uY2xvY2spOworCXVwZGF0ZV9nZW5lcmljX21t
aW8oJnZjW0NTX1JBV10sIHRrLT50a3JfcmF3LmNsb2NrKTsKIAogCWNsb2NrX21vZGUgPSB0ay0+
dGtyX21vbm8uY2xvY2stPnZkc29fY2xvY2tfbW9kZTsKIAl2Y1tDU19IUkVTX0NPQVJTRV0uY2xv
Y2tfbW9kZQk9IGNsb2NrX21vZGU7Ci0tIAoyLjk4LjAKCg==
--0000000000005f2dfc0663ac7ae8
Content-Type: application/octet-stream; 
	name="0001-ARM-vDSO-allow-hres-clocks-via-user-MMIO-clocksource.patch"
Content-Disposition: attachment; 
	filename="0001-ARM-vDSO-allow-hres-clocks-via-user-MMIO-clocksource.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_my6y188l0>
X-Attachment-Id: f_my6y188l0

RnJvbSBmNjlkNGQxNmE4YTY3MzEyMTc4NWFlMjdkOWJhYjQzODY0ZmFjMTUzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBHZXJ0ZSBIb29nZXdlcmYgPGdob29nZXdlcmZAbG1pM2QuY29t
PgpEYXRlOiBNb24sIDcgRGVjIDIwMjYgMTI6MDg6NDEgKzAxMDAKU3ViamVjdDogW1BBVENIIGRv
dmV0YWlsIDEvMl0gQVJNOiB2RFNPOiBhbGxvdyBocmVzIGNsb2NrcyB2aWEgdXNlci1NTUlPCiBj
bG9ja3NvdXJjZXMKCmFybV92ZHNvX2hyZXNfY2FwYWJsZSgpIG9ubHkgcmV0dXJucyB0cnVlIHdp
dGggQ09ORklHX0FSTV9BUkNIX1RJTUVSLgpDUFVzIHdpdGhvdXQgdGhlIENQMTUgZ2VuZXJpYyB0
aW1lciwgc3VjaCBhcyB0aGUgQ29ydGV4LUE5IG9uIFp5bnEtNzAwMCwKdGhlcmVmb3JlIG1ha2Ug
ZG9faHJlcygpIGJhaWwgb3V0IGVhcmx5LCBhbmQgdGhlIERvdmV0YWlsIHVzZXItTU1JTyBwYXRo
CmluIGdldF9od19jb3VudGVyKCkgaXMgY29tcGlsZWQgb3V0IG9mIHRoZSB2RFNPLiBDTE9DS19N
T05PVE9OSUMsCkNMT0NLX1JFQUxUSU1FIGFuZCBnZXR0aW1lb2ZkYXkoKSB0aGVuIGFsd2F5cyBm
YWxsIGJhY2sgdG8gYSBzeXNjYWxsLAphbHRob3VnaCB0aGUga2VybmVsIGFscmVhZHkgZXhwb3J0
cyB0aGUgZ2xvYmFsIHRpbWVyIGFzIGEgdXNlci1tYXBwYWJsZQpjbG9ja3NvdXJjZSAoL2Rldi91
Y3MvTikgYW5kIGtlZXBzIHRoZSB2RFNPIGRhdGEgdXAgdG8gZGF0ZSBmb3IgaXQKdW5kZXIgQ09O
RklHX0dFTkVSSUNfVkRTT19DTE9DS1NPVVJDRS4KClJlcG9ydCBocmVzIGNhcGFiaWxpdHkgd2hl
biBDT05GSUdfR0VORVJJQ19WRFNPX0NMT0NLU09VUkNFIGlzIHNldCB0b28uClRoZSB2RFNPIHRo
ZW4gbWFwcyB0aGUgY2xvY2tzb3VyY2Ugb24gZmlyc3QgdXNlIGFuZCByZWFkcyB0aGUgY291bnRl
cgpkaXJlY3RseS4gSWYgdGhlIG1hcHBpbmcgZmFpbHMsIG9yIHRoZSBjdXJyZW50IGNsb2Nrc291
cmNlIGlzIG5vdAp1c2VyLW1hcHBhYmxlLCBpdCBmYWxscyBiYWNrIHRvIHRoZSBzeXNjYWxsIGFz
IGJlZm9yZS4KClZlcmlmaWVkIG9uIFp5bnEtNzAwMCB3aXRoIHN0cmFjZTogYWZ0ZXIgYSBvbmUt
dGltZSBvcGVuL2lvY3RsL2Nsb3NlIG9mCi9kZXYvdWNzLzAsIGNsb2NrX2dldHRpbWUoQ0xPQ0tf
TU9OT1RPTklDL0NMT0NLX1JFQUxUSU1FKSBhbmQKZ2V0dGltZW9mZGF5KCkgbm8gbG9uZ2VyIGVu
dGVyIHRoZSBrZXJuZWwuCgpUaGUgL2Rldi91Y3MvTiBub2RlcyBhcmUgcm9vdC1vbmx5IGJ5IGRl
ZmF1bHQ7IG5vbi1yb290IHByb2Nlc3NlcyBrZWVwCnVzaW5nIHRoZSBzeXNjYWxsIHVubGVzcyB0
aGVpciBwZXJtaXNzaW9ucyBhcmUgcmVsYXhlZC4KCi0tLQogYXJjaC9hcm0vaW5jbHVkZS9hc20v
dmRzby9nZXR0aW1lb2ZkYXkuaCB8IDcgKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0
aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2FyY2gvYXJtL2luY2x1ZGUvYXNt
L3Zkc28vZ2V0dGltZW9mZGF5LmggYi9hcmNoL2FybS9pbmNsdWRlL2FzbS92ZHNvL2dldHRpbWVv
ZmRheS5oCmluZGV4IGYxYjNkNDU3NjEzNzYuLjE1MzBjMjY5MTNiMmMgMTAwNjQ0Ci0tLSBhL2Fy
Y2gvYXJtL2luY2x1ZGUvYXNtL3Zkc28vZ2V0dGltZW9mZGF5LmgKKysrIGIvYXJjaC9hcm0vaW5j
bHVkZS9hc20vdmRzby9nZXR0aW1lb2ZkYXkuaApAQCAtMTYyLDcgKzE2MiwxMiBAQCBzdGF0aWMg
X19hbHdheXNfaW5saW5lIGxvbmcgY2xvY2tfY2xvc2VfZGV2aWNlKGludCBfZmQpCiAKIHN0YXRp
YyBpbmxpbmUgYm9vbCBhcm1fdmRzb19ocmVzX2NhcGFibGUodm9pZCkKIHsKLQlyZXR1cm4gSVNf
RU5BQkxFRChDT05GSUdfQVJNX0FSQ0hfVElNRVIpOworCS8qCisJICogRG92ZXRhaWw6IHVzZXIt
bWFwcGFibGUgTU1JTyBjbG9ja3NvdXJjZXMgKGUuZy4gdGhlIENvcnRleC1BOQorCSAqIGdsb2Jh
bCB0aW1lcikgY2FuIGJlIHJlYWQgZnJvbSB0aGUgdkRTTyB3aXRob3V0IGFuIGFyY2ggdGltZXIu
CisJICovCisJcmV0dXJuIElTX0VOQUJMRUQoQ09ORklHX0FSTV9BUkNIX1RJTUVSKSB8fAorCQlJ
U19FTkFCTEVEKENPTkZJR19HRU5FUklDX1ZEU09fQ0xPQ0tTT1VSQ0UpOwogfQogI2RlZmluZSBf
X2FyY2hfdmRzb19ocmVzX2NhcGFibGUgYXJtX3Zkc29faHJlc19jYXBhYmxlCiAKCmJhc2UtY29t
bWl0OiA1MDM5MTY3ZmI2Y2FlMzRhMWJhMzYxNjExZTVkMmM3NmVjZjc2ZmNjCi0tIAoyLjk4LjAK
Cg==
--0000000000005f2dfc0663ac7ae8--
