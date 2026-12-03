Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282125;
	b=h8yGCXveFDHPd26CnIDIvNPCk8T3E0cZuShp7Vncl8mFnnEJv47FCp2cJTpVbb6QMXJV
	 GkbcEO5FPUSiEM1mUry8pM+r/63+2Ijsfw8idJlvEb9VQb+4CcXh+WFq80zKd43OhBQs/
	 PUJg7jsKbpu/dWtyCwB/tDDFyXQE8zNoG+Oq+N5sOr4yYNx3qxRdvzdWwcDQTOL01lpE/
	 4mz4qEPd5Ejja+xBZm48JTx5if642KSfjJrQzBvcV26StaGgf1Ek/8JJidHTm6d9y/lYi
	 W3vBcIpj4l6Unv8TMeDpIyAcEJk5ozZxnITQl+nqQWqfxK518AnrcuQP/O8pE42czNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282125;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ionK4WY9tibjUoCgEtRojICCu2zi9+8iLdgw9kWmctQ=;
	b=F6ltsLGTbjmfg3jcFaSbX9c2fXqOcexiLtBnmaVr24ich4l+NJmIWmpzbBbl8NpU6GqM
	 NrpLn4GSgxCECbqGtiSaWXTz9np6AMGmCeko7MJWqpYZCWaOMJsXcE82W5MYDBRYILuud
	 /iEx6708lueYG08Jpnm6MgxKEbpE6UmlqHc9Y8247M/YiKfYgxXtr9/NRbiIiktlRdfKm
	 pj7zgF60pvdZ0LVoiqUklAFcbi6+AC/j7UDGfGzsY+i6ekAe0Bd7/o5gm4mNT4TRLzR9D
	 VEwDWwYHzr7bxFKjpVsBkwoxYhdHryqYG+bVVZPqRqZ4goimMtQkidB5sK0RsZewIlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b="jsk/ad6X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.24
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013024.outbound.protection.outlook.com [40.107.159.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA10B606A332
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 07:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA10B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=jsk/ad6X
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IcZ9iif47m12KgHo+3SvoL66Jz8KBF8mOhXVmnp2q+ubTS/ekX/Z5tOEg6t4bEIVuLccOTn8PCyPrFTJfzOWPuWgzDGw+NmMGpIZqi8ojiG8uNloK1hjCifPuDqwmLC7yoftjNDVbfq9XSr0PqcNYKyPIU7yLDhJ0DYD7nsi8ycbUn038sIzKLPCbMQ3MrJ2YuG6hjFXUDLqEPzN3UHfY40sTVLbDoh9EDmFr8DdJI5JZKorofm/GL1krR0lk2xTBIT6/Omqi8yiUWn1/YmqNKt2qrZGNC03BSaHgS3vSdaXwmiE7c0ZolSwUVJ8Ch2J2nY0T4DNAJAbypbg/AhiGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ionK4WY9tibjUoCgEtRojICCu2zi9+8iLdgw9kWmctQ=;
 b=Ap0h1W87v6TkcXWvS9Wo5ljSKucGnZV3usX2I0j5DkhhSuOWSYx839qp40Pj2E2zZBsIzkflLVIW/MNsK8Nv0ENbJtgoQqmgil/kVQY3JuDv71z9l5VE6hrRa9s+5DT45CGowSovOxQbUqkVnhI+6HvTWTc8DQ7nxrg6A3iS/5EadaDcxaYBLTmGgojulEVUVY1gYoxWTwcEnPzisHwjYPN+JCFOWppGhw+NNQjiLnSKQPute9TIDxVgI4Oh6BZPWO74VorGWeswesRskWPmvVF1JwPbBIXKC5RJq9d4JDwTGCs9CIsYPzh40ZxOeDLvb8QXX9C4yrCV6KvZiK53Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ionK4WY9tibjUoCgEtRojICCu2zi9+8iLdgw9kWmctQ=;
 b=jsk/ad6XT8HK0mzr3IEl2HzBmD4AVKrveKh6qm8vLwMe4+WU47a7bSTVpctR2+L549x17HxAxjpV1P+igxhhC0zAn6HvSzy72Ht/fgueDxBEs3SN5bht9mdODmtY2T1LoJ6lUlqs9BiR4Vg2XJyTP7uFRpaTpm1CtJBStLL1m7sky7rukLMTrb4YFhUuA27oKfwfyDKyL2S2f4HViVuLqUrU+5D4vwjsGI+qOZEuQUajLn1JM7IiPkJ5Llr1nW8A/i+nopF0NzgDuZU0cae3vOjURR+UvIDvpoA8AYzpbROuGZBaMbjwlWqOEio3+5YOFehpfIlmhJujmcb8QFZMkA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by MMZPR10MB426865.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:190:37::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 07:15:21 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 07:15:21 +0000
Message-ID: <6a78b51b-5421-47a0-b330-6cca7c65fe02@siemens.com>
Date: Thu, 3 Dec 2026 08:15:20 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC 3/3] ci: run QEMU tests with lava-run on the
 runner
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>, xenomai@lists.linux.dev
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
 <20261202123559.582019-4-quirin.gylstorff@siemens.com>
 <5596b1f2-6df7-4556-b0de-e353ae1fc372@siemens.com>
 <21cf99b2-f245-46ec-b4cf-8cbe28a93906@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <21cf99b2-f245-46ec-b4cf-8cbe28a93906@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0212.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::11) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|MMZPR10MB426865:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c984445-2dbc-463b-9ccc-08df510d317c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|4143699003|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261021121427099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261028144727099003|261026130827099003|261102123227099003|261022075727099003|261026121527099003|261022113327099003|261022115727099003|261026135527099003|261026140227099003|261022105027099003|55112099003;
