Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797012671;
	b=Bcbz6tivlzZB8zwkSpThMofWt+7FblVquTA0LkJQQW4SJqTF6HlgFCcLuOFK2zBY8RW9
	 Gp4A1uGSvL5H4GhtcCRztfXfrrtByNbMJZgakhd5W9dKg52CPNvizsVLRERzyJt4iCPlR
	 nFW5Xf6wRKTgVcFXxZhDD/PCwwPR2Vj8QHepssJZxGQKV8GV+xlMdBdv2H1X3tYxUISH5
	 BOmktd/IvwhyreSEeH5JruTVZtvJNPtIjlQlqFOOdvcO+KvkLDC9USFWqkNAwi8h9QBFt
	 1QzJ0y6J/NyhBJwTZx0ENix38JeaJ3TpSiLTKl570F/0Qf127bx8YJI42d6Nt5IkJ5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012671;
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
	bh=MbijUya6uY6DNXFLfQf7FE0zy0hbwxBupe1WAe5uJnA=;
	b=mpyIAHayyeLKQNe8X12wJDn1vIdlGEEfECWdxi/Og/dR0huqPxB/I5fbKhsFxyMAkUUX
	 dFETYHi5WRUKeSln47ZUPBe9so2QDobwyrReSiYx/BdoQB1mg83zb6goRKS2o7yutLAtR
	 4zYfv+MkgPzwSdG9zYszcIlOcLwqPSCrVML9JAY/B5z8vFWE4RW+BmC+wB+nfYxG0vCBL
	 6a6VjutHm9rSdU+or89AtSWx6QDRxGZyFoLPaJv7VF6dVFFg3DUltc6AjoFlNja1nbBmK
	 kv6m049p4Qmq7wQJ+pDr3kZIOzNDjiLh5xZnw7Wu+m45wZCvXiPLbMPe9wpSEefdE0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=iuPBPaAz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.49
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013049.outbound.protection.outlook.com [52.101.72.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CC0606A32D
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 18:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4CC0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=iuPBPaAz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NXl4MaOkwU5LLh9ooElXkO8Rz2HkXNuiLPxfT9HEzCSd9eGV/Tc2YWbd190PpcRorORjuBmwhbekQ4gJTbiE3qpqAHM0dyS24/zcNzMTdI/V39tafmOJbDaCgkQrxpB3LiUupmF08S1szEFK1/EKDovDQnFjNVX1HzDxZ0CM5iYbFwUuwj7Z95ZfGif5+YU+rw4HFjkDfhjk/2yONLEaCEmlKWn1Yk88h2ZyoanrE3MOQyyb4OdJrh7cuXblo2g8caHn5ISJRFGNtXllQcpAOM7IYGE50EPVKEmKsLxdPH0+zAd6hih7zzNhpIESc/nVtpYadAAHqnubibYd6n1E3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MbijUya6uY6DNXFLfQf7FE0zy0hbwxBupe1WAe5uJnA=;
 b=dgD6dICK8toxQcpuoz+TgDST5GutGnHorqxZmG2+74fx7tExWTwbpJNX52yPwhy80FhP26A9359yGOSd/jBXADNRoKbqyztxjADpq/2t1X5Dx0bZfKizEdU0b50DGRcmIUQ5lXfmWWTYaT2mridONHp+XV2ThmedORxvvG9uZ74oQ7egNor8SDZHY4ugpOmGRJlLRG6wNA/yTe+NCvppiTvN1i2gpfZI8+dB15CP3EPqftfSwy8ozlhovsRngcPdlaRNdZgfIyTKFAWbF7aZqsOgjzP1Dao/T0nM/E7MkzsOBd/LVLaSv0wcNPQoySM6isqzv1v4Rg9lag29egcfGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MbijUya6uY6DNXFLfQf7FE0zy0hbwxBupe1WAe5uJnA=;
 b=iuPBPaAzlggVSJXCqAb3DuHtiluPgkl2AXzaPkQJ8MfYIYq5arLgTq3gYIEjtT3h1ZpJjPJYYJY7TWam1SPXsWx13Ys/Qk60fy2ldYrAA+bA65090QHxK5Ywtr6hBXIRNQzvkYtJXSbcK1rlkHei/PnYGuMcCmRQ2rIi/UXSxZ1Sg76ho4t9S2g97TooCHONWJodtdX9kPHkZTzSWj4aKb7fHpUWeHN3FrQDIFyapyBdrxrD0rCKMePXAiw////gEWo3myzMRByJaPu8198LlhfN4L2kHeIi0c/QVRClvCQBJPYkJUv6UNJDLTlNQQ0WasB889tPLg6hCHCpynVJ/g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PA1PR10MB9179.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 11 Dec 2026 18:11:07 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 18:11:07 +0000
Message-ID: <8fcb8789-1c9a-45e8-8bf8-6fe3dc228498@siemens.com>
Date: Fri, 11 Dec 2026 19:11:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 4/7] ci: speed up the rootfs installation
 of the CI images
