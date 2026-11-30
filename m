Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052159;
	b=5W894gKZ755W06SCCqhzXObjH/Hk9UruQl4KOJTzxyIiy1s4FkZbzJ/FuqkvhKxZxuDK
	 C0wt3W7TC9VuRZMjL+jsZn84DKJuP/x+2br19iY6SKizypEacqBvogoD+LHJnMUqenIis
	 LP0oVmJv+Cad42WWbiohwgm16J4MGRdlakZdz61T1LWHObbqyKRLpL6pJ17HiVcjpqReN
	 nrxd/atnPtD8EIcsqAwuLr9xGRTiZuiCZ/OYd/6rEBmhWW+g7qpG6tIA8P0Q1HWmv6L1v
	 IaxV8xYna+eidVYluaUkew5rrMLrJrynb2LJZcN1llv8rwlCI9zwyvDKOUgL5YO25jQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052159;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:Content-Language:To:Cc:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=l2NS8u6oTJz1Hm5AhoU0WX2AurvIYjFsBUorGo7jyOw=;
	b=qL3HL6kggiUdTZj+JD7KnLoVxmb7/7IvddJAQZ90Wjnzk0gdyX4VGsQQ1w+aRaaMgRRE
	 ryoRs1BbqjDT741PbPIX82hpC35l42OQ4KXzru7qnHww97DBW5wryvhN53inckyuv611r
	 Luedi2OshzmiTW3BOUUYFlUDF1AKqWzHXdnBZmjkXJIWfImkugKooBImTRIBYtcHSTYoz
	 IC97PdbfjGmOaqckE8cm+a6UJ+XgfhA1Er9Lkk+lAleYf258hWiwJBtU5kFbjwUydggOB
	 fvB4HdKJV9H6OvTd/wOapJCvWfoXxaIsZdNVdMCiObkCdJcBsDoj88qsAwh9/rnP2qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=NPtgW2zs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.51
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010051.outbound.protection.outlook.com [52.101.84.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B4E606A31C
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 15:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B4E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=NPtgW2zs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qTs27VZv35yVVXSXNJ3Hxs97bSQd+/rREuwgLuPFx8zJf6eVXBfTpOPppVq3ktGK3rbPWJK8OZXQje2cXpGJHXuW7VvDfPfTa6ONzsX1F9KbXSqq0poHaE/HI9MMZ+Sm0Qm12pptFr8Y9OkyZQ+06C12b1V+r4V0tXP889NnNABrkY/l8wYIV+IjZ92XopUh0WDLnU8HBWydh4axw3XUIFwBLUfxWHZ1ZR+wGz9Kc4dZEmUQkx4pAu7R+lHU62aX6CrxvmvheVyqrSbrnUQfZB2283zTzIRbVjtq8HlG/ntCHpoqTmrGc54pBvONkburv3UTs081TD2wULc0plrxUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l2NS8u6oTJz1Hm5AhoU0WX2AurvIYjFsBUorGo7jyOw=;
 b=F3MGWyrg6vsc81FmKXwhSUFTpvIL8KB16Dw1Yxl2aE65xDFEIT51gSWqZE1nxb+yqf70lXZh0yTO/YJYSBiDIF/b2nlmggiMLBv+eCbhyZmgEfmcRpR2l4wKplcaMt10PEXHMe737tfpCDaLYkzZ7EQoPQzRFiEieBydwG4uPMMGWxTMDT3WPc6BUrAQLIypXiSHxKWA+/Qao66+WJk3SY8c8QbKom0cpjvVNwDVEecxq1dHRqj0XzkQzTDP0NhmB6iKhO0WChm4iwOSZWLaH1T8//9qrgsQKz39WL/KYcC8RcUuGSXBc7jamLg2QGetjDc8AxxUxQT5wRLg+qquag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l2NS8u6oTJz1Hm5AhoU0WX2AurvIYjFsBUorGo7jyOw=;
 b=NPtgW2zsbw4OV/sQhD9DebIELdSzj4v+0pgy5x5ORJAO31IT9SIA3nZV607ewJs1qqhpZizOSXxCEMxueoc0YYFQbA3VS2PhzjmxP7LZWCrz+jdS3wpiSaIWAdy2oPe8F+GaUR0DoPo+sSOstP8qWdb0OWRE1r8FOY5KUKV5aXtUNEdUF9c0YBGpyQ/Zdz3y9QWK4RX7PiJQxdbSw5xZxO2SMf9Q2tK8BnYZvsjbcirIicpXgQGS7Nx+HJRclWiqgm7u5hLJhubfhHC5tX9UUCJvwvZZtQxDbnKs53Oc24PGt3+LoWnfy3tKOL9rw/eHUOkkVG7GCSqG9DOHHtN4lw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PA2PR10MB9079.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:416::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 15:22:34 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 15:22:33 +0000
Message-ID: <5e9c444b-2c99-478f-9340-a7a19369168d@siemens.com>
Date: Mon, 30 Nov 2026 16:22:32 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
Subject: [PATCH] arm64: dovetail: Allow for fixed-up undef user traps
Content-Language: en-US
To: Philippe Gerum <rpm@xenomai.org>, Xenomai <xenomai@lists.linux.dev>
Cc: Florian Bezdeka <florian.bezdeka@siemens.com>,
 "Kowalsky, Clara" <clara.kowalsky@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0025.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c9::20) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PA2PR10MB9079:EE_
