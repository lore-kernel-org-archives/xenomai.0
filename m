Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796279865;
	b=0YarZX9gfDk6XBD5MYeHAhtJBSPThTo6NovnglYdIG8RI1gEajAfEsodE1qYV8O8nKfk
	 yjhb1Jp68OYUHF8nISqRc+Rd9Nje5sNx+e4QnwM+i7KY6BIP1QzohBxy3Jed+dAUtbVXf
	 4jGCi9QXz+/t50C62HZMP93bRWZ45SuEvEBm0RR7a7dfGlFXdspKD1D6F8OD3ZHbecHMF
	 y4uyXGmwzq+RE8UEEMcoeecRoAl6omFLEOExA/tgWCl5AUN63E+/FsbW9IrfRWLBo8+BE
	 hbAxYLtqkHQ3jrc+jzvnp6+d4ifw8B48BX/78jvvQlOH9GjMZGKfPVixRcmELUluIvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279865;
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
	bh=qOVUTIjrKJ9o/yuELN0i8piTJzLkqeKp5ErhkpW1FfQ=;
	b=oZPAnyJCxfpL/CxZbx1Ia4jteK/u10fy63M5ydBSmtkRp53L+nE5Rzy4Zzg4oClBR7ee
	 fn19o0R0OByEjM1pGJUJp8yogCF6oFa3ih6NzP8tcsV+nbBVxeS4+NC+eyNCnp2Ea7Yqg
	 42rZMOR/xAKRS9m85IOAM4QgL13flkCIKB1NveJwxNWFO9Wde8zgj0oFpYyGHeSMk/ZGE
	 WFqxs0AbznWOyA14ebPTKdIh3M7lR7zFP1VJ4VGC+8QdT3urJu9XNt0i4LPrXe69U5Ney
	 ndy+x0W1IS8A/khyamQ6HsEdwFvzhyjEtHK0ZA2PIm552h/SqcQ3qQJKalIsGCXSTXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b="HHx8geS/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.18
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013018.outbound.protection.outlook.com [40.107.159.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796FC606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 796FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=HHx8geS/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YGzQdtZl22TOhTDSoKRRa7XK1ZGYwiKsYopEM70ZDvFBfoUC96fypdXBBMKBFSrBjDfK2MOFyTyu02MMPAsU7slytW/9NUogblMwVhthXO1m3Fyia2sZ+csFsZuNoJCh2dwT9cVwySfxqP2ncGEpQ83esjbubTDL+rWTaa/TpLSkB8jmA4jiPwA78jkF5pikfm2HPxCU1DatAhmcHqNJxmBOy4yi8I9bxaKtoP4umjf1t/TUAtMO9uerx+dnF4ixWS0DAW9ZUmxXmWCqPhA+tF4gPfPOfIrGPR1m3n5I8TYDsuf7kNt/HaBdp/Ss85WyZBEpT55Qo4NKX6Vphlb+dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qOVUTIjrKJ9o/yuELN0i8piTJzLkqeKp5ErhkpW1FfQ=;
 b=nx15VJMOIhiaelpT5fQ7Ye/AmPIwhL1Ch3DXsdxe2/icdJlg2MNstSf6Yl6vmagfRFyNQPTlIN7AvgJCgBZtCgpKYJ7USXPBVX7lSb4IYu4WW/e2GfunD2iIqlY3Tl1cmhy5pT+9h+47uAlXReVBw7qeshJqlXg/Cv1iHsU2DhUEDuzZrJuh+vEpufq/TdHJQaEBG9BfZr9eLFfrnlfmH6hnAGLd6dzNrUhBHQSZp9L+NAe4owSsrhpfO0OPHWNL/hFsV0yhnsFg/0qER5PqUsaSOq55uYs2B24ZgNoc/lgRk5HE6pkEt7rLckhr73x8UFFZYWBPUE9w5oOtxQ4nYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qOVUTIjrKJ9o/yuELN0i8piTJzLkqeKp5ErhkpW1FfQ=;
 b=HHx8geS/pmCqKIyw3PFFMcCM+gSZacMnuAq/Fo6E+ctdZDog1o0gSDgS2bQpIssATOS9NbyqGmxc4IWV2e7KpTlWktnnlpCi31NmWN9RHv6dtEeXdNpaY7TmIhIRXXLxSx3D6bnf7z6pMbjF4h+aX4sss9cw+z/81Mbw5haZ/qRQqq4uERQWnFZ3nLbqQM50P1T4r1Fik/t0FXyuTiTMi7e1qzGrQ4v2z8q29tBHnk1Y6w9gmnDX1xcB2IxHYPk5oIMah8RAVqzYcb7oN3TQ1spLjfmOL3JxPgNA4jtV+z3DF6M+FH0ZP4RXbCm0xK6voy7UPum1Tr5+9FWmlFenoQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by VI0PR10MB8498.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:800:235::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Thu, 3 Dec 2026
 06:37:41 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 06:37:41 +0000
Message-ID: <2b910e74-f6c2-4207-8ac9-763b977e95b1@siemens.com>
Date: Thu, 3 Dec 2026 07:37:39 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC 1/3] ci: add lava-ci container to run LAVA
 QEMU jobs on the runner
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>, xenomai@lists.linux.dev
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
 <20261202123559.582019-2-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261202123559.582019-2-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0087.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::11) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|VI0PR10MB8498:EE_
