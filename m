Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796370523;
	b=jRUc0jodQxMFqqrpNnF21VytzekdzvtYEUktuju7KtezWXMes7wjQzVCTRkkexzGyP0r
	 5p7bW/kVDjOID2qzuAjuS0xi9ADxrZyY2N7fGrzRZAqPp9+7N5AeR04SdxlE4Evn9+80P
	 pkFv+RKuvDfiognOUojFDx8lLJMvqjrW/NOz/VJqENY39CD13GEnCeNwgFC3tbOQkFbsU
	 xoIp2n8Pye5t3FkY0WqWBUD9SKGkMgfyYg8ShIQmcA5r59eR92lpXlWgUioDXjZqM7TE6
	 YKkI6/jF2AIQVnM8/MX1C9QPprNL1tJDqDDVSBfgHCf8Vkf8vosdp8/RjN9GDJHFl1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370523;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:Autocrypt:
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
	bh=w9FK3EnOB5pBoMSzmgFg5wA/rnaxbmdZY2h3+jgL3Q0=;
	b=UxCL9VZQaW/MZFGkEm3dQxZlQbwA/AV9bGHTrJbNFXP4LuyKyOfmxYtJM20YGX7JmTHF
	 qxYrzGPax9Ni+V+SIb8MJ5FomHLfY8qSEWMEwMJaT/I7nXbIgm/8IlBIiKDSFy0bus7PW
	 oUNvWj4lIY2n5C5EWtmf7CgNyZPIuTrTt6dUZd9Zdw8k43VKob7D0P/OiRH8FZ8HRMIet
	 1CELwDFSuKbvzGzaD0ecpOpTtshzG9mXZBNekB1m9PUXS8ir2hf9oHfHUyrlmMhUxfAdt
	 6RETb1EK0QQrjugfR4InlEKLPXBvOe8soxcMLBxHBENndSM7MpB9GCJfrswtBB2Qjpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=uQEQa36H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.62
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010062.outbound.protection.outlook.com [52.101.84.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE109606A322
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 07:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE109606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=uQEQa36H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PnOv+v/fK0YwcBS6PF6uo+ArxaFilGEXkQLVad1b+waHoRXTSOx3tEMosqIsiImE5rShzw84kj5DlkUfh9Hjy6Ah67SyspjMh1PuuiHYFEb7dwtE2v1OMqSCODVilYdBo6jcUM/3LfSJ8FUDNRdfKp1pidTRxLuGhjquOZQDmGLMTocC+bYn+DjKCWUQohY5LNfODR5xcZB8vR5LAd2gQ95P+YGXJw+/eWihURhOmoXsWi2QqrGtCJKcrn7kl9vz3r8Ul4W/4d6YawlYKx/inU6frQ7wtmPg3MxJE9DLGKHBuer4TXLZiXO4rEdpFYeQOtt90HhtIv4kreaout+Vag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w9FK3EnOB5pBoMSzmgFg5wA/rnaxbmdZY2h3+jgL3Q0=;
 b=qNBGrIZI0zd7bwuf8joZqCAMZ/kJzC+ojRvIxIWaPfMOd3X+NdisYKuTJgFdx4/sumqrsoXYxtWy1WerNWLbax/UZLRIchbtMchec7Y9zd2DH7Rce5qSCiFx3mFLv6VRBRf0xV6rLCAlCd6Zc3qT27r4eVzscM7jn5y1Ix6EGk+I241ziqVJ9WDIkry8rLRoyLksikGl9jkwZZPb30tYXylVdQL9y3mbiNWuDhCBNzIhx1SeTUJblSQJZnvMxxHLGNolfZKV+RGTHE2EJyvAWGgSKDT1/Lqo3r8xCPlPXVAwGngEOVANL3gTIz0Bz+l5exdQpkm+pMSCY/laqM4mdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w9FK3EnOB5pBoMSzmgFg5wA/rnaxbmdZY2h3+jgL3Q0=;
 b=uQEQa36HHxdDE69iWsCbzxF6oOmGDzhedPeHFbf++2RpHtxB6JxPZc/GAyaFgH9pG08czopxMsmfKNnpb1qR5B1GRJQLNvzuuilC8CTEhsSm53ygnxGm6Iqg/dNpdPXwk7BWCRCOnJ311WpoN2SW+ImvK3WtyR2deDHKawhPShv2nxYcCB8bhlp5tUopPy/t3TOrjjbsQnK/zdsk2BTTGQOq6JUTJ1YL0KK4UM7K894Ir5U1Od5JSd7lyAue/gkpogZWG10cNlXRlItQOd8F1HMn5vKuxFY2uoTr8oIMiO+CCsKHUJRtyqL1Cnv9Y9xSfMcy/qFD/eTyhNAH/lm/pg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by GV2PR10MB9770.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:353::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Fri, 4 Dec 2026
 07:48:38 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 07:48:38 +0000
Message-ID: <c4cafbcf-e43a-4649-af7b-00817e9c9f8d@siemens.com>
Date: Fri, 4 Dec 2026 08:48:35 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC v2 1/3] ci: extend lavacli container to run
 LAVA QEMU jobs on the runner
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
References: <20261203122355.788811-1-quirin.gylstorff@siemens.com>
 <20261203122355.788811-2-quirin.gylstorff@siemens.com>
 <6728f4b8-8c31-4993-9e56-a298f0f57c14@siemens.com>