X-MS-Office365-Filtering-Correlation-Id: 117ab592-d617-43aa-8eaf-08df4ef5c1a8
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|55112099003|10067099003|56012099006|11063799006|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261009223327099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	N/5YGZ79DyKi1J8CuuWrkpwf7Qkztpx4ufNCX7/spClFRpoFa9UZrzcR4ktIQ6WjHU6pV8NZnXnSlz/upNp0rZ1YI977NwgTis2v0aFlLmIEqaEnYwVgqhuhcpFLPQTiE6MjSrb3O44nUViN6d6+EuqSvMRxySl/GH7QZKiyPXl0mDhjNoFYn/h9OsfP1sdZGnOtecqEc80skkfDMywfg/vCEIFqH9Oo1Zs1g2rD1V4xf+seI3NDgbgywS8jkM6nx4FbMSU8qkHhD6z0QIIIz4/Fz3wQwzBzE1ppRLXTCIr0ZhBd9rS5cRLPWicm1Ey68vPq5F0b43pTRKRG6qYUqDk9DhnoNEeimFBY8X6wodKBXUP0ssuXt83Og0XA28jOAx8G/A2ge3wI0izxxCJuKVlPzi7Pllofx/ummS302wMHh1xfiiHukFjuqSi688gcMagUMm3QPTXFShmYuovfVvguaSpTdKsHlHPJ0b9uKc6cz2fTzWN18YkQ4Xlk50ZRhi0SDMb3FQIpsvBF+828uUTsFLliqhiyJO4yZ1udOcfEQPGy1bpsDGKHZbmbPif08mQ0mFp91Bkxo6Yr8ZD++khqDyDiwZoHqrt5dmJ4ZUQDgsdu2CQMX3gzzqi0she7/nUdoPbiRg9I8aMep7AjR7+/WZKM5bn7DXoK0Z8UUF4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(55112099003)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223327099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cFRGZ2FQYUk2SjhJSXlhOXQzMDhNT1BhUW1haGs0OHhiODNOeFYxMzdwYWZO?=
 =?utf-8?B?WGI0L0RVWUJxUVhkdHRLSVF4UzhvcGU3VlQvNVRSMlJzUThLN1FyQkJVUVhN?=
 =?utf-8?B?M1ZoeUpQaXZqRDNMeUFkTHp6a1BoUG9XbXpmSkN0Q1FzU1FUK0hWeHBkUVA5?=
 =?utf-8?B?OTlMUVFMbkpWQTJOZzFlRy8rZWFobkg1THJSSTdrcVM0ZnExUldHVDdUSHBa?=
 =?utf-8?B?bGlaN0lQWXpIS3BEYUE5Qkk2YVR4R1phWGljWkpBS3pjb3JVOWlWYkM4dzZ1?=
 =?utf-8?B?ZlhCclh0M2RDZzFlOHAyQUJlY1VMZU1vZG90VEVmNlFDRUxmVHc1OTBFWnE2?=
 =?utf-8?B?ZlZtcFJucEVhTkppcjhITFVZOS9qSTc3K2ZaOE4vMUxvZXo0TFZENWFUMVN6?=
 =?utf-8?B?QzBJSnFnRnJ6N2JXNDJGbWVINis5NFNNUGNQSXFpbWxIMkMxTDMydEZLcVhv?=
 =?utf-8?B?djdSckwxd096WXY3Q2hEYUp0c3lDOGU5M2d3VlBMUWp6U0Uxd3VJajNBaC9q?=
 =?utf-8?B?QmJlcDNIR01LOEJCcmdCZzMzQzUxOG5ZS2RQcjJNeWZhL0Z0RTRNcVVpcmVB?=
 =?utf-8?B?NjJ6T0IzamdOSnZuaElUZm4vUzg1VUFoYWxYZ2d2Yi9jWWZYY2FaME1YYmRR?=
 =?utf-8?B?RmxDblM5c0doa0hCZFc0ZkhCanJRMkwzN1ZiQmR0UVU5TFN3TVFPNk5KcTU2?=
 =?utf-8?B?cFF0cU8vM20xQ1dEZVN6RVNnd0p6RlAwbk9ldXhvUUgyblpnWk9OZVo3KzZ1?=
 =?utf-8?B?dGl3RDd5NTF4RGZ4UlphYTcxTWdMQXBmMXpmbzBKWXdpbXA0anN6cnUzWkh5?=
 =?utf-8?B?eTRyY0dXM3dmMDNUL1d5NEN5aTJoOHZMS0h0Q25tNmhGbzhOV2RLb0VTRlU2?=
 =?utf-8?B?WjJwaERqRGpxTGk1VHVOMEdpY0orRWhoc1hSU05zUXZhOUU3UTgwTnRyZTdQ?=
 =?utf-8?B?Ump6VkMvMytrTjdaUHIrSmJvbW1tK0RRYnQ0VmdFcWZoUVdEemxSTHBWcUp1?=
 =?utf-8?B?UVNPN2dPMGoweHUrQUNGRWtsN2doQklCdHQvWUcyOWVIVHJNa1l5ZHNUYnk3?=
 =?utf-8?B?Z2R6WDVIYmRjb1U2ZEM5Y0NmbXRXMThZWEpqVktkNTRGZkg2V1Zqb0xCMVhq?=
 =?utf-8?B?a2RmdmtqTmhnZnpFeEJnRXFlTURJK2g4Q2I4akw5YmNaMDBiT2VUdm04WkIv?=
 =?utf-8?B?TWdHRFJXQmd1RXh0VGJsYnRKMnpaOFA5bGRyYmNOTDd2YUVaRElVSFRwcVhu?=
 =?utf-8?B?N0toaUpIRVM2dnBsMXhHa0NZS1V3aWdtQ1VkdTNxVWdHcWtac2F2R1pDTCt0?=
 =?utf-8?B?YWVCSlE1cG0vdForVzRRV0ZiVjlBUHN2K3NWYWdHdUpvZVRYMzJaNWZ0djg5?=
 =?utf-8?B?bzNpOHd2RENIeDFjc2hHWGhIU0xZelRFRFZGd3ZqbWdraWpuNDdycFhsa1Ux?=
 =?utf-8?B?Uzc0TStjZS9hamdXNExRWFRIWHo2LzBHcm9vcFp1b21qVWtybDNCNXpVQzN1?=
 =?utf-8?B?THBtRDNFeEhVMHh6bHlld3dCMnRNMisvV1BleEFsSUEvVnBrVmxFb0NKMW9W?=
 =?utf-8?B?WGpxWFdHS0VOeHhFbmNkUkxLOVJISE54eGNPdkhIUE4vOTE4SjlTangwVmhK?=
 =?utf-8?B?MEZCNi9Jb3Y5R1BmYk1XcEFIVUx5RU55Y2Q3eVRmanIxTi8zRDNUSTE0Q3RI?=
 =?utf-8?B?NzRpZFpIU1ZQa1R4V2srdHhBK1dlT0IzUDZLMERnSW1kbEJ6T05sblVQZVVv?=
 =?utf-8?B?bDFlcE5QbmNydnRGMHBIUkErMVNNOXk1R25rSTBidlJqM0wya0d0T0NxdTd1?=
 =?utf-8?B?V3hKU1BCenBKZk1hbFNDK1ZZa1JwQWVqNjFSRW5lcjlBMXJGajR6OFg3U3hl?=
 =?utf-8?B?TUNZWFpuVmlwVngzUEZYUVQ5ZHM3c1BIV1pwSElJU3BnTm5vNlEya24wVWRZ?=
 =?utf-8?B?ZVlrYVdNbTQzZ0J6QmRSQnhyRTRQS2pvbkdwNEFyT2xkTVhHa09rdStpSCsr?=
 =?utf-8?B?MllSaVVhVUdwU08rbk5wcktIckRKRXN0ZFBjT0RWSW9JQnd6RlBWMTQrWWw1?=
 =?utf-8?B?VXhxOVJwbGp5UHBKc005ODNKdis2SUUzQUY2TXFzQ3hwYkErWVlmSDhFbnpv?=
 =?utf-8?B?a2NnWXlMVVkwYmd6TVVOd21GR3VZMGJGOEhxWTM3NDExeDN4dlN2c01vUk5n?=
 =?utf-8?B?VGRMU2twMVkySUlrYXZtWjZKVTRHTFJEaWFaY2p3UE9sWnhlWkJZOW5GQlcr?=
 =?utf-8?B?SXYvUHpEWWdiK0w4dHFtMSt0SS9IRjNMWnN3MEpHU0xoYWs1N2RGMEVPRjlw?=
 =?utf-8?B?S0kwdENOaEc4dDN2d0xwVTdxSHVDZ255Q1hpdHhWSVFIK3N6Y2owZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 117ab592-d617-43aa-8eaf-08df4ef5c1a8
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:22:33.3753
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0sacl8R0no5dzpmPkp8B0FzKeE8Vd6yVryYColjrcobYVL3tkqUvv3gLxOP+F7aadlunR0nkakEdxVlZiE6yNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR10MB9079

