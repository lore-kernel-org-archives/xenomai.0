Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796279533;
	b=feeyhRsVzqwxL2F1YrZ/nusgoGM+92WqdmAMoHjff7kxvvWKpdGUscHA3W2FxcKdzcCo
	 9lgrdEtjoBhkOj8z0yf6bF4QbDymhYOmc7todsIeJ90DN0YGQAIp7kXmwtCBvy1MktP7j
	 z6MixWF0GyWzGw5alky0z6ejSHisD6YJIYXI2v9Ow44cWXTaQ+UFGipT3ReIDb8mx4J8x
	 mDxRndxhQ1txui29A8aiskTiZLxH0xMfHfhvMlV3XiR0kRzWNKywSzWV/vc+OA+HYhEti
	 4h5bXMfT8+uy5K3ri6aoVv+G/U5trb/yPoKePLB26PoXEbY2Zu4ELvbY29f5IPAq+Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279533;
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
	bh=XBDw7m5+UB83lJBCfEUuyot4QO2OPUoULdV8fQa5yIs=;
	b=WcnEzkppWwljYsQgeAkwKDPpjM9kpb9HBTJWZZ6A7kR795OOLXB90bAOaedV8LaKTcX3
	 p/vBceGEkZ+xE6znSXH0F2u33ZhhShn8NX+QgXxorRaLiocF8ld2Hoe7y6Yhoc7xm7dPN
	 UrdKwLW5U6QN5QpFc2QWZ77+q694OtreS3+qQgfpYEh6/03GeZGGgR6YA4a/bHE9yuSkv
	 PErmtm1Rk5vfk11Sge/f2qVmg9acXoKvfSVnpmqxQj1vYOEL9KrD3tQ4qHhQEpnbyQBGm
	 Yr2M2IRZ7WSQMMbCXMHccMILGawgAZfqyyoBNgUoGJX10coPsjI4+htDgGVIHiOesNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=t5r5bmBX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.52
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013052.outbound.protection.outlook.com [52.101.72.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA2B606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA2B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=t5r5bmBX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rQmgLJ503J0gyYp6WBaV2qojRpoj2jFALxjoGOINeSnIYJ5r6s6ZNHOrDPyGvtdpoROt/Y+Q54sJtiL2BxdJm2m1f+ATttHPsFvLnxxjeEk8xc7+YwVo3v2TR8oBCV5CXm/ut6hy23iYPnEsATkhEqOWyN+l84hgNFbFzoMPUd3TybSXAWIF/wYIDmvC/JDomqi5wUZZtmsZhoQV9Ahyf45yPZe1XgCYMqaeL7mzy2/8Z+8G0FmJwpqz/h8tYZnqcC3hDbl5To5wDKU9XCrZ85vpgFZpQDGX7jXLo5hPtOt4C1MfED7tO5aNUcP7JBlXI7Ia3w6zuG/f1gCv146XRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XBDw7m5+UB83lJBCfEUuyot4QO2OPUoULdV8fQa5yIs=;
 b=yZFPUoRQGPAk2aFQ+8TOClLbdcgrw/iQD4QdRAbYxibvegGjw9k0kAS/l9qo0QEjninI0ZTJ6X4hreB++LtAKbIZuqTUPaFeqDR7eLtPzrMHxEuQEK+7rXU3o92lV0NDRmlKjH29niF/9DLdP2r54yWmpQtEpv2Vk4jr8iicEFgJByvrB6amaDNG9UMrL9K4W2Vx7qgrcHS7VK4Bj8jePLXCmX8Hd81tO7Zlo4sT0HdwtT1a/CB0u3rM48l6QmaEx4AstF8Fxli6EfxwoV7HPw5kb+jBhqbB6VwdcCx9TRofdUroSdgBZQ1aJZzAjxakLaoolAMWZ7XJ7WMEVI2dNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XBDw7m5+UB83lJBCfEUuyot4QO2OPUoULdV8fQa5yIs=;
 b=t5r5bmBXX2BdZNBh6XtpfcDZIE/T0nKXKEh3uaNtafo51S5ts4GY2r6coCZNuHyNtsigRW8hC1n4+log/Z3r5MPywImzp87jF8JlSqJ2rySr3ikpb1JFhOioZIFunsQx4OUwzc8e+2jvsxdubj+67vkqkNRB5uL/lAIqfqCGOanDs6Z/j4pKDT2P/hWNBf7HhEdF8Q0UuGhFUkLskNa+gNJiTGD7sZg5v6aelAU8doOt7MfJYhOqnAzoJ1WJ8n3VUL3XFHY8MJicga0E07mqDbt12Qf1mBhlvZueYYBrvs0QWAbwRXIafRdXenmPJQx0RsXiwiwxn4uQLDdNFNMUig==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GVXPR10MB8561.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:1e5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 06:32:10 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 06:32:10 +0000
Message-ID: <36a75416-b7a7-465d-a580-5cec210e23c9@siemens.com>
Date: Thu, 3 Dec 2026 07:32:09 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rtnet: Fix getting IFF_RUNNING in SIOCGIFFLAGS
To: Guangfeng Wang <guang_feng_wang@163.com>, rpm@xenomai.org
Cc: xenomai@lists.linux.dev
References: <20261202135753.4223-1-guang_feng_wang@163.com>
Content-Language: en-US
From: Jan Kiszka <jan.kiszka@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261202135753.4223-1-guang_feng_wang@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0109.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a8::9) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GVXPR10MB8561:EE_
X-MS-Office365-Filtering-Correlation-Id: e5a4a983-c68b-4296-96ab-08df510728be
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|6133799003|22082099003|18002099003|55112099003|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Ys7/4m4Zqi2PiINngX+gkfl8Ft6uooGn70qZty736E26vOJtvTk+PZh2kvlTDXcUnoaYjbSdAlOmP16/2FN9Vudu0PhZ5HL+/tWdx19sMmbYEhhrLf7ZSm6xrfdB60s2wgRXpW6Fp9FUXnjE7z80xbfCRh5VLH3Cc8NmOl1WdTUT67PQwwUKqPjSN2F8giYn+js0vOUw6XDuAILsOmnQVzxkY1HBfnvuq4L0aOsRwVhR7Fnd3eEqGXOP4Bfz5XLrgTiEKFhxVtj2kG1eu+bddfWXNP/60XXCawDla+vjUUkABmPBzAv6h+Bk4wJ95dzGRdG+9zlSMKGkqgGSGDCVOudSAY2eDcwIjAKx1VqBUavlYjR0Z8aZf++AzmEK6RDdUGi9et4jvq0b43yoRM2GEHM8d/SR+pNCTuPEu9Ef5MmC6mXF0EJw4SoAnNkSqOCuscUpm21OQUd7/YaQdOBLifVGDH95r5x79AjdiiaVerUFUk5T+enroFjgBKoNv2AkB6c1z98DNwDBcmhjV8ZcVDvay5i/xqqxyx9eLsHUV+ztywSzVZO7P8Go2sOyKxdsXhMGxzK5TzUPiDJwNkX7/dmZiuDrjVOA1nuE623kAQJ/OykPDuNngCQMa3sBlIhx7UWPwWwhePw5mavVJfAD6lScmGpO7bELELmOJT8mjRk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(6133799003)(22082099003)(18002099003)(55112099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bTdhQXFITVBxaUtJWEcyTDg0WEVtbXJ6eTVMdTh2TUluVzBwRy96aGhZMHQ5?=
 =?utf-8?B?NTN0UHIxY1F3cHZRV1JGNFNyNEwxdzNLRFk4OUh0V1JROXNzY3YwRzNKOTJK?=
 =?utf-8?B?MEhpRlpQeXkwMEE3MXBlVDdGSkNMdlcvU05TZjY5UzNicGxoL05YY2VQRkJ5?=
 =?utf-8?B?WE5IbERObUd4VHlvZ3NYdWdxQm1VenVMUWZsNWhFWVNLeUljQjhEL3NYU2xx?=
 =?utf-8?B?WnVvNlZpRUI2b1hCSnRueHZBS1NQMXk1T3EreGhTU1h5a1FmYWJOK04weVVk?=
 =?utf-8?B?a2I0cWpCdmE1QTBaVGVKL0MxUXhsQm4xRzJ3dEV2ZzdlZEQwSWg3Q3pWVzg2?=
 =?utf-8?B?WlkzMHNqTmkxM005b0x4amxPZ2hCTkZPa0xwQXYvMit5Z1RGeEV4UjVyUG9r?=
 =?utf-8?B?OWxyek5rRi9GU2RYeW11UGFCdE9PNFFROUYxRXBTbVVYU3UrSU1HMGdJYkpu?=
 =?utf-8?B?OTJHUjhJdnhWd1JqSXVpdEswMDRYTkZhYVFDTVB4WTBtMTJZZDdjRWNYVEZT?=
 =?utf-8?B?bkx3cWJGb1VmRU9NWFNYcnhQZzFjRnpKTWNyMVNzK3oxT0hWMWtSOEdlbmt3?=
 =?utf-8?B?VnVWYU16R3M2ZU91TmhoeERXWnBYV1pHcXBlRGFTS0xwL1AxUWJ3QU9IRkdV?=
 =?utf-8?B?c3Y3MVc1TkJrZlowZHlKWlZ4aXZwc3lKZTJSYnZYTVBBVE5LbkNNTU5PSmcw?=
 =?utf-8?B?aldvWnV2RHBpd0c5MFN2Ny9WVHBNUTZHdnNxVlF4MzJray95ZVFFdUxhTTJR?=
 =?utf-8?B?SzBUWlRna1NwOEpHQ2lWcVM0cWpSek1tZEprdyt0U3BOdjJPYUUzMDFOQTdm?=
 =?utf-8?B?QU9nclBNb0k4MzArcERsYk5aTXFuMDc3ZXB0RjdRQmxUS3V6bjJ2bWR4RnIw?=
 =?utf-8?B?NjRvNlhOL3plQXlHNGRLNElEYU9xOXRpU25ab2RjQ0k1WEtrUFRGL1VJV2px?=
 =?utf-8?B?N3ZlZWxVUk02ODV2dGhESzBXSTZkU1FtakNFZU4yQlcyUnN2bGtRaUc5b2FN?=
 =?utf-8?B?ZEFaV2ZzRzRWREFjZzFJZzE4SnJMRVpPbSs0M0JDeUJ0TGcwbWxZZ01UTFlo?=
 =?utf-8?B?a2J6MnNoTFlLZnJ6N3gwYTFEYkdwcUkveG5tazlBcjMzU3hjVlp4UXNGM0hG?=
 =?utf-8?B?VTJrS1M3L1o4eEZGMEZpN0hqRWJhSVQ3TFllempVSnh3b0NsWnc1bFhSM1FS?=
 =?utf-8?B?R2orcW5jMGlaLzF1VWI2SWg4L0VBdTlBdnpqOGJVcWZBNERhUjFTVUxidUtR?=
 =?utf-8?B?V25HMFovUFNpS0tFbitORUpyTjVmazJpbVJNSm1McVd6M2xRMDlWelhQTWYr?=
 =?utf-8?B?ZTQ1SkZjM0xkTmlsZngxVHUzMzQ1SXJHQW5GVHBFYUp4bkFrSzZsdklkeXgr?=
 =?utf-8?B?RmVTZXlkL3VETXVpb0VOQ0tpdllWU2hmdjhzMWI3d3pLWGcxaTh1UkN0ZVRs?=
 =?utf-8?B?cEVNenB4cWxBamxmZkdXTkRKb2QxSFJjRFM3UHBWb2NDZCtha2JWRm10Z2dL?=
 =?utf-8?B?bjlyUFN1VmxGM2RzYitEb2FiOW5mL0pVbzRZd1IxWUNiNnBWSVRrS0N0bmpY?=
 =?utf-8?B?dlJJZlpsZU5zZ2xqVFZzQk53b3Z5Rm5ZOE1RTnpuTU5uQVJTZkI2QXkyZEZp?=
 =?utf-8?B?cUhsc2hZSmM1TFpaY3NoOCtqb2V0ZVB1bVliVVdReXBlSURqRkluTGMrZTl2?=
 =?utf-8?B?Y0hjbmFyd1dwNE9acUZYQ2xHUkZYb3VOTzBaMmxUeEl4SzBidnVmSndiTjg2?=
 =?utf-8?B?QVhxeFQzZHRQNnEyWWo1YWpzV3E4bmRmVVRvOGpYMFkrZURxYktrZ1VRaDRp?=
 =?utf-8?B?S2NMb2tTRm5RNURESzRLZnBkTTZJckRqczBaQ0trcFg3SWJIOG9yOWJDck01?=
 =?utf-8?B?MHVzRm92OGxCVzBRaithOWF1MmR4NGVkOHhmd09kb3JvdXpJM2hpSXlHN3dm?=
 =?utf-8?B?TTRubnJHNnNySStZSHF4MStVOHhWRzRLY2QwODNuTDR5V3ZydjVjdklSYUNo?=
 =?utf-8?B?VS81RmZDa01RMWtsYUg2SzMyejB4VnRrRXhOeldvUGladHFpbUM0ZENWUS9a?=
 =?utf-8?B?R3pXL05xTTExcDk0SlBxK25ROHhqMlNlWjcrYUtyUFhrdlFzTStXK0FqbG9I?=
 =?utf-8?B?bFpCQ3ZHei9uUlBRL0pXWmd6eXpaK3J1RUkwWGV6UDFSVDNGa29sUGRPTDJk?=
 =?utf-8?B?MGsvRS9oTWQ5ay9HSDlEcE1ncjR0Q1U2anB5cXdld1NHakYrNXJjK3Q1YmYz?=
 =?utf-8?B?aTZ1UnY3OWNrR2RJcE1yVWZrL2d2ZGtERlhQVElzeFM5aU1XMGJiWkNkeU4x?=
 =?utf-8?B?S0VHRzdQdkxoSXN0UzlEWlNQRS85M3QvQ01meEprdHJDTHZuNHlnZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e5a4a983-c68b-4296-96ab-08df510728be
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 06:32:10.0941
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iA1GGxKQ84935OWed6/tjBfZOBp9K1PlEPGdk5lSpeCNQKeftuahA7ZNktijYrTaHtPuAGDLSsxknKnC9lVosg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8561

On 02.12.26 14:57, Guangfeng Wang wrote:
> SIOCGIFFLAGS checks IFF_UP in the user's ifr_flags
> instead of the device flags. As a result, the reported
> IFF_RUNNING state depends on the input flags.
> 
> Use the local flags variable initialized from rtdev->flags
> to determine whether the interface is up.
> 
> Fixes: 7db2935bff29 ("net/socket: ioctl: remove direct references to user memory")
> Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
> ---
>  kernel/drivers/net/stack/socket.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/drivers/net/stack/socket.c b/kernel/drivers/net/stack/socket.c
> index f030663be..7deedc964 100644
> --- a/kernel/drivers/net/stack/socket.c
> +++ b/kernel/drivers/net/stack/socket.c
> @@ -298,7 +298,7 @@ int rt_socket_if_ioctl(struct rtdm_fd *fd, int request, void __user *arg)
>  
>  	case SIOCGIFFLAGS:
>  		flags = rtdev->flags;
> -		if ((ifr->ifr_flags & IFF_UP) &&
> +		if ((flags & IFF_UP) &&
>  		    (rtdev->link_state &
>  		     (RTNET_LINK_STATE_PRESENT | RTNET_LINK_STATE_NOCARRIER)) ==
>  			    RTNET_LINK_STATE_PRESENT)

Only 8 years old - good catch!

Thanks, applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