X-Microsoft-Antispam-Message-Info:
	MWD9L4r5kknvGJ2cH4Clrjk3U7fmqtkxi/Tuo4yNuAvtKKmj+TGg0xwOIJ1W0Uvc6cEaHQgf//BvZ6ZwWWpfhcJ5fgyzCl7yjyrCawblgzRRbsqh9kieZdQH47etKVq/L0iHsIPtY4gJLGeiSmDHJGiv8oGt/9qniWRsoE9Wbp5Is9joRQmMeTXpYuNbW26WyHHiZUI89Ion/bC8ZDL5H3cqyBsVTjr5K0RCTrH7Z7V/8sMfPT+1uqXzaG9vvy06aX8JUte1JvW6bHPN7RrFOsEI90SuIicHcHEsXcfnxp4MC3N2aTINATp/lQ1erRThYhlsTOrXLTxKH7rOiCBy5IefV/OI6kln3ycdg2YQs8wYcfVnICtUjz16IDjz7AD9yH8Le2fBh/JDcCqMYgC1AbnQT9xIlzrHKjLmnFD9G0Y/sc7z6kll4u57cYDIC7d5RqlgwLfkmwWoqc8Tg7x+3lWQnssm0C5kCDJ7sIkvJpOzdi6E+8uC+vBkLWUjFwwAD6QSyMfBFAasqfkYRKu4vuEMNi0przBFz4gPkBRSLSVOWDFXTOCAfeUXlUM1xTMjFnYboFR1Vc9W3KdtvRAAIttFx8Dy2ZALB4S0vZggVuC2KLtUen7LHWIhQH5qXL7oShUI88YJp+1SDJkNTvlxB4XE8fh3h9shFnYoNrU9N8I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261028144727099003)(261026130827099003)(261102123227099003)(261022075727099003)(261026121527099003)(261022113327099003)(261022115727099003)(261026135527099003)(261026140227099003)(261022105027099003)(55112099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QTVSRHo2N3JabWtwZE1YMXNkRk9XeFJIWmZvbmYzNlpjMisvRmhJOHp3TjJW?=
 =?utf-8?B?d2U5d05KZ1N1QTlwb2pUUG56YU56RXlQRHE2Y01XaWlvM1ZhbFUxcUFSYS9H?=
 =?utf-8?B?L3JTRWJ5c25OM2RURm1IQ2NEWkg0UlR5VHRuQzFyWXhuYjdScG05U010SFov?=
 =?utf-8?B?VFFOQlVmbXNSdG83eWozOHBZb3ZyWU8rVGZHVXJDMGNKSEQ4V1hWZTZOQXhK?=
 =?utf-8?B?UXpORnQ4MGxtRWVwQjNMbU51b3dGOTFOcGVMR2JWUXZoWExsRTRESk9rQ3A1?=
 =?utf-8?B?aTZya3g0Umh4K3B0aWZVK2UwUXlrVTBlWm1zKzlGdU9nOE1CSmJob1d6eERV?=
 =?utf-8?B?Mk5QNzU2RUVGQUNjc00wdVBXeFF6S0hvK2ovN1NDOXFqVlZDelJEVUMrbEpk?=
 =?utf-8?B?em5VeWVDQ2Z6YXNBYUMxeHk5dTJZV0JpUGJVQUxrNXN2eEV5Q2tBcXc4d2o2?=
 =?utf-8?B?c2cxWFFVb09qdDl6N3Fpa3dkZGF2SUNnRDE5T0tIaHIrelU1VTlkd1NlQ1I1?=
 =?utf-8?B?emdKOTJteXJPc1NBcUwrVnNUbmJLNVFvcFRnT0Z2a2FDMHpjcWlnRlpyMEow?=
 =?utf-8?B?Rk5GbjR5SnBRZ2hMRzNjWmJoYzZheVlRY2RDUUxEQzZ6dkJGMmt4aHJ0a3Vv?=
 =?utf-8?B?MEpDelk5SjlaSGRLY0VaUS9xUzRSdUoxV0Y1cnZ4T2hOMXhUQ1QrT014U2hY?=
 =?utf-8?B?ZENtNGhtVjZ6WDFSSWFXdWZxNHJoRFN4OUNEQ1Y2MUZGZDJUV0w0dlp4SEZv?=
 =?utf-8?B?d0ZyMUlhRFJ0NHFWM2NmTHV3dHpYZ093TmxjUy84dUp0M3dGUmhDaTd1c0JX?=
 =?utf-8?B?QWllZnV2RUd4QVVPVGlMd201WnhXSlg5MzNZbFloTW9wSHdrTk5KcGdOM3JP?=
 =?utf-8?B?WWhEeVJUMVVYeVNqZjUvNkgzNU01YXRhblI3SmFHaEVDSE56SkxTNTJWL2NE?=
 =?utf-8?B?K1dIWEZoN21QWXV3a2lPUFBBWks2ZzhRZ0xFOWN6SlE5L1pLT254MW1WKzlZ?=
 =?utf-8?B?UVA5T3p1VDFRb0RJMWZuQ3hjRnZLNUdSZ2YxOWNETUpxZTcwTmJwM3RmQ0xp?=
 =?utf-8?B?UlhlTkR1UWxSN1Y2NkJrYW9rNnBnZm1rSDBydEJLR3pjemgxY29KQ3lTdjdv?=
 =?utf-8?B?dHE4K3lGdUFCWklKM3VxcEUxTFh2N2dnTHAzODN2WlZMVURUZGJHaVN4WjVO?=
 =?utf-8?B?OFdXaS9OeVNvNEpoMXowb1FqUVY1Wm45dmNma1VpSzZaOEZqZjA4YmROZTAy?=
 =?utf-8?B?Y3hTTlByZitKeEZSUzhMQUZkeHVtbHZPR1cweW9SS05TclVzL1IrRzJtUG95?=
 =?utf-8?B?ZjBVT1hCbnFFUXVxRDN2b011ZTZ5RkFPZWRXS1FUQlZhYiswaUNqYU5oUWto?=
 =?utf-8?B?RnFKUCtzakRYZEtZaVJwbGZFanNXOXQxdFVwbUhHS2V3TnhUQzVwelB4R0pz?=
 =?utf-8?B?dVN2Qi9DdGU2K3lpcnV5Zjhia1M0Vmc4N3hEazlmSXVNZlQ1TUs5VkZOZ0RL?=
 =?utf-8?B?WlJXNUd4TU1Sei9ZZnFUOXdvYTJHMzBxY2ZLYVUzM3o3a2ZxVHNMTmY1VGNP?=
 =?utf-8?B?cXQ1NVVpZUQySWZVMVVCK0NQZTFKL3FQNjdzWHJTbGc0QWRrRFVrRUt2QjRh?=
 =?utf-8?B?d292N0ZSMktXTGFmNUNLdVJhMzN4dkF5d2dFOHB4UVN5UlRjN0tEd1gzV3cr?=
 =?utf-8?B?Y3dZMmtmSVNISmgvL0NidmNPVGR1UENuMGhiNGZvL3NKY1YvdlpvZ1ZET2JY?=
 =?utf-8?B?Z25qSkVZZjU5MW1sT0F1Ymh5dmE3MHp6Ri9CZmU5TEg0NHFXUlRwekhEY1Vs?=
 =?utf-8?B?NWJ1OVlycFZ1aGFMTWtnUkE4c3MzYWVsaEkvalM5dE0vYmFzNlRvNi9EVDU1?=
 =?utf-8?B?VldRczNrcStnczh0WUdEQVV1WEtCR1NtS24vL0taM2dGMjBaOTVIUFM5WEp5?=
 =?utf-8?B?QUdIOUE3dHpkMFhzSUQ3bVl2OElVTHlKZ3NiUkNTTGJZOTVieDBMMVhwTTlj?=
 =?utf-8?B?TzJOWmdUNlhlejFQUDQ5bmwvSVFMOWFHaVRWb1JEYmFWeHpNZnA4QVh6eVpi?=
 =?utf-8?B?VlZjN1pGSGZKTCthVlpTVm9lR1AwTnBQM3lrK0E2aWN5Y2w0MmpTcGVDUk1T?=
 =?utf-8?B?bEFSRVNjMkc2OTlFeW9hNHJUUDFOZUFvTHFKa3VSMjV6SDQ1RzZrUGxjODBK?=
 =?utf-8?B?Y0szZ0VWR2NKRE1UejNEWHM5S2RJbWNuSDg2Wk85ZTRLUTdVSWpVN0NqS0kw?=
 =?utf-8?B?cmJ3dTdxdmlabzdyQktOMU5rcHQ4V2MydUduQWQwK2RjaTl4Z1lua1RqMm5M?=
 =?utf-8?B?ZmMxN3JNMXBKOXpvdWdYUzVGOWdSdWplTnd1TVNpdEt3Zk42VUxHdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c984445-2dbc-463b-9ccc-08df510d317c
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:15:21.7278
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8BUR3Pq88v6ZUKVM4xVcodyTvd9oGcdE7zgRcGvp3UEmPIbCxATgHe1IjYc45b5Eb4Sb9UnUga5c6HNxiioPqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR10MB426865

