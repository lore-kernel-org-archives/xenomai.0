Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281813;
	b=a3CA7ykFXuR1NgFTZHENFxaP3jCfYCihT9GqIxEWiYlv/rg+8b4zVEmluy/6MIcykXBB
	 4pDUSgUOgr3rg5NEan8EKxAUVke6seVkqAqnMfA3B5Tpd4lBRgPrnuFPXbvZJ5FQki9m3
	 Xky8qUyEBLbeIxVl8qmBP7L8BUNVbPFvZ1zrP3x6nkhpb58YzkXieDzHyDk4vPzlI0jPu
	 y84ivGCcOzI7BEI3zfv/uYFbWGRipja/PhLA3ZHjFNbsJtpkZFY4Jlgi6T+C/tw7eXqS1
	 6u1juiqLS9YwJM5M2TQSBgOm3oGuGza3XBv1s7jlWM8TBnd6RZGAR647cs4jMu76Wcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281813;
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
	bh=B5OSIKR9nzE7TmBjL5m3qvuE5Mi0R2+uTPmXkBZb4Ok=;
	b=pYk3O3toFywTcc6Lo2rA554bVxqg4rq5nPza1IHpH7bqx3HurX4znkBaWMnMC2d0G/FJ
	 iFMy8ULsoYeCibsJixWphZbrMBZKFkQhYf9n55Qj+crN73y2neVt88L4bh20eO4KhdTMn
	 LPNT7BAqdp37ZAcofhnPLqMlAk0AoAEsGJu5b9LtzGau3QVjRBp+Jd58mihsxd+yNQ6gb
	 /wURfZlNMO8wtFXUTprZzDUKFVhu7egA0nX4eswANlrTmqbWusNgxmVniJXY5fSPhw67m
	 pmGlmRKjN0CY6HhLsF87JWBeD94N4lSddaXKCu2CARZYQsnPl8q0RxvBopMIkw8SEMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=yMPnGXbq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.61
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013061.outbound.protection.outlook.com [52.101.83.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA32E606A32C
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 07:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA32E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=yMPnGXbq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qAUhZkJ0zbabs9F66ohef4Tg1rDL3TDTIOrTGF46hxOsQb7q8cRvxQCsk8lsw2yN5RrUoH3lCzpZo+zQqRYm7iT+plPCnxYq6uHB54T1caRjFbh5h2nNPLYHch6hXA56dztEPmYACWQB4HU3sbp/rSst53PFQCgDAiL8NIRWBdGjMrl5C+CLgG4ytUqny6bk8IivtkQBI2xwjq077tTLHjj9xcFUNdNaVxbX8UoTNf2rGz6xcTxbULkZW95txJaIO5btzod/hwKkJmPGe5ZRdtosp9WHR30LXkX+3/9zhm3VyRTjstB/gILZhOAOMxptQMrLmYAvKJQKrFJaw/y4yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B5OSIKR9nzE7TmBjL5m3qvuE5Mi0R2+uTPmXkBZb4Ok=;
 b=swgomBbrcyVJiv6VSY8gpLLqXxH/uSTHrfDsZBzMoO/2EjNpZ20glFmzIl22x3rQujRT37ZwxQOiFn6eyajJK6jcvml0z6ffLSF/ZsiJzeJGNju7ImyM0QvrANQsc+wTRJtg30j0UQJnixQAri4x7FGkDPoSuOAEtzhLpu4E51ZTR4B9JAic9ZA50uXxqHCTnhRyll5trrFKUn7T3it1xLV+X1Gcy0Gap9N7RXOfuoXzxYmoDsij6HEYuyUIbk+gLuDXl+OBZ3IudslvEVUosebkBRc16c3XUnRanPJs4dNj80/LRJnH0PZNm77UT9jYk6BiIS/rlmmAgWxQOxZdWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B5OSIKR9nzE7TmBjL5m3qvuE5Mi0R2+uTPmXkBZb4Ok=;
 b=yMPnGXbqTdlrhz8381JAtTBt9LdcwRu0dQ2XRuts+2XOcnjpx5ukt5uNys5gcfXOThA5x/1MOJcdwt+rlBiiwzZdYL9yMsYMa3Pv5BThknqiPK/KtR3jgxgxRlEVvrmvJ6TIfw4W0VKZdhReJ3lXoFI+dfYaGtj3CtUFbatKgQcPSHPnQOZuLm7SdTICLXAZrfuRY1txhmYC+IRK6nK63fIb4bNxI69P1iS+0oWS4uRLr4ruBZb8yGmLAkrkT2A8r5Itkh5MEzW2qH9spTU0Z6HVPIoyAw354T2HgCCpPZ40gCjzzViX7H/pP79xs7ZWPCzQxqsPnwJfQ0r60Pi8QQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AMBPR10MB906718.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:7b1::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Thu, 3 Dec 2026
 07:10:08 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 07:10:08 +0000
Message-ID: <e5cd6f76-f978-40a1-821c-11309f4ceb26@siemens.com>
Date: Thu, 3 Dec 2026 08:10:08 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC 1/3] ci: add lava-ci container to run LAVA
 QEMU jobs on the runner
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>, xenomai@lists.linux.dev
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
 <20261202123559.582019-2-quirin.gylstorff@siemens.com>
 <2b910e74-f6c2-4207-8ac9-763b977e95b1@siemens.com>
 <7287d9d1-64b6-4435-8f9b-1ccd232fe457@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <7287d9d1-64b6-4435-8f9b-1ccd232fe457@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0099.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cb::17) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AMBPR10MB906718:EE_
