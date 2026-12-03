Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282035;
	b=JgWhiW3zJjgBW1sgcQ+XywfN5rm31V2yDOLzqiTgnITuRLRI6V8dP2tQtRVegTHGz2ox
	 2IMJZbaI7z869t0YlaFK9xcIe43b8156FBdvwzWh3xaRBSDdxPg7M9rk6RGo3s7iKX18c
	 neJua4rnXvKdmcglgh0PzJPvsFCrMltasCIzuJgJC4chj9sLeyoK6fzdZQXiQfay8THdu
	 0j4g8i0/MaVm+JiYedkRg07apaVmrJwvu+M3csk/bzd1npqs/CNv/p9CWanbgLdoPXlR6
	 FWUtBv/ACdWeLSuXrjipYKbnKguK82anZWo0K9l0MsdebnCX+Gwxj30/PcO0q0rE9uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282035;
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
	bh=CpI91Lr6sV9yuOmX6zs69+FNTKMdvPwh7ugG0sDwroI=;
	b=QtA2ePmVp7wpydE/AM67p6Kh3rS/tltGX68BTYTIkUgv5DRsOB3MxoOs6isO8JIyeOXa
	 jKvKblLgWhnlqyVYY1dGzSyCJBE1LSK4XS5xcTJ7bUE+WW0BoJcu1WULLaxbhcbpa2bLV
	 5ed6llQ4PwRbNiDA4BDxs2TEDDiGRBsCRgRj9XOj2uFEUNm6oG6TEnAVxBLRvcn4+OHhH
	 bYhGbHnU/l0FXmvea/HAY9aGkM70e2N0N9Sg7kW5yxQJbaWa8rkBBMz2YJ4QlNhzVdfh3
	 OtEOLI1316hy6M9UdcNvmcIDEHiUVyBsq+9kmpgaknwxzr2Hb6EVY04y5JiZjnXMjRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ZzGdlcFu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.43
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013043.outbound.protection.outlook.com [52.101.72.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEE4606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 07:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFEE4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ZzGdlcFu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gx2qs3isMwsF4r6wZ0VHntfDjZ12Ke8bYd13VRqCnmZvL8V4Si2AhRwhdFEs4Do8NgUj7LwkL0govI306Md7a88BtWld21/Pj2DP/If4RO5LWLcKLe4ySlUYjzsJAo/Vizw7v31UIQmIuduxdKKRif7WV3F2DLpbNk338OlpMM5Ygr5ovl5sjXGJfDjEQqOa/3hoLGEh8THD12KRTHVDgUM3pqrdEDcWfuc2nqksrqvM9OEiyEC987+gaQXT70+lyIgG5ATnIGQ1anPMaIFgkpKpeq0E6dTPIsdqoagKz1/Xs0i2A7lfhbgoCTLmyZ6/Rd9hOWgAA5jQa0f1EdQ0sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CpI91Lr6sV9yuOmX6zs69+FNTKMdvPwh7ugG0sDwroI=;
 b=yh92fqQ4O2+7IjMIkR9w1Aql0HNp1HuuoUJNWAga5zXhN+PN/qjZXaAcbeePk2hbjUjP182NP3L/1vagiMjiby5yuJ7Qa5hYTQkIpne2pPoLpt/nONuCIsoxGr/MBet+HAYbG0fJGfDlIZ9G+0jmXzGDS98yzXfE7sAg2YxnpsMyM3OGNhSJ3P5W6shDOaFGL9hM4LRBgSJaHkfpGTbscVKgVf546wONInjKOO9Tea3KEjFAlkCQAt0r8yOH60HyfPwUjRGG/eug2BK81CANwjQ66Bz94MFNZFFJPv21ONK+N//oNBbpwsIm6VIytX+okAZ86u5UgrRhXkYn+hE3ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CpI91Lr6sV9yuOmX6zs69+FNTKMdvPwh7ugG0sDwroI=;
 b=ZzGdlcFuCO0+wYIyHLySsVT5lCT0OfxRiVRghmfnXHkfge5BYwiwjqbw27x3QG7VJwi21wRUNGGDUjlyFzqPMFTi+S4WLpzOFlVnnlFuf4SnhLka+0TcBMRUy6zYxXsK6+qL7dRyvyQv53t9vMUaUfd8tsvvJxaxi7wdoSM34nFM+InwSXOHm5cQQVUmzRf7wGYTyV06kCC/XHDYjCaQpeT/+a4gfgMPzOyDMS9LpqNCOdXHVihvg/RGBELo8DB3MhS975jc0QBTJ7nfkC4zcUV51YTEudHb794g1S4ACxxVr3l9foOM1TtuHi7lhTwAiO+YMm24htYHlxMTCJvK6A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AM6PR10MB9208.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6d1::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:13:51 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 07:13:51 +0000
Message-ID: <21cf99b2-f245-46ec-b4cf-8cbe28a93906@siemens.com>
Date: Thu, 3 Dec 2026 08:13:50 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC 3/3] ci: run QEMU tests with lava-run on the
 runner
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
 <20261202123559.582019-4-quirin.gylstorff@siemens.com>
 <5596b1f2-6df7-4556-b0de-e353ae1fc372@siemens.com>
