Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797012866;
	b=b01wGGakcWSVt+hcRZe5LFQY0Is/K5tyjwBQsoeVGxRjK2uC9PJYu67wqb2h0EUz3u37
	 nQPngaei9ZP0Aav31Zcvm4VY3/wrz82cbS4z3a5Cq5BPGAE+pScg3bB8bp7T336KJZzAW
	 SfD1bpNaF9Td2qZm0GuOhpmSt05o4OLT9zuKGWMr4fFoqTL+HVerrczxJpvvCyhtbO7P4
	 v93vWXLjN4t5Kgo2m6bipc6BIR9/H6ChNIlcuoEFTtnjEjUBhbQZJWQtgZfqR1xrnCYon
	 wyebUVn+cq8Wuhpx+iAbbfJCtVVBoZ+FXiXfsHdh3tdTgvRkq+2VNk6gGwgtLwnWG6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012866;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:Autocrypt:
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
	bh=IBP2Mhf1tBkhQqQzyp/gdm5sPlXmsVNYU9U7mFE0FOo=;
	b=qdsYjJnJMpiUgUfA6G5mMRLu2teH3YdN8a8/ZYtcHT8iud1ROD//xe4WvonGUXxkZ8df
	 ifTgC4js1ZBNAmWEjad5hdL+olLtaWUo/e18zE0R6XNa5/vTPVOff4Jqq9Q/71L7e7zYG
	 v5Te5NqOyKqrTAfW0jz6rd9j1FRR4Qyy25/qdIp8wUr2SiQSUr8Ll1Jn/6r6wn97QSwgL
	 KAGvmd2dTdWskHnqDGZ1DT9jZbGorQtQU4ir/RHDaAjAzXdx2RJzL38K0vz5DdSJhZ2Ey
	 jCtZOlKYRPo5Lezux8k1sz4H5+LgEzunkXpHAr0SVYOtOWbuOFCrl0v+D3q8rUZTbyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=OOFLrohz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.44
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010044.outbound.protection.outlook.com [52.101.84.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F84A606A32E
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 18:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F84A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=OOFLrohz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jECQ9465qSpGjrr3spB2jaP7m7RhTjDHSRQ7x9dOzkVjBdFP0ma78MUWABex1EK1tZJ2BRoA1XdgILS+BxIuEHd0mbOzLjPTHEQ3yH0F32AZ/wmGhXU6DutcqfvUE6Y+D+ibIuZBdwoGmbaDc8GMgfnh6URz1e7KZwZgxrUJx2bIKnGp8yVeKzaiu91TUOq8S+P9lXca9OFUDs21FFiKx1rMtpt1m3qIivaSniYWJut6E3QJaSFmHSuROn2+Kpsmz6EGrLbgbmn0qUPTT4Su9EwTW+vQ2vppV5Y+CGKI7ysqtO01YCXrFb7jWVmQ/SvHR3XLcsKzg/mQa1fZZiupwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IBP2Mhf1tBkhQqQzyp/gdm5sPlXmsVNYU9U7mFE0FOo=;
 b=EhadeLIJDUpcvFVnBmwhKamsmEf0vO2PJz/PbPKV0vFKAh6Xc+rTMjEiarv4EOePCX+N60s3OSKozGzzGMCJI402eWWnFMRt5b3dRdcTB6LKVviTO70oNZgC+Tg+vQeV4p4HHBI5aTbdp91tRVHGTUGUPMVZPrwx6yxil0Rl7gtW9XbyKlR7I7m+THjs2LNEe7JA+6GFxIHbsYgPz1j0gfDU7nVlGDBXv2RuNDLpDnl0mVwx1XpF2Xulz8IJtvK0uwprS1zrktfxNaoGltMRD0e935IoPOUBQmO7di+2ROUQuodxNeQ8PJy+T0HkRFqrXDriKZcSI6R77evSrXq+AQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IBP2Mhf1tBkhQqQzyp/gdm5sPlXmsVNYU9U7mFE0FOo=;
 b=OOFLrohzABjWaG4DEB3C7nFie+VSjfuQiqyDrGPVQOJSIDix6UY5GPEQNbh4eTp5pgtEUsemu7bacsvBSQUsf6WFHSS1TwWqeLMh/zAnsOw2Q7YwJKtGX1zu8gGMEZPJWyJlCkPoKgNVA8kBflGbjpbB7EAC2Qszv96PnBnr3BmbH2U2xg0h123iXK/85ndfAiYxSoF1gV3QBY+QfBjQKHsOoTgZR6UUxbnrr7BIk3RX+Mjy4vJp3Ya/szTekrZyIxqfmQRYXqwsinoG0C517CfXmR7DA7ZePw+FigCDOQ0t/y83DTNrjtrJNhHdYE+3dsuzUe4WNdVJEuMMKtE5ow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GVXPR10MB8528.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 11 Dec 2026 18:14:22 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 18:14:22 +0000
Message-ID: <e2f7e00b-0cfa-429e-b920-a95304293571@siemens.com>
Date: Fri, 11 Dec 2026 19:14:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 4/7] ci: speed up the rootfs installation
 of the CI images
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Tobias Schaffner <tobias.schaffner@siemens.com>, xenomai@lists.linux.dev
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
 <20261211123932.568075-5-tobias.schaffner@siemens.com>
 <8fcb8789-1c9a-45e8-8bf8-6fe3dc228498@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <8fcb8789-1c9a-45e8-8bf8-6fe3dc228498@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0048.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:92::19) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GVXPR10MB8528:EE_
