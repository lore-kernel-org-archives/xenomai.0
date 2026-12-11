Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013451;
	b=zR/UZjNQZRh2OEVL5TQrVdtDgcjryX8xEmt0InK17UxAtSvGTVeKFspPOCoFZfuKoGGC
	 mckLEMYCEFm/MVe830vV0xHFNXHUdjPT06ZhnzKOVlp4Dm6eLaKeTmf9nKd33lG4DPBPh
	 E1BGaJbjL5wSJQc/W/cSspodAbFRUVweIjBSpi72tmJwxqXCs+VlmL2aVRKS3o4qYW6JS
	 mka5+yfxTae0tYlndUmqtqsjHfWwKl6a+wX17zewpeXp+VCM9gmHY2LBysP/TiBqMGroI
	 HD8KXzfzZHvTBXjln2H3SJYSb8Vqf54v0rY1sfrxUilltVjOUVcKZuo/kIVQI4McOZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013451;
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
	bh=JqEuwVDEGdT5nHvN6mmV0ih6QCWeqVGYkJq7nZIv3Xo=;
	b=x2qmPgUoYxQfqiAQ7XtmEs/UdIPSUEL1pDpPsl15lzG0kNAYuI9UfRAuSYo7slsvbTGo
	 UQct7W/sJqPEXW4h1IlZBN71rd+qnLNBN/nTNNXJVi9XOCl7iSDfyEgh5weMjS/dLAFRc
	 fa2V08cMclR3sI5QKga4os22nl6h905JGoE7RoD9cXsl6deD2Vi6/dlQRMUQFqsroGdQb
	 MTd073Y+RsBz4NCVJzDU3KGqma38K+Z/oMWKqujBPT/2JJXQBBGgVuB/hq2cH2bG4T4gb
	 vN1S4pZPMoaSRpHEygwmX+5vYn23fGBgDGk+faMfK2SWuSPtHUejPJwfbvL3oBOe/2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=q4MIDE0O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.17
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011017.outbound.protection.outlook.com [52.101.70.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07E6606A327
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 18:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E07E6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=q4MIDE0O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GzIKG3AgPFXjJ8xiN871oDkwAhYQ8xtc6dDh6ituyxs9wawsxIa/SrLuV05huJaB3BpBb/0lLSfoejraNLsh4Yb/478JnKbpI8oxUeK+tQsqS1qeztL8dx0UsF+i5T/LGv8E+Satncbs0ULYxKODR4XBfU8AjLPDhuzkt+rs4+mMfAX4VPlqaI4GbR5GIS3e3K+9U6aIPHsV+F1Eedbj9L8atKFDqd6vNKULBdj58X3CsIR+/v/d2yS99VlX8w5UJotc11Fl+yLzaG5c82eyFviFlMirErjYjviCa9L9CYBycRk+WED+GCOtcSFwVxa0HwqwGurmL3qdcY+4Bq2t2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JqEuwVDEGdT5nHvN6mmV0ih6QCWeqVGYkJq7nZIv3Xo=;
 b=c9VPsedcJrMvyBytY0YTjUlVgJLj1BJx7u29SL4GdcnDj7jO+yYOPasSv3ZlFhndjbMHMZ4qSSUlHqEVy/xn4tqkt3DPfVKdk+K+ivUQ48k61m1B+1UXqgl2FVucTEGxwnmCG4LUcOKar/kOkMIzXtusoZUzIAGd/hQygBXgp/oaFYMXzMt14OmYahEk+6ZmiFOnjTSNag6OXf0RMaFkp9fPPGfAl+bor6CNiabTYmqUK7MRfpzii0VcQf1YK1jrcUuXRWu2M3dnCfMxVKvnkbSjy+CYyqI5D26a7/nyWqATAtrLa3xDLVjqReQvHYtf902D1Lp7mfuorQfxOWpZuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JqEuwVDEGdT5nHvN6mmV0ih6QCWeqVGYkJq7nZIv3Xo=;
 b=q4MIDE0OH3V9tZADCUMMHbi3AtdOWIgiFdleejogsY6mfS1F+1YgqQ15H2FhHfs0vnC4WAHd1CCltXVW2pVoeNCRPJwpqBv88gVEYtNoy8gU5PMTdBjCYjp7fLuYmfw2IvFwgOVHXF/s9FsZXhJrxEuUX4+mG+m97VPOVV3TT9CIGaFULTWgLmjjk1E7ogoirDzpJWliIRqWgFAgp945CvnAvjrfT7zBoJksiuJj7AYcg/47aC/hOdzU0QQpTG5weV8VAyTmhYfY0igIgabeGRtpVZlxMu9W9TNouYEwQYGDrxtD6EAV2S2JRXmFj3tPzvsmVXpKNJzw9D3DvlfsLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DB3PR10MB6907.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 11 Dec 2026 18:24:07 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 18:24:07 +0000
Message-ID: <b62d16c1-a438-4148-bbb6-8fa1c5897459@siemens.com>
Date: Fri, 11 Dec 2026 19:24:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 6/7] scripts: s3-cache: take the cache name
 and directory as arguments