To: Tobias Schaffner <tobias.schaffner@siemens.com>, xenomai@lists.linux.dev
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
 <20261211123932.568075-5-tobias.schaffner@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261211123932.568075-5-tobias.schaffner@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0323.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:eb::6) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PA1PR10MB9179:EE_
X-MS-PublicTrafficType: Email
client-request-id: bc59af44-e807-492d-a7da-5b7166197e63
request-id: 49dd32d0-11d5-4e48-1f63-08df57b220e6
X-MS-Office365-Filtering-Correlation-Id: 49dd32d0-11d5-4e48-1f63-08df57b220e6
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|4143699003|11063799006|6133799003|55112099003|18002099003|22082099003|261022115727099003|261022075727099003|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	UL5mLnmT9BUI6jq0gLZWAxFNylTY4gMwzIpFJjjhaTgNs5yFUG0uQGCZ+RXiJhy0dAEItAOeZYmuA3ytXVUVDgZUsqFo4cosU54KQRAj5bCbDcmawZxSAhS51laAyy9nyBHWT0QckqjBfx63JE0uFuxdquq9mkj33eEj0jIoQKtQjzQo/eS2z0qDLRZ+wKd/y4bLsJFuIiRCF9n+noF3xW9pPnVBk0/fg7+oSNG91tstI0r8kv0FM8TpS7zI0j265fFTk2uSbQUarg+Xbtg0NhWkuCSLM4plVTty/2PWihNdN8QpO/zKR1G06BSGgPYH52N6Ka+imxFWj3Uubg7BMe2QzuZW9it9J+6HseqTl0vgpqpIYbYe4Rz1YFCM/Vapa4QPXMdyswpfN0/8BFDd5+tIuoYMATy87QziVgjoMcPQOksbxWREhSAABXp2laeL/qkRU2uxreEkeKCgqCAzDeueotxYcCaNq0qt/MWibGCwDYkadfBb7SXyoDUnxd95sp8QVSF2iCqcK/7lq7mMMc4ozSR+44kY5A/7SMFVzVgqLZKLtCjQhTh/2JE9xM1psBlrGrgpoh/DXsVxVaHA8B8kaVl0zFEhJMYR8/BCio5HEsogRktcOd1LhlXGASJkP+Zrj2M4NQXn6IJpMuokMakodsw3M1U2pls0hb92EKM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(4143699003)(11063799006)(6133799003)(55112099003)(18002099003)(22082099003)(261022115727099003)(261022075727099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cHdZNnlJdTNMWE9hRzV3ZEZUd2x3OW12enFCNURiUEZvQkZUQWdUVGZGOXJM?=
 =?utf-8?B?VFEzbGw5aStQT3Y2aWVjSVlSeGo4N0Z5VlZFcXkzK2hyWm84ZWRxU1Z3K1Ir?=
 =?utf-8?B?WnFWQytzK2JQTVRNcFpnUDBORmxuUytJSm0wQjNJOUp2ZmR0czVibHdSOFl3?=
 =?utf-8?B?UWtLeXdSZVFBLzFNQ0J3empFVjg0N2ZnV1JFYjRmb29rQ2R0aXV1NXBzbCtj?=
 =?utf-8?B?Z1lubDM2VlVLcHVGTTNOaGNjM0I1YkMyTjc2aXZhV2w1RDk1Y0twMk9mQXRw?=
 =?utf-8?B?dzg0OXlGZEhTdkdkZVJ6a2ZCNzkvMGV3YmxJVGl1V2ZmdTk4Y1lGYk1qMUJn?=
 =?utf-8?B?SlBkbnA2aFNpS1o3ZjZmWUt6WlNtcFBvcXlBQ2NqY1k2UEs4Rk9COUpPL0I0?=
 =?utf-8?B?UzZsTktkL01JWTM1TzNaNlNvN0FYa2hsa2xxb1NVTXBzRjJoNE9Pc0xaUlgv?=
 =?utf-8?B?QWNSZXBkQ3VaQURkVGswVi9CVE5NSXYwNEphUXhqbUZIT1BGdHF0R0d4NGsz?=
 =?utf-8?B?K1FBSGVJcHBoZXdVOHR2RERxN0F1MjQ0SytGMkFxbWtWcnVROHlpNzNjdnU0?=
 =?utf-8?B?dmgvUDd6NVlNdlRBdHhkaHExbHVzWFFGamd1Y1hIN2FyMmQ4anRIQXYvNXRv?=
 =?utf-8?B?WGMvT3lRYVVMV0c1VGtKVnJGVVVDbkgxN2tyR3JLWWRxN2FMZWJSVjlHWlBr?=
 =?utf-8?B?bi9UYXdXek0zdHd3eVJ0Z0JGNUFTdUg2cXIrUXhCNEF6TEdGTWdyWFNCb1JC?=
 =?utf-8?B?Q2t6Nm9XWXZwdi94a0VEbm1mZDlxd2VGKy9HMU9ITzUwVmJ1SGNXclRjVWxp?=
 =?utf-8?B?WEpxamgvSnRXYWVEOGQ5aUlmZUNOL1lSM2Z4TXFhOWdEajA1QmkvUnpOaWlU?=
 =?utf-8?B?Q21tbndYRzNmdFZrM2JYem5vUDlkSGNkcUVuSGo4S0cvZGk5cHgydm83QUFv?=
 =?utf-8?B?WUl4Qkh2Ukt4N1NjVXFDWnoweTBGSFFOd1ROT3BGSW1GN3B6UGpkY3Q3OVZ0?=
 =?utf-8?B?eWRpRVl4bzhvMWFaUERPL1BJeC9ub2NpMDZaT2ZzaUpQcURwRldHTXdOMzI3?=
 =?utf-8?B?UGZybmV1QjllcmJPK0c5QXRZWkJ1QTVYelRTcFA2TWE4eUZyYmJoR3VaZW1t?=
 =?utf-8?B?WnlLNmM2M0lUbDBoNjAvazRaL1VYMFhOblFKTnR6cStnYWFhd3RpVVBJTWFR?=
 =?utf-8?B?VFc0QlBZSC9OZVhPM3ZSS3JYRUwvOCtUQjcwY3YySkxGQ0pxYUlncU5tcloy?=
 =?utf-8?B?VkUrbURYY3NicGRKdWVHazdmclNTdWVjQkdLeHVES29RbmNycDVtRFR0TklR?=
 =?utf-8?B?UjB6UVg0dHM4NVVvTVpTWXNqMFZuTHZ2NXF0emxaZGJ4YWcrZ0kyK0dsbFpz?=
 =?utf-8?B?dlR6RDh2TlhwNUZPQXhrWlFaMjdYSWFZT3BYOUkxczBzRW51aXJKeGt2Wkp3?=
 =?utf-8?B?d0FCK3VpVWxhR0ZKRlNFejZMZnpMYzdOZStzU0RtMERoMmNHWU9iUzBaWCsy?=
 =?utf-8?B?TlZLQk9SYkw0VWRtVmNwWUsrRTJCd1NWQTU5YzdjMWFQSnJxTFRraDFIL0NY?=
 =?utf-8?B?YkVLaVBPWEVvKzdnWDhYaVBhVUFUMllPbkxGb3M1b2l3bnZBZjRacURLWGdj?=
 =?utf-8?B?NE8zOUl2WTlvZEV6OGFqR3MrMEJBcGFkL01pYzBCSmdMdW9ZTUk0WFBNZjBB?=
 =?utf-8?B?ek1uTUxIMWVjNVhHTkFFSCtXL0hqUHBGMldpZUFPSCtmSTNzRGFmL0VDTXZD?=
 =?utf-8?B?ZVpxbnJpdVg5aXdGaXpFKzZwUG1QekZHV242TmVKRXUvL05zZ2dYNGY2alZY?=
 =?utf-8?B?SE5aWWVWYWZtNE01cmYwemVXV08wQzl3WEZ5MjBTVVoyb1QyVlVUVEVYbTNB?=
 =?utf-8?B?SjFVa2V5SjVCYjRhNTBqcTAzTGN0aUlNZGtBZ1VtRXdVbXJJVnBvMmhkS3hH?=
 =?utf-8?B?ZzcxSks5MFkrNXFpZThVUkQzcGpIVmRSUmp5RncwWCtoZzhXQ0ZLZEhVclpB?=
 =?utf-8?B?RTVGNGMrQWp4eFVvb3ljWHVXU1FaRFRZVWJtOTVYcWIwbUhJWHUzRlVpWm1z?=
 =?utf-8?B?eG1VUDV0N2dUbzloaEZydnR6d3UrQm8yWU5wcmhIUnVOVW51czVNZHBzVFRH?=
 =?utf-8?B?VTNGb0dCdkg3ZXpVQk9oTG9zRkNLRnRlUUVKY3lZZGx5c1BEN21XQXVReGdT?=
 =?utf-8?B?YURsY1JLaFl6M1FxRjljeDNLVGwwaVFlL1hmbWU2RFMyL1JUd0JQaFlmRkVZ?=
 =?utf-8?B?MkJnRHozRVVBMjJwZk1rYjRsaFJQRHRHZERXVjY0UjlTT09LWlZHZHMxZHgw?=
 =?utf-8?B?R0ZLZTZYMGNLeDNJYUpDRVV2R3RQSW9QZXpZTXc4b2lVdnVZUU5EQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49dd32d0-11d5-4e48-1f63-08df57b220e6
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:11:07.8510
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XiHbxzK+QIxn8gNm2xBUHGRLsu/fc9btQfPzaBTDTtSGpiUmkZtD2edn09N/OuixOUCXPh+EozocYrbKyYJV2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9179

On 11.12.26 13:39, Tobias Schaffner wrote:
> Installing the rootfs took about 6 minutes whenever a package changed.
> Let dpkg skip fsync with --force-unsafe-io, as the CI rootfs is packed
> into an image right away, and drop man from the CI images, whose
> man-db trigger rebuilds the manual page index after the installation.
> 
> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
> ---
>  kas/opt/ci.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/kas/opt/ci.yaml b/kas/opt/ci.yaml
> index 0e5541a..e5e1909 100644
> --- a/kas/opt/ci.yaml
> +++ b/kas/opt/ci.yaml
> @@ -24,6 +24,9 @@ local_conf_header:
>      IMAGE_INSTALL:remove = "expand-on-first-boot"
>      IMAGE_FSTYPES = "${@ 'ext4.zst' if d.getVar('MACHINE', True).startswith('qemu') else 'tar.zst' }"
>      ZSTD_DEFAULTS = "-T0"
> +    # CI rootfs are packed and thrown away: skip fsync in dpkg and the man-db trigger
> +    ROOTFS_APT_ARGS:append = " -o Dpkg::Options::=--force-unsafe-io"

Why should we only do that for CI images? Every Isar image is either
completely generated or will be rebuild. This looks like an upstream
topic, a potentially valuable one.

> +    IMAGE_PREINSTALL:remove = "man"
>  

Cluster this with the other removals above.

>  env:
>    AWS_ACCESS_KEY_ID: ${AWS_ACCESS_KEY_ID}

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
