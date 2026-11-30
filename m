Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796040316;
	b=eNBfOGZaxKlchDZPR4X2E7vHiF6fG6qRfvh/HEHpgrysOw1+pADV9M/s/LlH2e7qHtHX
	 f0n7e33L4OnZrLcm+WY1HPybJLhVN+U/gmcLcSXnaWR6wbYEl6NvDGoj5qeUyeU169fYP
	 NI0U/KnfkPTvG8eGsod2KZwU8a1CoOL07V4hgSiNPmYOylmgfrCn20c68QhUwIti0duP0
	 +JkB2tk0ar8dIyiXIxu4h82v3hzygHZtN2hpFyaukkg1jrffre01xxgnVw93yFDQGc4Qp
	 mTVplWF2WJ2OAVKe/Dud6JqMqdHpROUdkqCbdMTu7yw/YtG8VD/Vua0gySep9pM5LSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040316;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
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
	bh=9l82kDbw2bolndfAddV4KOW0LeiFDqekhfPD7jq6mEU=;
	b=AG0fINmsPURE3it8E22Dx4K4zSy8mhUyLh++O66uohRXJ7J++9/L3nDeqGAF4JkRwH0X
	 YYMXOiuX5iB3B/9+IwnCJlDsBhmPC2kZJmjZ3qMkrk269FUnl6dTdrTf1ixi7wKul1M1b
	 V7zaJ5zxhGP7T6AB/hzgotujXxks3NzI4mR2Y8995ettkujiNkYxWr0XSKTqT4eXiAzRh
	 Ly7jj5pV/kjg2to79h11k2VQsTW7BMRzBInmP724sGiCFizHiANG4QvAVIUHrUBvSXnFR
	 oRq6msUuDwh7rHZxH6jlLWHIrcW6HK7x/19eKblF6tRhp4SwaaUWgLtlxTdFrqvbckg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=fWHhl9+T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.71
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013071.outbound.protection.outlook.com [52.101.83.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42ACC606A31C
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 12:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42ACC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=fWHhl9+T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n6ZVVW90WrqhYoN48F/mSvLchd/Qa1iYNxxuVYYW+HYVYxMHCzsUaNdEJdEdkGgnsJTxeqp1Kex+w6ZoNbcQg48gNGFCxwPxNgVBwLuGycsnzxl8ujOqmV5L/9/EbMlQWOlPLWyDHhTE469uVPdukrwTn3++lPeZqL3qP3M6hQ72/pRu/9VKfhcHvfcjopiPYJL8FEBbPjrkkQbrPnCXmHtblczs8T3uLEgnmtIBpjgaScYxARuPXBSlNjWz4Lvbw8ugi7CJIzqqdP6pLaQlsplmHdbjc6UwDqfSRA2uate6i0JMqV0ID14lPNVCwOYycJYpgYp6JQ63i9F5EbPupQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9l82kDbw2bolndfAddV4KOW0LeiFDqekhfPD7jq6mEU=;
 b=UXXQIJh55KrZL43mqcj0KX/Ztwib7MYBPIPRIjD2zxVfWvaxUzgtKOVKC/NVz0Gjch+NEAyCECCMbqBrb0v28YWEPn3LiEmsKSVvVOyGvxQ2dujJRh1PemRZqDsReA5gBYQdAgEiHoSi9XAu3W5NpqwKMy7wZU4U6xsHCMX/XoHx/SY3KF1B1cZpa70cSl4i0yxZYOL/ju/VOesuPw4Zjq0sSsnd6+N3qTbd7RpOW3dkIkEUnOlqxYIwurLj0oEfK4UDY88mvrdoaqRJjIkfm0RLQnhDRgFpbrwDGmOIUDIVW0w2bYYUpK0308zJJ+wVF5p3dKptXXv2ZaA5VllLdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9l82kDbw2bolndfAddV4KOW0LeiFDqekhfPD7jq6mEU=;
 b=fWHhl9+T12Uv33osUqiq0KQlRWEBAHY84zgF8Qc3QXhWPjn5CmkXj4fJDvFeFFuhSW6Vv6ONe2FN6gr1NRfy+LtiOy8tROhGQjHNfguKg9+wM7R+FCHwv/EJibf8HgLFHLi5Z3rkQUYzwr7oQOc+1RsggR70yJclGnxieAoPEybJmLTszMKf1VwFwAnEZpEb5qHtFkCxKjcm9g8RkvhxAbxllcw9TWhf/YOvFhS5Yvu2KlqUzGTblNG8ol3tahxSz44dQq1bQrVbkI0O2nM3m5hz4ae9dZxPvXu2WyTPka+gxB7kvE1zBk78+QiYht9pDfSWwoX38lzRQsYbSkT5Yw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAXPR10MB5541.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:23f::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.7; Mon, 30 Nov
 2026 12:05:10 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 12:05:09 +0000
Message-ID: <d1bb6941-ab71-43ba-ab35-de21e09b9293@siemens.com>
Date: Mon, 30 Nov 2026 13:05:08 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH Dovetail v4 5/8] genirq: irq_pipeline: Decouple
 kernel/irq/pipeline.c from irqstate bit definitions
