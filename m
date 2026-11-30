Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796018419;
	b=2q4Mzaa6oXu3QRS/qeSDG5jsxVYCKJo3dWOZU76J9sf6t7c1Iu52uGScTh8PayVYfrk2
	 2y/iY5SRQifpC5gYc3dLW5Tkf8dzzZUxkUEuclnCtcG1u7OvHRaFxs2Gb+QOSXnBsAlc2
	 q8ac/jHVVB9DycQayn7wodt+6Ly4qzGRRneVMOhUef82wqmYdnnSXOZWD+wNCW3WKSRHK
	 MlVb+EWrs29V0sg1d8oTgXbFjF/3Etfb48rX+7bK8qltmzbRFAvo9MVlA9JH1vb87uhUD
	 QCQksffAcWcNC9+bsJL2hN4irEWq5pvvfPpRiqn1Qjro9HM+DDin9zbJEmIxpAVhaAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018419;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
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
	bh=EHdHyACIgwe+Og3RLWLAQPYXVAQTZypw4SBbnmOMf8E=;
	b=H95/+iTkjdA7xrvPKN7qlPLUAOBA9jdQCKV7nWMk4GqOXWOn4JZqQ8ZdyExkZuX4Y1Wl
	 Wy/Z5OK22CS4GrtuS6E7yxsMduYZpcxaOE3cmB6U3AyjaZgITYYYhjGXQWm6iNdd1WCs6
	 lzR5diBBX4zX+FIocpdXeF40jq/mczKDeqthTEAue4g6ePWhHO5LIjW4IU/TRpcU7mTeN
	 o6QjLrv6JlUfzB6aulOEkNCqbfEGb83lUu5nCh+0HMy0SIgRNZfgIaN0ZsiI9jvREtKbg
	 U/ADzuw4VEBPzrXD7Gpm8GOyZuyKrJph1VcN4MwwBZROra29pzwCIq2aJP9DYxYwROg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=U1w0rrdr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.49
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010049.outbound.protection.outlook.com [52.101.84.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F99606A31C
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 06:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F99606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=U1w0rrdr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=He9lllZIcADFM9P9VtjtPNfy97ypuLhgMMjuJru+AvCKiCxGZAB7W2t7PhgMnM1N9PqorPLKlSQLYfWMuwEL6ImIjPhmq+HJ1mkpUD3LZNzJ7V5A7bjy/JI11SZy5gTTvUmkwyzXT7yirHgZ7BZ921Y4jpmOgy37VsA+TErX2xGe+9jxJLzTl8PMKoSgF0Ws1QGdj46lsnQBI33IDq4aK0QM3tLYswvqE8/dhNGjyG/qcYPNYO/Xw5V2r4URhVZ805WE6jb8mO0r8+ae/X+2icbQlWhaMF1AILJBokZFcXzPPjxKquBuL2tCoKSg0mKDq6tc6CVrZDuQgOFDZLmO3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EHdHyACIgwe+Og3RLWLAQPYXVAQTZypw4SBbnmOMf8E=;
 b=kHphoWkhGjK4cF3l63CeZ/S2HD8dB4/l43vzArldITsaUvXxrIpBPps0B8hZMKF9Nkn4DS4824/TRWnwucUjkkdZBsvvFTsOgGl3e/4D5RjYdZWuLNM5Hs5LCbCgRf1hZbPj6rBJxEqBVRodz8VjBXvsUXbETb1QDqXm0rBlwpYqqSZuWDcfqlTb3bnuC6rwqfAg3m1QKCUSPuFbOdkFPthdNJBLwb6nr2DGPaPjkhorzKiTf5HUk2I9DkqOZHmrHFo0vP0EDj3CpRiFTbWoekrXAfRR/3gWTAQsmTUb6HUHqZmnKGVJ7/kKyMwYd+2zRR9I/Fg/xNDyae98mP5fQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EHdHyACIgwe+Og3RLWLAQPYXVAQTZypw4SBbnmOMf8E=;
 b=U1w0rrdrxVp2BIgDqaGkjPnQo6GKMZTbDfbHIYnIsyRHzPIMDHQ8dKHRkTpXYFAfwGrx895sRR8ik2d0eABrtMI2v8FPgg6jG+fKPscWZfflO9FHaIn10l215izfEDhT4si/IV9GgTeF/qUmFg3DR1QMeK4xzMSSpnb8FyFG5vzNRJ5SePHVkegfv70zQHt1ymD3T83hAjMVZ4F9drpaORhQilVqphUu4XaasCQEaZIR0l8+TyjUY2/Y1gxBc6OEV8sEfiWXv32Q1i1kT2UzeeAYGd3EYf931ygaCLoHONsP1dqplewFGlOBWVNjSmLEemWQpYg1awbe6eT8jj2C2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS4PR10MB6256.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:58f::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 30 Nov
 2026 06:00:16 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 06:00:16 +0000
Message-ID: <1f01560e-5f24-49e9-84e7-e730a8c86b9a@siemens.com>
Date: Mon, 30 Nov 2026 07:00:15 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] smokey: y2038: Fix false success in run_thread()
To: Guangfeng Wang <guang_feng_wang@163.com>, florian.bezdeka@siemens.com
Cc: xenomai@lists.linux.dev
References: <20261129160841.37966-1-guang_feng_wang@163.com>
 <20261129160841.37966-2-guang_feng_wang@163.com>