On 03.12.26 08:13, Quirin Gylstorff wrote:
> 
> 
> On 12/3/26 7:44 AM, Jan Kiszka wrote:
>> On 02.12.26 13:35, Quirin Gylstorff wrote:
>>> This reduce the time to wait for the results of the QEMU and should
>>> speed up the pipeline runs.
>>>
>>> Replace the lava-test jobs of the QEMU targets (amd64, arm64, armhf and
>>> riscv64) with lava-local-test jobs, which run the same job definitions
>>> in the lava-ci container on the CI runner. The jobs keep the rules of
>>> the
>>> removed jobs, including LAVA_TESTS_ENABLED and the kernel selection with
>>> KERNEL_VERSION_WITH_QEMU. Results are published as JUnit report and
>>> logs.
>>> The boards still use the remote LAVA server.
>>>
>>> Setting DEPLOY_URL_OVERRIDE skips the qemu builds and tests the
>>> artifacts
>>> of an earlier pipeline.
>>>
>>
>> We still have problems fully exploiting the sstate cache for rebuilds
>> that are actually not seeing any changes. This works locally IIRC, so
>> something is wrong with sstate management in CI. If we fixed that, we
>> would not need this override.
> 
> That OVERRIDE is more for local testing and skipping the ci. I could
> remove it from the v2.
> 

Even that would not have been needed with working sstate caching...

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
