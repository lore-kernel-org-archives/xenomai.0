Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601431;
	b=ypOAxu99ed+90UWPWSySNOYl8TYFtvA7DIfFD/HCSb9P4zeGruWgDyay6UDfUXVpF6GA
	 Il6yP4XImDmkLpXqqo+A4Vjrc4b4ZcC+mkpwga7XCz+ElcrzKu5QKt0MWhejuAkZQl993
	 oR9W1B75+PKk+RGHCQ9R51DZgrH0WdEn/VSZWDVzx980xn1beuJfz+8BjwQn+FtwSYHOr
	 ZmwJ/NKi9+yrycWG62GFu9SKfaYM0gHx+4F7eg/5isFRKiEhdKKW0zS/T+EztUmxCQPf2
	 zivMy9kwH17QmVeh0ibdsB8b5UuGjQ/65++RepI1lIaSLMqUFB0bmDNfaIi70aOw93A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601431;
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
	bh=g0T5cHBk1MRBnMZwUWdPtmzv2qbMWRoU3aYf1MGMr84=;
	b=2X9d7Ct/bS6h0zMGN0nKPM82DUUNHIrcb8Fp8aFBJaDHkDXsMUGHzPdAPzJelIWpMBwU
	 mZ59+ex8GExtHQOwlmT8taQ9c3wGChgQOeCO3OEBU5RJ8iEJ49QrZpYjsP4ui3vV+Stus
	 5wfUF+1J4TSxJV6seaF+GSCxUt1j2V8s2/WsvWICY7aCCm0ZHWMTxMjTJPCG0+joKRee0
	 C4b7oa/3FhayHMUITLRP5NzgZl4Oz1oPSDNXYRI+qaQVe6b+aZuhMcfecOWWcwi1nmOvy
	 OxOqoedyYbrkGCC2sPNahOoEKtvj9iGEzsyGaSyxwoxgrJ0IFHDrgtTAwy5Fbz9QYoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=AO0g1YVp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.7
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013007.outbound.protection.outlook.com [40.107.159.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51307606A32D
	for <xenomai@lists.linux.dev>; Fri, 18 Dec 2026 13:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51307606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=AO0g1YVp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dawj639nOtGxHOBvuqv/wRFT2C1RWXlQ0rgiFuC8cLThLZk1dFJpskbE93c3O3m0YVB2SSNXcHneGOs2KNhxAZOdr45ngUK+M1Qo/bQIhq4NGuoqnzaFrZE4CSFJlXKpAxIN3gvtj46hlNih2UxvSvJb2M1GC7vIv5tejuoG8Ou2B4udPPbQ6ct0nYvzm3U94F+Fv4oIt3DyR/AdT0XUJn6zlAHQLNHZjriAwexr4lixWFYIZr7096LoDl0HeTlEFvb0aLyWfWd++an1VBMwLXeBCDsAz1KfXSCB9FH0R6jefxoz+5+HzchUjncepEn1N2PcXPjVqPdipOzDbq72Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g0T5cHBk1MRBnMZwUWdPtmzv2qbMWRoU3aYf1MGMr84=;
 b=Oh6iA2iTcty1B4unnsebCVqW/bpJ3zDdnJyZt6DATJO6rSIsFCn2HSMdO1/9LFDg4pxqGk/sS2340X3sGJbtjKVO5DNby8rW/VvWygX6a4YJzjJqDCnnD+ps2chijTSONqSeNcvU5Rnfl7cAWxx9stod+A8QXGF6pdQ6aTNjteqbhWlVN5XpEH5d4xXGqvGgX68eKUXgRsdXiBarXQT/TLv1IY15u2BT4eGsInN7xSKLvAJtx99ARGM8VO/JYHNj6kov7gOnhhCbRITJ0Bs0+cl+b0PMqWUZK8X4hdQXYvHzfnexDrk7PhT2IE6vTykqnkkS80aJE9QJ+z7M2SEuMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g0T5cHBk1MRBnMZwUWdPtmzv2qbMWRoU3aYf1MGMr84=;
 b=AO0g1YVpeeJPLJMA71xLbylYZ6K3ZAEFxcXaxNrkAjtGTz0RYc5Hw9zjbheIUlgwP/Zn32ftc3Xhxf31y6aYAX5K7Cf+gASbqj2d0jlfuQnfWUiswti0ZCbOEcPV/pNcr+Mq2+unt3OYPxlHvnOM0WBaVdGyS/7asuZVNcQJiTHe10KrDd0bvqOZPrxsQNeEZ5WVxD7RPAwi53uWdULb1wn497Xw2SgHY7nEuAFnIdzVflTlgqgKUzzMpX8egXfe7GNJ/JyJ8hejy523XFO1YyAtGqnvwI4+SdfBgtbqTzfEVxiSQdw/REK4dTBvr+f4mOfTBp0rFHuw8HcxVMmwtA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GV2PR10MB6140.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 18 Dec 2026 13:43:47 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 13:43:47 +0000
Message-ID: <068a3bf8-78f3-4d39-94bd-19644a11ca01@siemens.com>
Date: Fri, 18 Dec 2026 14:43:46 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: when enable rtcap the latency growth
To: =?UTF-8?B?5YiY5p2o?= <liuyang@sinsegye.com.cn>
Cc: xenomai <xenomai@lists.linux.dev>
References: <ed7c43ef85386e7d9b7bfcd2895307dc2948cb81.2fc0a92f.aedd.4806.9b51.cf29d91f1949@feishu.cn>
 <e9de94ee-e36e-4cb2-9fa9-b967d79d02c4@siemens.com>
 <ed7c43ef85386e7d9b7bfcd2895307dc2948cb81.218c9255.dfc0.4130.b486.6b58d2c17ffa@feishu.cn>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <ed7c43ef85386e7d9b7bfcd2895307dc2948cb81.218c9255.dfc0.4130.b486.6b58d2c17ffa@feishu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P190CA0049.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:656::20) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GV2PR10MB6140:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7c605ab0-5b6c-437f-9b89-22d63b70ef9a
