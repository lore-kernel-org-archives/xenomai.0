Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796279772;
	b=AQ6aLdPN0P3K2oJ9awZQgmy+ZZDPVczdtky65xnLM1lrMM7n9LRnUKAosm0MycXkrZPa
	 586+QFwAQbMTKAa/bopgcHINP4HknR10d0NywFvrtK7pksctM1HEnsmzDgRWguBOez6g8
	 KjXraTHEszRhm9rYp8UQaJ7LJbYCljB0cWxP6g0w1rH4Nao+YRGqt/HIceTpLLMjHWJLp
	 R0hGAOa4f1BiTGx4OVZIgbbVmie38YZcCjflLQFj+7UMnZu4YIZyhsYv84teIpRcq4hyz
	 ySGwV+/WumM833PmHRveTGe40gnvbUVATR+ZcegxVDbBcJAvRQNkdIAF4XKVZ/ZOAoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279772;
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
	bh=tnUYzB2RUUJj2gsmzhSjz8paC6Cj4Hmw5BND7+bmx5g=;
	b=B8W51o3P8DEKVrIVzn/sitEcSuIDckZXYTRQOYJyuaX30nO+6/vQk2rrwcdt9ZhITh8l
	 C+yoJQ9Jvf5LXLzPTTO2+CG02Qv8py+1Gjo6XrS9fVbv1pJISfFcX2SBZDk//JZSY74jP
	 h/BDHmczIMz2RM3lNFKnDqIkpN3U9SPDb8pzqMVCGUSna65+XHsd67wYHrqkF9R8Wbl4l
	 l42b/1DFI0ujfS/3ZxmkB9B+Fvm/udoBh38QWOzGfqiA/q2M/2mtsWZjUIegxK8Ba8wOn
	 +jVLi3DkXhqN+9Gzf61bYqEYPcRnm17E1WAvYk47MG/3noGxK50SpES/LyGdDcVCLfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=c43EViyf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.31
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012031.outbound.protection.outlook.com [52.101.66.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2E3606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C2E3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=c43EViyf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vj5EncXPC0Qg07SFjKQ0+XNFJFrt75bjsL1PSl0Kzly+4IQ/EAYnFon7W4fSb6RM8xQ6Kb1PQWrJwSIwfS8AI91X86scldY+iD6bfZkOzfl6AWIk4uRxdiZMcCY7KdFHYdt3qdknGPodewW610JV7ktElrDs6eQhnRCO3qJ8N90IDoRWWmG7NcexANg4mDH/bYPKv3DaJ8L7KvXOZgntmnUyjn7AwMuqphSKRsi7TShED44X9u67rZJf4xrUpf/RieYj/fbuVheD1K11mGy5xKpV7YkajJFGDdgvt19sgijtKtoOWnqnMkpIZJubCOgEocWA6TbHE7fcz2OXipts9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tnUYzB2RUUJj2gsmzhSjz8paC6Cj4Hmw5BND7+bmx5g=;
 b=H3/GuQJHhddXS6sVJBbY4sCrzw+9ovPcGMz6HPElDNnas83GPMam6WiZw7GTImXXaX+i4q7GKJGKdJiFo6/w3+a5z9a0z+L3RZHRImtDVa0iSypExU8ivYA8k5JIYP2V1+KqjS053xu5KnfBoVQZeeoZnA04TjjqQjnfcWqgkcAWihcU8t7e33gX9luWGL5DkH4VUrX14Fk2vfwUEM8PcX7wnK+BMzE00kKsvf7znfsjP8ue5Dn87nrx9ZJNK0eOdP3DtEiLtQgG6HKoRVUUqT1bMQvLJcwybyfGFE2IgJRXm7891Iq+C/ajIcg6xVCMYzV4b3tViH3mKpj68EnzaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tnUYzB2RUUJj2gsmzhSjz8paC6Cj4Hmw5BND7+bmx5g=;
 b=c43EViyfU0KY8eqhWqESeqfeIik9Buq70xiZE+g7ATbCs032CgDw5nbEQwpzRAvbbyB7n5Oiz1IFrZBnpXh8/cHF29X4bG9WhgAnYKCwcIFHaAXd/5DdpCmo9M2Kzd0qMT9eDGuspyzdJOfj2Mpdp7VPpDGmF+JdzmFTyb2kyE9dW5i26UwW3QKmLolUq5aB/jylmTnwBnEDuccj7YgVEl0/RCWViFnsm66E6YwzyUGvrDTFl/xtSES6JzvH8ZapaH+ER6YvgW6zhPyH421uL71AzzOr+HzlP9I4ngqtUluAIMyqym1k4fiDJh1DpxFA41PGRxvh+UHF8Hn+bzYxRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB5922.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:3b6::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 06:36:09 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 06:36:09 +0000
Message-ID: <bddf2eb1-f0a3-4c9c-81b4-cf3a57f9e235@siemens.com>
Date: Thu, 3 Dec 2026 07:36:07 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC 0/3] Run QEMU tests with LAVA on the GitLab
 runner
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>, xenomai@lists.linux.dev
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0144.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:95::15) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB5922:EE_
X-MS-Office365-Filtering-Correlation-Id: 8dad27cc-a563-4d6e-9e58-08df5107b74e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|6133799003|261009223027099003|22082099003|18002099003|55112099003|260925021911599003|260925022911599003|260925021311599003|10067099003|261021123027099003|56012099006|261021121427099003|261102123227099003|261022075727099003|261022115727099003|261022105027099003|261026140227099003|261022113327099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	xpVbAXztlZcGG+vvFKxGMQVeR/T5xppplpJYVkk4RUWBM4f7DFkESRy7yU+UH71QUB3RM7WbCMnqhYP+amirLawjtjx67JjboC/+euqSE2jWDR2e0BKLRs49/2HxL4m1cMTPSjSX67ILk6xVpfQk0y28J6JeMAXcMSNkRZ7UgDLEgAJoVd2wZgRSvkinWM50Wmk6WeAMU8V/DuKnVldHeZtZf/Baeq+pmxTUF9MbqN9v91mNH0OmMZ6aJMX5DUftDu95K72GQq0t/XK8Svv0Hvlub+F2NmudBS/PgkaN/USGvlPqRC9bl3Y7N2FVMKJ78AnClP/YJdpn9o+95XB4Gkxa4P5qOth+sgLcmtvm7aYzWXNThIV0RQD/LknAvAMpt/nIQ6vnKvjXoPZTNbSNjD2mj1F/t77el+JvhbKZ2vJEWciXMMuNrI0HzzZ+ZUoxKHH0bSckkos96VrD8ajFEt8+RjMEZWdwlZxZKe1f/5V/xiPDq6KvH6DjoWmh4xuaA7AVWBPeQZJi6J8qBhD7Yu9OKWer0WgyJA/X8mVZ7AW74glDxD/xXxNHXzhIKKieTWQ6uW+SoaYN7htbjgpYK2FFKV+R/BgvHsCoYWiiEUwL41Odbg4+fbBVl+qvmgHDj28bxRLISTyQojTikPf8/H1sqepUUL9g3ut/jH/srI4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(55112099003)(260925021911599003)(260925022911599003)(260925021311599003)(10067099003)(261021123027099003)(56012099006)(261021121427099003)(261102123227099003)(261022075727099003)(261022115727099003)(261022105027099003)(261026140227099003)(261022113327099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aHlvNmMya2sxdy9CVDM2a2NicVB0OWNwOEQxN3dld2RYeVYxRis5QUh3L09T?=
 =?utf-8?B?RzN2WWVpcDRaMnhMcS8yZ1NKaGhNanVMU1RRbE0vTnZNRkp6YWRDTlUzR2Vv?=
 =?utf-8?B?N25qN3FONGRyVDMrcHNFekM2YUR6cmtBOW5tZUFZYnNsTnhzTDNRVm1jUmcw?=
 =?utf-8?B?emJVM1Z4bUVzQm94bkM5ZDFWVGIrNndwM2p2c0Q5eU5qVlZVMlpiNktnbE40?=
 =?utf-8?B?djF0NjI5ZU1zYmpkSXI2d3N0ZlQyUTFZbnVlS3hyN0k2K1JLTkt2UTU5UGdI?=
 =?utf-8?B?OVA1QjRFU0VrUThHSmthS21zNFdjQXc5cEI2UWMwM3dIdHFIWFlWQXFIcmFT?=
 =?utf-8?B?Nm9QZDJTaTdBN05qaHNQRG8rRHdMYzA2MFMrcU54YUdHdDVDazBERmRxb0ZP?=
 =?utf-8?B?Q3BHNC80Y3ZKOHBrUFduL1hHb0lUKzh1M3A4a0lOUG9OdExkNytUaUFtUFc4?=
 =?utf-8?B?MkNLSklxZ2ZPMVBGaWVzcGZwZ3VMUCs0UExieG4wQnIwWWNnNlZXSi9vcEFG?=
 =?utf-8?B?dDc5aFIrRVphWVM5bkhmQjVMLzZPOUpWK3hDTlhoS2wzZ2MvUXo5UjBObGFZ?=
 =?utf-8?B?MExMb2hFS0NxZjhsMFhJVmFZNHFrbjNxZjJvaXAwKzZvMkdKUGpZcDNtd1A3?=
 =?utf-8?B?N0dsT0Qwa0l4cCtuMmZ4OHZFNzMveTNITzdNcEU1cm1aUVhHS1hrcCtNdGRw?=
 =?utf-8?B?QlhSMnU3MFFXU0QrTUN3RHVBUWRMUktlTUc0MEk0a01ad25UY1NreEtHZk9X?=
 =?utf-8?B?RHNVNkJucG5qVE1VUkR6MElVOVhCNjNxeU4xMzdnbWRNbWNTOFV1akFqeUlQ?=
 =?utf-8?B?MnF0ZVNHVGRDYXdSMXFWYU82cEFNaXBQbWdRWXppdU5FRHZMYU1nQnBLdW81?=
 =?utf-8?B?Z2tsUWQ1bE11MDhkam15WUhMYkhZbmFMd2R6NUlwTnhWNGlRRXRHeFdIMjU0?=
 =?utf-8?B?RXBoMm9EMURFMlJYNU80Myt4b2tJZTc4VXdhc1ZITFdod3VTYXhab1ZHdnhC?=
 =?utf-8?B?ZEhvc2o5NXBlRHIySWJOd25xZ0tCMDIrVUIwN0dwYUljWi9nbjdNN1ovV2N6?=
 =?utf-8?B?U1d1NWZEOVpDL3V4clhkVDlTSGVWd21sZVJOMFNnbWNXVHRsckkySW5WanVV?=
 =?utf-8?B?STA1UmxZNy9jV1RBajczRmNvdEphamxBK2ZzWDJBTU56UisyQ0lWalJUT21o?=
 =?utf-8?B?aGJMdWRFSFpFTFROb0U5eHNncU5SVmw1TjA3QUNnQU1yVFRzUVVoa0V2bExL?=
 =?utf-8?B?QTJQSjBaZXdDc2JpN2lPY2FNbkx4b0xZRzF1MmRWMkZHNzdFSWlIa0RSdVgx?=
 =?utf-8?B?aHBBeTlNV0R5MnlyVk0wM1VsQmQwaEkwZUZYQXo3M2dRczFQd21rb2h3TXFE?=
 =?utf-8?B?RzBFUmRLS2Q0akdXdEJ1LzlhSDd4aXJnQWV0UWMxVTVscVZCSFhSSmZ1RGd0?=
 =?utf-8?B?K3lINUsxajBxaVRCWnFiWmlxSkFtbkJXQktQc3QrVUZDekI5U3lRSkpxYlVQ?=
 =?utf-8?B?eFpVaEtsbFRQNlJFRzgvajZhUjRtek4vR1NoYnA4K2FCTjNPU3ZxZi9ZZW96?=
 =?utf-8?B?bmh1OHhFRFB1NlpXcXVUZWIwSTVPazJ4RWY4VDZsL1pHWDZ2eU5BV0pHa2M2?=
 =?utf-8?B?c3lpOXlpem54bFBLMUtQek8wa0p6K0k1K005YlE1dVlmTS9JeHg5R2VsZ1pK?=
 =?utf-8?B?QzhQVlg2Tm1HSGxQc25rQ2NEa2dFK1NPN0lQbDZUMTRWSkpoR2RIT2JacTdw?=
 =?utf-8?B?Q1AvSlpmNWJSNC9VRkZnZHlNdzFpeVR2NXB3ZVJWRElZaGxqZkt6Z2xqcjdr?=
 =?utf-8?B?Rk8rQUR6SjdDbVYvY1VhRytGOHZlNmdNSmVZdWRnNFljWjQraHdnMGt1S1NE?=
 =?utf-8?B?T1pEM0ErTmd5M0kxMTMxZEZCQkVUVVh6bm1NYzhqOWNJNmVmd0paY21uTTh1?=
 =?utf-8?B?TWcyQnBkWmYydkFzeWFNQldISlBSWFdwck1ubkhUNG5ncThyZEwrSWRUSllS?=
 =?utf-8?B?c2RnT0VQN1N0SVRsVFJ6TjF5ZVhIK2dEZjJUTDhZRkF4bTcveHVPdWU0bTZm?=
 =?utf-8?B?VUhVNnR5L1FYOUhmUnQ0VFowWlZBRHJSOFU4ZXB0UWpYd1R3Nllwc1dxc0VR?=
 =?utf-8?B?U1crUjN3cC95M0M3N3BLMktrZnU5dWxubFpSY2Z0U0xkSkIwV3NoZXllWndW?=
 =?utf-8?B?cDk1emF5WWN5aDRza01XV2ovdGNRL2lXSzNqUUxPUnZGbTVvbURZenBLNWtI?=
 =?utf-8?B?Tk03bDYrYjJmcEp4cUxYTnpLRlpKcTlndnk2TXo1UGZzSmsxdmNOU3Bic0s5?=
 =?utf-8?B?Wm96ZDRXbWxWdWlNMVV0ME1PUFVKRXJpb2JqdWlzWWZzV0U2WDBRZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dad27cc-a563-4d6e-9e58-08df5107b74e
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 06:36:09.2645
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zf6JZg+DPtJ2myWnBBTq2G15YnHDVzeiROhnZ9Fd/7jrIPFHsQBerhDCREsckFstjsZkqDkXw6Y/V2hyrLzA8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5922

On 02.12.26 13:35, Quirin Gylstorff wrote:
> This reduces the time waiting for the LAVA workers as currently only
> two QEMU instances are available. Also the workers have limited hardware
> recources and are often busy with other jobs.
> 

Actually, my primary driver of having asked for this is the instability
of QEMU jobs on the shared workers.

Jan

> 
> For preliminary results of the patchset see [1].
> 
> [1]: https://gitlab.com/Xenomai/xenomai-images/-/jobs/18561897626
> 
> Quirin Gylstorff (3):
>   ci: add lava-ci container to run LAVA QEMU jobs on the runner
>   scripts: add run-local-lava-tests.sh
>   ci: run QEMU tests with lava-run on the runner
> 
>  .gitlab-ci.yml                  | 19 ++++++++
>  ci/lava-ci/Dockerfile           | 47 ++++++++++++++++++
>  ci/lava-ci/junit.py             | 75 ++++++++++++++++++++++++++++
>  ci/lava-ci/lava-ci-run          | 83 +++++++++++++++++++++++++++++++
>  ci/lava-ci/render-device.py     | 45 +++++++++++++++++
>  ci/lib/gitlab-ci-base.yml       | 86 ++++++++++++++++++++++-----------
>  ci/lib/kernel/4_19.yml          | 24 +++++----
>  ci/lib/kernel/5_10.yml          | 24 +++++----
>  ci/lib/kernel/5_15.yml          | 24 +++++----
>  ci/lib/kernel/6_1.yml           | 24 +++++----
>  ci/lib/kernel/6_12.yml          | 24 +++++----
>  ci/lib/kernel/6_18.yml          | 24 +++++----
>  ci/lib/kernel/head.yml          | 32 +++++++-----
>  scripts/run-local-lava-tests.sh | 55 +++++++++++++++++++++
>  tests/README.md                 | 32 ++++++++++++
>  15 files changed, 523 insertions(+), 95 deletions(-)
>  create mode 100644 ci/lava-ci/Dockerfile
>  create mode 100755 ci/lava-ci/junit.py
>  create mode 100755 ci/lava-ci/lava-ci-run
>  create mode 100755 ci/lava-ci/render-device.py
>  create mode 100755 scripts/run-local-lava-tests.sh
> 


-- 
Siemens AG, Foundational Technologies
Linux Expert Center
