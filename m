Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388810;
	b=hdjAwFGzXdQVYJm99pWozKENVqBPOG4V4DyfJeFcIfB6JGOCZw5T0xwOrtnQ6mp6jEk9
	 M3FelADf3I7zZlr0bWJOHzAa+Dg6yJHXjdk93qtD7pdY+Q5yjsyByPku3MbUuGfirxyfZ
	 0xKG5Poo/nGBWax/4CkMYvtUbFtfviOdSDyflE3Yh0Y82CFvXpnTwRGYjXsjc4Z4vnyFY
	 oChtIjeXYM1t7jDVemfcAdzSt9xQ0UIk6KrG0Bccd2UZlfo1gF7Gh1yOL3V5bF2F+7yLX
	 IKC2TX+6jVrw6IeiWAdPtDWJGRIu6pKz9vN2WDjCoC7tjEyyaCS1UY/OFsSw7O1dVLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388810;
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
	bh=cWfe9jQJDXZrxJ666NUho/PlL48ejUflO6TBGYR8dDI=;
	b=nQXTsrAvfmymc6WoTCE+ceNNNCAGcr69/l2R6vHzj1rMxBtMLMCfRYKUx2slPStPg9rT
	 7pwRCvT1JPv0tGmny0ERYB+uY5HcOaJJLHcjZIM/52ZA2hs/Zg5x3lrsAoltgBxOx5T0c
	 RIfOzUpezxHfkRHNCJJa1S3d3x6kqH1c1l7/yzDVqdMaq/+tKmPOylq77eLPOjauAZefw
	 UttZHMT/6ivtJ9HLFARPe+x6EqntIKnuDbx3oiwfvFt0651SgW6WcalnrWwH6Okc+NZLd
	 TXcSfnKoniEH3GEtT1L5WPtCNmnVn8hXBXpcLcGEYpr148Df7H/24O14QXQRZH1WFNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=kkcLG2zz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.28
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013028.outbound.protection.outlook.com [40.107.159.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB67606A32D
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 12:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB67606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=kkcLG2zz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FZrE6jNcqxyOpogkH8o5L7UA77awXR2NHh0ShMl5qrdrSPKHAEMCtOq2A5yzq8wNFD62niiEiysN/l7WaLD3PofZGWGAyX3EMvMNyh+BNV4ZkHfTf6Kqrx0Skted+sa5CmNBd7d33Hx8UROEmgdMNu0bkP+vB8IIru6dG0GKY/hKjAjCa2ZCVhTnX+wCIZKJk37Rxu/a1nnlWuG4u/I7w7AnzLC0C+3E/OAcGCqnjJFnQflsIeedRHzpZLvXhWWYsJ/0iiI0zFEQm1ytv9KO6zLI2YUubVabwAD7wASYkaZiQg+oS2OYHs5NzLlLws3RNYFsZHS4I26xpYAm2kleXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cWfe9jQJDXZrxJ666NUho/PlL48ejUflO6TBGYR8dDI=;
 b=onuLwm+iV6xOzRJfSJ1tT6Wmp7WG28PzI8JVI4E/6huDOrceJ+K7/oNddaZZNV8axvGe9CCk+g6//2i7Bm6+7IgBPjyFU1K7X1N/9Jg5FIinJ6DBMnDlRhIUQkqYxhsIisyhS5UeEz9RcSMxktH5FczsIWljknlS7LicVXGrssBeJwD4czC5gJibc841z77wGIHbLFdbh39bu3mJoBKZ2xRj8SnR2UTukEky7U8Kfe87yGyMIiL0okZhyB/r5T29FP7YfX3ij14MWDtyaPY3kWDqQV2wvb0DyZY0t/hbi3dEBzjTt+bPo/3dPiK9IsW6qG1H18AWwF8KlPZdPbqvZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cWfe9jQJDXZrxJ666NUho/PlL48ejUflO6TBGYR8dDI=;
 b=kkcLG2zzztEnvOpBfKdt+V1dveyf4mtqndZHKm1kz5knX9EQBvmUSA1yq4fj5sVKMl0aYTo3o8ePaGVbB6vMAQgGfIcD4SfoAZ1iWuShZuTjtAhou975pv81xyZcwehWfrBeIKlnObNVQDZWsTWGdieBSByb4SIStKG8yhzJAcYo3LzFVw/5x0RcMCEQ2UnGhejyeuOAV4y2N0lgfFOe7Ey0uvqjdvg4bzj2WnMHCq3fqG8w1fWYropwYopBFOqjVqi5aOYpmNiXAq1CHy2eYYB7CcbLPnAWe1v7uYrGrD74wglUOhvP3WXzNc6SM4KTIM92nrNe8JtT2k2Loq8mvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PA1PR10MB8641.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:451::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 12:53:26 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 12:53:26 +0000
Message-ID: <46411494-5d60-42f2-b36e-c3dfc4cbef52@siemens.com>
Date: Fri, 4 Dec 2026 13:53:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 2/3] scripts: add a worst-case latency
 report with a regression check