To: Florian Bezdeka <florian.bezdeka@siemens.com>, xenomai@lists.linux.dev
Cc: Philippe Gerum <rpm@xenomai.org>,
 Tobias Schaffner <tobias.schaffner@siemens.com>
References: <20260707-wip-flo-v7-1-arm-pipelining-fixes-v4-0-057b8af5a2ca@siemens.com>
 <20260707-wip-flo-v7-1-arm-pipelining-fixes-v4-5-057b8af5a2ca@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20260707-wip-flo-v7-1-arm-pipelining-fixes-v4-5-057b8af5a2ca@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0235.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e9::6) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAXPR10MB5541:EE_
X-MS-Office365-Filtering-Correlation-Id: cd5e67ad-d996-4b86-9f37-08df4eda2dfe
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|55112099003|10067099003|56012099006|11063799006|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	kHJtdorIsw3a3Z1Apv2DE+lrBVBs3I+fMsX7Q3RpKxSvto3kEcEaUqFAg6mnHx8h3gvSGHJW1v9m6ncXai39NxioQthbUB7A0/12bpXrVd79oh5Pe4GQ7PnPmxbNJLyMt4bq/gii0cePouT8OwPTvym5B8rXkejQP+jk3SqE/mQ379YwRvbytPqww4L7OYPmuuX3BqQJeXT2WguIYa6U9tINvAcby9Flafg059iS70k/UJr0d7bljfwJ+xJdSvzz3iTDuce6wuonowfkx+27BSznMt8ggP3yk9MGRHkX+Xq8Fo+Wz//gcwHW0UOE3hmd1e+9Il6NoHf5+w+NN69PZt5UT/i6ZXK9lDIzJo8E33fylVl0xamab+LaynHiOwSlk1fiBv6qzx0zU2FAGuvMq4AEmWfddoH19/yF6p0IY9x9q1ILakj0QbfCDMaC4YBNFrjRA8DzcpEvzsisXlXBNAUm7r/MYCVZdo9xcunX1EUS4itx9PbH/Ntifk0N7iFyfTLN3NgsDoNbPFvZuefaO7TSFg64CqnmW4HBMSeDkDxmGJpLhDySD3Q+BEOnEX89S6+fbw3pi52OgAvpDCb7q5updhFIDk9E4AJS1kEARiHaF2qoil8RVjJDc8GfmeafTh7H8R3v4Mnjzpu4HPW5UMFz3w490WczyFuExzUkCj8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(55112099003)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T1l1TmgxNTgySXVvTUhUVlBTeUtFeFFMdDQ3L1plVElTVzMxcitJMU85Q0Fa?=
 =?utf-8?B?Y1JhZnNaZDVrYjMrY28wbHMwT2c0akhBMk4zazdhT3hPUE1YQVZtT3Y3bGdn?=
 =?utf-8?B?MUdjYlBkbVg3aVEwZ2tZK1g4V2VBSDIrZlV0bWFrcFdldSt4WFdEVmVwaXd3?=
 =?utf-8?B?V3VqVmF1c1Jhb1FYN3F3WWVydGk5ZHlyanpKMnMwOFUxYnZHZ1dTMEhhK0xP?=
 =?utf-8?B?QkhnclljWlgydXVxT0h3cXhDbC9Edys4YjN0Z1IyeE1XMTcyUlQ2Yk50cDVv?=
 =?utf-8?B?L2JkZ0R5MGl6V1ZXNTl5TGRLalpROHhIVDJaaEdLTC9UQmlWNG90SStNdXFN?=
 =?utf-8?B?OEV2WW9RNm9hZzJVZnhiNnJETDlxNk96RU5jRWlRZ1g4RXl1UkxNUk5oalRZ?=
 =?utf-8?B?ZDVSclN6TTRONTN0SDhHczZFTmR2d3V0Ynh5NGVtaXREb3RIYjZocXFNSGlJ?=
 =?utf-8?B?WldXZzkwNXNhVlFqQkk0RXZUK2U5dDkyTi81d0lGQkFsSFhFaUZxVUpyUy9n?=
 =?utf-8?B?cUt0ZUJKRVRmdlhZMjVHZ2J0YmZjTTJ2K2Rta0hiU2tGektoOEtOaGlQRzU5?=
 =?utf-8?B?Szd2aVhrS1pzdFVRcGY1LzI4Z1FkNXhLV1l1MS9YN3N5Q0pXWWNtRmtFR0Ra?=
 =?utf-8?B?dmJZYTRCS2htL1Rlc3JyNHhGYnRMc3R4MEJ0K2o3cUpvN2kxa2w2dXoxaUlU?=
 =?utf-8?B?eWlPVS8xVEwzdVg5UXA2cUNTWjQvWHJTdTVwaWhmbVlsWnhJeDhUU09DVkZM?=
 =?utf-8?B?b2JkWU1laVBQVHdpeDVjbzg3cUJQQ25kWVRwVUdPa3BweFBWK1VZclFtdDEy?=
 =?utf-8?B?Mk9adldRbFBSaUhFNFBQSWhXNzhRNEY1dm5DSGtNUEVKS0dXeXlBS1JzWHlD?=
 =?utf-8?B?RE80ZmEwNDhIcEc0QnAwNmEzRnVNcjBESlRNYm5xQzczdEJ3MVIvUmZiNmNj?=
 =?utf-8?B?UDRJQTdtbEdObkRsYWFVUWx0dkg5MVZDeGxCOUI2SWZMcmlvek1aRmpITUln?=
 =?utf-8?B?SFdrVVRvWnVKdDh6VnZ3Wk4wbFcyckg1U0lzMGpkaDliWkZJSkh0eUpwd0c3?=
 =?utf-8?B?YWhJb3pKcmx6ajhYSkFEdjFLSThvcVNjTmxBVFpvd0JLRXRnOFhpT1JWbHlW?=
 =?utf-8?B?b04xdUVvSzZsMnZTRWFRamFlcTFHTGVVdTIrQTV4SDNCVngzMENPMzJoRXRI?=
 =?utf-8?B?citQSDlJaHlCWFZYV2R1SUgrQkU3aWpHRnZGYmtCV3VZUFIwamtxcWdUQ29s?=
 =?utf-8?B?RUtTODZ1bTdwQlVWZkluVFB2anVleXZ2Qko1ZkF6NEZFQ3dzb1pqQ2xGU29x?=
 =?utf-8?B?aDNQck1kYmpCTHQwc0IvMUI4YUpYK1A2N1o0ODJRRjU0NjBLbmFUVWY2aWtP?=
 =?utf-8?B?NENUbmJyRXZiMmp3ejNBNVduMVMyQXJOUkRhcnVCOURyNDZCc2JROUh6SU92?=
 =?utf-8?B?cnUwZEUvTlQvamdycmhCdk1VNmU5MWh0ZjdlZkVSdjJFd0FPWk1kSEFiaVRt?=
 =?utf-8?B?QUF6SFJkYzJmUUsrS2pJMHpPNU9RQUR6NWFRdFovMldZa1dLSXl5Y1JDS05J?=
 =?utf-8?B?VVZ6Rnl6Nm9UL1c3YUYzdGIzRlZUUlpTRThEbmlHa2g1SHR5QmM2Y1ZkRng4?=
 =?utf-8?B?RDVNYmFyU1Z0NmtzT0oxaGc2VGVIOVQ4ZWFoYnFFakozOEJmdDJrRDlhYy8x?=
 =?utf-8?B?L1R6T0UzSGsrZkJxbnFjdHRMNkJHZVlUa1F3S3BYVmtrNGpkYjQ2RVJVNnVm?=
 =?utf-8?B?a1ZsVWdtTjZzV2tRbmkya2lIV1RobXB5dXBHd01VcW55WEJTNmtvMWZrMlpj?=
 =?utf-8?B?aU8wVzAvWS9xeFdhSVRYTEZRdVZHb2ozNFJab1NRKzhnMW9ZbTVPVkNVT2Fr?=
 =?utf-8?B?a2l1WDRwUm12MkRTeExrVklJaUlMWHRRUnBmYmZOYVRXdnhZYmZxZWNLeXpl?=
 =?utf-8?B?aTFDbmdEYnJINVZGUU9rNERoNWhxNnB1Q2FuSWdNY0l5bDQ5bVVoY2JsV0Ny?=
 =?utf-8?B?bi9pVHI3OUFlcWJtcjBTMm96cTlUeVdvM1MzYkpnTjZYQlNFRXh0djVRVVZi?=
 =?utf-8?B?RE5GRytwUjNHY0wwOW9CQVowNHdoaEVSVDN4UzdkVVY5aWVDSWZ1R2NVaHc3?=
 =?utf-8?B?NWViMm1wbnArWUpFUU10WE9pREZ6MGp3b2JGS1VyZUYrQnc4MDNFdld0N2Rt?=
 =?utf-8?B?RmUvQmtjVUJnRk13bzI4UUlha0pFZlpiaDZDTFg5c0lVMVp1NmNOejdiNkRj?=
 =?utf-8?B?ZXJhU042dy90bXljWlhhQktxOEtJWU55Q2tsTjB6TGRZVmpNUUIvNHlPNGJC?=
 =?utf-8?B?TFdmem5LN0xoWnFRRE9ESUpCWVNpUFlwRzQxNWhoSFFSWVkwRkJhUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd5e67ad-d996-4b86-9f37-08df4eda2dfe
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:05:09.2739
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F6O9gXeomQk2oMgRyUcGQgysBoeBROWzkomG3XCRhoHbR8tFAVGLcZmRSQ3ZvMDGKKWqi34ZpWoyfnwpoqgyCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB5541