Content-Language: en-US
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <5596b1f2-6df7-4556-b0de-e353ae1fc372@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0093.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cb::12) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AM6PR10MB9208:EE_
X-MS-Office365-Filtering-Correlation-Id: f9f6189e-2b65-457f-0e17-08df510cfb9a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|4143699003|22082099003|18002099003|3023799007|55112099003|261026135527099003|11063799006|10067099003|56012099006|261022113327099003|261026121527099003|261026130827099003|261028144727099003|261022115727099003|261021133027099003|261021123027099003|261022105027099003|261021130227099003|261021135927099003|261021121427099003|261102123227099003|261022075727099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	grk08Nk0HeqdBQ08CvVkJLe2enF39RXjqwtF49kmAzh0snt2h1RznLqbFMBI8o++PuXKxCzktwxSfeAga/ke3tKzyRBvtbB9BMOaa83zR3Zsmk6WzJWlXtEjqhP+Ss5exUwOTDHYJKo1aWnYNsb36c4n49RMaxfE+WWHD4bwlq94Hp7t0dFtST9KLYz2RwvSM44DwD6oVNcUhklvXCc1+LOYgt5f6yL/venxF/EEAVL3BjnBxpouR+hXRtXtgGnYTkNXSlRJ/lFbNuIDglLcDPa4xKzkUB82xORO1je+pnUTkIZ5iSX5K9p9SWkht2x7NkUZ7yx58wD5wTFiCjRVxyHPaibWB+4nmA3DGJV9STwMyOCf5f3eHZSNcGUZ5AQxUnPOEtunzsoSR+HAHf4n0vyp7t3pUkYRvnIu/3jtA+7mzuDf/4Jx8keXmpO/KHkEUMng3B48bn0YIDzMlpAkjWJI+dzfHBk3NDYbrEQLZF12ixAYAggN/uX2hTk5QEjd4AUyjseDF80tFYUJ55zeDcV2a95ghqLe8RQR7u0jw3VEYKqMOq2+p2T5WEWu/yDtpn0oNUfw235ihpR26GX//AiALls8K8RP335xWwxtbjGdRBEwSMVy4etCaMuFLlp7Mt9+wKz2kOH5+7iJpm8pWNMp6HcvKw+5hPx9IAbAV1g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(4143699003)(22082099003)(18002099003)(3023799007)(55112099003)(261026135527099003)(11063799006)(10067099003)(56012099006)(261022113327099003)(261026121527099003)(261026130827099003)(261028144727099003)(261022115727099003)(261021133027099003)(261021123027099003)(261022105027099003)(261021130227099003)(261021135927099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026140227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WmdpdENGUWJ0S3BvVCtoenEyVmJqMWVlMW9wU1BVam1qSEcvSEJNVS9mWGYr?=
 =?utf-8?B?c2tmbkpMZGYvNmZrU3V1YUV5d09sQXZDTzlBQk1FR1g1Wld6TjQ0WStmaEI3?=
 =?utf-8?B?MXdkVHcxK1JkTkdwWG1CZjRNNjI4VTFITE1mblNCcVlmLy8xMkNVeFFPc0d0?=
 =?utf-8?B?VzRJOXY3OEgvbXBHQzlBOEpUa2lMREoyS3AwZE9kUVovWjBPamt3aktrYncw?=
 =?utf-8?B?QmNzOGlzMGkyOWpBRmlEMUNldkxVUVM0aWVQdFJsR01IY3RyTHdZTkJmdHNo?=
 =?utf-8?B?VC8wTTY5bE1HV2Njb1IvRGQ4WmZMQ0w4OHBweGMzZEdkQ0VMNWJMU1pXQnNx?=
 =?utf-8?B?SWFwQmwyQW1pMG5QeThZdjVNbVZyT2IwZ0U5WjJuL2dzdnlCVDdWMjk3dmJp?=
 =?utf-8?B?eTB1VzdaNFRFWmRXMVAvVjdZcXNNeUErQTQ4WlBPMDNyaW5RYjM2cTNZbGRH?=
 =?utf-8?B?QlY2VVJOa3BVTXdHQ2hWRkJGRWs1YVA1blU2V002NjRoOHhOTVpNaW5Uc01J?=
 =?utf-8?B?Nld5NURqWDdJZHBkZitscnFPUmR6MWV0UnFYTkt5Y2JIYlNUYXQxZ3VmWGZx?=
 =?utf-8?B?UlZ0OTZJT04yZ1hKYVlYUy8xQjhwaEIyakRjV3N5QWpqK21pZyt4aFVpUEtC?=
 =?utf-8?B?Q2pDTDV0MXliMWVqTzV4dlkwT0RhRzBIUFkrRlM0elZQZnN2YWh0czRrazNP?=
 =?utf-8?B?Y3VZQlA1dUNYVC9aUXVDOFJ0K1dDTklteW54c3ZuVUxxbUFvcUJQNG5WbXB1?=
 =?utf-8?B?S1JSWnNtRDdyUFcvcTBvUTFmWU94SHhYa2JoQUJMZ3g1UzV6eTY4RURER2J6?=
 =?utf-8?B?ek4vWFR4eTJTYWdMOURpOEtaY2EzK0owTnBDM0JEenBNbnFOSjQ3SGdLR3dP?=
 =?utf-8?B?NDFnQjBYL3hOZU40S3BtNWlDN3A2Sm02OVEwOE80ekUzeVJ0eUpTcVJMMzVs?=
 =?utf-8?B?UU9HckVraFpjcDZPcTZyQW5RaTRVOWhjS1lsdE1YZ1VWVERmVytQTU9jWjNG?=
 =?utf-8?B?cUhqTmt2UzNvTmZOY25WOWVpckJITlZCeG53RWV0WXVFSHFnOHVORmVlOWFj?=
 =?utf-8?B?Z3liOE5FdktFSjlOUnhPcFRoOVBYOThnc01KeVlKOXFadHpjczNhaDIwZm1v?=
 =?utf-8?B?NFcxekp4SjdjUkZJaVBlUHZIQWM1VnZtd1ZNQU5Ja0ZybU4vWFA0UThPZlFU?=
 =?utf-8?B?UHJMUHFyYUV5UmRJOEhhdVRmaHN4SkpIbXNxdlpFRFczcmx5ZDhiZzVGeHh0?=
 =?utf-8?B?WHA4VWdHUzh6aE1JQ1RoVHJhOUUvVEx2T2lLaHBXdXVsK055dU1wbzFSSVZ6?=
 =?utf-8?B?U2FvUU13MjExTDFoKzBLYW5TMjNLY2pucS9ZdXNodVBQbnhiL2M1S0ZJTkJC?=
 =?utf-8?B?dDJnekEzWWVKdUExN3g1SG9nb0dyV1ZlU285aVdTZ05oS25aSEd3K2Q4VDlF?=
 =?utf-8?B?RU4rMHFhNVRqYjZSMUUzNlpselpxZkNjTStQeG5MaDAwZWpWU2tZdFN4Y2NG?=
 =?utf-8?B?MXFHczdQUlQvb2ZrY3NYMVZoTXN6ZnhaMUl6T3B0ZVZEak5XOGRsTDdLcGll?=
 =?utf-8?B?bzBCRUJ0RjdlY0RQSlovQjZjZTI2b241VUFjejd6cmVXM0hGUi9xeXBCZEl3?=
 =?utf-8?B?R2Jpb21UM0d0OE5pcmM0bGpHaHZrdkh5K3ZGS3FyS2krTDlqVXZUNEorNGJk?=
 =?utf-8?B?eEtqZDd4QVFtL3VkOStiNkxnYjFlUzhTdUtoaUphMHRtaUVWa3JDaDJwZExF?=
 =?utf-8?B?d0pzSkVGRDJQazVZajNVVmhaQ1FzUWtrV254RTkwZkthd0hhZUtLWUZPajJY?=
 =?utf-8?B?NTRUeUMzZVFhZnEvbVVvOGFnNzJVUWRxeFFnYU1sWllUZTdxTGZrdy9FVHFO?=
 =?utf-8?B?Uld3ajk4VUIyZ3lYRG82UEE3UmJiUmNhUzl6M0ZHNEZiZnBSZFBqd1JaVDl0?=
 =?utf-8?B?NHc3N3lmK3paU0Zad2RNb2hsQkJEQ3kzQlF6ZnlTNEJLSjdqOGZCUU1SQ1ZW?=
 =?utf-8?B?c0FkYjU2V1Y4YXJsQjY1Y1ZUM3BxTmJQcGtreURnSUJiUWRLeFE1T2hVSXRN?=
 =?utf-8?B?VmZ4bGVLRk1HaG1IaUE1N0VpYjBRZ3EwNjljSnhGNGRsOUU2NWk1RWVUaGxL?=
 =?utf-8?B?Y3MwQVFMMzdiK0N2YWZkd2RWZk42NXc3aEw2bXgzOFVzYVNvdkt3R2hoN0RJ?=
 =?utf-8?B?NVhaUW51ZWk4dTZSd1N4dWs3RE5mbTZJdDNaZ3l6SUhCdStjR2Q1RDYvRWpk?=
 =?utf-8?B?a1ZCYkNTZ0JnR0FyUi9pV0FlbFVEUVJrNTYxVnZ0N0diVjlRb0d0Ulk2bk8x?=
 =?utf-8?B?R0Q5NjRIRDdYcDdESWtiNXQ2WENkWFhxWnQ3Kzh2M1ExalIyak5OK3ROYWll?=
 =?utf-8?Q?/6OQZs32s+ht4Ca0=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9f6189e-2b65-457f-0e17-08df510cfb9a
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:13:51.3416
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yeuk0ZiERDcqE014ukp+pBKIZxDuh+gnteFsjj2DWbDgT7PoAidQGzFcQKuKnf3TeBG37bMbalkVtDmcUsq6nSJuXTRGer5KKWKoGy1U9P4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PR10MB9208



On 12/3/26 7:44 AM, Jan Kiszka wrote:
> On 02.12.26 13:35, Quirin Gylstorff wrote:
>> This reduce the time to wait for the results of the QEMU and should
>> speed up the pipeline runs.
>>
>> Replace the lava-test jobs of the QEMU targets (amd64, arm64, armhf and
>> riscv64) with lava-local-test jobs, which run the same job definitions
>> in the lava-ci container on the CI runner. The jobs keep the rules of the
>> removed jobs, including LAVA_TESTS_ENABLED and the kernel selection with
>> KERNEL_VERSION_WITH_QEMU. Results are published as JUnit report and logs.
>> The boards still use the remote LAVA server.
>>
>> Setting DEPLOY_URL_OVERRIDE skips the qemu builds and tests the artifacts
>> of an earlier pipeline.
>>
> 
> We still have problems fully exploiting the sstate cache for rebuilds
> that are actually not seeing any changes. This works locally IIRC, so
> something is wrong with sstate management in CI. If we fixed that, we
> would not need this override.

That OVERRIDE is more for local testing and skipping the ci. I could 
remove it from the v2.

Quirin
> 
> Jan
> 