To: Tobias Schaffner <tobias.schaffner@siemens.com>, xenomai@lists.linux.dev
References: <20261130125217.1391611-1-tobias.schaffner@siemens.com>
 <20261130125217.1391611-3-tobias.schaffner@siemens.com>
 <333ee2e2-6eeb-47c5-a859-5b7a8e489d65@siemens.com>
 <72299119-db6c-4835-9b62-368857f3b053@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <72299119-db6c-4835-9b62-368857f3b053@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0001.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1d::10) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PA1PR10MB8641:EE_
X-MS-Office365-Filtering-Correlation-Id: 69f73a8d-cc58-472e-dfb4-08df52059660
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|55112099003|10067099003|56012099006|261021121427099003|261021133027099003|261022113327099003|261021123027099003|261021135927099003|261022105027099003|261021130227099003|261022115727099003|261026130827099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261026135527099003|261102123227099003|261009223027099003|5023799004|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	XxQoTM49fHPh/JYYK9R+9/Pu8odHGniqcNoHg2byjE6FOrEAVCZLiiENzOq8BoC/3pZWl606lUPaSotgOsiqv5wUSOBFMddni0ppy/QuEGl67gA6yIUJ1ApNC3BGyKlr5xrQQsy3Q7LwIOQD++lrzoIVZoFyB+SC9sjb8fFmPp7m/rGZc3vaQmNT38e8CfObvS15u46SDhet8efxchTR9ZEpYPXWwCavb5Q/mE0kMUs8qjkXafWMXYHo5b2gixGH9IzAfj8pvusNMH0mITrt/MOBqHEpmkF3Iz0qbk64rRfqWoeo9iD2rvx1t0vNo1n3REq74wUZOipzZSn/qq+mClW41UvER03C8vpIHistMHTk2dgdUSfXe7q9vrC864dC4jtKOceCVmod09cSpGzABUbBkKMttmpvEIwk08L15jAaazNvUAoMUJkW5xGBgnQN7QPfdrpKN7hhANwC04lqwLiPgucYtXeAf/AKtP4Pj2JlLjVisQt1/SIOh+XnuYAvr4e8LezJ1qMKzKqPpF0hOzvbk+/wIAfGqn1L1QYYOglwJ1Knnzt61PC37XwZERxEy68/9bznfPYUGEIheUf6x8hn7JBQCy1skiR4QSsUG1xsSdHWP0dLty9Kh/sPg3ioYF5GY2vGoLtTHp0ZUtljvzDkmhIeAA0MNf3weRiCmUA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(55112099003)(10067099003)(56012099006)(261021121427099003)(261021133027099003)(261022113327099003)(261021123027099003)(261021135927099003)(261022105027099003)(261021130227099003)(261022115727099003)(261026130827099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261026135527099003)(261102123227099003)(261009223027099003)(5023799004)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MDliQjlyMXlKbmFkdGZNVXBHUlU5WkpXZndmVURVMWJlalFYTUtmNUFWUFQ5?=
 =?utf-8?B?TlFGRHUwUDd3VWFTbDh0N3N4bnZXKzY1YytjQjFLZXkvVDdZakVpdkR1V0ZK?=
 =?utf-8?B?UDdSK0JkUFF1MFFpUytVM2FCNFIzOFV6cmRjaGhNKzJQVHF3d0JaV0dvaTM4?=
 =?utf-8?B?ZitlbG56anVUenlxOUM4bVB0aW9nT21MZ1RMK2Q0Ukd2NDkvSVZ0ZGNGQTRS?=
 =?utf-8?B?MXV3b1ZwejRRTDBkWmQ0L045alQxN1ZqNGJhcG9iSWpUbVR1QS9nVXJCUEhw?=
 =?utf-8?B?SkNQOEhQUjcwb2xkWTBYNEtndmMxTFhVZ1BkOFp2SDN1NEhaWnAwQ0JmdURo?=
 =?utf-8?B?bC9mcVFQT09MNVNPZURXV3V5VU5BdEhKOFFGUmFwb1dhVnVVcThGcnBRdlJn?=
 =?utf-8?B?aURFSUc5WmpxZWVvejQ2OXBCcEZkTThjSEFEcDBvcXVITUNtV1p5cUpRQWdR?=
 =?utf-8?B?NHorOXkvM3hCRk9ZWEw4a0xXK0QxQ1pCZm9zTFdobFBQOGh2Q0dQMGVFNFJY?=
 =?utf-8?B?UU1jenZyMWZ1RDlkd3M2TFhlMVpuVlpKT1lTQzNFV0R3N3V0a1kxUGdsYXRC?=
 =?utf-8?B?dUdUYjNudm5na2R4eTV0T0RlblFzd3hzY0JDbU9DUXdyNFZSR1JVOUJzbThG?=
 =?utf-8?B?UHphMUFxenRVaWZKTER6R290dmlwZnFKWWpKcG45UTlUeG9EMm9OVDN3R1dN?=
 =?utf-8?B?aytJazlpNzRMRFJCQnhQc3NBQ3pKcmZhcTduS3pOYVBTSWdicjFzTjNKbzZB?=
 =?utf-8?B?VUFzenhJWndMWFhJK21uQ1U4VldhckZoUkppSjhadnRSMXh2MlU1NDNQRGZV?=
 =?utf-8?B?bzhqTUN3cWVPd0gvTk5lbnhCZFVaRDVCeXAvTnhOejlSL1RsdG1PMGZMa1ht?=
 =?utf-8?B?cTJzekJyRmk3RkhOR0NBYzhQeEhlRFhncGJJWUt2dkR4UjVBRlZBV29PWS9F?=
 =?utf-8?B?cWlIQlBmcVp6YW80bk9UL29WYUptYm96VFZ6cXhPVnQrMjY4ak45MllyQkZ5?=
 =?utf-8?B?NERJY0prQ09KMjJkV21yNnJHL0tFd0Q1UDgwSHQ4akhFOGpxV1FIOThwN2xP?=
 =?utf-8?B?L2UyT0hVU0E2UlNSVTVMdmZienpqOHI5MFhNSkxVQlBnbEJ2TFc3djQwWXJw?=
 =?utf-8?B?WFRDNDN1QUZvZjNuUCtsdGhVMXBzSnRHT0lKTFFPaytPNXJXb0pHWkc1QUJI?=
 =?utf-8?B?NHk3TzlOd200RlBHemZ1WWdrZUNjbXpMNFlwR2JZNUgyQ1VzWnZwWnFsLzZt?=
 =?utf-8?B?VzJxSGxsYVZMeEJqTlA2anZxK2tBanVJZ3RTVE1welNTSlMySGNKVkFjdkNT?=
 =?utf-8?B?ZnpaemVrOUthWWQ1VTZMQTh1S05XeG85WE1ZcUNXNmIvSWxweGZiUldDYm01?=
 =?utf-8?B?YXhNTTdTTjVvcGt2ckpBTVd5WWROQTFNM2ExZlllK0RKQVpIZkxscVJkdnBh?=
 =?utf-8?B?OG16NVR3bkVjM1BWSXMwZXZqWVYyTG5kVG5FM0VlOHcxRHJpQjZRVzFGOWNW?=
 =?utf-8?B?cW43UUFiL1A1eXJOWGlWK0NoeTJrNHk5YkdUV0tNRExMUGk5QzhocWRMd0ZX?=
 =?utf-8?B?Z1cxRjM3UVE5REJoaDdYQkpVTE5sekdpT2lWWTVqUWwycWdaV3U1MjFUSEJi?=
 =?utf-8?B?ZkhUNHRuVk9JQkYzdzhIMFNKd2FndFRyWVY1Vy9kL0JEaGVzL0M5UXI5SVRE?=
 =?utf-8?B?NFhNcHNIMFl6aERReWhLVUtVSU95Y0E0NkY4Z1JQNVI3TXY0SUs1UVE2RG10?=
 =?utf-8?B?bC81dUVzWmpTeldGSUpaSG1QWHNYdTdFL3JjSkxTbDduUnNBemNsMlg0cFJ5?=
 =?utf-8?B?UGNDZDRvSEdDQjVkZ2IwOFFZeHQ5RTBBdGRHOGRMblNvcjFXTHBlSjVYb2Ey?=
 =?utf-8?B?aFZUaHdEWklOUkp1TnV2WlNxRVZSK2pKNk5XVnpVcXE5VmhsODdLVXdVQVR2?=
 =?utf-8?B?c1dkN2RERStYemFpLzIvMnVmd1N2Zm84OWg1MUtEYlA5bXIrVVIvYm1RNWRG?=
 =?utf-8?B?a3hUV0lmUTA0cFZTampyMkNPY1YyMHUxa0xMOWkwZnp4S3J0NkdabG13RXVF?=
 =?utf-8?B?NGdBZjhkMXVJdWRRbDNSS1FkVE9vNEpTUHRqM20zc1lPVzFaUzI1aitKLzZL?=
 =?utf-8?B?azlkVk9sMmhSbXJZQ0hRMHcwTWkyM2V5azBuaEZRdHZ4V3E1TjQxam9UK3Br?=
 =?utf-8?B?RFRRR0NxNXdvUWRjVWZCQWhmUXFJWEowSEI3dVUwS3Z5ckkwMForMDljY1pJ?=
 =?utf-8?B?OFBYU05FRVdQT0xxL1VBUzAyRjU1RVY1c0JuREZxWEtSclZUMnI5cGdaOENu?=
 =?utf-8?B?c1lZT2M5aVdhaDN3cENjM1JySDNFUzBIUithc3dhT2RNd0ZNWStXdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69f73a8d-cc58-472e-dfb4-08df52059660
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:53:26.2408
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oY5f1dh9csWVWoaYu6Kst7Z0kF34xj2V1+9OjvDIzGuqbHVkfle8JgAEE8AO+f9V1TNRTsnkNvwNobNVY8oGjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8641

