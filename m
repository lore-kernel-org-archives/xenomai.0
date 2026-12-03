Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305055;
	b=u9U35ll6cJmurausDZBGuKsgBHIByPZqN3ET28EFjMl8jOgpMrJD/38M6DI9QTQUOdB5
	 cKboeTPWOfgK/mpEft/r4Wffun97BmxCGVZxkdGpdH4Um4gY26lN/N2gcUmlKMxBDk385
	 vX9TmCnExrQFy6WDkbvmRxBMl195f0jINuLHla4QWL4VaF9HJ2kieFK44kBRjXF1lMAID
	 PFlrWmZ9xZ1m74JGnrnVyiSzIx80ae6Zoj34tTZswPvcIFXI6wR3JGWDL+2ezFEbuaXFw
	 3+1hcPs5tzejmAY3s2313x6EXzWiqhzTBrPPDCQDz6/4yt48IipQrzhqwD8yrAJWrfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305055;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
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
	bh=nHogb3imZs6BBjkIpB3CJfSUgzAz18asvCvz4Buu40I=;
	b=hrJzX5YIDXrdV6nOMWydV+T9tyrTj1Vt1ZMJyOAT3Sms1q8/WUAanF3Aj9FcHZ8NAmAK
	 hx52QduhgnBpt3rMN8nWZw3LNsZmtxe5djCquvZ1EwAW7stNN8hVDrkwqdegz5+sC0nqy
	 qGsilVwjhMitFwL10Tpo/NuJlCoFsBaQGiMKAvv+znaNpDzCTT4941QyaKbUMLbA2bYT+
	 gUMSRu74HuADiiEMfM+Dv+MvIwheZN4bqjrRVonSkPRkZRl+d1tMezH3zE/EcskGSL9YD
	 QveMOU5osI6och1DJW3ZiTIrYqihO5ZGdcvN5abKmZ/IZDn3ivlnhVlin92E8MEw4gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=velB0WB+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.0
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011000.outbound.protection.outlook.com [52.101.70.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA4E606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 13:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA4E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=velB0WB+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fX4XGSlbt43SpWMEfxdkA89rZhDF6vqJvG18rs+MN/+gavZbjbenoNRvJ932DAj/yo2gtnaL2BTX9ZytWkwglfnJ2a/MxzmNCik6FQyJRe2UbtClyUQEstZ7QdWW0ysfJs110qqoFmVDeCaBU5DpFUWeLnMsWCe357S8qemaeuVUM3Ma143Knp9vfwzPoc4N5OMmup4fh2RjbqO/hnIPk6OhQmK0ZXqoZ5c8pMhqviacGr9oEdVDJVnjr0/rb9ZlkYVMltdPQgYUcWbbukOYAHlLA1UQEXFHTXaujtWtNsub5kOYTmOiVMpVuB0HKAjCYbWy8Jb/cE0cqgEIRXXpiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nHogb3imZs6BBjkIpB3CJfSUgzAz18asvCvz4Buu40I=;
 b=oYi/380bd5w3UHQna9j08v04hjbA2OZBxKwZuBcV7H9iF86aMJNlhKNn3780AlbVVvBk3nuJMh7mDeK6KvXIN1UgOdEHxCdMm+npxYe8J+/PnhWUFMYQ6i66e6GfwiT02YW1ZSpwzEVyCe4I07PDS36WiT44O+/xQj2n58X+KzuZWUMuWFZabFnI72XiUqECqxih93QDy1yDdfXWq7cuqKVrDd7d3mE2cDYX2BtFsn68Stbm2ypSjLalGFLI1zN9SasvoCwstFc8Iog0eKhg5eAhmVSgWveeKtcVUX1dttya7lHGW1DnG2BSgpFLdKuAwu3QQOsnhbvDKX3ji/diEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nHogb3imZs6BBjkIpB3CJfSUgzAz18asvCvz4Buu40I=;
 b=velB0WB+liDcE57ohdPOBEa+rimwYkums8WU9icFfQ8THQKsGm0vnaamuzqIhVu1+KrONvZlI30Isp9jn3ZXxOa6IYnSr94mU5lZmigNXo/hE1XoQI6HSS5GWcq/xdaE4nQJEz6WWCTv2w9kUPMg/LvOJBYCTbqGDauQTZJ0ZJcQYH249ecrZHeEJvH8zxCo/3jxWjtB2YG1zESsxlFF/1e1agXuW6JYEaLtC1s62Q7vuvGKvn7e4vxsmJG9H0engd3+aTK+/jvXOX4mc74Zwt7zLZwzDXpCr3FbdEJSPS5ZbDwaugge7SEQNvQ0B2dS38N+dpIU/c4/U0plyKA9Xw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AM7PR10MB3206.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:108::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 13:37:30 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 13:37:30 +0000
Message-ID: <c4251651-f438-4783-9d5b-ad799e192687@siemens.com>
Date: Thu, 3 Dec 2026 14:37:29 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dovetail: Allow for fixed-up undef user traps
To: Florian Bezdeka <florian.bezdeka@siemens.com>,
 Philippe Gerum <rpm@xenomai.org>, Xenomai <xenomai@lists.linux.dev>
Cc: "Kowalsky, Clara" <clara.kowalsky@siemens.com>
References: <5e9c444b-2c99-478f-9340-a7a19369168d@siemens.com>
 <7a8b3975d327d77b63c59669d1a1c2e9040ca7bf.camel@siemens.com>
 <6017b069-9519-47ca-887f-602b7ccc612b@siemens.com>
 <ca091b1dcdfcebdd79f5cbd036e8a0d9f827fdea.camel@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <ca091b1dcdfcebdd79f5cbd036e8a0d9f827fdea.camel@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0425.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::12) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AM7PR10MB3206:EE_
