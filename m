Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138981;
	b=g6NrSfZaWcx29D8X4XNyMaVVkiEqn3GuorgmCeDMZ0bmfVX7LBpro3TSAb/VEcEt4TaV
	 WxT5SUXlycrrb4im8N1QAmp7Zp36ljzM/Kb2igbnFZW+p27LoaHO6II3MIIwRwhmfU4nJ
	 ECHdhDcEq74PTTBXHMmonedvC3ko6BFDXYRFEs4F1AiP+MogJUSgJmv8rrfSXY60kYv+A
	 KKxG5kLphTt5sS4OAEJ/EZKZZkDt+IBzsM27kfMNbuZBgVsrPSlp3001lyPSqmEGQHL1d
	 3F4rGBQXsYjJnnPWoA1pMkfv0m9qmyxK62OxGUBqQ/Tdf2Y3rmyRal7ICUkvxEVxJHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138981;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=gcombUFUbH/G+xCh47jXT8S6xFAEJn1WtuSJmOnQjcA=;
	b=eA+Wt0UHOlbMe3ulVs5koAPVLL8DabN/lrZDU2MnU3SAipTq9hIKsNKK3aYuhkh2vykL
	 BIfwCXaSYOeK3MmcHe8bqrwLR9EImMciwk1yAJZ634WCRmZolf7NrGBwqK0gT6QvNKea4
	 Ktij24gOtB6zj4oBOzbeiC3lPVXeKFtgIpf8czmegvqHXlHvA11ooLsTK7tDkwu7IVQ09
	 jF38n4J0Mywi9L42XYYeJRW62iujto+w0gc7LdHc92pyvGlqBlLNRdDYPoISBat5dkZmY
	 26Ndff2Y+cEENvE1vC4V8z+O/qowdIm53C39/LF80X1YiZkI4CJ5v20hv0tFdqTkBmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=OVJzW2KE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.46
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011046.outbound.protection.outlook.com [52.101.65.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E422D606A31A
	for <xenomai@lists.linux.dev>; Tue,  1 Dec 2026 15:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E422D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=OVJzW2KE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h2jnvyS+jfxdcD6g3wI0ll5KeHvnQVueHkKU40j5easYcJKX8K4cIrozuwe40a8M2pbZ9vZbNojwYKUQe+RRMmLN+3ZuGC8wipswizOtys4bAQ8ytV2Tol7lkcytUxnTmyMz/dTlv5S4oaIeqt+A+Og7EbT9aS7BFJe5cfSqqI5Al9pc5efsv62NeebI9V3zuEcaTxRQ/zYqJpWiraCyukog0JZ0RqTzaPxgO4QA/ZuJc/urv9sSOcD/owm/CcuTOtTXOtqZd0h1kP7f+BE13lBQKyBjNSK0qGe4bvgNSqeiQO+GnWp7xlOUA4HCJAo0mk7Eh0lIY57wglo9WKgMZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gcombUFUbH/G+xCh47jXT8S6xFAEJn1WtuSJmOnQjcA=;
 b=pkGRFT23wglFCnF94tNZeLtZT3Gm7EhMwMHWcfgU4+DnBpiJEJJII1vu8yrcGvm+SJe0hCfn3R8gIj4hPNDm9ZjNOiPpxYNdzrF58uPE8YenjYtamRxC9zi/XBUPywrBeBHpOgYALm42YbvpufcZ40ORNp7nP+IyDu3sjN6xvyRdJ4XJwbHea7TGlktamhIcBvC5dYJrTPfGq7lxOYchqmonwzeuPbpngAflxoiG70R3Yri+Dxzj8yDiUdosgARgFDGK5XboCB/GbHDcruo4NplQ12UAH5p/NcH7xhweyVgd1EOBE3ctIBO/SRfIpp40jfw0YPLDftpHX6RRHze0ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gcombUFUbH/G+xCh47jXT8S6xFAEJn1WtuSJmOnQjcA=;
 b=OVJzW2KEPprLaM8liblByg84hf5mND3Zz6lcs0MPdAiXfkxxCSyUUF78Wfs7olVma8dv3dPxyIP54PVdvN4ZRzMwfU8WHrBmZQfc4LkoxgHYE7cFe+ZBMkYqDdj3G0DLzJU2A7IeRrCKCWQEHnVzfkXoWMjJ3H26QE7FGUfFLdE1WEfkcY0lQ5n2QbovHDKuyX/oNIW2zUgYZ6FkDkqQCE1zGfg2BkOkdbPzscAXheMbh/r5m/GKz2KtMV9QxqPv5AkXer6Zc/6Z18X2spt+OQOn6zUY9oWfJ3Pa5jXBpxvb4y8BvtN925qth/AX6E1Ah/Ob1iUFNzHGcxRJHEMKdg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PA1PR10MB8594.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 1 Dec 2026 15:29:36 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:29:36 +0000
Message-ID: <05e26a0e-8318-468a-a3ef-77af44e295e3@siemens.com>
Date: Tue, 1 Dec 2026 16:29:35 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/5] RT throttling
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 xenomai@lists.linux.dev
Cc: upstream+xenomai@sigma-star.at, Richard Weinberger <richard@nod.at>
References: <20261201141207.2876277-1-rw@kernel.org>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261201141207.2876277-1-rw@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0199.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ad::7) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PA1PR10MB8594:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1d3467af-fd71-4289-a2a1-6fdae3e78904
request-id: 3cd57854-4dca-4efe-7269-08df4fbfe864
X-MS-Office365-Filtering-Correlation-Id: 3cd57854-4dca-4efe-7269-08df4fbfe864
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|6133799003|55112099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	GZ/a3HhlunWJyzJ5JbkTZsLDeS4VY9wlQ/uGGAwG3cdLzZfq7PSqD01GkueAoDvzlfyNJwPKt88DqU9A7OVGIWSswQCNUTSTxbBjn0SWUtaFVztX2geCPuPgIBVFtGImMOC9e+Oeue2QZCzZKhkmkT/4cP7Zc3zKdKrApKpehejij461S/MsuQHL2I5IA+DyLYanTIfat60QcVGSRFwPdlkwO5Ghwe26REP3UfyYrVJrD//rMGODnziLAZnjWHMXcVVv7KKlq5K9vZH5IwO2/g/gNQpqbriqP5yEF8200dlx6mP2vF2zF7E7zyBxR7D0jlUaHvkWODAqQkhoTPWPptOS2R2+iA3y5PgdBFyqJaIz6Aj0s8nMHQwo/ys+Wpj0MeRD4v3DSFSCHXswYaMX+IhyxXQrz1D4IXxbsIlrwBwUw2h/2KkhAwgvrfILQgYOxUVdpFETKbK3+7Z1Oqjvu+432Zll7Z/w9CqrLzXgKxSFJLySHuMtk2sMUVLCwjt+cSQOSrOs3qplZwOIrHnF8brg4UiTF4Sh7tseng5GRoCD8OwZyETaMzSPRFBXgjzQaeujJ306+i3rZdMoMwG4iqlQIzYmequ7rrTNufJPFCvRCKaV8EJbIi4ew88dM+gQpsnEG6aMsazbZajAG2waT3zfUtmnx4spkfbAv88EAEY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(55112099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TFJnUkZHV1pWUjJrUi9Hb3V5aU5NRjBxSE05M0d4eVduc2NsQXd1aWR1cm1p?=
 =?utf-8?B?OHEvdThLUUdNMDJkVzdRODZSWENqS3VIUXRnb0w2WW40cGg0M3BoeWJuN0RY?=
 =?utf-8?B?aDRCUjcxdmFSb1dTOHlLWmtGallWU1BjMkxDNFhHVlJBWVNpblV5SWlQeTNm?=
 =?utf-8?B?YytnQjlQbnM5eC9TQ0dEWFVxNnZuaUYwZVY5RGJPazc0WTFUSnhlTW1SeTZz?=
 =?utf-8?B?L3VkdkpzcWZUcFZsUTFMQmx2eFRzNWJtWEpTVVROOFJCR0FHQ3UxWmJMRGhO?=
 =?utf-8?B?cGM2TG1NKy9hdmh1QXlyWVpYN0R6dGFBdWgvYUdlaS9rUElmVkE1Y2lIVTBX?=
 =?utf-8?B?N2QweW5hcXg2YlhtbmJMbEhVT1JrdWlyM3J0U1dtaC8zTkZ4Y1NIc2NyeFpx?=
 =?utf-8?B?MGZVUVFUMDRxd01sMC9SbzAva2FpVm03MEVWbU5zSlVXVU5VaDcvSUVURjNZ?=
 =?utf-8?B?eThvSENsOEprZktkamdhS3J2ZFlSQU5KaXpLSW0xcmNid2pHRmZVOVlnSU1v?=
 =?utf-8?B?TEM1S1VMZ1ppanMvZzF6T2JydkxPR0UydFZkY2pVSU1SM1lpTFVrV2FxdFVM?=
 =?utf-8?B?K3h2SGFFNHczWTRvMHJlVWtKMmt1QWRJcmp0MzNQNTRiMnlielAySlZ4QVV2?=
 =?utf-8?B?c3N1andNQzkzS2ljWGM0a1czQnNhcUpzbkN0NnQreVF5Q25wR29mdWxSRTBN?=
 =?utf-8?B?a0VRT054dFpSWm5nQmxPamo4NEUxeWE3UVpLbVpFNEk2WVVtTDV0UC84MFFh?=
 =?utf-8?B?SHVZT2xoR0crSlpNNjROZTVTdlczRkIvK3VxeU02Tm12SndOUzFZNHQ4Szkw?=
 =?utf-8?B?dTB1R3d3bDI0a0poYmR4UlZGbnVERkVtRjYrK0o0QWZUdk1sTXlSTDl1RllU?=
 =?utf-8?B?ZnZ3U2E0NjM4M0o0cC8wN2RDcmJMeFU0Z28rSWhndWk0RGdqVVpNV1ExaDFn?=
 =?utf-8?B?b2RmM2Y3VXVEeEVRbkxsQnBMeU9ydU44OXFlRU9jdWNwYWZSYStWTlJrdDFa?=
 =?utf-8?B?bkF6NG1xVUlRNnVyMUNIZmpldnpWNmlWbkRMTUhJRUszMVNyTnkvZW5yMmRM?=
 =?utf-8?B?bHpmSHQvRUVQVWJVcTcvNUJXUC9POURUUk9uVDJ2amFiT09CWU9EQkpMSWQw?=
 =?utf-8?B?NHJpbFFPYkEvelZMbGw1ZlpGMXVVclVGRWNaK2NHSkNEN0VsOXdPMUg5Z3Zs?=
 =?utf-8?B?bTlFZ3JMSU5TUWczNG4wNVVOdkg3Y2Z0YWRZZHlkOHpqb1owWVFIS1oyZjR4?=
 =?utf-8?B?N0p5bS9PLzlxdkhiMWlzZDMzUHFSV0o4bjRkUGM0VzFZOW1CV0FlNGFxYmxa?=
 =?utf-8?B?R1lJRElWR1ZYZG1rMGIxTDhId1RjWEtNVU8yT290NGczK2lBMFh1b082QitT?=
 =?utf-8?B?R3plNi9oU3VaMG11QWpMZ3Y5Z3hoWFNNcHlsNUNnZVhkUzFxVFU1Y0YvaEJN?=
 =?utf-8?B?eW4zS29jYjNJeHpyV2Vaak1tRzRPdjhKK25CTVZkTE40cTg3bW1GWW5Bdjg5?=
 =?utf-8?B?b3Fib2dlNENSWEptRi9KeTh0T092ejRvVFExbjE0OW5aK0dJaERuclIzMFZE?=
 =?utf-8?B?VEhyOEhRS0tybU0vSVRSL0NwdGk2S0c1Qk14bFJzWFhLcHgvY0FaRHVwTkVq?=
 =?utf-8?B?Y1VLWFN6ZlNoMnhubGx4WXczUmpVcXJmd1gvU1FLOUJaQXk1d0V2clhIbGZK?=
 =?utf-8?B?Mmpac0dhQXdid2NBQUszTmdmaEcvTGN5RlZZeGpPdlQycUxhN082NS9QaFpJ?=
 =?utf-8?B?RnllOWYzN1hLSC9zNVcwK2lEaEJibzZ4MHBISjd1VTR1Ty9UVE4yQTg2a3BV?=
 =?utf-8?B?bFlVQ1gvV3N3anpsTHAxbmNieUd6S240dDA4c3ZkM0JERHM1dGRmN1EwTVE0?=
 =?utf-8?B?Rmg3UE9DNkdzS3JhUXZ6bjhyMG4wcUdRb2NldnZNQmtTZHc3MjhNR0F3RTZU?=
 =?utf-8?B?Z3lpZWtuMTloZ0ZUbmVyekpVWTJoY0FHTUNQNjd5Vk9OMnVzVnduM2dXb25E?=
 =?utf-8?B?ZlFaRWxydmZIYUJEUk9sQzRrcy9DNHdKbE1oUWl5cnJETkxwbEZTYmRQUEM4?=
 =?utf-8?B?WHdnVlZkMjQrNHluL1Y4MDNVREZUUFJacms3bWFCMTVacUZWRG9XSTgwZVJN?=
 =?utf-8?B?Rys1NUc0Rko2UHNUQVpvRU15c2VWMld4OXF3cmd4UkVwemFkUlRoU3VkT0Vv?=
 =?utf-8?B?WjhnSytEQ1Nrd2p3S0lZdGx6KzRoNUhSelh6RU9ZK05MT0ZySGRtdHd5S00w?=
 =?utf-8?B?TnZrS0pIb3o0bFBVbkUwR1AyZ293ZWRaZll2aUM2RGg1QUYrRUQvb2RVUXZC?=
 =?utf-8?B?cnBqN3B5UEVYUWtLdkJUZUZtakw1UWtBai8yWWs5QXlJeDNYSjZZdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cd57854-4dca-4efe-7269-08df4fbfe864
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:29:36.6925
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TI6HiibnXaCiWhmy51cUtMSbT9ZRcazXql5m7rq3Q+0leuL74yTUulO3IZP1wzQsVTDktvCR3LYCobeGN2hKsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8594

On 01.12.26 15:12, Richard Weinberger (sigma star gmbh) wrote:
> From: Richard Weinberger <richard@nod.at>
> 
> This patch series implements an RT throttle like Linux has.
> It allows limiting the total CPU time used by Cobalt threads,
> if the limit is reached, Linux gets the CPU.
> 
> That way, misbehaving applications won't kill the system and
> will only get throttled instead of killed by the Xenomai runaway
> thread detection.
> The main reason I need this feature is because for a rather specific
> use case, I need to limit the total available CPU time for all
> userspace, so Xenomai plus Linux.
> 
> I'm curious to read how much you'll hate this. ;-)
> 

We unfortunately still have to fix the quota scheduler first. Then the
test case should operate over all scheduler types.

And the watchdog should be come a feature on top of the throttling: When
enabled, also signal the currently running thread. When not, just throttle.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
