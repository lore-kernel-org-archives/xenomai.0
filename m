Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249812;
	b=armPCdm9SfwEs3K72cE0jcI3vW8Z4XcVGtWlc3MudYjLChu2UrrIIgyEuLoHo+1p55hc
	 SDrO08jrwqVy1fOrfaU/C6WEDofsahZqdv+NTW/DTehEXNFyX/pskzVNWMv8QCIficQxp
	 jsVzLz0PIFCPr+nIdleI/L2ApQvBA6VYFiVrZLuO7ha8bIOC8isJBYnmOtNxEzKKjSfOw
	 OsKwGjRUOLrxmtG6y4+ctHyNh5krwI7zYjwOXfX5LvsJSDJq/dzH5r4dhafbtTY0HD6o9
	 TFyEms6jNIxN8MlQETjAttKuuIivuB77N1tVqDBAg7mGAK2j8+Mboyoe24G9dyWnl5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249812;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8NWeZciRgDyW1Tjn5Dgn40rOamJI/ZJwrlONdUhSvLQ=;
	b=NpXR4bNNzGgNDbaldw8OGiyhGkDhaRIA4DH2Gawo9AnSBUYEIK0zN29WwX3ZoXXq2Iyb
	 ECXCx5yMzkmNExbiSHyWnAEi+V4fUa699X6yvz92q6OyNviUx51JLFa08UX5YLEQ8kJhX
	 vNlMdHY5oW/Wf4ZFN7s5MaGbC3ODVsCnKwDI0kAuwOh7hBVQWY6KYmVVk6gzGdz3QCcY6
	 rx44srrDW5lZov5fI2TfpuelzC8TuVVifqAO2lDqN3A6EHF9yaR+SfJPHh9IXz8TqEKZD
	 DwoT6/HPLJnRn2r2oGY+WR039o+XMYPspzqCwhUmvbMBl/2ekOqySYEDXVQaKgsK4Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=OSZQ5ym0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.63
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013063.outbound.protection.outlook.com [40.107.159.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B47B606A31D
	for <xenomai@lists.linux.dev>; Mon, 14 Dec 2026 12:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B47B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=OSZQ5ym0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u8YerVYyZDVxVxAI569tn2uuBQwxzEswYPR3+iw32gjersHUcAQKgYv+svQ/Ye+NtZGyHwVlik53+gDGJYVlkLajosoqrpdW6CvgF1CriwzaenGTaztulJF0SVt6QriD+SaKxPmg4l7fhIXZnNCo+DqcvBfDYTz0sqlkOYQO6iLNtL8G2ordKRn/RRNptMocCOSDO2L2WH8WlVzGgAu3AjGClRCORKGY2i8F+abCdeiJmbsz23yMtVuUGlUgZ2m5Jtefp62rzcM6eoZ37iiIGzliEOdm8510RFQtWrHeZAmgkoa01QVg4yEuk6o9NxZgQ4LzL1qluQi9axtyBqk1Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8NWeZciRgDyW1Tjn5Dgn40rOamJI/ZJwrlONdUhSvLQ=;
 b=dWExqI/sqvGc+lLUQANfn8rwm92+ktidi0ABss+q6ho/vSuiyiVVTNcAxFrQcQUb/C+WNalhB+89KZVGOd+lZwO2su/Nm+hcPlSP7mMU0+m+fpF41VQZpJ5Nlf01JJfXrB2L9PsaswFmyA8KIHdODyovmhgztIS1D58wa16Y6PUiDluetcYlIEubS1oxNfhVhgqmApAW80UbtscN94dFlfqpa3qA1kmBGtxrbqvgTlQAnNfCir1z/ZayS97hkCwivL2JRsU+WOjIX1i51JtpMlBA6BY4eG7qPloy9jOvngPusOQU7lhb+Ykm2NDmaIOcOHPsNc5NPwRYrh6JEhE5lQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8NWeZciRgDyW1Tjn5Dgn40rOamJI/ZJwrlONdUhSvLQ=;
 b=OSZQ5ym0bGp6EJ8xy21lPVLh8BRs0nZXqcvPIO++ounIvfNRDq7111zFS8getIY1V7k64XkgR+/H+h27MBJzhqw7sEDFGzyMf48FNGDVtK8Cyk5nB4Zc8zXL7Ob0Zs8VoPsJHs178ioBMz0p0mosdsIveqpkF3itW5ud9tFKgcRg/PB8ryU3x33csV+9QVIcqCh5wd9jBGfdi+HWcfa9VQjHPoW5l20ctlcLTyqblOV3sVW/5He/l2PGBnZyXEOsYblCEITziYQhF+AjiZX0s/4mVu2iYLV9CfZ916WGmo6PzT6nuuZu2Fg71zt/Vo/5pGX3I2rIpVCI9OBKV7QqbA==
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:17e::10)
 by GV1PR10MB156147.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec
 2026 12:03:27 +0000
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c]) by AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c%3]) with mapi id 15.21.0731.000; Mon, 14 Dec 2026
 12:03:26 +0000