X-MS-Office365-Filtering-Correlation-Id: cb44f72b-cb39-44ee-daac-08df514293d7
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|6133799003|4143699003|18002099003|22082099003|55112099003|56012099006|261022075727099003|10067099003|11063799006|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	qUb3M8XFjxtnwm2tksBrTC1bI7C6eyYMZgaWZF27bjniw0MROX9KFwXeIM3/68IuMIcaStq0d/A3iIhQA5Eh1MbpTBcqNHnicSwebvg1++s/Yoctw/pheZ7pQoYdr6waHHCZRswaP5sjh4oLCcy3koX7PHyMXJq6KGWHu4nwDojhgmKP6QCUYNsOXOdBh4H9Q9PpjoX0fZeuSiny4peN4t6wUR2RVczoocJSJbJQjSL175PWgJugnm16xnkRNYycHM84SsAUrm8ZOKcjMFKCQEnVOfLW2Hf9o+VlefGdNCIQ+J+KYbD7F3jaNxHJnd+H3zc2btJGytIKGZpt5xqjwZR3Ost5azgV7gSVFWj25iv2oFmN8SfQObNddmHjMeggXmL4XQVCUefIve+Z2o7s9L/rLdFyWS3oVlb0suhaFxXomYjfHSw4m8kK/XZ678oEYb0rfcaKJEMWTKhbMkvRswkAAtz8gezXK7jIJ2p/bn0Nrf30m5g5mPBbwUT2wxv0057akkpTT9mjzLExZcYtw9Rxevj3ho8Mgvk7KZY/Bd18JB7ZS7vbhu9yPiUzqf5tM7nxRe1SmKCZBrdeRP2ZOHV/ye8VfVKTLUXA5wrLq5r8RW8mAZ+1Fisp8dnTqDpUwDouwlKEZx5juQF2r66+m+miFotZ6Rab8PYXS24hpYk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(6133799003)(4143699003)(18002099003)(22082099003)(55112099003)(56012099006)(261022075727099003)(10067099003)(11063799006)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eDUrNW4rYUVPY21JaXBZcm1pSDdlY3pJWlFpTUdEU2lNVHhrbGFidS8yZnRG?=
 =?utf-8?B?THJaaGExMm16dU1UZ24xTEhrZk1XK0pUbkl3Tml5ZkRTc0hsVE5pQzdzUnlR?=
 =?utf-8?B?dzE0OFNDZjdSOWdNd0pVeXgwOVcwR0ZETzZFTEplZTJ5MHVPbStuNjk4RXZp?=
 =?utf-8?B?NVFveVlaOU9WNGRjTHU5UFd3aTJJemtSVkNVZW0rSVNDTUl0US8vR2hYVU02?=
 =?utf-8?B?QXJlZGgxQ08zS0pZcEk3MjQ5ZHpqb1J2azdWK1JTdGJWdk5ZOFBoTmJjVEhO?=
 =?utf-8?B?dnNvUHk4bnlOcGhyckR5NWEyRHZ5N1Y5cVJIbmp2d29ZWjFvR1IxNjE4Umdj?=
 =?utf-8?B?RHQ1bjRMQmpCOGhMeTFXRkNkSlUwS2gzS1I1RDlzNzFtV1VUYzduMTFlVjFn?=
 =?utf-8?B?STQ4UUFEQUttYURLM3hidFVQb2llNTRKV25KdEwvdjNJTnpES3R1dndsbXNr?=
 =?utf-8?B?cmdTTjRVeTB5Z1htVmNnZDU0a1RWY1Q1YWNNdG96RFdzRHBkOGp1RzlPZ0FS?=
 =?utf-8?B?WHQrZlRhZittU1N5UHFsZFplRWREbk9yWDczdzJLOTBjeXI2Qy9kRFg5c2tu?=
 =?utf-8?B?cDdXNmJZVzBRNUxHK0xyc1cxM0E5bUdJUStocExGcFpWQ2MvYmtVajNtbzAx?=
 =?utf-8?B?eEpyZnNXRkpaaVpQVDZyODZROG1hdW9hejJEeFlaeVB2ZjFQZlVLVmZVaG5Z?=
 =?utf-8?B?N25Na3REQ0N6Nkh1T092Wm12czFNeDl1U29JWTBmeWJnbkZDamxUa3NNZ2ZI?=
 =?utf-8?B?UDdGRjE4UEpFQndUbEFRZjJ5MXd1d2tha3lLbnlhQkY1NEtROWVGR21WSHBI?=
 =?utf-8?B?QnEyRWVHRW1CWnpjVnRUeTJFQ05BY1RjQ0x4NEE3SUthcHJEeXRSZ0Z0S0Rp?=
 =?utf-8?B?ekZhaU9Oa0luTk1mSDJncy9MOFlibkhzNWorWEJxTWVzdXJkallOUUcvWjNm?=
 =?utf-8?B?Vi90QmppSFA1MUk5RDNaZFNBRmgwQTM3c2FsTk4yK2hEcTFDc0g2Wk9HdHp2?=
 =?utf-8?B?TWRta1pkcThWSWl2bFN6RVNWRWNQakxGdEZzdCtUTnkwN2tNVlJYalJXQ2JL?=
 =?utf-8?B?ZEdYdEdRdmFXU0FFdWZQZnQ5ZDV3Wk5LQnhSY3pyM2h6UFh0MUFZQlpTUWJN?=
 =?utf-8?B?TktUaHA0czNEaHJnaUFKZkZYUEEvVXVmWHNhM01UaTBVMlZHczFHSnhTWFBW?=
 =?utf-8?B?cmNScVl6dFY1RmRIMVE0Q1g5S1ZPT3J1aDN4cTVzYndmaG1NOXdxKzI2c2pR?=
 =?utf-8?B?U0pZRE81bHlWVkUrejE2b2w4eGs0QllLcWdBT09SbTJOemtwWDBpTHhSL05W?=
 =?utf-8?B?SkpGbnJuL2NmVGFhVVp3ajVzMkhpQlRkUVJaSUg2ZTJXNkp0ZVRzTVpIcE45?=
 =?utf-8?B?NVZCYzkvdVlodnJrZGhrTDJ0M3NxelkzUW0rRVlJWm02amhrMjV3YklkK0Zi?=
 =?utf-8?B?cjg0ajNrRFcvSUxRY1RCenpXb1RaVmwxZEVCS25yYkd1Skgrd2tic2loZzR6?=
 =?utf-8?B?WGpySnkvUlIxZU1wN1M4eE1Fem9YT3V0YWdPYTJ4bWh5TjVlTDBybmNIdy9N?=
 =?utf-8?B?c0dKSmtZNUsrVytiYUhlQmVyVWl2OVJEbVNSQnpIQUl1ajhaUDc4QUVqYjhw?=
 =?utf-8?B?MFVUNGsrN1cvckhEb2FIS1FMVUc5OEo3ZWFQRzlxSWNQenpLdTE0Y2MwYUFW?=
 =?utf-8?B?ditpbWVlMFVXaEpYdlc0L3M2VnZicHpiVVA3Rmx0dXYyNkdpa3F3WU0vL2s1?=
 =?utf-8?B?WG1XSjhuRFRUQlhodWFqQjArRkxFVUtXVFR0ZmFpNlA3UnJPNkV1a3YyMkVR?=
 =?utf-8?B?ZUpMcEV4VFhsNE5jTHI3RXBBQzVLdHRwaGFDcUg1Z0YrSERleGFZK2Y4TmVV?=
 =?utf-8?B?cE9iMmY1TnFxZFAwVXlJeFp6TnJBN1dpajhGMVBEQUpnN0hlSVJ0SC9zQ3lp?=
 =?utf-8?B?VFNJZnZsc1NkSmdFT3FTb0gxbmpQdjY3TDc0WUNORjJmdjAvWFVjMXduall3?=
 =?utf-8?B?WXVDZkRyOU82ZDJaNTlSc2VWOTdVTC9ORjRhcVZMSHhwRjNnN1JtbTUwWWN6?=
 =?utf-8?B?aTVTZTZTVndGNDdKVlBXSTNKcFNNaGFnNFc0TVJzSG9NbjNrNVV6OXQveEgx?=
 =?utf-8?B?WVpqdGhiUXVWaGRKNi8yOHJOQmJiKzlrVndrVnI1STdWbkwwVDlmRVluN0xs?=
 =?utf-8?B?ckZyeUZkT1hxVUJsUGRpM0UvemEwZzJCOTRScndjczB5cWhoV3NvK1NvME5N?=
 =?utf-8?B?bTE1U2ppUVMzZkNGY0ZGWGowVFlRZW5YZ3FiRkV2dnFXZmRlUE9WdlRtYzFF?=
 =?utf-8?B?K2tMNlRDT2tqeXI1by8vcHJab1EzWU5HSy84eXhRcWEzV1VBaERwUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb44f72b-cb39-44ee-daac-08df514293d7
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:37:30.0891
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cOlpW41Y+eD42YJeP2HU2LfPuT+mGdaz2DL+dA9HoIPtPVbz9bqyr3lkCsOu19z0zh4FH8hlo8XxnJno9MFJhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3206