X-MS-Office365-Filtering-Correlation-Id: 8fb367b3-b982-4270-a38e-08df5107ee10
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|55112099003|10067099003|261026121527099003|11063799006|56012099006|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|4143699003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	opYeXRF92yP3rDav/4lVrc0MEgrnCDGE1UZZgbk4iygxphPWvCEdShjRe9VDBPxn6mtWRlfGua8Iwk2wGiV+n+OscSgixFHXYfnNoq5vkYJintix1/Iv59bD9jffS7QiirHI6B0HqBcP0/wXpvazOWvmmdk4zMoUm//ncSBf4rdqtNEdweGJY0c7V7HjMn3vLO3ctHyt+iZ0pYBxfPLFSAHFa6jyadbkC/9dhjq5wsv46/iVAgOk9t9qeSFoXGW7QGrOBZxh0xwxYsgHEZeV1kyWAv4anqmSzkhSX8HxZlDh/Tggv95Tci/pb1L55k8KpjGuXP3gd5nSKnZQrQdEu6SDe0wXCKBz/ZXbTUvamjODyNe5UFv+eAM4DuAJCdTZIUTAFd8jR7M9vPhWDx5OaqvhtPRg8F4i4mmRBConPjTb0EZManpCVyvwJal6hCpLY+meaBNgy2FHGiUFff7zigiP7tj5ua3TkH9tQvJPZP95QEGNSmm8YeJ+lLuE0vUttvQmsV+xjmcAGemrYrs6J9rxThaNUxwXhGcctNp7K4itn62+aHigwOQxR8uQGvuYhCm0teS15CfXVm29nDOvqJTjl1z6Z7YtnqhvnAH3QCFEjw4viJkZTZ217ICv9Y1J5p/X9llaLfbxH0fUSSF6+Kt/Zw6GGVT5UUsw+AMagww=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(55112099003)(10067099003)(261026121527099003)(11063799006)(56012099006)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(4143699003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q2NYWDc1MUFxcXU3NG8ycGZBYVhWSG16aDJXUHg5cnowQVhrV3VUOGpwTEVt?=
 =?utf-8?B?NzIvelY3Q0JicWxZNWFza21tUDlZbGNkbWhhR3BBNjZ6MU1CcXBzNzU0OVZV?=
 =?utf-8?B?TXhLSS9haGlLQ0VnUHg2R0JTQXdkMHVVSXBSOHd5L0kyUkFQbzA2NVMvTGlp?=
 =?utf-8?B?MnV4UzZCVmR0WE95QmZKWmt0YXNsM3piMnR2aGxaemVTNG1wdHV6QUM0OTlu?=
 =?utf-8?B?cHpzUnFlaGtjM2h5KzF4TndTcVdhNkhnNVY4aGhTd29BdFRkZUl2d2RyQWti?=
 =?utf-8?B?VHM0WEUzZEcra1lzek1kbmJDSkwrR0ZkMkErOEJYM1ZRTnZ6TFhFb0JvS2xD?=
 =?utf-8?B?WlN5aVc0Zi9JWXlSSlV3NWFqTFFoUTRpamhOUXI2ai9BbG9uSzJBRW5Md01q?=
 =?utf-8?B?R0hndUxuMk9CeHJkVnVYQ2NKNTdGOUVXVGp3MlhGWkx2blJtZU95R2VKWTFh?=
 =?utf-8?B?TE5samdEdmN1cXVKZDF6SU92cHZRM2IzNGlHZkhtS2R5Q3ovbXJHa25NR3pM?=
 =?utf-8?B?RVR0UlBSOGNlM0VMMWtnTFQ2YS9obDFiZWtTdDFlOVFtbEJLb0lPRzNndGlD?=
 =?utf-8?B?RFc0V040NEJVUXNxMU5MaStyRzNzeGZ2TTl0QzRXOUhOUEFjdDhmMFRzRXRG?=
 =?utf-8?B?bUM2WEoyRzR0aVdFQ0JYZmlCUXlEb3FqRlE5K3BpNlo4aUQvWExKQmVqMmtn?=
 =?utf-8?B?Nm1zTm5GM2cwdWZOUjdtaEVUZ3c1VVg0QzJneER2M2VRR0wyc2FVZ252WW40?=
 =?utf-8?B?RlFheHdMN0JHb2NHTTlMS2xOYnRHZXh6UFE5Z3lqS0R0T2NnMzdwMVBsQk1L?=
 =?utf-8?B?RExyb3V2UldqM2FOVVZkNUpRMUN0NlU0bnVXN3lFWDRjdWcyTmJRZElnSk96?=
 =?utf-8?B?UTNhemtKUzJDbEdUcndxS0F5NEJZMmhXTnhrZUJYOWFzWHM4Z29iOEVrOE80?=
 =?utf-8?B?cHFBbzVCeGZmbjA5VERTZWM4Q3hQbnZ4bm9YdjNRbEsrN1RvUFc1SUpLNFJF?=
 =?utf-8?B?S3c1Vis5TFVYckh0QWhvUnRURWVuZzB2S2F5cDZGYyswT1NDbE5qZmNQTjFJ?=
 =?utf-8?B?dUg5ZGNsQWxWV3dKSExJNEtXVmVkaUNiVXJMVmFlVzZ5M0VtTVJPb0EvVkhD?=
 =?utf-8?B?R0MzbmQ0eERNMFVJWG5id1B0azNVSEJNTFRqZmpuRHk3em9JSTE4RVcxUy9U?=
 =?utf-8?B?KzkydXF3L1h3QTJ1WVBEdzltZThweGtOVkpvN0JyQWZmOEFXeHJ2UTNlK3dx?=
 =?utf-8?B?VVJDN1FJaWE4S3pGZlk1R2U0UDM0dDdWTTFDUFhhc2p4LzdvKzkzK2RZRTVn?=
 =?utf-8?B?R3RzSnU3Yzl2QkczZXpOVnA4Um9qSjlmVUo1S1o4YWNaZUk2bGthUnBmc1F2?=
 =?utf-8?B?N2lWU2ZGTXZUS1JhVUIxOUo1ZElTTkxvNWk5K002WFFyWGROcUZsTFRWS05s?=
 =?utf-8?B?Q0EvOEp5OVBLc0ZoN1crMFZzYUxFWlMvZU8wYmVOMmlDMlhNbnJ1N3dGMG9k?=
 =?utf-8?B?c3Y5a3JUaTExRklXY0FSM3JGRmRwQnRLNGQyeFBpSy9YVVhtaDNBQlhOWldw?=
 =?utf-8?B?Z29oVitYTFpCZjlJOUx5U2JjUW50TDk2dUZxZ3ZXQmhwa05MbVVNZFIyckVZ?=
 =?utf-8?B?cW5lQ1VpbG1lUEFwUzlTcXpib0MwODZzQmlzQTFRYVYxTGhVdlNFaXRzbEpO?=
 =?utf-8?B?WVlLNWd3aEtVZUZMcGtTb2NkZ0dFVDZ1aU1rZUYzbUt6cHhUWm85SUFqLzVZ?=
 =?utf-8?B?bVZOUU5vU0ptcklNcXZYR00xbXNvM3JTT1RRd0pHSWcwTHpYTXBuTjNieXE1?=
 =?utf-8?B?REJkZ0ZKVEVOMGNWeWVYSnliUHBwUlJrWnF0V2ZpdVh4SDdUOTlBcUxPWWFT?=
 =?utf-8?B?VWhTTUlXR3plS0hkdDdJMTBiZ2dBRi9nZWYyaWhPRmt2NjVkalZ1S3d2SGxn?=
 =?utf-8?B?Qkw5QlJRaCtKSFBTazNiY3NxRThSMDMrZUJXK2Nwb0NxZ1VvYXF3Y1JBR2kw?=
 =?utf-8?B?YkhEK0N5QmhSOFZRQk8vSjdVTzhEMkxHQmpIR0REZ2JFZ0JGakRlRlJzWWtr?=
 =?utf-8?B?R0RMVmp1WmdOU1NKY3c5eEU3WlB2Y3FWd0pjL21yTkZ5ZDFJRHgrMlFSNHoz?=
 =?utf-8?B?Z2hpZVNIK1pRZ1RuQk81TmJZS1Nla1FvVVRRemdjaElFODVLNFJWSWtiVkc2?=
 =?utf-8?B?NFhkNnd1T0t1ZlpsMmtqQzlzc2g4enU4WFBnNnQ3SGhYdWlWTmJoSDI0azVn?=
 =?utf-8?B?U0tpalB3dWx3bVp3VENmVWxzV2hGNW85clpSRHc2anZrZ2ZFeU1sL29PQU9p?=
 =?utf-8?B?R2NpdHVycDZyU1A0TTh2aTZ2dDBtdFNScUw1NHl4aGRNb1hNblViZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fb367b3-b982-4270-a38e-08df5107ee10
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 06:37:41.1281
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nFFNphmgn7QU+fsAJ2lZJP6pD1bKub5/IfCPgwHo/xQmQm7z1p0cj6j9W7XaEkLNPavzjhFedy4Pmo19UGbrIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8498

On 02.12.26 13:35, Quirin Gylstorff wrote:
> In preparation to run the QEMU test in directly in the pipeline to
> avoid the bottleneck of only two QEMU instances in the lava lab.
> 
> Add a container with lava-run (lava-dispatcher), the QEMU system
> emulators for amd64, arm, arm64 and riscv64, the LAVA QEMU device
> templates and a small wrapper, lava-ci-run. It runs a LAVA job
> definition without a LAVA server or worker, fails on any result other
> than pass or skip, on a failing lava-run and on a run without results,
> and writes a JUnit report.
> 

Do we really need another container here, or can't we extend the
existing lavacli-container to handle this case as well?

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