From: "Moessbauer, Felix" <felix.moessbauer@siemens.com>
To: "Schaffner, Tobias" <tobias.schaffner@siemens.com>, "Kiszka, Jan"
	<jan.kiszka@siemens.com>, "xenomai@lists.linux.dev" <xenomai@lists.linux.dev>
CC: "Gylstorff, Quirin" <quirin.gylstorff@siemens.com>
Subject: Re: [PATCH xenomai-images 0/7] speed up the CI builds
Thread-Topic: [PATCH xenomai-images 0/7] speed up the CI builds
Thread-Index: AQHdigdt8wIw4TscfkCN2XktL316ibdZDQWAgANlKwA=
Date: Mon, 14 Dec 2026 12:03:26 +0000
Message-ID: <2f233a6aa4482d56273c929ad44df0d11c627a69.camel@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
	 <b023a8d5-d920-4db9-ba96-2a079cbd3808@siemens.com>
	 <8cd98bad-33af-439a-858f-986325dc0d3d@siemens.com>
	 <617459db-d943-4a5b-b4a3-9ab454f8d375@siemens.com>
In-Reply-To: <617459db-d943-4a5b-b4a3-9ab454f8d375@siemens.com>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.62.2-1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AM7PR10MB3956:EE_|GV1PR10MB156147:EE_
x-ms-publictraffictype: Email
client-request-id: ef7485bf-c0ad-4963-ab81-54215a3bd079
request-id: 98a46c9a-7122-4519-2182-08df59da4283
x-ms-office365-filtering-correlation-id: 98a46c9a-7122-4519-2182-08df59da4283
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|38070700021|55112099003|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261102123227099003|261021135927099003|261022105027099003|261022115727099003|261022075727099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 OHUmy5s3QSzo2Q2+70vJ5C91fz9JtaRHRlrUvgVIr6kqAtdrcv+F25V3tSK+Qy9MDuN4/+IlnczEdhstx3L/mc3zmOQSjtr/TOfrYvKw0QgRNY3abNEthgdjXw29UUBabyTF9Amj12KYgY0gS3sqtDp8r6v+4QQT6woLW3X6GEx1Ywpv/7wxAtLiTbS0tLwfemGxG1F43UH3iBTpEERndq/xcAMpIQ9I4hGmJTxpUzDp+LizhoO/hvDnuKqktDcB0veYmKXlegpuzEpMwG0YgnS4vylHAxr7DryLxwbU7znnzWDYIFhueGCZUfhzoug/8SvRkJTLtCXufypPoM8WXu5gilGxLY32RImQCGs2UdU3wPFc2ePq9UPWN9dr9NMBq0vrS/+ri+9f2bVfrNQsM9C53ikJ5WUOjYaXABX5a/3E1Qqp3Q+IadDO7Klo0noRft69Gs4jZMe9lF0d046LGgJnF5/tlHzli9OneIqexEu9Z2igBz+sH6EoB2ETqnAQxH7cX3SMRnqr35Dmt9C4gw9++RF4lFsz3cilmUEmrIHxCgbO6YnV/IZwPXhF3GZti6/PNaPWe+AmQvb+/LPCjShEj4g9TD62RPA/sd5CE52CYY6MBZXCt9SlGZxwh/bLwKUeFykRH2bcGkLUG2YznNRQF2ZhcnMUs2trCMOiGW6yFJNdM4DS/XoIGL6UK2Y9ZU2IeHKcmgMjKbhgFMw0BKtHqwMKTuLQx65ONndzrUc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(38070700021)(55112099003)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021135927099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QzltM3hXVXZiR3F1aDVValowRkxUbXRGZUtyRnRCKzBYZmhaQytrZm5vZE5w?=
 =?utf-8?B?WWRYT1crdW4rb2NTbzdDLytHN2FzNkNQckwrZGszU2gyWkFjZ1NBdnZKbW9O?=
 =?utf-8?B?aldDTFVuSnRldDd2UmhHN21UVWhwczlKUldyMlkxN1FndFA5WXhvdVh0NjU3?=
 =?utf-8?B?eWx5TTFSVW50cHlCMWNsSTdJdFh6Z2NCaGlnaEQrTWpwLzdhcjBMd3ZVMi95?=
 =?utf-8?B?c0RqU2UyTTNTNGV6Q3ZFOFZFUmlvNFVoSnRFRmhHdmVFYWp0R0Y1cUlrcDN1?=
 =?utf-8?B?V2dHYStXNG9nclNzcTA4Z25kOGF5V0lGVnU0aXlXYS84U2VXcW82RFU2ckh1?=
 =?utf-8?B?NDA3YnVmdUVRaVRVc1JGa1lpRDd0ZDdsenZaWXdJUzRBc05UWUV1STZEQS9i?=
 =?utf-8?B?STVURWZFN0h3clVDWGpHbWtqbUFXKzhqcG1QSFJMc3VIQTA3YzNsdTUrRjVO?=
 =?utf-8?B?VDBEVEpqSWkyMUVGSUZ2K0UyZU1UdDRwa0p4cExmbEUxanFuenBrTmdRbGh5?=
 =?utf-8?B?NytBdTdWMytFS1o3ZWdRVFVubW91bGsyNWRrOCtjTnVPTDRqK3VicGRFME8w?=
 =?utf-8?B?ZFpqZ2tzeVllQWRVK0p6QkErRndPcXo3SHovS2tRRURpa3drMkJMYi83YzZP?=
 =?utf-8?B?QVJjZi9WOVFTY2gvOUdRc1kzU3lpd3VGdnpjWldIZi9xNXhtc2ErZmd3ZGFx?=
 =?utf-8?B?L1EwZ3R5anU0UHZyOW1CS0U0blBqczU3M0p3TDdwblVwcXlTaU84ZEhsMHQx?=
 =?utf-8?B?YmVuMWd4YUFScGkzOUUwdUM0RnZ4S1VUS09pckdIdnAxZU1aTWVwd2ozRklU?=
 =?utf-8?B?eXVhQ3dZWkRyRWdiMWJoNHVQWGp5UlpZSUtkblJUek1ESFlIU3czVW1SQlV0?=
 =?utf-8?B?M2EySDFZdy8vQVcrMDFMZkR6eVQxQUhpQmRWZ0F0L3YvM1c1Yml6OXNOTzQw?=
 =?utf-8?B?a3A2eC9qaHJ3K24rYWhxbEV5MGVUNWpDVEg1YXVYS3BMZU1ETHRTRlc2aVpO?=
 =?utf-8?B?R083bnJ2dGluTnExamNoNFloKzFxd1hkczA0SGh4aFdIc3drUFgwNjNJcG1S?=
 =?utf-8?B?RUNocWMwYWlPZWY0ZlFJeVpnL2d3VmxzTU45T2wyb1FzSmZIRGhHTnQ3dDBF?=
 =?utf-8?B?RzNQM2FpL2gvT2syNjJmSkQwZ0FnMTlZWTRBVHViSkxqZVVaTFZpN0ZQQTdC?=
 =?utf-8?B?bXBlVk8ycE5sSjREK1ZSVlY0bjNkczRyQWdxb3JrczJYc3lsNjFtOFZhSXNz?=
 =?utf-8?B?TFVvOWdxUzRNMEt3cTFlRU9WR0NibDNxODFmK1NXN1BvczZ6K2ZCTnBaTlV5?=
 =?utf-8?B?bUlXa0hMK1JNMmo3NnpBQWRrTld1RHl2U1B0Y3hQaFlhbzVTcWNFMk50UnpR?=
 =?utf-8?B?YkZnSFNSaERnZDh0a2NYbkFBTHllYkZQRFZwem4xNXlscFU5czE1YmpYZXE4?=
 =?utf-8?B?ZGRPTWx4a3VFLzRhaDdCbDFxSXA1eXlTaE1Xck50TU1vWGVVRWZpWWZxeDRo?=
 =?utf-8?B?QTdpU3htZzhqZ293TGRDcTNoZmN5UENZSVdhbHVzU2U0cmJjckR1SVk3NmpH?=
 =?utf-8?B?OE9mNUpLeDhONEVYUUdTZ0RCK0srZThoQ1BjdWpmRFBDQzZUTzlDV3ozbU1G?=
 =?utf-8?B?N3lFWStYK0xodmlnd1NETHc3N2FkMm1zWDlYS2xBUGlJNVRlbDc5MmJMa2Fo?=
 =?utf-8?B?L2YyUnRrY052N0hndmVralptWGdEV29mZXlZcWxsS3FNQ3NlYkhQL0hNdm1I?=
 =?utf-8?B?MGpHS1Bia292cDZzSmxnZThEUU1Qb0QrM01kZUlJUEhvWVNSNlNnd1lFY2Vk?=
 =?utf-8?B?OHNTMDg0UlBlS1NqZTdpWXBIbjA4bzNzd0V3M3ZZbXVCeTVtVnl4cmduMEdR?=
 =?utf-8?B?M2h6aEFqTm5tYmkzUFBiUmhWTE4wTWViRCtLTU9NRUppOUdJaFpwWnBrSmw2?=
 =?utf-8?B?SnlKOS8wUGJRWStnZlAwNU51MWdqTTBkSUs3SXRRa0FKc2lEaUpVTmJMa3VI?=
 =?utf-8?B?VmxuVyt6VHh0dVhGRnJYUzh1dFBubytvTGZZQXEzOFBXaTZiMXlEVk16WTI2?=
 =?utf-8?B?Q3pWMmNhZTk1cHlGZjNoOXdNRjR5K0gzd3I4VVlmajFJbGFhOFlRWnZyTC9m?=
 =?utf-8?B?bkowbVlrTEllVUdHRmtNa1cxbFlDdEFIY2srbzM0VmExZlIrZS9FSDg1aElU?=
 =?utf-8?B?MFJKSjlUUE1Kdk9ReFJZR2QwZDJ6R1htbGEzazFINWdiaWZLTkE4czNXTk1C?=
 =?utf-8?B?cEpmRHI2UmVnYUI0UFU0Um5sRDg4bWU4WnhCdGtrSkdFTytCNHJ6WVV1bFlo?=
 =?utf-8?B?Z3hyZjR4TmlvMXptc1E2ZE5SdjI5RGFlVXlwQ2JuZy9sd2FZYWxQdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B37D4F3E9F7483479009AEDAA7C569DA@EURPRD10.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 98a46c9a-7122-4519-2182-08df59da4283
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 12:03:26.3513
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3q4rxA6oqdsu4gaDHCmemYtZh8zfZtSN8J+ToJt1P7JInodksWPGZi15HdZMmB2wUZ010joP4TqQLEYvkBvpqCHvNH4KXqXVXTKByOjW0MA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB156147