X-MS-PublicTrafficType: Email
client-request-id: 18c997b9-14e1-44fe-970c-0f28cde1f0e0
request-id: 5623491a-16af-47f8-695f-08df57b294a9
X-MS-Office365-Filtering-Correlation-Id: 5623491a-16af-47f8-695f-08df57b294a9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|55112099003|22082099003|18002099003|261022075727099003|56012099006|261026121527099003|261022115727099003|261021121427099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	dUyDfIgpLLMocIWnVqoFvgQx1d84XOU8aJEIn4aoRLiGK15aQYJauNaGqDE+tFfCtKKUuuGKGlOyHcsJpnEBisbGCm2c97Uww3Uvj03L/RSoyvjUq1l6lstHSwqjeN7Tg7H9ZV9T99QDN7z7h/Rk6VpaoSw+RYXQhUhf8m7xp/aXQAHM1uOF1cl12IwiLQok+wChC/k0mIR/1N2elHIyrqe2hpMgRPDB9vjQHEryDgGzGO6wu1dvGVLSJbzdk3qYmDnpSAqPG8FFflujxT8e2J8VtVD2w5j4RnaZs2TaEFoe3sV8Ho25voTGqceNWUnoeZax5hBNmBs1/xiko9kDUhN5YI1y9dJaOLcuFP3oJA7xGPdvejQDdwBBdok7sHNrt7X/jFKiEpG9aYY/rfnLyCtw0+k0BhE03WXFbydupDAoXjJe0oGkDAIgnQtdblSP5pVOMmQ0s9lGHRSQV9n6jdGRf4wIrbYGJkIxeRW8PPO9c8k5N5fjkANmNPSVZNCySacT6NbWD4opxe5ORRP8qGVZ6583eDg4gJBxH+MZb7g2prTg1NO2nNGZiqMsO4lIFI9XzbSCn4JEoNfJzdUFcciUD2dLFiMUrfYxvwg2rzziBA7u5+/474MDuhyKkG0e3ESxmCZmNPEGn43xSVLdbtWfyeUhJo3zjCdLOFKWMIM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(55112099003)(22082099003)(18002099003)(261022075727099003)(56012099006)(261026121527099003)(261022115727099003)(261021121427099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Mit1Y1A4V2UrMklkZmdpbFRwdm52RDJzNFZHWlJUUmxxMkJsNTZnSWRLSGRD?=
 =?utf-8?B?SG81ZXlqSXVSWVFiMHNKNXN0aXQ1VlZQWjNHMDhGeThHbXpXS3AzQUdIeExR?=
 =?utf-8?B?OGJsa2VxK0FQazRFOGZpa3Vjb2pTbE5QS2RSMTFrdmQ1NXJuS0xKVmluTklj?=
 =?utf-8?B?UEtqbGVFT0VVdE9lcU5WS0hSN1B3ZGlmZjdZc3dLQmsxVmJEOEJscVFZNHZn?=
 =?utf-8?B?NVF2TG5XYnVpMzZUWHNveFFsMkc1MGhlZVZQekpLL1RpcTZqSStiTGRDWkk4?=
 =?utf-8?B?NktHMlkzandsYjYxNXJuVTlvWnp0SVZFWWxQM21JYlhmV0tINGZTVnVYaE5z?=
 =?utf-8?B?U2ZMeDJiNlJSSGMzTHF2YzFRVTJ6dFg0eE1Jb3hTQ3RadjF2SWdJVCtJalpF?=
 =?utf-8?B?b2JnVC92c0J6ZlRvWU1PR1FqQnEvZzY4b0FDc0pMYUVXZXhQSitNa25VanFk?=
 =?utf-8?B?Vm9saGJJVmJXVDYvclEycDZ0TFplSktSN0ZZRTcwaXZ3WTRoVXhoY0RpajZt?=
 =?utf-8?B?d2RuaG52aFh5eTF3TGJXRXZtK0JKMWV1WWhIQ0ZQeHBmdU1INVdPMzBQcFpB?=
 =?utf-8?B?Wm4zZVJqZno0ZGI0RmUvUGxYdDlMM1Y1NmUrK0x4LzNLWTk5TSsyWWhGMGhI?=
 =?utf-8?B?TTNmK05OSjhPS3JCRmZQaExUNENlaWdzT1p4eitucStPTWhkQ2lHMU9iclBq?=
 =?utf-8?B?NlFOSzhXSnlQQzZidVdIZW1obE12b2pjbEJVV3RHUU0zbXd6VVB5NzJwWmxi?=
 =?utf-8?B?WUdvWldKNHNlUHBOaFhnTmdVTXlVVXh4YzNkbUpQUFo1dXJqWE5RdEFrWUZY?=
 =?utf-8?B?aWJIakYwR3pKWmhuRnhaK2xpem1RbjZHMis0WVM0V0xCRUROQTdhdmQ0cGRn?=
 =?utf-8?B?dGY3bXhCUmJnRlEwcWpnM2pGVHc1OXZKOXZzWWQzYzN6V2VSUjlKSE83bW45?=
 =?utf-8?B?b3dhZTB3Z2RRcFJFUlo1L3dDWmtQR09HYTZDemlXSlI5UDJYcCtLelg4ZDNt?=
 =?utf-8?B?VTZIbVZ4Vy96T1RnL1dLVGk2K2pOL0xzbm5ZWVA3clNTUFBCdjhHN0cxcW1s?=
 =?utf-8?B?MGxycStqYkdVQTFrVm1xWjRsNTFCUWtBTXFuL1M4eEtvNUZPem0vblVKenJG?=
 =?utf-8?B?NGhEb3Zqc1NhNWNKaEhOdUdJMnY3S1RaUDVMTk02VnNIV05sUTVlemFaVnRu?=
 =?utf-8?B?Wld6cUZjaEsyVFhHejg5UVVpYW1IUjRXaWswWWRiaVk3dGZIdHhvSml6OHc4?=
 =?utf-8?B?ZmZHbHJBRFpBa256RjEzZWFoMWRYdndTVGdndjRkSjVXNEpIQXNjbm92QUV6?=
 =?utf-8?B?VTZnaFl4eHNsdndiMHRCUkt2T0NENml5SURTYTVhK3NhSndPSXpLU3Q3SmZ6?=
 =?utf-8?B?MTQwYmJBUE83a3VucTNtMDkzWm5jaEkxK1UwdnRzVHJYTktCcGdidHJIL1Ri?=
 =?utf-8?B?NDAzYzFhYmhZL1p5ZkhiT0dRUU04V01ob0ZUdFpFMDRMbVhnMGVYY2lDZm5a?=
 =?utf-8?B?LzdDYkhHd1dlVEc2ZVFWSHUvWk1nUFRVeEg5WnR5VERhU3Zxd0pSUXlVd0pY?=
 =?utf-8?B?S1A1d3l6T2daRG85MzA0aEQ3Vk03amV3ZTJ3anFtbFN0WUNLcm96cnlYemZ3?=
 =?utf-8?B?dzlBak44bHZmcTY3SWc0MzJTWEJaZVltaERjTHdyYmVUdlp6cVNQaU13RmxK?=
 =?utf-8?B?MWc3NmkxVTlRQ0c4NGRSYkJBaVZqM1dQV0ZMeXdxdWVpb2RXa2lpTElmK3l2?=
 =?utf-8?B?Q08rYW14bWZtMEkzWHd0ZVpNYWVLd1E3WXlCMldwdWlzU21tcHQrR2ZCMGNn?=
 =?utf-8?B?RjhqdmIybVl5aHVZWkpwTmUzQnlBV1gwTnZmT05ROVY4amxaMFpxSkRNTWxq?=
 =?utf-8?B?V3FFM0VuSkJKVHlDSDNlbUNQY2lRclN1bmFnUzY0RXZSTXRTM0NIZTcxTit6?=
 =?utf-8?B?TU9uc25YdVNoWW9OVjRQbTQvQTc5MCt6NGVxaTBVaERkVWJUUytXODZhWlZ2?=
 =?utf-8?B?TDVhM0kzU3ZtWG1KcXEzNnp1TjlCdVMvc3owTmMwclpVcUJQR1Z1YUdXUEtI?=
 =?utf-8?B?Qzk1TjRQTTNLcXpqdVBua1lJbExvYmJhVXAzcU5FZitEN0NLT0QrSzNjZUhk?=
 =?utf-8?B?d1ZMUGQzNE5zdzdKTkRKTjlPdTd0TTZqblR5bktucFA5WDVkVnRhSmRPWnl1?=
 =?utf-8?B?VXo3dE02ZFpJSEtYY0czcGNhOTRBaSsvRW5sc3pETlR0RzZVNm5GQUw1Z0Qr?=
 =?utf-8?B?T1QwYUJNdmRvazVwWUZ6M0V1Z3Noc2hsUFc2a1JBaEpEV2FnK0wrRStoc3hj?=
 =?utf-8?B?TG5jaS9KMFZBZE4yeFl2YnZEUHZEOVVCdk4vcDBMOWRYY0Q5aTdGZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5623491a-16af-47f8-695f-08df57b294a9
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:14:22.2731
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7xtSLpNs8LdnwtLevp/BGWvEydT651Dy/rWEn6aJDgCsDRS6TTi4UeFnmh7RIZ8TT1od3+tUcvjRXlgR32RGwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8528

On 11.12.26 19:11, Jan Kiszka wrote:
> On 11.12.26 13:39, Tobias Schaffner wrote:
>> Installing the rootfs took about 6 minutes whenever a package changed.
>> Let dpkg skip fsync with --force-unsafe-io, as the CI rootfs is packed
>> into an image right away, and drop man from the CI images, whose
>> man-db trigger rebuilds the manual page index after the installation.
>>
>> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
>> ---
>>  kas/opt/ci.yaml | 3 +++
>>  1 file changed, 3 insertions(+)
>>
>> diff --git a/kas/opt/ci.yaml b/kas/opt/ci.yaml
>> index 0e5541a..e5e1909 100644
>> --- a/kas/opt/ci.yaml
>> +++ b/kas/opt/ci.yaml
>> @@ -24,6 +24,9 @@ local_conf_header:
>>      IMAGE_INSTALL:remove = "expand-on-first-boot"
>>      IMAGE_FSTYPES = "${@ 'ext4.zst' if d.getVar('MACHINE', True).startswith('qemu') else 'tar.zst' }"
>>      ZSTD_DEFAULTS = "-T0"
>> +    # CI rootfs are packed and thrown away: skip fsync in dpkg and the man-db trigger
>> +    ROOTFS_APT_ARGS:append = " -o Dpkg::Options::=--force-unsafe-io"
> 
> Why should we only do that for CI images? Every Isar image is either
> completely generated or will be rebuild. This looks like an upstream
> topic, a potentially valuable one.
> 

BTW, Isar lacks documentation of ROOTFS_APT_ARGS - if that is considered
to be a recipe interface at all. Another reason to go upstream with this.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