Content-Language: en-US
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <6728f4b8-8c31-4993-9e56-a298f0f57c14@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0137.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:96::13) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|GV2PR10MB9770:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e57e0be-2e3f-4d2d-aee3-08df51db0208
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|55112099003|10067099003|56012099006|261102123227099003|261021133027099003|261021123027099003|261022115727099003|261021130227099003|261022075727099003|261022113327099003|261022105027099003|261026130827099003|261026121527099003|261028144727099003|261026135527099003|261026140227099003|261021135927099003|261021121427099003|261009223027099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	X/h1oZkYc475AT4GuYgucyJ1lXtQp6Qn8aLqYsVa17frZjJ+Pzf4qJkFUbzXROJJSqfSK9sBfGC3vP8YbPyg1UyOtJBREyf9SaDHYPgltOv5y1Ed+FI4Py5LmzOawPNsl4/cLl/FTAT35OVHu4q53vRSRXGr50zXzrlaDqa0XgoHzI7fjEiTcS83SNCE8xOqwGCBYs/V0nzY3/zwtexp7stpiE/HmFnQoRIST8F0UfpQHeLqKJfXy9vw83mHBVXfqsFedXSo2q4HZ0bNpg/rTul0w1PHoBOJZ/3YJCv35TB6xYJlAoKRYFpN5k10aQXK3c4ZHoaymgqJXCrUaYKxfZpwHrws0NDulJLKIar1Qxn19Y9y5G1fWSLRFrSaXQrbaYy3Edh3WrQotZHQvoraI5ST0Niz9TBjkWxnR8m3CmU3HKpG/I/NbQy4D9vxaqDTnUYKO+WTmjwpcS6LAP3B3dHxbKbf/Cq/O/VnXW0GDIpj1qtsi8mH8ahZTrzwfPbnItWi6p5xCplcYSoyKgj5tufTgpFoyzWzsDQDAU0b0NqpWpdm/oa4/vTlIFjmItPN0+4p3LdVrogkZhcAxwnnvQF1hrzuBc873BZls+zNJeqqFhy4ZkZSbLcOrauJwqQrVzi5NrWcM7t1dTeyQKlr+trBZZrtitZVbbnnIbjbnOw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(55112099003)(10067099003)(56012099006)(261102123227099003)(261021133027099003)(261021123027099003)(261022115727099003)(261021130227099003)(261022075727099003)(261022113327099003)(261022105027099003)(261026130827099003)(261026121527099003)(261028144727099003)(261026135527099003)(261026140227099003)(261021135927099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dmtGVUJSVlR0OHNyMnM4RGxTL2h5enVPUGl2MDdXd3JDVmIwZU5TaDBycDFL?=
 =?utf-8?B?ZnRaVUxVNVRHK2dybEh5QThQOEVmUHR1UjRMMTM3QzQ4YmRLNzgvWmFFVjg2?=
 =?utf-8?B?WC8yWlg0OHpFZHBnVXV0WkNYaFlNTmtQcXhUT1pYbVlyRGMxckFzUUdNVnpv?=
 =?utf-8?B?OHJ6OW93MDlaaG44YjBZZ1hmbG56WUk3OXJsTmxXdXZEcXdtNVpMaWtVT2pC?=
 =?utf-8?B?d1RZN1Jqd1N3bDdrUm1TQmVYUjJwK01mcjhEbUxFODc4VWovL2ZuaVVhUXpm?=
 =?utf-8?B?ZXRnS0xmR0loVm5zZmxiMis3aytOcnRaM3JYUkpTRmdRMGxsdGkxZkVGaS9z?=
 =?utf-8?B?ZmtQUGRzWWQ4Z1V4ajlBc0poZy9PMVRSUlNQeDBWaHUvektsb1h5LzV0c21U?=
 =?utf-8?B?RGMrMHdVVTNkOVlHWlJzZVB3SEhsVy9odmV6dlErakMvc09mc05Dd2J6blNQ?=
 =?utf-8?B?bmRVSEZjY3hlQjZkc3hKU1F1T2l1K25GbXhqY0c0dGtKZWR5dTlNMzJrc3g4?=
 =?utf-8?B?NjJxaGs5bHQ2aWJ1ZEkzSXMwT1pyY0xUSFlYZ056VkZwV1lFeWhkMmZkR095?=
 =?utf-8?B?UUprQnVxTDdHUkhIbTV1MG5IVnFITXRRKyt0Z1VyaFY5RlJOOWFuT2lsQUMz?=
 =?utf-8?B?bWpNU2hYaGFpaVh4dTNmM2VRclRDcVdXanpuOGdWQkk2YTM2d2pZdFVBY1Bm?=
 =?utf-8?B?VXFGdzRBc2pnR3RxTGpsbFc5azZ0UnpvcGMxU1lyOGMzc1VDejU4MHB0WnlI?=
 =?utf-8?B?eEovRW1zSWw4UUpzODVJZC9HR2FwUXRGazM4dTVMM0lPbmxOdDJNU2Nhd3ZM?=
 =?utf-8?B?MGcxTnZocnY3WWRqVUN6U0hJaFVrT1dpVjZnWmZhejM5R2NCejBwa1pVbU9m?=
 =?utf-8?B?SkJ1ZkFOaEhiazN3cEZXRjhnemR2YjRIbTVmU2tQNWxPelg5bFVmZEZpZTls?=
 =?utf-8?B?OEVad0MzTHdYMUsxTklpSXlUdUZpZVh2emVSUitDTUhuMCtMT2tyckNOdjBr?=
 =?utf-8?B?dDNIU3YxdUE3aEdsTVkyR2Q1c1BlZjg5STdhNlYwYlNvV2lJM1lvcUplQXdG?=
 =?utf-8?B?eEg2Z2I5MzZJek9uakJPSSt2ZTNoYnNaUHRxNGJoVUpQdzR3dWtWaStOWEJk?=
 =?utf-8?B?azZ3MjdDeEZmY1oxUEJlZXNLLzVBSXU1S2JUUEhIN3Ewc3QydUdzSW1lT0tw?=
 =?utf-8?B?UWFrazBneDRLTDl6ZmtvNFZwR3pweGNTbUFRT0JMU0lXUnVGMFRwZHRCQVlO?=
 =?utf-8?B?L2w1dUk3SUNoQWtSNW9admo0cmhKRTBpQ3FRcWtMTzRXc2hIaWFWZStPS3lO?=
 =?utf-8?B?L1FTdjg0ZFBuUS80U2QyYXdUT0RQV3BFVXpzMzgvazh2WnRBeWl5b3NhSzVr?=
 =?utf-8?B?dUFmMkdIdmt0Q3NmS0E5M25NM0dacHQwQk5qUGZ3YVVIOExYaGhETjRTTmVM?=
 =?utf-8?B?eUNvZnlscWoxK200NzY1TTRub0FiY2NualBkRmFETnZ2d2FaK0s2MGVvZklM?=
 =?utf-8?B?WDYra1JramZaWTNZZXFFL0tYYStZcTBPK1pkZ2ppdXR0U05VRko5MTArQUNC?=
 =?utf-8?B?TGpLUlhaSGR1ZGR1QkZ3TVVyVFRPaWxuOGVrTmJ3SDhKL2w3dkJvQnJMM3N6?=
 =?utf-8?B?dmlxdDA0RHkrb01PcTFmam9CaGRKMEVhZkh1ZHhJQVU0Ym1aWFoyV2x4Mmgy?=
 =?utf-8?B?WHBWVjNnYWRmU1NpRlg3UW9UYVdRaldFdEZ2RlY0cnBnMVVrU2xieThsR2dU?=
 =?utf-8?B?MVBFOU8xQkdiRWFFL0s4bzRrOXpxMm8vYm5iNWRWNW1DTTdKeHZGZ1YwNHRO?=
 =?utf-8?B?QjZaUDYrd1BCZUcvaysvVm1mSTVEdDVML1dFUytzVHIvLy9vNUd3cjFYWVhE?=
 =?utf-8?B?Tk8vQmt2YzVkcUJDTHVKRTlzT2VDSTlSbkNUN3VSQTJtRWJXb2tvanczRG56?=
 =?utf-8?B?MmRGVXR1TVdWazdUdkxsNnQ3SStjUFh6VFRWcjVFVHpQT2VKVkhQR3EwNzND?=
 =?utf-8?B?UGpGN1NzTllpcU55UzlqNlVYVDFiOHViaFJFZnhHTWh4bk0zUi9BaDRXcHBN?=
 =?utf-8?B?WFNDdWpsN1g2cXpjQmNRZWlFdnpXWlZmNWdSRUMzelBMVVU3MklkNlFlNkpL?=
 =?utf-8?B?UHFXaStvOW5IbWpCNWpEZWZFMnoxeDg2cnpkVjR2d1NpZFRqRXFFOHI2ZjBP?=
 =?utf-8?B?S0RXQ0FhQzVLN2Fpa0g1dk5kOVM2MzRXcmpQR2k4T3ZDVW4xbFV1b3pCdFNj?=
 =?utf-8?B?WS91K29YbjgzUGx2UzZiRjJZdmREaWR2ZnQ1Q3VYbFVzZGlpYUFlbWR2MUZa?=
 =?utf-8?B?Yzg0Z3pXM29IZkVqbEJ0Ymx6QjhsMTFwalo0ZE1XMlRJaEgrN2pxUktKZWpN?=
 =?utf-8?Q?LiCnYIAyCuZZtQag=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e57e0be-2e3f-4d2d-aee3-08df51db0208
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:48:38.5473
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ONuT8yf/vclaSKWKCfpN/ODweQ2klVYJNdRRSXarGkPnxDq2Ms+MPkT/kLPCLEdJInPJXNSzRIDsierPKg7/k/xWdgPCzPLnzVtN+zmaAxA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB9770



On 12/4/26 8:12 AM, Jan Kiszka wrote:
> On 03.12.26 13:23, Quirin Gylstorff wrote:
>> In preparation to run the QEMU test directly in the pipeline to
>> avoid the bottleneck of only two QEMU instances in the lava lab.
>>
>> Extend the existing lavacli container:
>> It is now based on the lava-dispatcher image and keeps lavacli, sudo, curl, jq and
>> xmlstarlet. In addition it contains lava-run (lava-dispatcher), the QEMU
>> system emulators for amd64, arm, arm64 and riscv64, the LAVA QEMU device
>> templates and a small wrapper, lava-ci-run.
>>
>> It runs a LAVA job definition without a LAVA server or worker, fails on any result other
>> than pass or skip, on a failing lava-run and on a run without results,
>> and writes a JUnit report.
>>
>> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
>> ---
>>   .gitlab-ci.yml              |  8 +++-
>>   ci/Dockerfile.lavacli       | 17 --------
>>   ci/lava-ci/Dockerfile       | 49 ++++++++++++++++++++++
>>   ci/lava-ci/junit.py         | 75 +++++++++++++++++++++++++++++++++
>>   ci/lava-ci/lava-ci-run      | 83 +++++++++++++++++++++++++++++++++++++
>>   ci/lava-ci/render-device.py | 45 ++++++++++++++++++++
>>   6 files changed, 259 insertions(+), 18 deletions(-)
>>   delete mode 100644 ci/Dockerfile.lavacli
>>   create mode 100644 ci/lava-ci/Dockerfile
>>   create mode 100755 ci/lava-ci/junit.py
>>   create mode 100755 ci/lava-ci/lava-ci-run
>>   create mode 100755 ci/lava-ci/render-device.py
>>
>> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
>> index 51da0ed..bf60c78 100644
>> --- a/.gitlab-ci.yml
>> +++ b/.gitlab-ci.yml
>> @@ -101,7 +101,13 @@ lavacli-container:
>>     before_script:
>>       - buildah login -u $CI_REGISTRY_USER --password $CI_REGISTRY_PASSWORD $CI_REGISTRY
>>     script:
>> -    - buildah build -f ci/Dockerfile.lavacli -t $CI_REGISTRY_IMAGE/lavacli .
>> +    - buildah build -f ci/lava-ci/Dockerfile -t $CI_REGISTRY_IMAGE/lavacli:$CI_COMMIT_SHORT_SHA -t $CI_REGISTRY_IMAGE/lavacli ci/lava-ci
>> +    - buildah push $CI_REGISTRY_IMAGE/lavacli:$CI_COMMIT_SHORT_SHA
>>       - buildah push $CI_REGISTRY_IMAGE/lavacli
>>     rules:
>>       - if: '$CI_PIPELINE_SOURCE == "schedule" && $ONLY_RUN == $CI_JOB_NAME'
>> +    - if: '$CI_PIPELINE_SOURCE == "web" && $ONLY_RUN == $CI_JOB_NAME'
>> +    # keep the image in sync with the scripts used by the test jobs
>> +    - if: '$CI_PIPELINE_SOURCE == "push" && $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH && $ONLY_RUN == null'
>> +      changes:
>> +        - ci/lava-ci/**/*
>> diff --git a/ci/Dockerfile.lavacli b/ci/Dockerfile.lavacli
>> deleted file mode 100644
>> index 58f3cc2..0000000
>> --- a/ci/Dockerfile.lavacli
>> +++ /dev/null
>> @@ -1,17 +0,0 @@
>> -#
>> -# Xenomai Real-Time System
>> -#
>> -# Copyright (c) Siemens AG, 2024
>> -#
>> -# Authors:
>> -#  Jan Kiszka <jan.kiszka@siemens.com>
>> -#
>> -# SPDX-License-Identifier: MIT
>> -#
>> -
>> -FROM debian:stable
>> -
>> -ARG DEBIAN_FRONTEND=noninteractive
>> -
>> -RUN apt-get update && \
>> -    apt-get install -y --no-install-recommends sudo gettext-base curl jq xmlstarlet lavacli
>> diff --git a/ci/lava-ci/Dockerfile b/ci/lava-ci/Dockerfile
>> new file mode 100644
>> index 0000000..c321cc2
>> --- /dev/null
>> +++ b/ci/lava-ci/Dockerfile
>> @@ -0,0 +1,49 @@
>> +#
>> +# Xenomai Real-Time System
>> +#
>> +# Copyright (c) Siemens AG, 2026
>> +#
>> +# Authors:
>> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
>> +#
>> +# SPDX-License-Identifier: MIT
>> +#
>> +
>> +# LAVA CI container: lavacli (for submitting jobs to a LAVA server) plus a
>> +# standalone LAVA dispatcher that runs qemu job definitions with `lava-run`
>> +# directly on the CI runner - no LAVA server, no worker.
>> +#
>> +ARG LAVA_VERSION=2026.10
>> +# commit of the tag LAVA_VERSION, checked at build time
>> +ARG LAVA_COMMIT=9c1b4c2c679667cbf252ebb9658c6de4f27ccefa
> 
> Using both version and commit is logically redundant and even harder to
> maintain. Maybe it is better then to rebuild the container, including
> the original Dockerfile in our own.
> 
> But now this whole thing is pinned, and we don't get implicit updates
> anymore via the monthly CI runs that are scheduled for this container.
> Question is what we want here. If we pin, we need a renovation job
> instead, not just a scheduled rebuild.
> 
Mhm, i can use latest + master branch. The commit is only for the 
device-template which we can use free floating.

The only thing i cannot change is the bpo selection of qemu.

Quirin
> Jan
> 

