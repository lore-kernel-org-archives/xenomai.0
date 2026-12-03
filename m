Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282155;
	b=swJe0OKh3KiLa8zDWlmoVLiN5oheyYiYGWO596ZHt7i+u1Ih3Qk3UEIJZCI2j0HEnekk
	 Bg6UuMEWpx/ItDem05p+CmoXYCAwYpvaooecbuDdHwi0o41rNbyrtSs1fhcDFfpRMVnFR
	 WOg0tkZRi8g6BoolUfNqaePfmdwUMf3n4zuedjPQDB57Gs0wxbX2XHC9tIw41Xhp4lCUj
	 U446gn65bKPIi24uqoWNoGOkPmyNc9vjYKN1abZZexgyJQKLXs7LjgfNJolqcXtPvjZGI
	 dpHcqEiGMKFfGksZgg8AEL52gElOZmfamjHvr2fVJOYA97rj+EG5yIzeQnHdmL2XeXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282155;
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
	bh=3UjRVEObdre6GtuVqPDz2lIynZLLH2A+KmMlYr44t/0=;
	b=e6V8aNKkDZS+G5G1huGZvj8hLkv0ElMD/F3X29tddlraWLwXfpqvMYiN8xmA7axAjs/b
	 QeUWvpxTZewIk/py2V3RASmCImFpEO4CWgasOxSAKJO1HPIEyMP5XUu2SxSKdu86E44dR
	 gwxvqQAsHGSd7oth+yoN2IXMyPuisqtxvqFdOuIns1NdO1l6h9SUmIiNZno+y5xP3d0cp
	 FsEdfhvU38c5iME2TckyrgYHcOhBWplBhUKBKb+in5vH2UIfkBNPVPdnc5NVWuR9KdYWx
	 VKBchw/8BYJuOj4YvXTPgQ3hEpVA4PDbPn4nOPj8ga99AmsFGCeTKoBWQMAoHUcVQeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=WPSvECEN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.9
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011009.outbound.protection.outlook.com [52.101.70.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F6F606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 07:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F6F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=WPSvECEN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pmSkG7w+XMZMXVgsTyP9TMWuWRPcbAeYWT5XzcU/i5ibZ575Pk78YhEjo9qzyIvrVdypBoLcG1OSQ5wFiZB4xYizoG/Eo7NgjYFeOY3GD14YgsySs7c3knAyzBnARrmEsyAt/GESXH45/y+e7UkmHe7ZaalFwhNU8A3Aq7UcsVqIbrffCaNXR7nYdboU4tnyIW+8H3tsXP88KQ0G9cnF1il5za6cr2rLEXgvz0fSyMrdLbQRdqzWBYaVO1unHLMQISE4hb6frMq81iUSVNSesQZDwqPCsQ7Ofl7sKpmPM0vwa2ovMIcyS4PlbPIK6c3V8Et8CDVf8xAQ0LZNTc9LcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3UjRVEObdre6GtuVqPDz2lIynZLLH2A+KmMlYr44t/0=;
 b=RlpUzqQksuQV364JHgzp/eMMKqPVdPVLsbxWOBdsoTG+OqxJMzaoLThD2/YXbXVw7aIWXIFssyHGrz0NEYpg+XbC2rVY3NTCIzVfXeCB0etLZWM1r8CZ3vcft9XW8XOixMYZH1I4s3uxKVI3RWBbwUgpOYCRrOjVxr1T9ZR4lHp0SJanGoYIIwe2PKwoCXLlzyfkuWdtQNpUP1mSd/4H+Fh+4pWWx+JYkOR0C5RTD4wXJKnCGOT6FMo7LSzlk0x+I63DC5d1LEG/S53JzYMEaEC/ytWIlY6CSyGJ65T1zqRHCfazWOS+vMQh9XMxpZDB/tUOW5m6TlHoWXZaa5OJeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3UjRVEObdre6GtuVqPDz2lIynZLLH2A+KmMlYr44t/0=;
 b=WPSvECENAA1d4Ir59E6KY33UeNsENEfOdzcslt0vLj0NyBVLYlre55FZwWoO1hb2xFYwitYw/sOo5Wm5vvqeBbzFnvzdAcsp3nx6Hxb/PrZ9zlGDVOxtrWfHudB34a0aA4oUBsv0i9TKUWCv4X03SOpNA1gdv6tJjkDZs36We6QUNSlEQDeuaU9qFR8fAT+8UQKKCNfuTjb0x6P1XFP0cRj4gkq0XRWq5tJJUqDx9Bj9gmpu7wjCGNje64FNnQeTokEI5WDUPkX7qP9cqMQvVH61EqcZ5SoJfSaQjNDfuoxryfNckztWh8dqSE1lpkgUY3SzrFVB1vn9dTR0HBMJ2g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by VI1PR10MB7910.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1be::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Thu, 3 Dec 2026
 07:15:50 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 07:15:50 +0000
Message-ID: <15b3e6f1-207e-4543-aef2-9cc068ed878d@siemens.com>
Date: Thu, 3 Dec 2026 08:15:49 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC 0/3] Run QEMU tests with LAVA on the GitLab
 runner
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
 <bddf2eb1-f0a3-4c9c-81b4-cf3a57f9e235@siemens.com>
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Content-Language: en-US
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <bddf2eb1-f0a3-4c9c-81b4-cf3a57f9e235@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0148.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:98::6) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|VI1PR10MB7910:EE_
X-MS-Office365-Filtering-Correlation-Id: d801ef93-f9bc-455f-5b96-08df510d4293
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|55112099003|10067099003|260925021311599003|260925021911599003|260925022911599003|56012099006|11063799006|261021123027099003|261021121427099003|261009223027099003|261022075727099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261022115727099003|261022113327099003|261028144727099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	lP1E+R38kPRQKBlJprHY9FhW10T2ZUHFqP7yPg9LYqLOjUq12wZMJuUmMLjHS2GyfbEygmC3AyUDCqvkYnS/eVbIxdeQxvfSBP8KhoNQclOZQsnYhX5Mhnq11evKWItGat3utu1+hrxBlMAz26FuujXewkargORPf4SW4r9AinkrF2VA3I48gE2wptfAsekQoMSzNrphz1U5PW+ttcX6kr+zIw3iHcpP7B5/ta7VjgOOReLI93TQHM0JgdCDgOZ97F/D/Mj70gOEXZCxE4VX4loHAbfyz6foQYQFXxcExFa4TASc2wRChIbcUOJojPADNJmGctw0vBgfKu3qp0FGCnziYsV/u7QRhjOz7UrQGfV7GKab9vKWGB+ltlPud+htwJB7Btex9XTY8AxUr6/fHdSTijf6bPqJdplzTk0dUbzBAhzY6+5c1XT2JHfVVvpbOxVqDGq45gwSGelhHVyAwrLYryCR+iNemI3MwuHMzzhOFnDj9HZKuOnpvYTxAYDS6sdrVnM+To3bR4zx9gpfSImGuDJdpoYl3e0wZCOyA+A5y22K1SmWjhc6JMxO7pmkYnyvYqnBiShvBgShy4WD3V8HcqHn6PEVh9GEOfj0+9SawnPwFRbL2wHcLpdnBddDmjTExXyUHPoyLhbbVZnrKjiXVFfH8fKTSF/JtLwAniw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(55112099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261009223027099003)(261022075727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022113327099003)(261028144727099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UnY4Q3hPNTZMZGYxbGVESTZLUlNydTBGOE80ZzVLWXB1M2VaME5VaW1XaDhs?=
 =?utf-8?B?ODQvOUdnZUxvUXVmZVpOdDJXTnpsZHpSQ0ZkdU8zWjFvcG9mbitJVVhSeER0?=
 =?utf-8?B?T3RqL0t2dGVmdVF4SE9laFFtWDRrSTBCby81cDFDcmw1RkZGSEEyUXJGdDc2?=
 =?utf-8?B?Z0dreXdTTEFNU0ZGVEVVYXVIYXVOeXhmeUorUDYzSmRwZ0ZsVmhyOVFtNWxH?=
 =?utf-8?B?Mm1QZEE4YndxWXpaaThFQ2tlRUVYL1QxZGFxaDAzSTNrNjFTWFR5WE81V3F3?=
 =?utf-8?B?QXBqYThDa2J3WVh3WDk4OVFjaFl2TlN3Y3JrVFJHZDlvWlZpaFA5UDQ5aGZM?=
 =?utf-8?B?QmNtRGJpNlBXRGkxY1BlSWx0ekdWZm5iZEN1TCtxM1RGRGtsRHBMR2ZVdDJR?=
 =?utf-8?B?TjIwbXpVYnpVY2FFQlZDdFVZYUFCdW9RaUZHVVBXUllvY05jNUNGT1RmYkFx?=
 =?utf-8?B?d3R5Zmtyb3h1djZpNm9ISUVBSnNPeEI3b3I3MXdQN2N5aVZManVxVGpBUVpJ?=
 =?utf-8?B?MkxCQmNGM1RMeml1Yko4cnVBUlBRVHFyNCtiVFVqUFFkN1ErRTRNU3VYdjAv?=
 =?utf-8?B?ekgySDFpT1htczA3T3pSdXJhd2lma1BoQlZGQ1lsT1E2Nkd2MFo1c2JjMVFy?=
 =?utf-8?B?cUpQd2N4Wi9XOFFmZ1VYUXBnaDdsbC9YNHJuREhSWUo2bGRYQktwb2hpNGNO?=
 =?utf-8?B?SGtYSUY2c2Y2QmxFbERWMHVJcCtaaTNhVjB1dnRDZ250ODRrZkczZVZpVkFH?=
 =?utf-8?B?Y1RFUjdYOWVDWVYzZThXWEdNd1hWOVQ1cWRYWWhPRDNRTnl1L3YwZVFNM3R2?=
 =?utf-8?B?c2J2SDd3c1g1eC9saW9ON0RKNlNKZlZQckx5bnlmQzZvT2wvbXNWMENqaEJD?=
 =?utf-8?B?bHk0aDA5UnRNczVPU25HT1RYSS9lQUFqa0IzeWR5S0xxOCtiU1UrK2RXcGpQ?=
 =?utf-8?B?REV1MVBiNGs5OGVFRndLRXZvcndyTDRGKzl4K0Y1YllTdjZURlNpZUY0dTZj?=
 =?utf-8?B?UVZhVXp6VGpLTFBYUTh6RERLa1FHZ2psN1ZCaVpEcUwxNU5EalBXNStCbElu?=
 =?utf-8?B?YTlCUE1JQTRDNnpiUDgrWEZDRmZ2UXEzQ2M3Vm5UeUlNSFdXdHJiOGwyeVkr?=
 =?utf-8?B?cEZZUkNnbUs2T2ZlSE5xZno2aXZzc2F0MlYxeEZOS2pLNmsrd29nVld5ZkpU?=
 =?utf-8?B?TmJkeDREaitPZjVDVjhHMmlpY3hkYk5DZjRnRkc0SEx0amxoTXpGaVhWRHJJ?=
 =?utf-8?B?VEdaaEE2VXgzdmI5djhTM3VMRUJHY3NFeEJNS0dobUN2VmhzWkREd3N1WXhS?=
 =?utf-8?B?WC93QVZuL0RYSTgvc3d0cGR6YkZxa0NFV1Bhd0xOdDJNUnJORmFEekRLOTdG?=
 =?utf-8?B?aXBRZjVFUWh5dkhMV2lGZWR6WTQzTFRNa2tZM3l3VXBoWTg1QksrRTE0MVJZ?=
 =?utf-8?B?ODhEU2tQdnVTWEgyVDJHZFE5UVEzMTk1NFVPbGZDWFM2d0t2SXFvZGVYVzV2?=
 =?utf-8?B?MDIrMGdXMWZ0WjdOZzVnWitGdTJBVkpLbGhkTHo3ZW1wVUhWeVVZU0pVRE5x?=
 =?utf-8?B?cTJsVENTYkRSNkw3T0JYT2N1REQ1VnBNUyswMk5pcG0rSHdLajl5WHNNQkQ4?=
 =?utf-8?B?MCtiOGd0QWoreks3WDUreTBTbm5CdFNHYU92U1YvdUR3OThoRWQvQlpCcFFL?=
 =?utf-8?B?amlnY3BwcEFSbDFDMHo0eWhzeUQvOWJ3a3c3bkUwMStZamM0NW83eUVZVS96?=
 =?utf-8?B?TUdrdisxanlOUEw1MklORVRDYU5xV0NSaHE4dnpWWDJOTDE1blMrWU9aZnJE?=
 =?utf-8?B?eEE5K3JPWVBnSVc3MUxDdVZ6dUpTTnFkK3ZxQmx2MkdWdnFHblU4UDVaNHFQ?=
 =?utf-8?B?ekQ0c0dpN2FrNGNycEJtK0VOeXRZYmdncXBsZmVXczFPTXh3Wm1MREVtQUJ3?=
 =?utf-8?B?UUZQd1hzdUMweDkxT254ejludVRSaklleGZ0bGd5V01oNkIreE0rckdWd1ZH?=
 =?utf-8?B?STJiR3poNlVOa01kWlNyb2pyTm5FcW5oNzBlQkFFY0x3cUZiaDIvT0pXWHJp?=
 =?utf-8?B?VjFwYi9oL21EWFFwSzVObHpWZEVVYmRXYWJIMC9PR0h1c05YUFZ5VXNhaVBK?=
 =?utf-8?B?eXpVUDFYTlF0YjZYQURVaS9wSzJ2YW9GQTQ2eU9sMW5NSWcrMHdhVWJZZjN5?=
 =?utf-8?B?bzE4LzJGcGQ1akhpZVNhMytIeHdqcCtva0c0VUowVFpJMnZweERkQ3FuK3ZS?=
 =?utf-8?B?eElqdnVYb0hlcFNYdlIzczRjQU5CVEIvcHd5c2xpRzFjNDhOOWdISWVUWU85?=
 =?utf-8?B?TW5wUDB1TXlWcER5T0cwYnF5WldPeThiRjZKRml5bW84M1pJRUZ6UGQ3REFZ?=
 =?utf-8?Q?zGlONqcxuaij6zEI=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d801ef93-f9bc-455f-5b96-08df510d4293
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:15:50.4037
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pNImdVET+QQJ/YXKWM/I/l/2xUtAj/m3rN7NGv2shLB7BPyFtjWN1pABUpWE2xdODWlwv+NtmvRDilhDyLboSM/1qrIOIxAQ70phGThWeDU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB7910



On 12/3/26 7:36 AM, Jan Kiszka wrote:
> On 02.12.26 13:35, Quirin Gylstorff wrote:
>> This reduces the time waiting for the LAVA workers as currently only
>> two QEMU instances are available. Also the workers have limited hardware
>> recources and are often busy with other jobs.
>>
> 
> Actually, my primary driver of having asked for this is the instability
> of QEMU jobs on the shared workers.
> 
> Jan

Ok my bad, i will add that as a additional justification.

So in v2:
  - move the container setup into the existing container build
  - drop the DEPLOY override

  - rename the script?

Quirin

> 
>>
>> For preliminary results of the patchset see [1].
>>
>> [1]: https://gitlab.com/Xenomai/xenomai-images/-/jobs/18561897626
>>
>> Quirin Gylstorff (3):
>>    ci: add lava-ci container to run LAVA QEMU jobs on the runner
>>    scripts: add run-local-lava-tests.sh
>>    ci: run QEMU tests with lava-run on the runner
>>
>>   .gitlab-ci.yml                  | 19 ++++++++
>>   ci/lava-ci/Dockerfile           | 47 ++++++++++++++++++
>>   ci/lava-ci/junit.py             | 75 ++++++++++++++++++++++++++++
>>   ci/lava-ci/lava-ci-run          | 83 +++++++++++++++++++++++++++++++
>>   ci/lava-ci/render-device.py     | 45 +++++++++++++++++
>>   ci/lib/gitlab-ci-base.yml       | 86 ++++++++++++++++++++++-----------
>>   ci/lib/kernel/4_19.yml          | 24 +++++----
>>   ci/lib/kernel/5_10.yml          | 24 +++++----
>>   ci/lib/kernel/5_15.yml          | 24 +++++----
>>   ci/lib/kernel/6_1.yml           | 24 +++++----
>>   ci/lib/kernel/6_12.yml          | 24 +++++----
>>   ci/lib/kernel/6_18.yml          | 24 +++++----
>>   ci/lib/kernel/head.yml          | 32 +++++++-----
>>   scripts/run-local-lava-tests.sh | 55 +++++++++++++++++++++
>>   tests/README.md                 | 32 ++++++++++++
>>   15 files changed, 523 insertions(+), 95 deletions(-)
>>   create mode 100644 ci/lava-ci/Dockerfile
>>   create mode 100755 ci/lava-ci/junit.py
>>   create mode 100755 ci/lava-ci/lava-ci-run
>>   create mode 100755 ci/lava-ci/render-device.py
>>   create mode 100755 scripts/run-local-lava-tests.sh
>>
> 
> 