Content-Language: en-US
From: Jan Kiszka <jan.kiszka@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261129160841.37966-2-guang_feng_wang@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0419.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::18) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS4PR10MB6256:EE_
X-MS-Office365-Filtering-Correlation-Id: c82f1735-f2cd-43b0-eed9-08df4ea734d6
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	TkA7GVMvxSQ3ZHh+m5cdyKbyoi5raX/P+YwgFeMx0z73aV/8EfHDeH4CGjo5Z73rQccVeLkplNYFa0WwBzbetITGN1w9jF8lXm5Uaul3WOmWp5Iu8o8+Bym8xp2zoOWyvveldC++mrwf8c7pkenK1G5dMDIBFe7VeL3b9ycLWSb31kRXNLB3jDkoxZ1aJkaepfebqzQxij7y+UlLRpuk4AuoEMp6yKKMjUfsdfIUIhQJHp+Sg10zK+0j34zly69SxeZZTkj/JeokPDTC5ERociTrgLg7eieXBvHFeM1KTywwC9Uamu6a2A2Guy6hJBlKzYhPYN5inGPsiBxyQQIkoFBByaK8vjyrvIsbCvyMaEcx4ZoF+hCNyGeVjQnTIGQ+DJlXs38ndn2mjDEPCMrqug9v8RFxu3d+4FccvWNzAE2eBCn2YVSfoB1Cq1hu22AWBu0HQCdKhtsZc3gIfsDKVM1pVlOEi4iOSJORe2Q061GjPiUX2seyxPsZ3egLmekVpsGmqJvJjEl4JlkEl/JdgQkkzNF1ROaCwof0ILN0Y/jH+o7uC2M0YuuV7UMhByvYUxV19ThhXccUKnHqVeDFQyOMU8z0JGNptUDXR4CEoPRg7n+5YwSPF9tIE3OlzstCj5iHhBTmI62qW3Gou2DmrzNNw9Eoz+pnZnIqDP7KPpg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SGpnd0ZodE9MNy81bEs1Z3V0ZEV1M01sRm1YM1YwSDRVZUNrZGY3emdvS3RH?=
 =?utf-8?B?VGR5azMwcldqUTBRL1RJcEVtMERiaXMyaXVDUDk4ZExGdFFvbXBoa3RkcU5y?=
 =?utf-8?B?bjdvcStUQ0ZXelo0ZFRIVmRKaVRFYTlVLzFzamFuN2xGenNnYVVXRUNnYU0x?=
 =?utf-8?B?TzhhdURDakRsZ0szVzI2WEVwMDQvZUhhNk1sejRkTVltanJMZ2lqdnk0Tmpr?=
 =?utf-8?B?OG5ITUZoMkEvdzcvT0Rha1lIQmk1eW81dFNLVEFnZTFlVHhMNTg3TUdJSjBH?=
 =?utf-8?B?M1RDNDUrMklSQnQ5WWg3T0hSOUlJK2o0QzZUaTgxNmJtL0pmaFFOUWppTTRn?=
 =?utf-8?B?QmRzazdPeW9xbFRSN3krRDh3OGQyVFQxYnZMQTVObm1Ncm8wSS9OZitGT0wr?=
 =?utf-8?B?SjVrcWJTVjJvc2lXNmVISXNKeHVISkpublBENUdaN3RlU0J6YTZqMmsvR29O?=
 =?utf-8?B?VlFOUnRMM3BoU281ZkNtbGtPRHhleUpWNXFCNnc3VGdCeTl2U3ZtaVZYOTVQ?=
 =?utf-8?B?aEZUL21GeEFvemNSNkRmRDgxaXhRRGF6MDBhRkZNbUxITkxZbXNxd3A3RTlq?=
 =?utf-8?B?SXpxU1pFc2VlTW9sVlAzTy9QelpYSmZPOWMvc3czVFVITm5OOTVOcWEvam1y?=
 =?utf-8?B?SmVvZEdGRCtYYzJ2YllUMmorVXpHd0duWnZSeFVBbGVWOW5rRkQyelNrMGFJ?=
 =?utf-8?B?Y0ZjbzlIS09PUlphQXFBRjB5VUxoQUFLUU5VdlRiUUFJUk5nRnA1bnRkdyto?=
 =?utf-8?B?bU5aeEJObDJpcFc5NnIzQ3lpZHBHd3RSWkduL0VIR2NkT2tRVk5kK05SZFN4?=
 =?utf-8?B?YzVkejhFWEVsRXIzSmhWL1JSa0h4YzZqT2tma3NZR3gvVTZKajkrbi9oditZ?=
 =?utf-8?B?VTVqVkMvMnV3RUJ0ZzRqZkt4UFE5cU44V0pJNUU3bFRGeXdUd1RnSXlXZFRC?=
 =?utf-8?B?YURzZ0l3SG1pdmRWMCtIREIzZ0xuSVFnRngyR2dVbXJGTnQzL0ZNK0FpeC9Y?=
 =?utf-8?B?dzhWRlhEUGJhRDRab1pCbUxzUStmVWFCWWwwVnJhYVA0Zkp2RHN3cGUyaC9h?=
 =?utf-8?B?OW5qZ3lWTTJ1aFB3SUhzQjJDY3NzaXE5ZUg3Q2hrZlFXVlZVSzVSSXdVM3kw?=
 =?utf-8?B?VStOZHF2eFAxemZ6N3FuZUFNKzNhbW1jM1RUME1yR01CcVBVOFBJaDBjdncr?=
 =?utf-8?B?RU5Na0trckdxYlJlQ053WEVGTlZwemxqR0prajJxSGwwbWVzQjlPV1dQekJE?=
 =?utf-8?B?NjlHV2IzeXA0SnJtem04V3Z4TFdxWlBKNFBmKzhRRkEvN054emhGVVVDZzJI?=
 =?utf-8?B?YnYwQm1CSEI2WWFEOWkyajVBS2Y0a2E4UDU2MWJHeDNoTVV4VEZ5UzQxejlw?=
 =?utf-8?B?K0d0cXhWbzl6a1hNOHZoWDdWOXhkNGRTRHowbmwxNEt0TnA5eXlZWGxoT2dY?=
 =?utf-8?B?TFB4bjQ4RVRtMSszclZMcXlIWmpFZFVxWEtMcGtjeUxYWFBIT2dNOHZoOEVn?=
 =?utf-8?B?SkFOeG1nUHhFa1MwdEt5emF4Tk56NFpmeXJqNmRWNWJRaDBBK3gxckVwUnRL?=
 =?utf-8?B?NHZZcWZvb0R3bkpxNW5aTXJWMlRuRVNBaXkrdHEzY0g0bFBGd2djdXQxUjZF?=
 =?utf-8?B?Q01EYWxWYWhVK3ZsWTBtT2w0VmFmUkZlc0dRSElMbURudU04V291bHFsOE54?=
 =?utf-8?B?UitFVlVhOERscU1ySGwwL285RkRGSjZhOHhsMzZYU1QvdmN2RE5HUWhhL3A5?=
 =?utf-8?B?UVZVN0FVWERwdDcyN2Z0ZXBUWTg5ekVkNGxLVURObHBhRk5QWGdNQlUwUkF0?=
 =?utf-8?B?S1VPOWVzTG1lckRDa3RoMTVMdGZ6Skgxcjcvc1J5VE0xcVNURWI5SXpOYTBG?=
 =?utf-8?B?UlU1SmxVUDFtcWpFcDdsQThHU0ZmdHBWanJ2T1d0TlBRbGU2RlRKdzZYTzRl?=
 =?utf-8?B?dEphczZrbmZvZGZTY2xTTmlzeHBxU1ZNQm0rTkRyeURNVHBSdE5WM1NldVhk?=
 =?utf-8?B?YzFJdmxOb1M5RDlHblJvckM1Z0JjdHBXREdndTBNZ3hBZE1XNklFTFRQbnpH?=
 =?utf-8?B?Z3BRaER1WHUzWmJCcmkwVGhzRk1mOEpvOGEzbDFCczZQT1g0OVdTNHJmVk1z?=
 =?utf-8?B?emNlRFlXb0RjcDE2TnlZRWJ4VWRMREp6U0plUlBLQWZaUlRFRDdvYkZic2I3?=
 =?utf-8?B?RWZOdG1pTnZtRmQ4bmhFVHF3NnlyMjVtR09xcDh4SmNLSFdwVDExTlpDZWRK?=
 =?utf-8?B?aGIwczZLSmh3bTJGTUFyOVkzUU5vZDd2SlNLNU8xZ1JRM3R0N1Q4MkVFbEtZ?=
 =?utf-8?B?RXJEcjV5M2pjQUplM1I2cm9wRE84Y3BzcWNUOWhTNW9qMm0vdlptUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c82f1735-f2cd-43b0-eed9-08df4ea734d6
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:00:16.4433
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6nQ5pox+aEJSOL4boUQdv8NzJB4FBHYPGSBnQBAmjiH/xNfnnT7bTFpk0LtklHHWOqG3LgibOt1NX5qghsKRjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB6256

On 29.11.26 17:08, Guangfeng Wang wrote:
> When the actual thread result is zero but the expected
> result is non-zero, run_thread() incorrectly returns
> success despite the result mismatch.
> 
> Return -EINVAL when the actual result is zero and does
> not match the expected result.
> 
> Verified using fault injection and regression testing.
> 
> Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
> ---
>  testsuite/smokey/y2038/syscall-tests.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/testsuite/smokey/y2038/syscall-tests.c b/testsuite/smokey/y2038/syscall-tests.c
> index 4318712cc..594c9e323 100644
> --- a/testsuite/smokey/y2038/syscall-tests.c
> +++ b/testsuite/smokey/y2038/syscall-tests.c
> @@ -157,7 +157,7 @@ static int run_thread(void *(*thread)(void *), void *arg, int exp_result)
>  
>  	res = (long)status;
>  
> -	return (res == exp_result) ? 0 : res;
> +	return (res == exp_result) ? 0 : (res ?: -EINVAL);

This actually points our more issues: timedlock64_thread, the only
supplier of the status word, is not consistently returning some -errno.
Needs to be fixed on top.

>  }
>  
>  static int test_sc_cobalt_sem_timedwait64(void)

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