request-id: 50816f37-6b57-4442-9e13-08df5d0cf0d3
X-MS-Office365-Filtering-Correlation-Id: 50816f37-6b57-4442-9e13-08df5d0cf0d3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|18002099003|22082099003|55112099003|10067099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|261026121527099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	js95ghm/8bibnNZIsFytykFBHPW18EljGBxtvy5QvEoVpMA3wGnEqTXi585jbjOUX+gWfrLQyoXd252K9oi5jppAXA7emghdvghIugvjlI9pRN8eky1+krphzH+HsOef9P5C8X+H7x4Z/R148+fdXeq1z0N0TKGsSWRLoA2igyrMH9RI7MrtfrS36JxRn+DdS3RNhBb5dtvIx6UwXlCJUYRMLpaKPRytnONoWqJIhUH0Ya+ErHraFKT57j466QktNDvzf4KGz45qeCv4P4RBms2vblNQDhJvx+dHiKIEoHBPJ6KWDzcz2PvzfbF/bHzy1jchWpw2Ux/jrja11vTqgfUAsMpw9xH5ixXtG0BdFnZtVPt6Ww0rp1klG5KViiIA5WmuDlOYv1HoX+m2u45LkGdmtrJWvERGayAf3NrgLWrqz2NZdjIbYVDmSsfvGg4HrI9LfYxOGn6N6xTeCUWC6boOulm5iKX4X5mTcBTa3itmac39oEe1WuGvCuIAUFlykOyi+5/67kVPFYW1ZFmLjqydH/CW7DULLA7Qon2e8Z5J7G7ddlceK4oIu715dDW0WViH6WmCvxBKZ4ZPFasdFryVovC9GzJuX/m3RIoYnEpAOBhnTbW8UNkmkAew8n0eM5RVRua/vqq6Lmv3I9E/+JwwdNOilS4vrsTgOog5hAw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(18002099003)(22082099003)(55112099003)(10067099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026121527099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eXdxeVRwVXFzdlp5Y29JVlMzL3BubFZ3RTFyMTJEclhtZENOUVJ3NGVIN2lk?=
 =?utf-8?B?dVAxT1RmSnlBVUFUS2hPZ0l6V0R4ZFBUdFo0RzZZb1Rya0xWWndjWWtpdHFq?=
 =?utf-8?B?RlhFRTBMM2ZISHlkMFdKUWg5and2MzJIVmkvNmF6YmVnYnMyRnhZTG1LUlJr?=
 =?utf-8?B?Q3NWRHgvSHpZZnRuQTUxdmNrejVMelVrQmxyQVhkTXpxL3JIMC90aG1keUFx?=
 =?utf-8?B?SHBTTTRGd0d4S0JGblFrTlR6aU9senRZcDFNTStaUDRCSWJxRytqMkdiUkFL?=
 =?utf-8?B?dEhiVmRMRXMrcUxBRDY5N28zeFNDN1M2bmM0MzBISjdpMGNCOHZvNmlrbkFE?=
 =?utf-8?B?UXY1U3JnSFZWampieFgxdk1lb0ZlYnRzSmQ0YXY3TzF0RnNKTXp6QTQvcXBT?=
 =?utf-8?B?bzVXRlROVW92NmhkeTZBazBja3B4REVNeXZTNUszVFZneVZCaTJ0SEJ5cTdL?=
 =?utf-8?B?amxubHFOU01PRWVzdHNYQ1hNOGpETW1lSEF1R3lLTmtyZDhsajBIbm5lQ0Y0?=
 =?utf-8?B?OC8reStrbDI0d2svMTdsN3gzRG95ZTRDbzdidUlNRGVGL0pvanhsMDRRUmNR?=
 =?utf-8?B?TWpUaE5nek10RnFYMnZUYnhXVFBPMXc0eTV3U0JzUDRLcFZ5Wk5wRDBTcjR5?=
 =?utf-8?B?WnlCVjNkRG9LSkNHdGRseEhHTEN2cGlSalduT28rTjBBOStSemNsUGRqRVlJ?=
 =?utf-8?B?Wis5dExCOTY2ZXViSjlnZVNEYURCSFFKRnMrelNVa0dQdzdMTHFRMjRQYW5O?=
 =?utf-8?B?RXp0a2ROMWxiVm1aQlkrbHZkQXhSQUhQaVZVdkdsSEtvVGRIMDgzY1pDaG9J?=
 =?utf-8?B?NVJYS2Z6Mm1WOXVBZGYvT1B3Q2RjZEFraWt2dmdFWW1ZTVVBNXNlNHBZUXEx?=
 =?utf-8?B?eWExbk1zZW9HWDJqRkt4OFBMaTFLbFNyblNmV0Z6WjZOcXVORDB4WDVDYm5N?=
 =?utf-8?B?eCtwbXdDMTRySlQyWFdsaDlzRG9VcGpydG9zL2FqcDlDbFdMbno2K05iY1VY?=
 =?utf-8?B?WnlsWUYrQzlVQmt1VUxBc0dnWUxHSUZndTFlZ1JUT3VDeXJJRy9zejAvL2NU?=
 =?utf-8?B?cmdqd1REZ01QanZkSzFIMlpOc3pPV3c1WHdXVW52OU1yS2RWRklNWkJjczhp?=
 =?utf-8?B?TWdWakwxT21yejZmSEh6UGJTY3BUaHZLeS94d2NpV01FQmdlL1RIQUVuUEN2?=
 =?utf-8?B?QjlFM0RpeDZON1JHTDFoQnA5dlVQa1g4TjY5RHpqNG1DRTRhb2RTSHhCRktS?=
 =?utf-8?B?ZW9YNXlYWUlzYkFGNHBPeG9OZEdEUXdLT050akozS2tGNzU1RUFzVUtqSDBr?=
 =?utf-8?B?dDRHVGV3V2NueGgyNWRrWUhTK0xUR3h2ampGVTNQbGpOS2RqaEpvQWZudGZT?=
 =?utf-8?B?SnF4K0h6dUtrWjlMakw0T2h3UWc0OFloWUZZUWRMV2dRV3B0Sks1Z2FtcjNm?=
 =?utf-8?B?WFpDSzFiQkFLMnpFQlhOVDFVaWJDZHU2SUF0S0ZuTDlTQ1N2c1Z5S2ZSS2Vr?=
 =?utf-8?B?NTVhTExnblQxREFBL2wrcHFOQnZUVy9tbEZHRU5TYlJIUE5XSllYckZYbDVT?=
 =?utf-8?B?TWtoTGxRVVl4REJvRlJBYzJGZGgzTHdOUVVvNUUzZUdqU3NiNjgyTHdmdTFu?=
 =?utf-8?B?Njc4MTZ0WDQzc2txWmpQNllPbXI4U2N0bDBoRlY3NXRwUGgxR0pYQmYwQWZJ?=
 =?utf-8?B?M2xOS1lNRW1CTlQvV3p1cWxoVGdycjBLZ3I5TFo1bmpUVzBuY3pVdFlOVzgx?=
 =?utf-8?B?d25pOWRFQURsd3RURklCY0FwZHVPcjI1TTZ5aDFSdDRqNm1peWdWNll4aUNK?=
 =?utf-8?B?Zzk3WFU2V1dFQitzZXVSaVd0MXpMZSt2bXptMEJvaHFBOUNLVG9EVmJEWmRY?=
 =?utf-8?B?N0NCYllVNXJuTVBOYUVQZmZ3Q2c5ZWtFYnNDZ2p1eVJrR2Rac2Y4dFB5ZGhm?=
 =?utf-8?B?RjhYNm9yYisrNW5QSjBoZFd6ZU9wdmtoSFBGZS9hSXhxTG1XNU9kVEtsYkQr?=
 =?utf-8?B?N1g1aVdwSzY3MnA1UG1qcHFGLzZUYTA5ZmVzWWVxTXRRR2UxajA2KzFNRlkw?=
 =?utf-8?B?WDZrQmVSVysvTktEWmdzUjM0M0oyMjUzd1BydVNlT0JHSzJKZlk5a2IvblZJ?=
 =?utf-8?B?RkNkTHhWalJ0K1RYVTFoRTZmV21GdlZOQTI3eGhCcktOaitTUWNuMUo0UkxV?=
 =?utf-8?B?TGZ6dE5mN1A0bzhJMThiNkhSQWl6S2lnK0ZrMFcxSWNxeUtzeWdKS3VSQkpJ?=
 =?utf-8?B?N0NHajIzeHQ0TmRzMTFDZCtYU2lvZWxLR0s5V1Q4RjhISml6dStZd1RESHI3?=
 =?utf-8?B?ZzBkRTMxTDdnN0xqdXloT0ZSazQwQjJRaDRIUUsvQVlvck5sbjlNdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50816f37-6b57-4442-9e13-08df5d0cf0d3
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:43:47.2219
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LyntG/s25TRpA+RVNHBuWI/m8ZVbjpILbOE7psY85PDaoc0hf+P472lFoDOcb1R2O1UAZtNkioeTDLJcqbTHEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6140

On 15.12.26 03:10, 刘杨 wrote:
> Yes, It effectively implements a ‌double-checked locking‌ pattern to resolve the race condition
> 
> diff --git a/kernel/drivers/net/stack/include/rtskb.h b/kernel/drivers/net/stack/include/rtskb.h
> index 66c437277..71ef21881 100644
> --- a/kernel/drivers/net/stack/include/rtskb.h
> +++ b/kernel/drivers/net/stack/include/rtskb.h
> @@ -782,11 +782,12 @@ static inline void rtcap_report_incoming(struct rtskb *skb)
>  {
>         rtdm_lockctx_t context;
> 
> -       rtdm_lock_get_irqsave(&rtcap_lock, context);
> -       if (rtcap_handler != NULL)
> -               rtcap_handler(skb);
> -
> -       rtdm_lock_put_irqrestore(&rtcap_lock, context);
> +       if (rtcap_handler != NULL) {
> +               rtdm_lock_get_irqsave(&rtcap_lock, context);
> +               if (rtcap_handler != NULL)
> +                       rtcap_handler(skb);
> +               rtdm_lock_put_irqrestore(&rtcap_lock, context);
> +       }
>  }
> 
>  static inline void rtcap_mark_rtmac_enqueue(struct rtskb *skb)
> 

Do you plan to send a formal patch then?

Thanks,
Jan

>> From: "Jan Kiszka"<jan.kiszka@siemens.com>
>> Date:  Mon, Dec 14, 2026, 19:00
>> Subject:  Re: when enable rtcap the latency growth
>> To: "刘杨"<liuyang@sinsegye.com.cn>, "xenomai"<xenomai@lists.linux.dev>
>> On 14.12.26 09:46, 刘杨 wrote:
>>> Hi xenomai:
>>>     When RTCAP is enabled in the kernel but the system does not load it with modprobe, we observed an increase in task jitter on the Intel E3634 platform. After applying the following modifications, the jitter has been reduced to some extent. Is there any potential issue with my modification?
>>>  
>>>     kernel/drivers/net/stack/include/rtskb.h | 8 ++++----
>>>  1 file changed, 4 insertions(+), 4 deletions(-)
>>>  
>>> diff --git a/kernel/drivers/net/stack/include/rtskb.h b/kernel/drivers/net/stack/include/rtskb.h
>>> index 66c437277..e476b18aa 100644
>>> --- a/kernel/drivers/net/stack/include/rtskb.h
>>> +++ b/kernel/drivers/net/stack/include/rtskb.h
>>> @@ -782,11 +782,11 @@ static inline void rtcap_report_incoming(struct rtskb *skb)
>>>  {
>>>         rtdm_lockctx_t context;
>>>  
>>> -       rtdm_lock_get_irqsave(&rtcap_lock, context);
>>> -       if (rtcap_handler != NULL)
>>> +       if (rtcap_handler != NULL) {
>>> +               rtdm_lock_get_irqsave(&rtcap_lock, context);
>>>                 rtcap_handler(skb);
>>> -
>>> -       rtdm_lock_put_irqrestore(&rtcap_lock, context);
>>> +               rtdm_lock_put_irqrestore(&rtcap_lock, context);
>>> +       }
>>  
>> This would create race condition where rtcap_handler is read here as
>> non-NULL, rtcap_cleanup is running in parallel, voiding the
>> rtcap_handler and unloading the capture module before this function
>> completed.
>>  
>> But we can optimize the configured-but-unused case safely:
>>  
>> read rtcap_handler
>> if non-null
>>     take lock
>>     re-read rtcap_handler
>>     if non-null
>>         run handler
>>     unlock
>>  
>> Jan
>>  
>> -- 
>> Siemens AG, Foundational Technologies
>> Linux Expert Center
>>  


-- 
Siemens AG, Foundational Technologies
Linux Expert Center
