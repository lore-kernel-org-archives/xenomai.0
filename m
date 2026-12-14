Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229726;
	b=HbDpt4I3P3HTMd3SDy0FunVchXeuXNFrC43xP7XbYQTc42WAfRwK5PgY9CAnSCMHC+VK
	 iwk9Z/iKaPQhyFtSx1OoCgCe5fSpGCd89/Xj1OfW5IWkyIvG8Rwe9ke2qfN0vCWdAeA7n
	 YBul78i+qkZwxJrFz3td1lUnD3V60oAW21oB9YLNW9U5QUdkqzz6KdI9lHAQIuzYG9ALl
	 XBDic8JKfYVP3o+ON0e2bibKbYdvEnJogGedtbJ9iaSp062cTybkFqvtU/4nnEz0VnD7U
	 QvORsAhZ/36+XoS1uuiv8FMBzbVxDrSHcfOccShT3jbarhGlJY9jkvolFbF4ijwkRyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229726;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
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
	bh=AmKApo5EdhrmbE7yFqTopf41kAWBhJfA/rsRVlBkbdU=;
	b=4lHeCV35nr/2UxvDZE4J2NU2Zupq7FULfA3AXmGLnQ4X2jhvBu514BfoX7IoCCeYbJEn
	 k9JcUjDVp9LbcKnBcofq+dJFnik6XPQHWfZwt66pBhEPUwCLvbj8yRfe7Xs833g0NyjCU
	 rkJHPQWSXmc8VR709lyzyxcg5xiLq69k8FVC6H516jbp163tmeOwDTqWb2/xodBLDqAUk
	 KxFURuIRGpjYA2++uww46K5Y13pshMrI5l5E9WlediKp4ALjn++Ajc8MbIn/9FdaTcG1T
	 GqjWu3C2rJlTG2Vh4qKSvzmaiN29cwzMkfIjjYvVIRv++JJ5Yn1L7ZFxE/75KYCU5Yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Ah+5CYOK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.46
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013046.outbound.protection.outlook.com [40.107.162.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28BA606A31D
	for <xenomai@lists.linux.dev>; Mon, 14 Dec 2026 06:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Ah+5CYOK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DnLlDfe4xAQyEs8RoegDaRexWaU1SgY4ouHTVAlzZsG7/Zap8d6w63v8eHP/yN6VZcxuY624G4714NE3UNSFSCpk47lzefEDnz1ywnR2CHINZe1fzt4QPp0xpjFrB5pZYHxO9AwFcZq8hMo7p58FbQsHi8rDZUIg0H6YIm4giLelNRkh2/oEhpwy3FvB0+N/jaJYIpSCRz3UYsyjvzug1xrjEWyn3+ZSBsV2ravKV8tfu/ndL2JOlQP7rPT8HQYFsz9KRp9GRNBJChWjJUMbHOCETET4T7uv6aJzuy+KxZyKSIYd34fNL7C62NN6aABRQqCP9Zhttuae2NobIaAL6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AmKApo5EdhrmbE7yFqTopf41kAWBhJfA/rsRVlBkbdU=;
 b=i7VCD7fHE9nJPHTSr/XS1JqsviOpVbxAXAXZCLV5FNGXhjSp/R8PrKkoNQnSPQDvtpl2s3x79ekIPuvpLqZis5kO90v57eN2Mg2sN/GEpg/EKxSRYpnm7qMIMWX8Eqk9sWrhdn48cvNukjRLz+X5zFJl+4uMso4X9qhKC+pqeNjSje4ouuoHmt+Q+lSEO95RfkDR0R6Z4176+9NvcnBTfWBIKmL0n7BjteGUCjzDQEz2/XMCERMOckx+OJQIdmLJ2Z5wEj9l4OkLU8zyRzjRombiKfPMNJEFQMe1AnjH//jZu9MTphVDv5EphASJ/lEtMLZipI5XK9L+F4xY9Xzy6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AmKApo5EdhrmbE7yFqTopf41kAWBhJfA/rsRVlBkbdU=;
 b=Ah+5CYOKddgjG8CfuB1BAvPr4VFXiW3fmiR1+41r8EkvDZsr93naqrXXzymk3SSj+BfAhYBd643kFxSbyxxx4KSrdFZQ9zVjAalFchHxz75eCvd7kDMIMw7JfNQMG5XMsDLu/GLhw0U23oeYG6VcxkcCa+YbZ6Alw8D3rav/80VR3QfjH9MMPRdTxAUe8RNG5m6g7qPCxjK90/8ObDUqWFe+Rh5Qtx7ci6qaCcng6pXTQLGEm71yfRAMWj+cUHy1Q8MBjZItYOhgIMeMtRLruGPJDEyAQsZrfAfGPFkt+stde2zV4B/e05vS0mqMfVoBdvpn2fJNT+P0+I8O5Xkh/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAVPR10MB7137.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Mon, 14 Dec 2026 06:28:39 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 06:28:38 +0000
Message-ID: <71ac7844-ee47-4b80-9264-10a8c87c7e45@siemens.com>
Date: Mon, 14 Dec 2026 07:28:37 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: Teaching Sashiko Xenomai
To: Richard Weinberger <richard@sigma-star.at>, xenomai@lists.linux.dev,
 Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: upstream+xenomai@sigma-star.at
References: <vYMOW02GReWwHMO_bsAxYA@sigma-star.at>
Content-Language: en-US
From: Jan Kiszka <jan.kiszka@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <vYMOW02GReWwHMO_bsAxYA@sigma-star.at>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0140.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9e::8) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAVPR10MB7137:EE_
X-MS-PublicTrafficType: Email
client-request-id: 65aa3219-1282-466b-9c43-95042b158059
request-id: bf00ad17-94b3-46f3-e0c4-08df59ab7d35
X-MS-Office365-Filtering-Correlation-Id: bf00ad17-94b3-46f3-e0c4-08df59ab7d35
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|55112099003|10067099003|261009223027099003|261102123227099003|261026121527099003|261022115727099003|261022113327099003|261022105027099003|261021130227099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	GlkUur/23I+S4LOsZG5CP6Cowy3g0B3SjOIIqILwIRhEoC4GB9wvbnWjZsLTj8jdLOFoVcjjzmKrdn5HR+3656cND+ILAQ2igroBm3PvIThYj2P52b8JXmH3VXMdLJBtuU84NXylZpo0Efv+mI9406cn/L5waZkpMvX1UDIuUW/UBFkzcc9sTj8hLihI+OfHyf/qXoQtktI7feYrFZKAifMNM1yDq0bzrtDtKMp0cbEgSAtNrrC7Yskt9Bzi5wvJcgCqzCQnHvt+UZro7PbQNRISL9Xj7ExPVL6tFeMRZEDzs5tvRiqk1dVpAh7o/YAanJgWRFjJyQGE7sskdc1k6wB2IFWbgX7blh/DnxUFu1qaQrV+PMVnRfecnMTZk0eHnxfXihWi5hEbExaewQ1xZTvLmJLUcnSG+aO6RkQ4EjrUXZqjqQ6RF7uruqt31+tuUDA4yX0gC1xIRNkNLKCDISPCnVB4vuYMHaBTDzUGlbwwJkPkaZ7WOZeXnxh/VXEUXVkpjnG+2+FfPtFmIV3b6SEtuXBqOYiEfkFL0OtoyVPUSycMH5QpWFsIEN5ID7uxJ4ntc80y57I49RxnMR45w/glHV6PZ5xi3ioMVlUYh3A0JMla64Cp3qCBLwQ1UQYb
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(10067099003)(261009223027099003)(261102123227099003)(261026121527099003)(261022115727099003)(261022113327099003)(261022105027099003)(261021130227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?czFZcXRERnVoUkZPVlBRRVQ5M2trNHI4UXhjOThhTXZ0TXU4M2VOS2haWUtD?=
 =?utf-8?B?UWEvbUYzYUhTdmdrRjJXYUpCQlk0VFVmSWFQUXcvSVVxV1Zhd2lra1YvZGJD?=
 =?utf-8?B?K3I5Z2xCSnR4eW8rdGo3Y3gvUVZVejJHWmMvc2VyOHc3ZXJYc0dqZVZkb0Ro?=
 =?utf-8?B?d1hyMmF2T3Fsd0lPZTB0ZXE2TlZjNXpJdWNDTmtqbTVuYnRpZ0JyRWhuNFRX?=
 =?utf-8?B?OVdHZGFVK2U0UEIzSWxMM3IzZ3IzSW1LQVJ6eStkWUFZUGJ1dW9rT1lDOGdu?=
 =?utf-8?B?OG9adWIxc1NDMldOamN6TmdhVUdGQzNmUFVhcmN1alAvQnd1TEJkaGpuUDl5?=
 =?utf-8?B?UmZSR3pCNFp0akpMbzlDMXlnNU1Oc1VTaThqYzBjREYydDdicitWKzhyY2Uy?=
 =?utf-8?B?cDNLeHYzdkhINzlZUlhxV25KR2FjOVVXbC8vejZDcmtHTThjZmJNOTdhNmVV?=
 =?utf-8?B?YVR6cUZTSXdyWWJ0M2JZd1VKVkRUQXp3NHdscHhscWJhOVdaMzlPcUF1Q2RK?=
 =?utf-8?B?cVdsQ3lEaWhXdzc5bUVSRG9XMnZsYVprKzJwc3lmaGxCVDBiNnI0Z09HaXUx?=
 =?utf-8?B?eXZlMEZPRWVldVgwa3lZQVRaTnJDMmRkUy9Db1VPWlU1bEVoYVRVNGpmZzRF?=
 =?utf-8?B?cUVFOWZFcWtybEtnZ0NqSE5sWG82ak0rbXdRWEhOYlR0U1duejRNWkxQdFlX?=
 =?utf-8?B?UUwvbHVUMU1ZdlZkTkVlZXBTTzNFWHRVMVVWR1A2a2hPMVZEN3E2TVg1clI0?=
 =?utf-8?B?alVOT0FnMm5VYnh5NXZkdmdhQkdtSDljS3V3UnM4SWx6eWluTSt4RndZTDFt?=
 =?utf-8?B?N2NRN3QvTjh4U0l0UHlIaWZlZlN0Z3h2Yk9tUm01eG5KcmtyTjV4UnUzMHF5?=
 =?utf-8?B?cFdaTUJicWZSMmFteVI4NEhaYnZrbCsvWUo4ejhaZHp2bG5YTy9jNzJZa0w5?=
 =?utf-8?B?dUE3L0VKYjBrVG9wMmxMQ3k2QmJmQ3YvWkhrMDVKRUdQMXRWdU9wejUxZXp4?=
 =?utf-8?B?cnM4TEs5VExIdmp0YkdqUnRzYVFva3VMK1l3QTliVWd4RWFRTm56UGNFbnJk?=
 =?utf-8?B?ZWFQd3dUWWg5bGJlb2VRdXA3ZDRRQjhQTi9FMFJBRUFXWHRFTnNGVnMwODZ4?=
 =?utf-8?B?a2pxK3NYNEZvNmNoODhDQkZJbDgvU0VFN2tucU9xa0pTUitXenRwRzZaR2lq?=
 =?utf-8?B?OFNGYzlSU1VzS3hHVThCZERBNlRtYXZKZS9BZW9qWVZMQUpLL0lER0Y0Nmxl?=
 =?utf-8?B?K2tRZzZ3QkZZeVBVSlZUSmpJL1h5OHM2cUd4V2FPejl3Z3BQWFVoYUJhck9F?=
 =?utf-8?B?RnlLb2s5N0RDRnA2Zm1iOWlBRTM2NElCblBpdHUzQ2lFUGJzaEdZcGZLUHVt?=
 =?utf-8?B?MElOdUJyQmw3MGlWWVBpZU1ZUGd0TTJMelRvaTJKSEJ2V0ZtV0FRWjkrSTdy?=
 =?utf-8?B?QzRnTmVWNXZySFV5QlFLcjNzaVB2TjdVM01udDFvM2tRYXNGM2NDa2xVcFE0?=
 =?utf-8?B?ZmFjZURaMkxGVjZIZWxkNWNKWTVzOFdCM2NzOVVXei84ejU4a2RyV3lCYUp5?=
 =?utf-8?B?RWRpeEVYV1R4cGtVa2o4c1NDQ3ZZUkxYS2dEdSsxZzhtMGNHajlLem12TVVk?=
 =?utf-8?B?SGpvUDhHUUdpMzNvSGhhQUd3UXJyZ1FENytVS1F2TGZMOXNHRm1MVkQwOUdO?=
 =?utf-8?B?RGxRNWN3WG95Q3JndlFuSDc2YkFlOUZTbDZwaUxvelFwV0grYkN1cEV0ZGJ1?=
 =?utf-8?B?QlpjQnhYY25zTVp6c0twZTV5aitiNHZITFVQV1FrM1orQmVRaEdsc3llckFZ?=
 =?utf-8?B?R3JldDlteUh2cVlOL1hZem5NSWluemZUcEZ1Yjk1dzBLaGVKcWJGNFpJMTRM?=
 =?utf-8?B?Z0dxK1VMVVdrSGtBa0hCeDZhRXBaRDVSVWRnbU9PWHF5Uzk0NmRYTEtKNlhi?=
 =?utf-8?B?OE1BWjgyZlVxeStSMjg3eHBLVE5La3BlcFFPdnhlNWY1MThMWklzaVRxeDJ5?=
 =?utf-8?B?N0dIMDl0QTZRd3JRdGM0aStldUUyK3VQSDZGRnFOVU9NdzN1MXFBOU9pL2dw?=
 =?utf-8?B?R3o2R2hqckRJVExqczkrTzFWa2xUKzhSRFgyeDFWVE1lN3h6RWlvNHAwamRo?=
 =?utf-8?B?eURseXZmZ3ZPbmdrK1NNdkhXZ2UyTFVhYXZoekFOcUpJZXY1elg2ZU1DaXFJ?=
 =?utf-8?B?ZEpjaysyZnM0V1dXT0VFZHMySm1jSjRUcVNaR1MrQUdybFA4YVNoUzNoRWdx?=
 =?utf-8?B?Mmh0OUFacE1lMjhRWVVaMGw4N092QjR3MnlxaG9pZkIyUnNucGV6bHdaMFE5?=
 =?utf-8?B?cFBpeVZvKzgvem5pU0dlaXlDeWF2NHk5TUY2Z0lpWHJwRFliZU1LZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf00ad17-94b3-46f3-e0c4-08df59ab7d35
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:28:38.5919
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lLJ+o3MWwRYeka7xz2OHGiroSNZTdb7PKDINA5ddB8LhdGiao1ysLT3n6pSoWYvR9ek2YIz2HFYPhLepTkum8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7137

On 13.12.26 23:12, Richard Weinberger wrote:
> Hi!
> 
> Lately I found some time to play with a local Sashiko instance and
> wondered how to integrate Xenomai.
> 

Thanks a lot for exploring this! I think Florian did some experiments as
well.

> After a little messing around I managed to create an initial integration I'd love
> to share with you:
> https://github.com/richardweinberger/sashiko/blob/rw/xenomai/designs/DESIGN_XENOMAI_REVIEW.md
> 
> Xenomai is challenging in two ways:
> 1. It layers on top of Linux, so existing Sashiko review prompts should
> get reused instead of copied. Fixed by adding overlay support to Sashiko.
> 2. It consists of many different git trees, user- and kernel space,
> hopefully addressed by having detailed review prompts with match patterns.
> 
> The review prompts have been mostly created using an LLM.
> I prepared a document with more or less everything I know about Xenomai,
> including pointers to the documentation and let the LLM digest it.
> The prompts have been further refined by inspecting the git history
> and looking at what kind of bugs various commits fix.
> This is also how the Sashiko integration has been tested. I asked it to review
> known broken commits.

And do you have any stats? Both regarding correctness and efforts (tokens)?

> 
> So, please have a look at the prompts, I bet there is still room for improvement.
> 
> If you like my approach, I'd ask the Sashiko maintainers to integrate Xenomai.
> As a next step we could try getting Sashiko on the mailing list.

Well, integrating is the one thing, and there are some non-kernel
projects already upstream [1]. But the key question is who will sponsor
the operation? I'm not seeing any progress with QEMU [2], e.g., only
many concerns that costs will kill you if you are trying that on your
own (heard that offline as well).

At CIP, Ulrich was working on local LLMs and tuned prompts for backport
reviews [3][4]. While this would likely require quite some additional
tuning effort and implies certain hosting costs as well (unless everyone
runs on their own notebooks over night...), the approach may provide
better control and long-term stability. And it's much greener (to the
degree AI can be).

For my recent dovetail reviews and backports, I was using Opus a lot,
spending something between 200 and 500 token-dollars last month (token
economic forbids to let you know who actually charged what and to whom,
specifically when working for a large company...). Advantage: only
minimal prompting was needed, no fancy agents.md etc. But this does not
scale very well to other contributors, obviously.

Jan

[1] https://github.com/sashiko-dev/sashiko/tree/main/projects
[2]
https://lore.kernel.org/qemu-devel/bfacc761620e29347af03f3b613c6c877b4c1862.camel@alistair23.me/
[3]
https://cip-project.org/wp-content/uploads/sites/55/2026/11/llm_cip-folded.pdf
[4] https://github.com/uli/sltr

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