On 07.07.26 11:50, Florian Bezdeka wrote:
> This only affects architectures where CONFIG_GENERIC_ENTRY is not set.
> 
> Moving the stall bit definitions into the architecture specific
> implementations allows re-use of those definition within the arch
> specifics.
> 
> Moving the defines to include/linux/irq_pipeline.h turned out to
> trigger a lot of trouble as re-use will live in asm/ where including
> a "general" header is quite hard.
> 
> The platform independent implementation will now need the following
> arch specific hooks, all operating on the platform specific
> struct pt_regs:
>   - arch_kentry_test_stalled()
>   - arch_kentry_test_hardirq()
>   - arch_kentry_clear_irq_state()
>   - arch_kentry_set_stalled()
>   - arch_kentry_set_hardirq()
> 
> Signed-off-by: Florian Bezdeka <florian.bezdeka@siemens.com>
> ---
>  kernel/irq/pipeline.c | 20 ++++++--------------
>  1 file changed, 6 insertions(+), 14 deletions(-)
> 
> diff --git a/kernel/irq/pipeline.c b/kernel/irq/pipeline.c
> index ced7003a8444125ff38d71bf867ce34cfa0235f1..de401973c623017347468e429e19b45d4b069524 100644
> --- a/kernel/irq/pipeline.c
> +++ b/kernel/irq/pipeline.c
> @@ -1401,33 +1401,26 @@ void sync_current_irq_stage(void) /* hard irqs off */
>   * in kernel context, indexed on the current register frame.
>   */
>  
> -#define KENTRY_STALL_BIT      BIT(0) /* Tracks INBAND_STALL_BIT */
> -#define KENTRY_LOCKDEP_BIT    BIT(1) /* Tracks hardirqs_enabled */
> -
>  asmlinkage __visible noinstr void kentry_enter_pipelined(struct pt_regs *regs)
>  {
> -	long irqstate = 0;
> -
>  	WARN_ON(irq_pipeline_debug() && !hard_irqs_disabled());
>  
>  	if (!running_inband())
>  		return;
>  
> +	arch_kentry_clear_irq_state(regs);
> +

My AI was scratching its head over this while reviewing
arch/arm/mm/fault.c across all kernel branches:

"kentry_enter_pipelined() returns before writing irqstate when the trap
is taken on the oob stage. mark_trap_entry() then demotes to in-band,
and fault.c reads that never-written slot through
arch_kentry_test_stalled()."

Valid point, think. Move arch_kentry_clear_irq_state before the
running_inband?

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