On 03.12.26 14:32, Florian Bezdeka wrote:
> On Tue, 2026-12-01 at 09:07 +0100, Jan Kiszka wrote:
>> On 01.12.26 00:10, Florian Bezdeka wrote:
>>> On Mon, 2026-11-30 at 16:22 +0100, Jan Kiszka wrote:
>>>> From: Jan Kiszka <jan.kiszka@siemens.com>
>>>>
>>>> a26701e265e51 added an early return from the arm64 do_undefinstr while
>>>> the actual interception happened only later in the function. The LLM
>>>> suspects that this hunk was actually meant for 32-bit ARM, but there is
>>>> no prove. ca33f993e tried to complete/correct the arm64 trap handling,
>>>> but missed this wrong pattern:
>>>>
>>>> mark_trap_entry assumes that there is no fix-up possible and actually
>>>> BUGs if it is attempted. That makes running_oob is pointless. To permit
>>>> a fixup, we have to use mark_cond_trap_entry, and we must return
>>>> immediately, skipping the mark_trap_exit call.
>>>>
>>>> Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
>>>> ---
>>>>
>>>> The LLM noted that 5.10 and 5.15 are inconsistent here and said that 
>>>> 5.10 was bad but the actual issue was mark_trap -> mark_cond_trap.
>>>>
>>>>  arch/arm64/kernel/traps.c | 10 ++--------
>>>>  1 file changed, 2 insertions(+), 8 deletions(-)
>>>>
>>>> diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
>>>> index c4b29129022fa..306907ece8e33 100644
>>>> --- a/arch/arm64/kernel/traps.c
>>>> +++ b/arch/arm64/kernel/traps.c
>>>> @@ -457,14 +457,8 @@ void do_el0_undef(struct pt_regs *regs, unsigned long esr)
>>>>  {
>>>>  	u32 insn;
>>>>  
>>>> -	mark_trap_entry(ARM64_TRAP_UNDI, regs);
>>>> -
>>>> -	/*
>>>> -	 * If the companion core did not switched us to in-band
>>>> -	 * context, we may assume that it has handled the trap.
>>>> -	 */
>>>> -	if (running_oob())
>>>> -		goto out_exit;
>>>> +	if (!mark_cond_trap_entry(ARM64_TRAP_UNDI, regs))
>>>> +		return;
>>>
>>> Ha, just learned that the co-kernel is able to handle ARM64_TRAP_UNDI
>>> from the oob stage completely. That's the difference to the other traps.
>>>
>>> As we are entering over EL0, we don't have to check for user_regs().
>>>
>>> But what about EL1? Seems we have a co-kernel notification on arm
>>> (__und_svc) but I couldn't find the notification on arm64.
>>>
>>
>> Internally and at Richard's customer, we are using OOB trap handling on
>> x86 at least. But ARM and ARM64 are not fully enabled upstream, or at
>> least fully tested. I'm pretty sure we will find more corner cases if we
>> dig deeper or let the AI do this.
>>
> 
> Just saying that this patch is most likely incomplete as it misses the
> EL1 part.
> 

Not claiming this - this is only addressing existing code.

> And as I noticed today, the "pattern" was introduced by one of your
> other AI patches. Not sure if we can trust the patches for ARM already.

Which patch exactly?

> The AI claims that the co-kernel is able to handle this trap completely
> from the oob stage. I have to read more code to actually confirm that.

The AI can indeed be fooled by existing patterns or by wrongly asked
questions - like in this case initially where it considered the broken
version correct because I provided it as baseline.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