On 04.12.26 13:27, Tobias Schaffner wrote:
> On 12/3/26 11:37, Jan Kiszka wrote:
>> On 30.11.26 13:52, Tobias Schaffner wrote:
>>> With LATENCY_REPORT=true, run-lava-tests.sh ends with latency-report.sh.
>>> It reports the worst-case latency of latency or latmus as JUnit test
>>> long-term-latency, keeps a history per build and job in S3, plots it
>>> and fails a run more than LATENCY_MAX_INCREASE_PERCENT (20) above the
>>> median of more than 5 results. Failed runs are not uploaded; to accept
>>> an increase, move the history file away. Runs without a result fail.
>>>
>>> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
>>> ---
>>>   scripts/latency-report.sh | 101 ++++++++++++++++++++++++++++++++++++++
>>>   scripts/run-lava-tests.sh |  11 ++++-
>>>   2 files changed, 110 insertions(+), 2 deletions(-)
>>>   create mode 100755 scripts/latency-report.sh
>>>
>>> diff --git a/scripts/latency-report.sh b/scripts/latency-report.sh
>>> new file mode 100755
>>> index 0000000..959fab6
>>> --- /dev/null
>>> +++ b/scripts/latency-report.sh
>>> @@ -0,0 +1,101 @@
>>> +#!/bin/sh
>>> +#
>>> +# Xenomai Real-Time System
>>> +#
>>> +# Copyright (c) Siemens AG, 2026
>>> +#
>>> +# Authors:
>>> +#  Tobias Schaffner <tobias.schaffner@siemens.com>
>>> +#
>>> +# SPDX-License-Identifier: MIT
>>> +#
>>> +# Usage: latency-report.sh <target> <exit status of the LAVA job>
>>> <LAVA log file>
>>> +#
>>> +# Reports the worst-case latency of a run in latency.xml, keeps its
>>> history
>>> +# in S3 and fails on regressions. The result of a failed job is not
>>> uploaded.
>>> +#
>>> +set -e
>>> +TARGET=$1
>>> +MIN_RESULTS=5
>>> +
>>> +# "lat max" of the RTS summary line printed by latency and latmus
>>> +get_worst_case_latency()
>>> +{
>>> +    grep -ao 'RTS|[^|]*|[^|]*|[^|]*' "$1" | tail -n 1 | cut -d'|' -f4 |
>>> +        tr -d ' ' | grep -E '^-?[0-9]+\.[0-9]+$'
>>> +}
>>> +
>>> +get_latency_history()
>>> +{
>>> +    aws s3 cp "${latency_url}" latency.csv 2> aws.err && return 0
>>> +    cat aws.err
>>> +    # a missing file means a new job; without s3:ListBucket, S3
>>> reports it as 403
>>> +    grep -q "(404)" aws.err
>>> +    echo
>>> "date,pipeline_id,job_id,build,commit,worst_case_latency_us" >
>>> latency.csv
>>> +}
>>> +
>>> +get_median_latency()
>>> +{
>>> +    tail -n +2 latency.csv | cut -d, -f6 | sort -n |
>>> +        awk '{ v[NR] = $1 }
>>> +             END { if (NR) print NR % 2 ? v[(NR + 1) / 2] : (v[NR /
>>> 2] + v[NR / 2 + 1]) / 2 }'
>>> +}
>>> +
>>> +# more than max_increase percent above the median of all results
>>> +is_latency_regression()
>>> +{
>>> +    results=$(tail -n +2 latency.csv | wc -l)
>>> +    if [ "$results" -le "$MIN_RESULTS" ]; then
>>> +        echo "only ${results} results in the history - latency not
>>> checked"
>>> +        return 1
>>> +    fi
>>> +    median=$(get_median_latency)
>>> +    awk -v w="$wcl" -v m="$median" -v p="$max_increase" 'BEGIN
>>> { exit !(w > m * (1 + p / 100)) }'
>>> +}
>>> +
>>> +# the history, with the result of this run highlighted
>>> +plot_latency_history()
>>> +{
>>> +    gnuplot <<-EOF
>>> +    set terminal png size 1000,400; set output 'latency.png'
>>> +    set title '${BUILD_IDENTIFIER} ${CI_JOB_NAME}'; set key outside
>>> +    set datafile separator ','
>>> +    stats 'latency.csv' skip 1 using 6 nooutput
>>> +    set ylabel 'worst-case latency (us)'; set yrange [STATS_min -
>>> 10:STATS_max + 10]
>>> +    set xdata time; set timefmt '%Y-%m-%dT%H:%M:%SZ'
>>> +    set format x "%m-%d\\n%H:%M"
>>> +    plot 'latency.csv' skip 1 using 1:6 with linespoints title
>>> 'history', \
>>> +         '< tail -n 1 latency.csv' using 1:6 with points pt 7 ps 2
>>> title 'this run'
>>> +    EOF
>>> +}
>>> +
>>> +write_latency_report()
>>> +{
>>> +    job_status=$2
>>> +    latency_url="${LATENCY_RESULTS_URL:-s3://xenomai-images-
>>> artifacts/latency}/${BUILD_IDENTIFIER}_${CI_JOB_NAME_SLUG}.csv"
>>> +    max_increase="${LATENCY_MAX_INCREASE_PERCENT:-20}"
>>> +    wcl=$(get_worst_case_latency "$3") || { echo "no latency result
>>> found in $3"; exit 1; }
>>> +    get_latency_history
>>> +
>>> +    failure=""
>>> +    if is_latency_regression; then
>>> +        failure="${wcl} us is more than ${max_increase}% above the
>>> median of ${median} us"
>>> +        echo "FAILED: ${failure}"
>>> +    fi
>>> +
>>> +    # the job artifacts show the result of this run also when it is
>>> not uploaded
>>> +    echo "$(date -u +%FT%TZ),${CI_PIPELINE_ID},${CI_JOB_ID},
>>> ${BUILD_IDENTIFIER},${CI_COMMIT_SHA},${wcl}" >> latency.csv
>>
>> So this is recording every run, never cutting off historic ones, right?
>> Not an issue in the foreseeable future, just to clarify the logic. Might
>> be worth a note in the commit message or documentation (see below).
>>
>>> +    plot_latency_history || echo "cannot plot the latency history"
>>> +    echo "${TARGET} worst-case latency: ${wcl} us"
>>> +    printf '<?xml version="1.0" encoding="UTF-8"?
>>> >\n<testsuites><testsuite name="latency"><testcase classname="long-
>>> term-latency" name="long-term-latency">%s<system-out>worst-case
>>> latency: %s us</system-out></testcase></testsuite></testsuites>\n' \
>>> +        "${failure:+<failure message=\"${failure}\"/>}" "${wcl}" >
>>> latency.xml
>>> +
>>> +    [ -z "$failure" ]
>>> +    if [ "$job_status" -ne 0 ]; then
>>> +        echo "job failed - latency not added to ${latency_url}"
>>> +        return
>>> +    fi
>>> +    aws s3 cp latency.csv "${latency_url}"
>>> +}
>>> +
>>> +write_latency_report "$@"
>>> diff --git a/scripts/run-lava-tests.sh b/scripts/run-lava-tests.sh
>>> index f8c070a..5a9b5c0 100755
>>> --- a/scripts/run-lava-tests.sh
>>> +++ b/scripts/run-lava-tests.sh
>>> @@ -82,7 +82,8 @@ echo "Submit lava job"
>>>   test_id=$(lavacli jobs submit "${template}")
>>>   echo "URL: ${lava_master_uri}/scheduler/job/${test_id}"
>>>   -lavacli jobs logs "${test_id}"
>>> +{ lavacli jobs logs "${test_id}" || touch lava.failed; } | tee lava.log
>>> +[ ! -f lava.failed ]
>>>   lavacli results "${test_id}"
>>>     # add test report download
>>> @@ -93,6 +94,12 @@ url="${api}/${auth}"
>>>   curl --silent --retry 3 "${url}" -o report.xml
>>>     # change return code to generate a error in gitlab-ci if a test
>>> is failed
>>> +job_status=0
>>>   if xmlstarlet sel -t  -v "/testsuites/testsuite/
>>> testcase[@name='job']/failure/@type" report.xml; then
>>> -    exit 1
>>> +    job_status=1
>>>   fi
>>> +
>>> +if [ "${LATENCY_REPORT}" = "true" ]; then
>>> +    "$(dirname "$0")"/latency-report.sh "${TARGET}" "${job_status}"
>>> lava.log || job_status=$?
>>> +fi
>>> +exit "${job_status}"
>>
>> I chatted with the LLM about it, and that raised some
>> questions/concerns/suggestions:
> 
> Hi Jan,
> 
>> - " A 403 on the first run blocks the job forever. get_latency_history()
>>    only treats (404) as "new job". The script's own comment notes that
>>    without s3:ListBucket, a missing object comes back as 403. In that
>>    case the first run fails, no history is ever created, and every later
>>    run fails the same way. Either state s3:ListBucket on the latency/
>>    prefix as a required permission, or handle the 403 case deliberately."
>>    - please check
> 
> a 403 leads to a failing job with the aws message printed which is
> something like: "An error occurred (403) when calling the HeadObject
> operation: Forbidden"
> 
> I would keep it that way. It is a sound error message and from my
> perspective it is correct to fail the job to make sure we don't silently
> skip recording without anyone noticing.
> 
>> - " Missing documentation. tests/README.md has a "CI Variables" section,
>>    which should list LATENCY_REPORT, LATENCY_RESULTS_URL and
>>    LATENCY_MAX_INCREASE_PERCENT. It should also describe the required S3
>>    permissions and the reset procedure ("move the history file away"),
>>    which is currently only in the commit message. It is also worth asking
>>    whether any bucket lifecycle rule could expire the latency/ prefix,
>>    which would silently reset the history." - ack
> 
> Fair point. I will add some documentation.
> 
>> - "History can't say what was tested:  The commit column records the
>>    xenomai-images commit, which barely changes between scheduled runs.
>>    The kernel and Xenomai revisions actually tested are not recorded. The
>>    pipeline and job IDs only allow tracing back as long as those logs are
>>    kept." - this is indeed a very important aspect to reconsider. Results
>>    should be keyed by Xenomai (cobalt, libevl?) + kernel major version.
>>    And we may provide some tooling to generate an overview over all
>>    versions after doing major updates.
> 
> Yes. Valid point and this has to be improved. I think we need may even
> need commit hashes of the next branch and cobalt/libevl. I will propose
> something in the V2.
> 
>> Then the LLM was concerned about the 20% - or whatever we will select
>> globally(!) - threshold. It could be too small for some boards, to high
>> for others. And I would add to that that I'm also concerned about the
>> measurement itself. We do the median over all measurements. If we once
>> improve some configuration, it will take a very long time to define the
>> new numbers as the new reference - old ones will initially dominate
>> results.
> 
> Yes these numbers and measures are chosen somewhat intuitively but we
> need something to begin with.
> I think 20% are good starting point to catch an increase while not
> failing the usual jitter. But feel free to suggest and discuss another
> number.

It's configurable, so we can start with it.

> This is set in a variable to allow overwriting this individually by
> setting LATENCY_MAX_INCREASE_PERCENT as needed. But I guess this
> fine tuning may have to be done in a later step.
> 
> Regarding the median over all measurements: Yes and no.
> At the same time we are picking this very stable measure on purpose. The
> main concern was the other way around. We want to be able to detect a
> slow latency increase over a longer period of time. Only looking at the
> lets say last 10 results contradicts this goal.
> 

Indeed.

> Sure, there are more sophisticated measures that could to a more
> complex analysis and I am certain that we want to reevaluate parts of
> this as soon as we have some data that we can take into consideration.
> But for now I would prefer to start with some simple numbers and
> mechanisms that are easy to understand.
> 
> Do you agree?
> 

When you add/document a way to reset the numbers in such an optimization
scenario, I'm ok for now. We will have to learn from what we get.

BTW, the visualization will not go infinite, I suppose. Does it have a
visualization of the median as well?

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