To: Tobias Schaffner <tobias.schaffner@siemens.com>, xenomai@lists.linux.dev
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
 <20261211123932.568075-7-tobias.schaffner@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261211123932.568075-7-tobias.schaffner@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0193.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a4::6) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DB3PR10MB6907:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2e7cbaf3-1a30-49ef-acdb-e95526c82d3d
request-id: d5937de7-1b0c-40ea-10ce-08df57b3f18c
X-MS-Office365-Filtering-Correlation-Id: d5937de7-1b0c-40ea-10ce-08df57b3f18c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|55112099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Io6iAc8nCVT7f4ujXR2MYdVFrvhhS2Cj1WI0GtNOX4u4ORrpajODmR0k7YflYV+338TsLpU1gwawb/bWO85JkHBB2Brqz/bUkwbBu8wnADdawH7zIxTEqFNHjpEdbQXMNsZhBs6z1iQDoucPtBGlgcSsFthkPfpOMGA5Idu0UETjNziZFNMyxcAnmLNB9yyPgAMaqY7YF/xDKehImxY1jF3sx/qW6s0IGRg3u8q2ovq5wy0Wrbp8TsyNvcw18n3u5lnW9aIir7y6mYFAQt7+utwgFZDicIwCgeewkV/yIX3Uk6ea51wloTes04IOWR7yvn45S7CzlKJs6FRGofaCUQAmrxQwr3VZVfx8wesM3kJ/WZd806z+fPq47kiakFkaLau7GFHYe2XLsrOjHNmhnyPv28gC+0EzsLgMc4Lg6gtFAVaiMObAlPwuUTHQFz1iQM/Vn3ZkjOW1GruPTUepnJ+qwTQz8EF4VJ1m2DvOv2YHUiZbpMihPvEPfnnoUq2GSKa5BIXiBva8qes0EP7RmxaXX/gq9koyT08uKdk1I4GOD0U8woQ4jtihjH2nUPscBGIBWQZsAuJZa7LN43FXp1Qms1mTVzY6xiRqjtfVH09WlVR+UMWgUlcstplhdS2UHn22da+Qx7LrHw65JwetaBJJfoCJmf6P18v+0k5fnzE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YzNvd0lZN05mU3grUEp3RHZ6d0RxckwrWWxYdkRJWGZSRzVwcVdOb2tZZ2ow?=
 =?utf-8?B?OWRkMHd6Si9DLy9Uc25iQlpNSkJlTFJYYTRORmJhMUVSU3hxZHcrMjQzWEY2?=
 =?utf-8?B?YnpuYXQ3N050RjVnQjk2bk1IdlplY3FLbTZXRmNTelM3aldnUmo3T3IxanZz?=
 =?utf-8?B?dG9mMHN1cHBUcnF3WEtIaWp5cU9TMFhWWWZpT04rM29KN0U3M3JGalN6WU5i?=
 =?utf-8?B?TU0yczBiMENUdG40YlVjQmJlRXRJbHRqaXBwTitSZFlkUnVUWU5rdkJhSUhp?=
 =?utf-8?B?Wk1GZkRhQUhEdmNMcENuUmd1SkxLeVRXcUpaNG45SFdnM0FKYXFQWDR4VkZ5?=
 =?utf-8?B?L3Jla2NsemtjTnpFcURvUWgvOWR5bjRLcE9CNnlQSWpGcEt3UHBYcmtSM20r?=
 =?utf-8?B?QWlqaGZrYXVTRm1JS1k4Mmlyck4xTnFBdWM3UVJEVWFaSnVWM1RuelYveDRY?=
 =?utf-8?B?eUZoOWloL1R5ZUE4Nmpvbks3OWFyWE5uS0hDRXJBY3dlQnVYNVZXL0dQWng3?=
 =?utf-8?B?ZVVWWHE3NXNiUFZCUW5wN25RaUdLTmpwYTNWRU03bVNxVkp4K0lBM0VvV2tR?=
 =?utf-8?B?M25IVFJ0ek9BQzBEYW1QTXlnN3VIQU8rQVE2S0FlWUF0TXJZbVQ0Ni90UE5m?=
 =?utf-8?B?aUQ4YmNjbEt1RXhpKzNjK3Q4VCtvWVEwMlRRTmxrTDA2WFBldTEwYTVBZUtX?=
 =?utf-8?B?eHNzM3Y4ZTN2L21rSGhzSGhpTVh2KzQ2aDhaVlhab2VaN0I3K0t3Mklmdzc3?=
 =?utf-8?B?clYvR0dxWklwTnBjbUZCN3F1dDdSSFJrVlhKYjNpSHBObHYwRXRSQjZMaFZa?=
 =?utf-8?B?Y0kvdXhISzE4VzE5SEpyQjllQXlOQWJPZC91UmE0eVFnVEloQzJVbU9DaXpY?=
 =?utf-8?B?UjhESWZ0L1h0WkkrRkc4aHhEWTJlS2xjOU5GckkvTktDcSt2STlVTDZiQ3dU?=
 =?utf-8?B?T01OQnZiM2diNGxJa2duSmJEY1c3RytMVXRiODBsTkJBM2p4Y29BUEQyYzdJ?=
 =?utf-8?B?OG51ZnQvbU5YMmdxb2xuQVZ2UUNmVU1tcmVIVXNJenU0ODdOUGphWlZtQVRS?=
 =?utf-8?B?Rjc3MWF3bFQ2TStpb3A4NUdvcVB0S3lMMjhIYWh0Kzh0aGVXaFVzN3ZLcDZB?=
 =?utf-8?B?SUpIUHBSQ0lVSXJWaWRHeEt4UzhtRmR2Z1I2M051WTY1RGJ6TWNyanZabXVh?=
 =?utf-8?B?Qk9jR29WSFRWSGliOW10MjBxQXhTdXlrRGx6MS9RclppVCtGZnhiS0pzMVhp?=
 =?utf-8?B?ZjUyd21iNG5udnI0VVNXUkgzY0ZKdzV0L0FwNkE2SlhuWUFCR1ZTZDdIcWtB?=
 =?utf-8?B?QXB6UllxaURPVHJ4dXRrdGsxN0pZT2RwZnM5R0xJQzBUYWRRRFdrSUNMZHdX?=
 =?utf-8?B?b1RqRjJyL0IwNDh3YndWVWdzdTVGZEQ4NlhObktqTlhzMDhyTHJ2cFVkOFRQ?=
 =?utf-8?B?NkRCSXhYZkczZXBvSDl6UHhSWVFlSG9TSWVwTUs4cGdXbVBlUzBkUE1Wc1M1?=
 =?utf-8?B?TXlQaElSVG92ZWluVTc2RXpnemFSV0NnQUVSaUhHYVp3UjBPa1hrcTJDbVV4?=
 =?utf-8?B?N0FZUHd2NlNKOFgrU2JTcERZL09XT2ZTNHpOSVNSTnNFNERST0hEaWgzK2lE?=
 =?utf-8?B?d0V1Mnl1Snc0SEtHVDdlV3pFWUNkT2ZzOFNkZjlibmlINkltUVluZENoSlVx?=
 =?utf-8?B?NVdxUWprYkx5Qi9xZnluQjRRSnhEcmpVSWNYWVhvc2RhQ1dHSGdWVHczbXVq?=
 =?utf-8?B?TXB0VklwNkpvcXZQWC9BTFNyN0dCYW1uOC9PV1lpSkg0V09WbGZRR29HUHFL?=
 =?utf-8?B?VTZxeVZXQWFtRGIvSm9rTHAwVWQvN3JSRzNXMXJUMUFDUUtzSEZ3YWZ4TzR5?=
 =?utf-8?B?R1hZMmNpSzYxajIwdndZRVVvcFkrRE5uRzFFTmJHYWxTdkNWVVltT240T3lJ?=
 =?utf-8?B?WVZONmVkcGJQM3lOYmJEQ0tpWVdnd1J3V3VsNytCd0paODBlNTFUaVM0ZllZ?=
 =?utf-8?B?cFB2OUZYVXFhVFNMc2E1RDFTZ3g2Uk1ZZWhhSTlQeC95WkZJcnlTdlNVRENk?=
 =?utf-8?B?U1ROZExBbnhxcnFLSnBqdEk0T1BpQm9tU2hVcWtDOUNMblBtSS9zNkdUdXhq?=
 =?utf-8?B?U1RQTFkyeGd5SWo0anlWTFNXTFlNdHlnMzNPSkJTblJXd1JKbkdTekVpb00w?=
 =?utf-8?B?eUhLbjVGWFN3S2ZyUGNqM1Nsd1dtTC9LOVl5UjJnMkE5TEJaN3FsQVptMTRa?=
 =?utf-8?B?aVk5YnVHaEQ0ODNXTWxEbE1SNlVMeXRYUDJaUURabms0SnNTQ2prMjJPUFRi?=
 =?utf-8?B?NkMxTFA4TldHTkt1UE9JNm8rRUZYYlRCVUE5Q1VQYnpMYVZiNXRzZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5937de7-1b0c-40ea-10ce-08df57b3f18c
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:24:07.4233
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3V8sgcwLuSGkyFJlgSH8NLWkMHZ/14Ac0t8idHKb4SqBqO9gog8o1D+OYHO16xk6QgWUI8p6ml4vjr/N3bTnNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB3PR10MB6907