X-MS-Office365-Filtering-Correlation-Id: 26696acd-bebc-413d-5712-08df510c76f6
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|55112099003|10067099003|56012099006|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	JLojivOFYqTv4tghJqSji47Tx7M6OPFjLHODxWQ//1bMxpxMZfSNOPD+Tb04Weka+KCki55qcdIHcqHFfMLnD4jaVpxFZoLxg+OmWAyAap1izL5k4k+1aeUomTSbdJ1w9fNeN/BqFT39m/kHtfAR+idGO/VwaJFy2P+F7gDkaP0rZPm/5du1Dt88E+ruO4aovdimLEs4ydE/sb2NxVRNysIW6folhKLay3uJteZnNi5/AhIcgtYKMtdpQ/Eim1iBq+uOcZc8ItIym934Ln+UmaKuzgTxLB9wYPTRr3I7h0GB/9mSZgGCIjkvk3UsrceymI1258Jdw1cvyDFvbga4FrkGEJOSmU9+f+bnIeDLN7l6Ia51rv54zQYa9M+UVFDUD0MlUT58FTvRJHL6P1SSIdazoMYMNYbn0neWdLhLPoPa0AynDB2dUyvrusuPNQ4E1WEq8sv6QcGYEOqhWN9/4iigmH2S2Kew0qPolzsACPRk5zxpieYxYLrf/97FeL4QJmxNHM6215l7ns2cffTe/klnmYuIbU1kVrK4h2nhICuuuTuxPD+5+JhIbLzDqCBgkod9LBts+D/z3HA/ffFWsaZjZWrHCNAUl9IgwIyaCBBCea61/PL39Vxd3LPgZf4wLk/iPgc4dpmEOdrvbCbhyfo1JXTSl9sLqLRbrhRpZTc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(55112099003)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bW14T3UvWHdGQXhXamhzMElqblRoZEdQdW4velBMMGEvcVBnaTZuSHVwWDlj?=
 =?utf-8?B?anF4R2ZhdS9ySGZ5bUIyelBvZ0VCMDRTQkpHUWVOYlJtSjNveDE3WVlXY05C?=
 =?utf-8?B?b04raGtlVzdvZlFzdnBuZU0zSWF0V2NkQmdzQXhIQnJBdzZtSk1YZDNrRFNE?=
 =?utf-8?B?TUk2by9lVFBaRmtlbDZSZVJlTDdYWHJDek9OTElPT0J1Zm1RWlcvZTM2anFR?=
 =?utf-8?B?ZDR5aUE4czhZTGVoeTI2bm8rZnpZaFVTdlNUSXhoSGVCY1NkOEw2cFFrelBy?=
 =?utf-8?B?M2RPemZRZXYrU2s1aU50dU5CUzBmVU4vcUk5RmY4WWdnNnpIcWpQVUJKOWsz?=
 =?utf-8?B?VDJld0tsREJpaGc5MWlCOG1taUVxTEJBUzExSXhOS254cHhpSzlJekRHcWdQ?=
 =?utf-8?B?RHJDcnBSV3hvUXh0bmRyZkRBbkQ0OVU3RU5xNmhZUjVZMGVmcWsrSnh3dWJl?=
 =?utf-8?B?ZUZhSElRcEJJODJNSGErRmlSRmNKQ0FtdXpiWDBzSmtlcHlrQkp1V09YNmJF?=
 =?utf-8?B?QytrZEZoMFFidnBPN1h0SSt6RHMxYWhMb1VuUFRhL294VGphbys4ZFNNU3BD?=
 =?utf-8?B?dGIwNUpSdTRxdWwxU28vcURkRDh3TWdZTCt4WDhWTGdPWDlQYXhqOGhnaU0y?=
 =?utf-8?B?aytHOWErZWhOZHprU0FYdmJJUTRsaExxN29hdmRnTzhoNC90cStMa2p2azQx?=
 =?utf-8?B?bVBKdVdmV2VBckZaZXhad0kwcTN3R2QwcUpicjJ6VmE5Q2VGT2hobmxhZTM3?=
 =?utf-8?B?WWx2NFdMVWkreU1idlByaEorWXVZWHI1SFg0OU1GZnRYdmpydEhhVjNHT3E4?=
 =?utf-8?B?SUliQkIyZDBYSUVtTU9BeXh2SGVCZkZaZ2F2WE5NOEtzdDJwd0s1ZE9nSkU5?=
 =?utf-8?B?ckl5a05HL0prZUswK1BEWVNWK1V2bVR5azVRTXQzK0FNMGZFWm1TYTZjQTRT?=
 =?utf-8?B?bVI5TjFmaGdYLzIwUFdhV1o0eGJudEFzUGtteXZyQ1EyajVveVVVWUJVaDU2?=
 =?utf-8?B?anI1U0lYc2hINEpSNUlDeEdoOFFCMERVTVpOSkdkL0xCbUpmelNhTFJzNWhG?=
 =?utf-8?B?ajIwbzRBTnFDSngxazhiYkdlSTFHZWN4bkkvUVJZVWlKN1RYeHBRWVg0KzNy?=
 =?utf-8?B?OTVITUMzUVdlV2JoS1RqY3FWUHZrbVRheVhEblZVQWtKZ3RtT2owRHR5S3BO?=
 =?utf-8?B?MlBtZ0NFZ2lWYVRVMk5OcnI4N09tUFRkdktDaDkxOFJXamlsdkI3SjlNa3k5?=
 =?utf-8?B?SldVUUFtMHZNcm5hS0pwd1haMk91bEJoK0NkcDZmdkxEZ3NSS21CQmNDQWlU?=
 =?utf-8?B?QTcyMTRLV3JiQnhkdEVLeTJkNU9sRWRsM1g3TTJqVmo3YXNaOUR5VThob1V4?=
 =?utf-8?B?clZjS2hlS1FhcVdoS3grbk4xa0c0NGZFNnRkZDVXWTlOeTJjMFFoMDdLWTk5?=
 =?utf-8?B?TURrbk15eUt1VGdNekVlSUVkWVFzdG8rMDgvVFFlOHZQd2JRd0krNTNaOWda?=
 =?utf-8?B?SmlsYW1IdCt6Nm9qQmt4QzFFUmEyQlVtVTV5ZWtNUk5XZ3hJZXVZTXpxdlA4?=
 =?utf-8?B?WmRVc25MR2VXUGhlVzIzRFlxNUJNM3IvR0hDMXIrM2hSVGhzTUh1aWlFR3RZ?=
 =?utf-8?B?RE1Bbkl0cVdCcWNnVDIzc0t5MzUvZVZ5R0FpU2hzQkE4YnFIN2RRM2Ruczkz?=
 =?utf-8?B?R3lxam9QaWZuWmR2U0xxb3l1UTc4RVRFakxVd1laNmd0aVRobkxWY0Ezelk0?=
 =?utf-8?B?SzFObml2bVhKbEJDYjk4WWFMaHIwbllOQk5kdjRmZ2JaQWZGQTFZa0pUTzBw?=
 =?utf-8?B?WFh1RDVObGdubkYxNGJ3YkdPWUZrOU4waUFDOFR6Z3crQ0ZTci9CT3l4Z0ha?=
 =?utf-8?B?aVVCWmpRYXZ5bWo4RG0vZ3E4aHhjSTRXditOZUZNZ2NnbTJ1OEtiZU1TWlUw?=
 =?utf-8?B?bDVKcXZ2L2ZaV1l0bmNZUXpxc1EyVUxFdE9mUHhiR3BuRkw5Vk1VOCs5eEt6?=
 =?utf-8?B?czZkaE0wWkFDbEFxK0hINnNzMlJLc0FIMzh5N0lZTWtmYWFkc01yVU40QWN6?=
 =?utf-8?B?Q2JlQ0s2UEQzY3lKMndJUUlic2FmcmR6M2dVcDVRTUN4aSthM1Fqa0l5VFRM?=
 =?utf-8?B?djdTbFFRdm9oUnBHTUNQM1ZXYjUxSGpZWWRwSjZ6YW9TQkpxUGtXejFSMHlW?=
 =?utf-8?B?bWhBZExuNXFPcDhKNTdMa2xFNlgxTm5vWUJmeGZRcHRlYXNCQjc3TElQSjVG?=
 =?utf-8?B?UDNKOXZWUnpvUWRxcS93ZmR3NHJha3o4YTc5cEFWVVJRNEdxUE9NbFJmcGVJ?=
 =?utf-8?B?K2VjM1ZFdzNRS2tYRGc2R2dabFhlWk1qTlFwZTVqSFZEYlJxcFVLZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26696acd-bebc-413d-5712-08df510c76f6
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:10:08.8078
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U9+7imMip0WwXIxgWkxEzMExq+ybvIYVef33dWNmMCx6C1yufb6WGxxmz/zy6WcYo4iArCxCDjHtzKy/VL9ikQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB906718

On 03.12.26 08:07, Quirin Gylstorff wrote:
> 
> 
> On 12/3/26 7:37 AM, Jan Kiszka wrote:
>> On 02.12.26 13:35, Quirin Gylstorff wrote:
>>> In preparation to run the QEMU test in directly in the pipeline to
>>> avoid the bottleneck of only two QEMU instances in the lava lab.
>>>
>>> Add a container with lava-run (lava-dispatcher), the QEMU system
>>> emulators for amd64, arm, arm64 and riscv64, the LAVA QEMU device
>>> templates and a small wrapper, lava-ci-run. It runs a LAVA job
>>> definition without a LAVA server or worker, fails on any result other
>>> than pass or skip, on a failing lava-run and on a run without results,
>>> and writes a JUnit report.
>>>
>>
>> Do we really need another container here, or can't we extend the
>> existing lavacli-container to handle this case as well?
> I cloud also extend the lavacli-container - for me it was this way
> clearer. In the rfc it avoided polluting the existing setup.
> 

Two containers means two update jobs to look after.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