From: Jan Kiszka <jan.kiszka@siemens.com>

a26701e265e51 added an early return from the arm64 do_undefinstr while
the actual interception happened only later in the function. The LLM
suspects that this hunk was actually meant for 32-bit ARM, but there is
no prove. ca33f993e tried to complete/correct the arm64 trap handling,
but missed this wrong pattern:

mark_trap_entry assumes that there is no fix-up possible and actually
BUGs if it is attempted. That makes running_oob is pointless. To permit
a fixup, we have to use mark_cond_trap_entry, and we must return
immediately, skipping the mark_trap_exit call.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---

The LLM noted that 5.10 and 5.15 are inconsistent here and said that 
5.10 was bad but the actual issue was mark_trap -> mark_cond_trap.

 arch/arm64/kernel/traps.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
index c4b29129022fa..306907ece8e33 100644
--- a/arch/arm64/kernel/traps.c
+++ b/arch/arm64/kernel/traps.c
@@ -457,14 +457,8 @@ void do_el0_undef(struct pt_regs *regs, unsigned long esr)
 {
 	u32 insn;
 
-	mark_trap_entry(ARM64_TRAP_UNDI, regs);
-
-	/*
-	 * If the companion core did not switched us to in-band
-	 * context, we may assume that it has handled the trap.
-	 */
-	if (running_oob())
-		goto out_exit;
+	if (!mark_cond_trap_entry(ARM64_TRAP_UNDI, regs))
+		return;
 
 	/* check for AArch32 breakpoint instructions */
 	if (try_handle_aarch32_break(regs))
-- 
2.47.3