T24gU2F0LCAyMDI2LTEyLTEyIGF0IDA5OjEyICswMTAwLCBUb2JpYXMgU2NoYWZmbmVyIHdyb3Rl
Ogo+IE9uIDEyLzEyLzI2IDA4OjA3LCBKYW4gS2lzemthIHdyb3RlOgo+ID4gT24gMTEuMTIuMjYg
MTM6NTgsIEphbiBLaXN6a2Egd3JvdGU6Cj4gPiA+IE9uIDExLjEyLjI2IDEzOjM5LCBUb2JpYXMg
U2NoYWZmbmVyIHdyb3RlOgo+ID4gPiA+IEhpIGFsbCwKPiA+ID4gPiAKPiA+ID4gPiB0aGlzIHNl
cmllcyBjdXRzIHRoZSB0aW1lIG9mIHRoZSBDSSBidWlsZCBqb2JzLiBPbiBvdXIgcnVubmVycywg
YQo+ID4gPiA+IHJlYnVpbGQgb2YgYW4gdW5jaGFuZ2VkIHN0YXRlIHRvb2sgMTQgbWludXRlcyBh
bmQgYSBjb2xkIGJ1aWxkIDQ5Lgo+ID4gPiA+IE1vc3Qgb2YgdGhhdCB3YXMgc3BlbnQgb3V0c2lk
ZSBvZiB0aGUgYnVpbGQgaXRzZWxmOgoKVGhlc2UgY2hhbmdlcyBhcmUgcmVsZXZhbnQgZm9yIG90
aGVyIGxheWVycyBhcyB3ZWxsLiBUaGFua3MgZm9yCmludmVzdGlnYXRpbmcuCgo+ID4gPiA+IAo+
ID4gPiA+ICAgKiB0aHJlZSBmdWxsIGxpc3RpbmdzIG9mIHRoZSByZW1vdGUgc3N0YXRlIGNhY2hl
IHBlciBqb2IgKH4zIG1pbiBlYWNoKQoKSXMgdGhpcyBhIGZ1bmRhbWVudGFsIGxpbWl0YXRpb24s
IG9yIGp1c3QgaW5lZmZpY2llbnQgaW1wbGVtZW50YXRpb24gaW4KaXNhci1zc3RhdGU/IDMgbWlu
cyBmb3IgdGhlIGxpc3Rpbmcgc2VlbXMgaHVnZS4KCj4gPiA+ID4gICAqIG9uZSBhd3MgcHJvY2Vz
cyBwZXIgc3N0YXRlIG9iamVjdCAofjIwLTMwIHMgZWFjaCkKCk9uIGJpdGJha2Ugb3IgaXNhci1z
c3RhdGUgZXhlY3V0aW9uIChJIGd1ZXNzIGJpdGJha2UpLiBIYXMgdGhpcyBiZWVuCmZpeGVkIGlu
IG1vcmUgcmVjZW50IGJpdGJha2UgKGUuZy4gMi4xOCBhcyBwcm9wb3NlZCBvbiB0aGUgaXNhciBN
TCk/Cgo+ID4gPiA+ICAgKiBnemlwIC05IG9mIHRoZSBpbWFnZSAoMTozMCkKClByb2JhYmx5IHdl
IGhhdmUgdGhlIHNhbWUgaXNzdWUgZm9yIHRoZSBpbml0cmQuIEkgdXN1YWxseSBhZGQKSU5JVFJB
TUZTX1BSRUlOU1RBTEwgKz0gInpzdGQiIHRvIGxldCB0aGUgYXV0by1kZXRlY3Rpb24gc3dpdGNo
IHRvIHpzdGQKY29tcHJlc3Npb24uCgo+ID4gPiA+ICAgKiB0aGUga2VybmVsIGNvbXBpbGUgYWZ0
ZXIgZXZlcnkgbmV3IGNvbW1pdCwgYXMgY2NhY2hlIHdhcyBsb3N0IHdpdGgKPiA+ID4gPiAgICAg
ZWFjaCBqb2IKClNoYXJpbmcgdGhlIGNjYWNoZSBhY3Jvc3MgYnVpbGRzIGlzIHRyaWNreSAoYXQg
bGVhc3QgaW4gdGhlIGdlbmVyYWwKY2FzZSkuIElmIHlvdSBmb3VuZCBhIHJlbGlhYmxlIHNvbHV0
aW9uLCBwbGVhc2UgYWxzbyBzaGFyZSBpdCB3aXRoCnVwc3RyZWFtIGlzYXIuCgpCZXN0IHJlZ2Fy
ZHMsCkZlbGl4Cgo+ID4gPiA+IAo+ID4gPiA+IFBhdGNoZXMgMSBhbmQgMiBkcm9wIHRoZSBzc3Rh
dGUgbGlzdGluZ3MgZnJvbSB0aGUgYnVpbGQgam9iczogdGhlCj4gPiA+ID4gc3RhdGlzdGljcyBv
bmx5IGNvbWUgd2l0aCBTU1RBVEVfREVCVUcsIGFuZCB0aGUgY2xlYW51cCBtb3ZlcyBpbnRvIGl0
cwo+ID4gPiA+IG93biBwaXBlbGluZSAoT05MWV9SVU49c3N0YXRlLWNsZWFuKSwgd2hpY2ggc2hv
dWxkIGJlIHNjaGVkdWxlZCBuaWdodGx5Lgo+ID4gPiA+IAo+ID4gPiA+IFBhdGNoIDMgY29tcHJl
c3NlcyB0aGUgdGVzdCBpbWFnZXMgd2l0aCBtdWx0aS10aHJlYWRlZCB6c3RkLiBMQVZBCj4gPiA+
ID4gc3VwcG9ydHMgaXQsIGFuZCBsYXZhLWRpc3BhdGNoZXIgZGVwZW5kcyBvbiB6c3RkLiBJbiBh
IGxvY2FsIHRlc3QsCj4gPiA+ID4gZ3ppcCAtOSB0b29rIDUyNCBzIG9uIGEgNS44IEdCIHRhciwg
enN0ZCAtVDAgNyBzLCB3aXRoIGEgNiUgc21hbGxlcgo+ID4gPiA+IHJlc3VsdC4KPiA+ID4gPiAK
PiA+ID4gPiBQYXRjaCA0IHNraXBzIGZzeW5jIGluIGRwa2cgYW5kIHRoZSBtYW4gcGFnZXMgaW4g
dGhlIENJIGltYWdlcyB0byBzcGVlZAo+ID4gPiA+IHVwIHRoZSByb290ZnMgcHJlcGVyYXRpb25z
IGluIHRoZSBjaSBidWlsZC4KPiA+ID4gPiAKPiA+ID4gPiBQYXRjaCA1IHJlYWRzIHRoZSBzc3Rh
dGUgY2FjaGUgdGhyb3VnaCB0aGUgZXhpc3RpbmcgQ2xvdWRGcm9udAo+ID4gPiA+IGRpc3RyaWJ1
dGlvbiBpbnN0ZWFkIG9mIGF3cywgc28gYnVpbGRzIHdpdGhvdXQgQVdTIGNyZWRlbnRpYWxzIGNh
biB1c2UKPiA+ID4gPiBpdCBhcyB3ZWxsLiBVcGxvYWRzIHN0aWxsIGdvIHRvIHMzOi8vLgo+ID4g
PiA+IAo+ID4gPiA+IFBhdGNoZXMgNiBhbmQgNyBrZWVwIHRoZSBjY2FjaGUgb2YgZWFjaCBidWls
ZCBqb2IgaW4gdGhlIFMzIGNhY2hlLCBuZXh0Cj4gPiA+ID4gdG8gdGhlIGRvd25sb2Fkcy4gRG9p
bmcgdGhpcyBwZXIgYXJjaCBkb2VzIG5vdCByZWFsbHkgcGF5IG9mZiBzbyBJIGRlY2lkZWQKPiA+
ID4gPiBkbyBpdCBwZXIgam9iIHdoaWNoIGJyaW5ncyBncmVhdCBpbXByb3ZlbWVudHMgZXZlbiB3
aXRoIHRoZSBsaW1pdCB0byAyIEdCCj4gPiA+ID4gU3RpbGwgdGhpcyBjb21lcyBhdCB0aGUgcHJp
Y2Ugb2YgMkdCIG9mIGNjYWNoZSBwZXIgSm9iIHdoaWNoIHJlc3VsdHMgaW4gYQo+ID4gPiA+IG1h
eGltdW0gb2YgfjE3MCBHaUIgb2Ygc3BhY2UgdXNlZCBvbiBhd3MgYXMgd2VsbCBhcyBnZW5lcmF0
ZWQgdHJhZmZpYyBpbgo+ID4gPiA+IHRoaXMgb3JkZXIgb2YgbWFnbml0dWRlIG9mIGRvd25sb2Fk
L3VwbG9hZCBmb3IgYSBmdWxsIHBpcGVsaW5lLgo+ID4gPiA+IEZlZWwgZnJlZSB0byBkcm9wIHRo
aXMgaWYgdGhpcyB3aWxsIGdldCB0byBleHBlbnNpdmUuCj4gPiA+ID4gCj4gPiA+ID4gTm90ZSB0
aGF0IHBhdGNoIDQgY2hhbmdlcyB0aGUgc3N0YXRlIGhhc2ggb2YgYWxsIHJvb3Rmcywgc28gdGhl
IGZpcnN0Cj4gPiA+ID4gcGlwZWxpbmUgYWZ0ZXIgaXQgcmVidWlsZHMgZXZlcnl0aGluZyBvbmNl
Lgo+ID4gPiA+IAo+ID4gPiA+IFRlc3RlZCB3aXRoIGludGVybmFsIHJ1bm5lcnMuCj4gPiA+ID4g
Cj4gPiA+ID4gQmVzdCwKPiA+ID4gPiBUb2JpYXMKPiA+ID4gPiAKPiA+ID4gPiBUb2JpYXMgU2No
YWZmbmVyICg3KToKPiA+ID4gPiAgICBjaTogcHJpbnQgdGhlIHNzdGF0ZSBzdGF0aXN0aWNzIG9u
bHkgd2l0aCBTU1RBVEVfREVCVUcKPiA+ID4gPiAgICBjaTogY2xlYW4gdGhlIHJlbW90ZSBzc3Rh
dGUgY2FjaGUgaW4gYSBzZXBhcmF0ZSBwaXBlbGluZQo+ID4gPiA+ICAgIGNpOiBjb21wcmVzcyB0
aGUgdGVzdCBpbWFnZXMgd2l0aCB6c3RkIGluc3RlYWQgb2YgZ3ppcAo+ID4gPiA+ICAgIGNpOiBz
cGVlZCB1cCB0aGUgcm9vdGZzIGluc3RhbGxhdGlvbiBvZiB0aGUgQ0kgaW1hZ2VzCj4gPiA+ID4g
ICAgY2k6IHJlYWQgdGhlIHNzdGF0ZSBjYWNoZSBvdmVyIGh0dHBzCj4gPiA+ID4gICAgc2NyaXB0
czogczMtY2FjaGU6IHRha2UgdGhlIGNhY2hlIG5hbWUgYW5kIGRpcmVjdG9yeSBhcyBhcmd1bWVu
dHMKPiA+ID4gPiAgICBjaToga2VlcCB0aGUgY2NhY2hlIG9mIGVhY2ggYnVpbGQgam9iIGluIHRo
ZSBTMyBjYWNoZQo+ID4gPiA+IAo+ID4gPiA+ICAgLmdpdGxhYi1jaS55bWwgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICB8ICA4ICsrKysrCj4gPiA+ID4gICBjaS9saWIvZ2l0bGFiLWNpLWJh
c2UueW1sICAgICAgICAgICAgICAgICAgIHwgMTcgKysrKystLS0tLQo+ID4gPiA+ICAgY2kvc3N0
YXRlX2NsZWFuLnltbCAgICAgICAgICAgICAgICAgICAgICAgICB8IDI1ICsrKysrKysrKysrKysr
Kwo+ID4gPiA+ICAga2FzL29wdC9jaS55YW1sICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8
ICA4ICsrKystCj4gPiA+ID4gICBzY3JpcHRzL2RlcGxveV90b19hd3Muc2ggICAgICAgICAgICAg
ICAgICAgIHwgIDYgKystLQo+ID4gPiA+ICAgc2NyaXB0cy9ydW4tbGF2YS10ZXN0cy5zaCAgICAg
ICAgICAgICAgICAgICB8ICAyICstCj4gPiA+ID4gICBzY3JpcHRzL3MzLWNhY2hlLnNoICAgICAg
ICAgICAgICAgICAgICAgICAgIHwgMzUgKysrKysrKysrKystLS0tLS0tLS0tCj4gPiA+ID4gICB0
ZXN0cy9SRUFETUUubWQgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgIDMgKysKPiA+ID4g
PiAgIHRlc3RzL2pvYnMveGVub21haS1iZWFnbGUtYm9uZS1ibGFjay55bWwgICAgfCAgNCArLS0K
PiA+ID4gPiAgIHRlc3RzL2pvYnMveGVub21haS1oaWtleS55bWwgICAgICAgICAgICAgICAgfCAg
NCArLS0KPiA+ID4gPiAgIHRlc3RzL2pvYnMveGVub21haS1xZW11LWFtZDY0LnltbCAgICAgICAg
ICAgfCAgNCArLS0KPiA+ID4gPiAgIHRlc3RzL2pvYnMveGVub21haS1xZW11LWFybTY0LnltbCAg
ICAgICAgICAgfCAgNCArLS0KPiA+ID4gPiAgIHRlc3RzL2pvYnMveGVub21haS1xZW11LWFybWhm
LnltbCAgICAgICAgICAgfCAgNCArLS0KPiA+ID4gPiAgIHRlc3RzL2pvYnMveGVub21haS1xZW11
LXJpc2N2NjQueW1sICAgICAgICAgfCAgNCArLS0KPiA+ID4gPiAgIHRlc3RzL2pvYnMveGVub21h
aS1ycGk0LnltbCAgICAgICAgICAgICAgICAgfCAgNCArLS0KPiA+ID4gPiAgIHRlc3RzL2pvYnMv
eGVub21haS1zdGFyZml2ZS12aXNpb25maXZlMi55bWwgfCAgNCArLS0KPiA+ID4gPiAgIHRlc3Rz
L2pvYnMveGVub21haS14ODYtNjQtZWZpLnltbCAgICAgICAgICAgfCAgNCArLS0KPiA+ID4gPiAg
IDE3IGZpbGVzIGNoYW5nZWQsIDk0IGluc2VydGlvbnMoKyksIDQ2IGRlbGV0aW9ucygtKQo+ID4g
PiA+ICAgY3JlYXRlIG1vZGUgMTAwNjQ0IGNpL3NzdGF0ZV9jbGVhbi55bWwKPiA+ID4gPiAKPiA+
ID4gCj4gPiA+IE5pY2UhIExldCBtZSBnaXZlIHRoaXMgYSB0cnkgc29vbiAtIEkgaGF2ZSB3b3Jr
bG9hZC4uLgo+ID4gPiAKPiA+IAo+ID4gQXBwbGllZCB0aGUgZm9sbG93aW5nOgo+ID4gICAtIDEK
PiA+ICAgLSAyIHdpdGggZnVydGhlciBjbGVhbnVwCj4gPiAgIC0gMwo+ID4gICAtIDUKPiA+ICAg
LSA2IHdpdGggZml4Cj4gPiAKPiA+IEkgZmFjdG9yZWQgb3V0IHRoZSBtYW4tcGFnZSByZW1vdmFs
IGZyb20gcGF0Y2ggNC4gSXRzIHJlc3QgbmVlZHMgdG8gZ28KPiA+IHZpYSBJc2FyLiBQYXRjaCA3
IGhhcyBiZWVuIHJld3JpdHRlbi4KPiAKPiBUaGFua3MgZm9yIHBvbGlzaGluZyB0aGlzLgo+IAo+
ID4gSSBzdGlsbCBoYXZlIHRoZSBmZWVsaW5nIHRoYXQgb3VyIGNsdXN0ZXIgcnVucyB3aXRoIGJy
ZWFrcy1vbiBtb3N0IG9mCj4gPiB0aGUgdGltZS4gU3RhcnR1cCBvZiBpbnN0YW5jZXMgaXMgb2Z0
ZW4gdGFraW5nIG1pbnV0ZXMuIEFuZCB0aGVuIHRoZQo+ID4gbm9kZXMgYXJlIG92ZXJsb2FkZWQs
IGVpdGhlciBjb21wdXRlIG9yIEkvTy13aXNlLiBBbiB1bmNhY2hlZCBidWlsZAo+ID4gc2hvdWxk
IHRha2UgMjAgbWluLiBhdCBtb3N0LCBub3QgNDAgb3IgbW9yZS4KPiAKPiBUaGF0J3MgYSBsaW1p
dGF0aW9uIG9mIHRoZSBBV1MgY2x1c3RlciBhbmQgb3V0IG9mIG91ciBjb250cm9sIHJpZ2h0IG5v
dwo+IHJpZ2h0Pwo+IAo+ID4gSW4gb3JkZXIgdG8gdGVzdCBjY2FjaGUsIEkgcmFuIHNzdGF0ZS1j
bGVhbiB3aXRoIE1BWF9BR0U9MCwgZHJvcHBpbmcgYWxsCj4gPiBhcnRpZmFjdHMgWzFdLiBUaGUg
cmVzdWx0IHdlcmUgZmFpbGluZyBidWlsZHMsIGUuZy4gWzJdLCBiZWNhdXNlIHRoZQo+ID4gc3N0
YXRlIGRhdGFiYXNlIGlzIGFwcGFyZW50bHkgc3RpbGwgcG9pbnRpbmcgdG8gc29tZSBvZiB0aGUg
ZHJvcHBlZAo+ID4gYml0cy4gTG9va3MgbGlrZSBhbiBJc2FyIGlzc3VlIGFzIHdlbGwuCj4gCj4g
SSB3aWxsIGhhdmUgYSBsb29rIGF0IHRoYXQgbmV4dCB3ZWVrLgo+IAo+IEJlc3QsCj4gVG9iaWFz
Cj4gCj4gPiBUaGFua3MsCj4gPiBKYW4KPiA+IAo+ID4gWzFdIGh0dHBzOi8vZ2l0bGFiLmNvbS9Y
ZW5vbWFpL3hlbm9tYWktaW1hZ2VzLy0vam9icy8xODkwNzczMzQ0Nwo+ID4gWzJdIGh0dHBzOi8v
Z2l0bGFiLmNvbS9YZW5vbWFpL3hlbm9tYWktaW1hZ2VzLy0vam9icy8xODg5ODIxMTA3OQo+ID4g
Cg==