On 11.12.26 13:39, Tobias Schaffner wrote:
> The script could only cache build/downloads. Pass the name of the S3
> object and the directory instead, so it can cache other directories as
> well. The downloads cache keeps its object name. No functional change.
> 
> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
> ---
>  ci/lib/gitlab-ci-base.yml |  4 ++--
>  scripts/s3-cache.sh       | 35 +++++++++++++++++++----------------
>  2 files changed, 21 insertions(+), 18 deletions(-)
> 
> diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
> index 9b3232b..3736110 100644
> --- a/ci/lib/gitlab-ci-base.yml
> +++ b/ci/lib/gitlab-ci-base.yml
> @@ -55,11 +55,11 @@ default:
>  
>  .s3-cache-restore:
>    script:
> -    - scripts/s3-cache.sh restore
> +    - scripts/s3-cache.sh restore "downloads-${CACHE_ARCH}-${CACHE_KERNEL}" build/downloads
>  
>  .s3-cache-save:
>    script:
> -    - scripts/s3-cache.sh save
> +    - scripts/s3-cache.sh save "downloads-${CACHE_ARCH}-${CACHE_KERNEL}" build/downloads
>  
>  .common-config:
>    script:
> diff --git a/scripts/s3-cache.sh b/scripts/s3-cache.sh
> index e4fd024..8d29649 100755
> --- a/scripts/s3-cache.sh
> +++ b/scripts/s3-cache.sh
> @@ -7,19 +7,20 @@
>  #
>  # SPDX-License-Identifier: MIT
>  #
> -# Best-effort build/downloads cache in S3, authenticated with the static
> +# Best-effort cache of a build directory in S3, authenticated with the static
>  # AWS_ACCESS_KEY_ID/AWS_SECRET_ACCESS_KEY CI/CD variables.
> -# Usage: s3-cache.sh restore|save
> +# Usage: s3-cache.sh restore|save <name> <directory>
> +#   <name> selects the S3 object, e.g. downloads-${CACHE_ARCH}-${CACHE_KERNEL}
>  #
>  # Defaults are built in; each can be overridden by a CI/CD variable:
>  #   AWS_CACHE_BUCKET, AWS_REGION
> -# Provided by the job: CACHE_ARCH, CACHE_KERNEL
>  # Set on demand for clearing the cache: CLEAR_S3_CACHE
>  # Any failure only warns: the cache must never fail a build.
>  set -o pipefail
>  
>  action="$1"
> -downloads_dir="${CACHE_DOWNLOADS_DIR:-build/downloads}"
> +name="$2"
> +dir="$3"
>  state_dir="${CI_PROJECT_DIR:-.}/.s3-cache"
>  
>  warn() { echo "s3-cache: $*" >&2; }
> @@ -31,14 +32,16 @@ for t in aws zstd tar; do
>      command -v "${t}" >/dev/null || { warn "${t} not found - cache disabled"; exit 0; }
>  done
>  
> -key="xenomai-cache/project/${CI_PROJECT_ID}/downloads-${CACHE_ARCH}-${CACHE_KERNEL}.tar.zst"
> +key="xenomai-cache/project/${CI_PROJECT_ID}/${name}.tar.zst"
>  object="s3://${AWS_CACHE_BUCKET}/${key}"
>  
>  fingerprint() {
> -    (cd "${downloads_dir}" 2>/dev/null &&
> +    (cd "${dir}" 2>/dev/null &&
>          find . -type f ! -name '*.lock' -printf '%P %s\n' | LC_ALL=C sort | sha256sum | cut -d' ' -f1)
>  }
>  
> +[ -n "${name}" ] && [ -n "${dir}" ] || { echo "usage: $0 restore|save <name> <directory>" >&2; exit 1; }
> +

Unreadable style and likely not the intended logic as well ("SC2015
(info): Note that A && B || C is not if-then-else. C may run when A is
true."). Converted to a proper "if ...; then ... fi" on merge.

Jan

>  case "${action}" in
>  restore)
>      if [ -n "$CLEAR_S3_CACHE" ]; then
> @@ -49,31 +52,31 @@ restore)
>          warn "no cache object ${object} - cold start"
>          exit 0
>      fi
> -    mkdir -p "${downloads_dir}" "${state_dir}"
> +    mkdir -p "${dir}" "${state_dir}"
>      echo "s3-cache: restoring ${object}"
>      if aws s3 cp "${object}" - --only-show-errors |
> -            zstd -d -T0 | tar -x -C "$(dirname "${downloads_dir}")"; then
> -        fingerprint > "${state_dir}/fingerprint" 2>/dev/null
> +            zstd -d -T0 | tar -x -C "$(dirname "${dir}")"; then
> +        fingerprint > "${state_dir}/${name}.fingerprint" 2>/dev/null
>      else
> -        warn "restore failed - continuing with a possibly partial downloads dir"
> -        rm -f "${state_dir}/fingerprint"
> +        warn "restore failed - continuing with a possibly partial ${dir}"
> +        rm -f "${state_dir}/${name}.fingerprint"
>      fi
>      ;;
>  save)
> -    [ -d "${downloads_dir}" ] || { warn "no ${downloads_dir} - not saving"; exit 0; }
> +    [ -d "${dir}" ] || { warn "no ${dir} - not saving"; exit 0; }
>      new=$(fingerprint)
> -    if [ -f "${state_dir}/fingerprint" ] && [ "${new}" = "$(cat "${state_dir}/fingerprint")" ]; then
> -        warn "downloads unchanged - not saving"
> +    if [ -f "${state_dir}/${name}.fingerprint" ] && [ "${new}" = "$(cat "${state_dir}/${name}.fingerprint")" ]; then
> +        warn "${name} unchanged - not saving"
>          exit 0
>      fi
>      echo "s3-cache: saving ${object}"
> -    tar -c -C "$(dirname "${downloads_dir}")" --exclude='*.lock' "$(basename "${downloads_dir}")" |
> +    tar -c -C "$(dirname "${dir}")" --exclude='*.lock' "$(basename "${dir}")" |
>          zstd -T0 -3 |
>          aws s3 cp - "${object}" --only-show-errors ||
>          warn "upload failed"
>      ;;
>  *)
> -    echo "usage: $0 restore|save" >&2
> +    echo "usage: $0 restore|save <name> <directory>" >&2
>      exit 1
>      ;;
>  esac

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
