Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796139389;
	b=HHX0XjM7eiqIphuFAMRBbWuYXm4BQuYASpdM54RvtDuFhhvRl5us6OGfrssk4eTu4ey8
	 /tl0dmLG1LnQ3E/pTQCUS1bnup83R3mNyMhexyKWRoruNowdToyGBVjeRSSmQ8QyGYZfo
	 wOn3F5qkZGnLKUYIgipoDQ6vi9/c8abC7eGwcYm/B8hFawlA85FWU9KJZsP6ygdYfolPA
	 DJlKcuIAr+F7GTf67fuDbQQg3KlY+ojVx9fSWVRc7pIh/A2nZ5dU0WDGBW4A0gHeFeSvs
	 ijVu9P8ExblmKs6j1spDNmmDBEx7MN49A+Rt8HXIpnWFujf/nFuBv5uPo5MQF0vriwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139389;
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
	bh=TAdh+3rjSKgZQHISc6FPTHsyoTR9f4IX78zVL6J82HM=;
	b=CTo4xONHpi8YHkF5U9H/09fxDc8TCOgweWVd1dyaB+Q2KpGgLTjAhOKZpoyBpaiy+7bH
	 76NNud+A8MOZr262J8DHrvxLa8nW444eX47ClrXA5QLztdR/Hw6ijbgRPo2ORNDEp3yo7
	 wrzlAwyJ+Pu8Lpwjy92+uwt2wjeEE7apN6haMM+IR5hv7ESMTKBDfvKvUrVnB/WWC8U3c
	 7S+c1jAGau+XKi99qcdw/YhBwM6pAbENnFGV16lTkgmxho58ufoSmHLfIqffM5dvEM6Zp
	 dOsRddJ1pkl3weYS+aBo4XScEHF3PzsPiJpRx/VDJGyZCLqPpsNHBV5jcRCgjOZzYyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=aNfYWC6P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.16
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013016.outbound.protection.outlook.com [52.101.83.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ED5606A31A
	for <xenomai@lists.linux.dev>; Tue,  1 Dec 2026 15:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61ED5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=aNfYWC6P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zCPibe6y/HTlGeNd9fhjHIMm9CtLi6WXCniVifd9GjVISOiT5rsMcrHueSXiETghxZiWEjh74qTxyojARG5am8/VGkGMqVhHLe5JTd26QOXVZuVDl5kMPdug2IDAJMPQM8DEubLQRL5TaQ3pBx8m4c77txewdKOM53Hv8Fo741BcRIy0KOA9sONlhcagaOauDG72ApqkLy0anb+aeGJvCuZTcnoxzI3PFHTFuJ0a2GFDsI4oGQEFYzmL/cf6dankE+qlm1thEMtMZw37E8mcjIbb1lqtNtAPcS8TA1p/DV5Mbl+W+/CWqYK3lro2Gnxe6nYMNwlk3ppjozoW5VhM3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TAdh+3rjSKgZQHISc6FPTHsyoTR9f4IX78zVL6J82HM=;
 b=m0Q+15e7S00BW8twbyio5wMTw91O/QdKfcYLjAbiWkLqr27ZDL2BqgnQ2SPluzEH4osoB8eMTPmIUu2QEPtqb3SSCjqUtK6Bv52/BxtdC4s68kJDDou2h+x+/2KopuCrw4W6upYHqIXQsSAC+81AfTSbDBbo4CR4cZOQXsbiCVp3TDQZTVfNTtDCMK+FWN/jtHsLriWFMJUzE5Bi1eA/+3rxDjsIlFx4qq5utpFl0bPknf4hOAdyYEjBxc5nUzr7SmevrR7s9swqxF4u2Aaa87FiGbbxUzmtkWEkyWCMpzfoJyiBo8WO/JSipKBkqHdNL9TZIP72qrYWMpizzxJ6kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TAdh+3rjSKgZQHISc6FPTHsyoTR9f4IX78zVL6J82HM=;
 b=aNfYWC6PgWGm6kUCqGBOHELVYEGAryRzH6OvaJUgDoWl0qbLCAcsfQ2V0IQ+Eu5UgCmoAt/+EmpQwgMLxJln7I+3ONQ36j+lLxn/jc4r3kPdFmxTjh1bS6CqToammDuo2MteEH56BP7fJQSx549SOTJi5LUhbYT98aeChgMaI8uPXkLr1tAte3lwoLWtMhLNjsmBoIImMWfEGc4X1q5t/M5RXzOt46ucP0nnb73dEXIr/HFnjt/rgQsck/srH4IKjkVS8ViOI1Fu+nXmw+F9l5X4TvQFht82jlQvgRp4Fhvqog194IYxDiOXm+8yDfYZ9tlzvc9zpm5h5s12q7nB0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS8PR10MB6820.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 1 Dec 2026 15:36:25 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:36:25 +0000
Message-ID: <f7c9e248-fd02-4e09-be6c-7090987e724d@siemens.com>
Date: Tue, 1 Dec 2026 16:36:23 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/5] RT throttling
To: Richard Weinberger <richard@sigma-star.at>,
 "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 xenomai@lists.linux.dev, upstream@sigma-star.at
Cc: upstream+xenomai@sigma-star.at, Richard Weinberger <richard@nod.at>
References: <20261201141207.2876277-1-rw@kernel.org>
 <05e26a0e-8318-468a-a3ef-77af44e295e3@siemens.com>
 <FbjCFB5SSKylA6hCNmvZPQ@sigma-star.at>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <FbjCFB5SSKylA6hCNmvZPQ@sigma-star.at>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0197.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ad::20) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS8PR10MB6820:EE_
X-MS-PublicTrafficType: Email
client-request-id: dec78edf-a3ea-4561-99c9-fe6ab0c776bb
request-id: 8e866c47-7938-4c73-b05e-08df4fc0dbe5
X-MS-Office365-Filtering-Correlation-Id: 8e866c47-7938-4c73-b05e-08df4fc0dbe5
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|6133799003|55112099003|56012099006|10067099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	xI0eOpSWJJaF1EP5wG1rMV9+QMwqGwE7SZfsjjDMUlps23KpUlHuCLwEdQ1EAMBitGPSCeH2MmIl+9tb8+4hYAeK7St+7CTpnh00hHbsgPnE4QKpsDDS86I99i8QnU8dCC7Kl9w3aaWs4Wqt8PrPII0SIo4AT359mY5/rS8xwFWDr4VJI2KgaxJFJ56w/tl7JjvgoWCQHYGzYzSQ3fuK4EiUVXI7eKkGDSdTlIfaW8NbaS8G8MNp4OH1JjxxT4JrWgxiadk5qtl7wUmb3/BIZtQVF1sQnXIxNgdAYPgcIjBs4Gd4Sj8jPK7y/B72EPMqJ2gRkyuh6CI7VHrddyPMESWuU6u5RKyBDHonyrI1SkzMLh3niCOF11l7s+DwE0Z4JYpd1dmhjW+8PhSIJS0Xu3bceopmC5Ya1Onj5l2giQvUeDbv6dB+77IruJVsv90HXV7HZJaqfGJczDn7MEO5Cf3Vy6Xc+BwuwLQv0MYKmlRgHt8BxaQL0zOXqIWGkAsyNI7jV7qDhxihr5kGYuzts6uj3zCUPr/J00FRD3VDoMUNT7ZsIKzInhYnVqI0H5VGJIra0Q2Ri892IvgzWGJLm6nZNSCptPYq7pjDvSUIxgcNsgfudDhFsEx7Yrq20t8/DQI6Na6sA8RoH0Az03E3t856ftAkpWIFfMzzUukXKmU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(6133799003)(55112099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VGY0UXhtOFVRUG1NUHBlUGM5QWRTMndkclRSTHgyckxKcHJCQTFKY0xmK3Bw?=
 =?utf-8?B?NCs2bGtrbkg0b29PM3VuVVVCZ3dvUFZNaWNkUjhlTWp0aG55U0lDUHA5MDNW?=
 =?utf-8?B?OFdxMm1oRDR6N05iRVg3ZVNaaytYNnVXOWEvcDhCLzRkUUYybEpaR2VHR28y?=
 =?utf-8?B?V01Hemg1UkpkbTlMRnZyNGdoNTdUTjlqQ1RTekJxRlYvRlFzd0kyaHI2NlRO?=
 =?utf-8?B?L09Ddmd3dmUvMmFtRVE4ZzlDRGU5LzJYWkc3cmtHMHNTWDdCelFqc0VhRm45?=
 =?utf-8?B?dElzWXFqcGxLS3lub0xYelRkaFlISjFKa0NadElmR2lhZVgwd2Fab2U3azBX?=
 =?utf-8?B?TWpDQ3lYYzZrSUFWa3RlZjltWlljUEljbjluSnlQRnI4VG54REEvY3ozUGFi?=
 =?utf-8?B?ZmQ5dTJKTFlFTDRLYUJWRU5teHh5cFI3b1lodDI3S2x5ZGRUUUp1OEVDTHJq?=
 =?utf-8?B?ZVpHeVZ6Mlh5WnZHcUdkaklEbFMyUHo2MjVKTnFkbmlaeW5tMzhSQjdOR2o2?=
 =?utf-8?B?SVVyb2laYzhmaXozSDkyUHJoS0JPc3dZMFIxbHd0dUkxWjJmN01vRnhMNmpu?=
 =?utf-8?B?dlA0WFBKUi9NbUVBbjZNUm81bnBXMWc4Z3Z4RUtmZTVMbDgrdlZ3b0I3alFX?=
 =?utf-8?B?d1VFWVlDRUN5aG1xRWhqTUNWd0JxS1UzS0dNcHJsNUtRL3lVNmFFMXlobXdn?=
 =?utf-8?B?b3pHYWdnM3BQczlwcWU0aHFjanN5Sk1FT1RkcEZFYXpMY2p6MEVtdkRScDZL?=
 =?utf-8?B?QmJpRE9hUGN0ckJoRlh2MGhadWR1dXo4VHZzd2ZwN0lNUUZRQ0lLaW9taDRK?=
 =?utf-8?B?VEZVbW5pRHhsSWh4S284ZGJuTC9rWi90Sy9zeC9zZWFDcTJ0SWFJZUpoOGZK?=
 =?utf-8?B?WGpkQ3NBOHFxUk1nRU9HbVUyRk5Cd0tBZUtyaWN0N0tlVFR4bVBRZ1NpUXJw?=
 =?utf-8?B?dEdacHU4cVVMMUQwV1NDVGlLVWVZbW9NcTNKMllDU0dONllVZHRWSVF3VkVY?=
 =?utf-8?B?cFprREU1dk5PSDk1cVBhNHFTZ25ZdUR5dGpBczBaanJ3Yk5sZkVYY21BV3ow?=
 =?utf-8?B?UmRTdk9vMGFSN0t6RGZwK3dXc1BEZUNrUWZBVVE4dWtkWXgreml3dXIvUkNq?=
 =?utf-8?B?UlZRTXJlY1l0SC9sQTZMUzNCWWNEcWJJSlByUlBUZG50TzFpNU9XZ2ZyS2hB?=
 =?utf-8?B?RHlBaUZnSXc0T2VVTExwaVRXRmdqVXk5QjBuNkJxVldWcVdhZFlrN29ZM1c5?=
 =?utf-8?B?UE9PSXJkd2hTZW84dGs0ZzhqakdEVTk2ZENoK1ZlenZnYklZQVo5MklUOW1W?=
 =?utf-8?B?UHpNWlZhQU1hNUtpOE5tVEVsMFMzSU9aOGxMSHpjVVh3c2wyRjIrbFZ2T2dZ?=
 =?utf-8?B?VUZSaG8yaEtxR1hreEhnYmpPSVYwTHpLTVl1dnRENFE1cjdlbkdPcG0yYnlR?=
 =?utf-8?B?Z3NIaVFPYVlBM2h1bUpxMDZndHNQMWQ5aHVvcGhNc0VPa2VNSzUveDcyNXRn?=
 =?utf-8?B?ejBRYjJab01nRWMxWnhhWWx3a2ZscXV6ZnZyQ0VOVEs2cGtoRzNSZ1daN05m?=
 =?utf-8?B?Z3F0K256dWNDLzh0ZjhrZ3JBK2tKOENObk9MeTV6STR3elRjbHZybjkzWmtI?=
 =?utf-8?B?WXdOWnE4Q2dpTndEb1dsNEg0QUlQbXlVL2d0UEdJYUMrT2VxcWlWanFWL1li?=
 =?utf-8?B?UFNhblpvUTJvYXpFWkx0T2VZRkhSV0pKV2JWNHJKNkdQSG9nR3JOMWFqbjVn?=
 =?utf-8?B?YU9YZ0lOdkxiVjFHRzNpN2lIc1JkcVNxQXlJRHNGaEtieGFWa1RQSDVFM2w0?=
 =?utf-8?B?c1JkUmkwcFBVaFBiL292ZHQzWnJUeTdKSC9BVjBGQk8zYXNiQW5KczdmRXVJ?=
 =?utf-8?B?NEdOTW5kdGZJbGoxZkEzS3N1dHRUK1Y5RjMzbVRONmtFcDJGSGFSeXBGV0dV?=
 =?utf-8?B?YzcweU8ram9pQloyWkU4MmQ3dWEyYTVENElVRk1GS1F0M245MGp6RWRsSEcx?=
 =?utf-8?B?NVdFekg3bUlZdUswa1hGQTFWTVJsalM3aE93NnlWVEl2YU8xWkNGSGVtUXQv?=
 =?utf-8?B?OXZJcTJzV3l3dEV3Szh4M24xS2xvV1FYaC9RTlNFeFhMcE82d3ZERFNsQUp4?=
 =?utf-8?B?TDIydGw4VXJmWFpwd3ZESUlSTkRKMjNUWnIxL2s4ckFmOWN0RFUxK1N6ZlRj?=
 =?utf-8?B?ZVVwTTcxNG10NURiczF0WDRweGZsZmc1bGMxOElOaEVYVnJuaWxxUWNjRXNE?=
 =?utf-8?B?OWF5dzF5MmR1UTVPTWhIdWxoNmwrME1SVSs1YVh0MmxaRlJFQS9hNVlCRTZ1?=
 =?utf-8?B?ZjZoVmtsckV1bGVNdTRIdDBmanRGR0FMMi9FdWtnYXpuQklWci91dz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e866c47-7938-4c73-b05e-08df4fc0dbe5
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:36:25.2083
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1gEobRnz1E8ufbIPd7U3WiPiS8QLo9fe+esfzHgY8BsYuIhzPYHsZN8u2q1ykeDPoGgs/tslLT7n4KoHwLa61Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6820

On 01.12.26 16:32, Richard Weinberger wrote:
> On Dienstag, 1. Dezember 2026 16:29 'Jan Kiszka' via upstream wrote:
>> On 01.12.26 15:12, Richard Weinberger (sigma star gmbh) wrote:
>>> From: Richard Weinberger <richard@nod.at>
>>>
>>> This patch series implements an RT throttle like Linux has.
>>> It allows limiting the total CPU time used by Cobalt threads,
>>> if the limit is reached, Linux gets the CPU.
>>>
>>> That way, misbehaving applications won't kill the system and
>>> will only get throttled instead of killed by the Xenomai runaway
>>> thread detection.
>>> The main reason I need this feature is because for a rather specific
>>> use case, I need to limit the total available CPU time for all
>>> userspace, so Xenomai plus Linux.
>>>
>>> I'm curious to read how much you'll hate this. ;-)
>>>
>>
>> We unfortunately still have to fix the quota scheduler first. Then the
>> test case should operate over all scheduler types.
> 
> What is broken about the quota scheduler?
> I have never used it TBH.

Everything. Still in my backlock to finalize the fix qualification.

You triggered that finding back then via the SIGSHADOW analysis. ;)

>  
>> And the watchdog should be come a feature on top of the throttling: When
>> enabled, also signal the currently running thread. When not, just throttle.
> 
> Fair.
> 
> Thanks,
> //richard
> 

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
