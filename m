Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017967;
	b=CiDcz+PDQ4SWaSujLW74xZDs4Jprfs8m8nl8OsUPcMqfu4p8nfeLMHV/gPs3Rc2qntfw
	 CoWOlxrXbKSFR8I9pl5Z52i9hePNwAYtd18XtcjkNidqBCMyoX+tkC3WpVHNuy4N3upeM
	 AbnViqLa8l8bhL3I78uB5rDx7L8YExplwXl4qkMrZtQG2dARMA6p9YK+2z2B7eLDBCZob
	 of0ohHDRNDeLxPpgKHEiU7T+cJK/ohJgPCeuI1kkI7/VW774hXrjX47p0TirBPADjLN0P
	 FqTFlB6zDkp1GbdNAAYhmIcc+/jVcqHLQb69aGHuNCaX0LcnQHkRPwroLY3ejrOWcWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017967;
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
	bh=o638XqOyxzV7sb1EABnmHRHlKMQbYhif8wS/YIwdL0c=;
	b=unm6vLj+6V44olDwzQDiySuK1qf3kh/v8IBJUOHmkND+kZIk1o7Wst+4ko0D7nvsF+zL
	 E8k3U7IoVpPidPlVqD4EltQrxgPxey8fnAGksVTpp3bL8rKhdCiWSH8a9GUX7TekOkUGF
	 /eR7mAgojjBtmlrkM6jYBdnFfd1V6LE8OH9Pl4tfbCznpGqfMTq5sSuGtDneodmQ+u0Ju
	 upVCPBbgHkjkqWDodXn2q6qMNrSNxgHhSsM11VV4YWd2IlkvyYvZ4U8MEeVflfotBT8B2
	 j7lDp5fDN9btcAQZIYfFquQRtF5mGtq5chZuFmyW4nSI5CSTZvEg5d9M7bnEKSzDV+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=QQSjQFPJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.32
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011032.outbound.protection.outlook.com [40.107.130.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AD2606A325
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 19:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AD2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=QQSjQFPJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h6rOptbPkxbUPKasEfzPRd2CBgk9/8W0QZGw5TMwP4QMX9WlgL9gS9kVyBEPTtXDDuxjrCmJxC5tjL06o+HYgiyOJDKt9mV1ohIEk0eAvf5zLxePSnMHoC/OVm9ouUbsPvmQpzSByvYONXDJJFLhTUAueiqNq900juNBmhgJVKrb/iSuiiffvv46tijIdjqTRnQG2sBm6YdZnpVEStsFRYefDWMOiIIhW2IkqJbtKMUOwCO2J7aYHRrdfYwwlqN1Rlz1ocDN5rhgZABhBXgiKXJN0X3I5OplToOtFpslDMxdM4RquRFfx5BHcnNLsMQXT+pdudOxNIRYuYiwFGXxxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o638XqOyxzV7sb1EABnmHRHlKMQbYhif8wS/YIwdL0c=;
 b=cNsYheKBXcjA8KnNlIoDrGz0vuuJH9M3d4NjhekS+sBN5nGrVeJvREdOeqkb/yXwtlczElExkR9xRprHYBW6dnhS8u7yz1r3n8sp7PcUnqAVvkXmb91aprqZbCuzvFaN2OOQT5bunfH2TI8dDJsFaJGCIV27p9mTROBvh0M7XAVBhX3c9GYrFYbsEtNsOvSZJz2yz+7w7LN/VBCQxhCPjSaodbaMPe9Gb5vw5sSdUDuoeBiyNz9pKFV5eQsK1ihvEgj/ExGEBGboqJ6tPtNTgnOs7/jPBnNf6ETC4yibULHkT0mUK/AvixOEjtUwOyEq0SRJuK/xUkHX8GeSpe8ToQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o638XqOyxzV7sb1EABnmHRHlKMQbYhif8wS/YIwdL0c=;
 b=QQSjQFPJLAO+ADJHVOYI5IW8/zqMLGXk1HsaVkFjxXD2BEnYlO5lpFh6bPUDeqx5lP2vCgPiRDm/DeqvpPL1RH0jiaWF2qEYDrIDm5cSNIS2/BpCpRxkV0oT1acj9bkWI55u+yd1h3QRoS/oD+Be6s9yuCr82QZQqKd00U+K2C5U7wIbXm8rRDJ6+7Vg3Sy7msEl7yGhA3FNSwQVbAVrppRh6dgpLvEUcYPiNTotKWgGsfoOAJDBPhGR532Q/+qTHVZhNYsgZxvtmg+DgJsGBtI2D59Jg7rzhIWIwetl3xdHFCGSLYnKLnsDX6/NhY7PVGCLeo8s6gUh4Z4pv2exTQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAWPR10MB6782.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 11 Dec 2026 19:39:22 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 19:39:22 +0000
Message-ID: <99306625-276c-490c-815b-1ce366595525@siemens.com>
Date: Fri, 11 Dec 2026 20:39:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 2/7] ci: clean the remote sstate cache in a
 separate pipeline
To: Tobias Schaffner <tobias.schaffner@siemens.com>, xenomai@lists.linux.dev
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
 <20261211123932.568075-3-tobias.schaffner@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261211123932.568075-3-tobias.schaffner@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0090.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::16) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAWPR10MB6782:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2fad34fd-53ce-4e2a-903b-a6d86ecdc23c
request-id: 039c49ce-8ebb-44d4-21ed-08df57be74d3
X-MS-Office365-Filtering-Correlation-Id: 039c49ce-8ebb-44d4-21ed-08df57be74d3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|55112099003|10067099003|261028144727099003|261021121427099003|261022115727099003|261022105027099003|261022113327099003|261022075727099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|6133799003|4143699003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	EcKoEJpKLGoE+YQPnbYcJ+fGF3O2DLVrgPH10N4ckytcLfoGn8lfKxgYxYnmvxqRx0Juuln7Pr7rpgF2ayE8f204dBgpjRbDir8yMf3ozVZK6zuEPuElLpKpdBZT+zOpTDWFL7cKCeaYwyXACiI5gpiia2zVJQIljF94Q2ZjAWPIT/5ldoEUWV/FRiEaVBWoMKVCL55QWa9DFSERht0n9EeoXSIe3FI3wnYoXC/PrIUf08cqvgfXjOJbOGz5cDZltCNmz0F/AcaDVT9dS4gV0GTa4sDKH3Cuq4XNwmwbXcrR8KYcDJfVyyrSn1jB1kHyQvu/IufXm69Oq8xOkiiP1ArUZdZyQyF6qafjMthgBqzGzqqQEeOtmrKvCE4AAgJ/TDYr/tehUapmYJJlE9qvVtiFjSnmndFvWNcQpRD61kgsm615KGoYX3B8o6yhwTcddzysRtRn0qr/LmxZC5TBTfA5j+r5i/zxl3392OgQoFQOc2uUiGxWaBYO76UwY6q+tTTPrTv0F2neWGKq8+dXinaU+joxjU58noWYJy4eZfKzJFw9myNh742BXJNqBSShdc+7sH2QK8rTOv9oEymUhY81UeCEcWoQJMb0E/7LGEg0CXBRtm4JV3uubW2DC4q7
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(261028144727099003)(261021121427099003)(261022115727099003)(261022105027099003)(261022113327099003)(261022075727099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(6133799003)(4143699003)(11063799006)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cC8rWDQrMFNvREUyQm1SZnlRTlhLdFErQUNxb2hmWmJPUjNPNjl3NnM3TGIv?=
 =?utf-8?B?TnJ4ajVTYkxJaVpqUWdBWGFwQzNFeTE0VjRuaDR3VStoMVhQWVh6Q2Z5VmlH?=
 =?utf-8?B?VkVyZ0VaRnlNN2tLbUFEZ2hreUl4eWpXSmtyZGZyMGtyZFJxZHByZ1drRkMy?=
 =?utf-8?B?U29mYVh0VVVzSElqa2hWVVViVWNxb2hoUTM4Ui9TZjg4N2EyK3kvRStDUFlM?=
 =?utf-8?B?ZGNGRC9MN1p1aDhZUkZ0WmxNRnBCVUwwekdUbDZ3eFJpZFFjNmdKb3BsZlRq?=
 =?utf-8?B?T0FzTlIremJKMVNJSHlMOUYzN3FWWXk5T3hsczJmNEdoUFpsenBDZW5IbVFF?=
 =?utf-8?B?czlCTUhsSGh3UUlhWjIxNGhyZnRBVTh1aGMwaktUR01vQmlaUHQ2YW5vVkdv?=
 =?utf-8?B?dHMyU2FjZDJGeXM3aEovQWMzdGNaVlhocENHOGUvR1NzaVF6QUp6UkY3TmJW?=
 =?utf-8?B?SUFIMFF4bDNaK2tleUhvQ2U5clE2MHRJeXBMbFc2WEY4ZlQ3S09WcEJxZnp1?=
 =?utf-8?B?V0Z6Um5YSEwwSWhiSmtLMkJRQnpXbFROS0NmMEhTbktBQjVoT0FKUmNpTTMy?=
 =?utf-8?B?dGVyMHlCd1kwVTdPM2IyS3V1WEhFMzhGL1FSdUZ1b1ByeTJaZnQ1WnY3Yy9i?=
 =?utf-8?B?MEhHdy9FSGtURHlDeTkzaGdXTFQ3aS9OOWhkK0ErbXBXcDlBMG9UdjIyZncv?=
 =?utf-8?B?MWhkSEIvQjludnhtbVovd1h5QVNMM2pVb2luN040TW52R3QybUJMZ0xsOUxK?=
 =?utf-8?B?dUtRVG83MS9DQ1J4QlRiMXdacHZzQjVEcTRHaU1tM3JpRzJ0VmpnU0dHWE53?=
 =?utf-8?B?U2JNSGxMbFN5Rnp0Z1NEdjdPaW9oWnNLT0d6cWJJR2VpeGRHUGxlaEEvMEdH?=
 =?utf-8?B?cXF3Z2w4MnhOVWdsWkxkRnlCQ0MwWFAwSTNZM0t1UFloUmhqMS9NTDdQZUQr?=
 =?utf-8?B?UjBVekh0b29QdXZoQ2FxVDc4T0ZocGxibHZja0lZSHdBOU5hRjZLQWhXenBm?=
 =?utf-8?B?MDJ1RnNLcGZXVEZoVURJdVArMElJZGNjL0YweTZDa2F6dDdjM2pXdkx5NU1O?=
 =?utf-8?B?M2hGL0Z4M1J2MWxmRlVkdEkrS1Ftcjhxa0pENU5wdnRCRXRhQW5SUUg3MnQ3?=
 =?utf-8?B?YlFWNUp2eC9QQ0xUdXdINXNjL2liN0cwd1RGMHp0MU91NUI3Si8vemtHQTdB?=
 =?utf-8?B?cmgxTkVjdGxIQVN6ZG5HeEFRZ21uWEE0emF1M0c3RjlXak43RE9sZ3lGQ1hl?=
 =?utf-8?B?T1JDVGxSdkFrYTRPNk5jR1M2c2J0Z3VaZWNQaEs1eFR1WkwzUkpRRjVsMjZZ?=
 =?utf-8?B?WUI4THJ6azdxZ1pXK2VUN2NPRkEyYVVHQkt6ZDRKY3RxUExMbUZlOUVCU2Zt?=
 =?utf-8?B?S1JrNzJKMlduVTFQK3doRWhHV2VTbjRBRWhwZ2hXM2dTQ08zYm9lc2VwZnhW?=
 =?utf-8?B?aTZhQ1J1MnFlbWJtby8vQTF0dW0xekcvNHFEdU4rSXBCd2ozQklvNDhNbGl2?=
 =?utf-8?B?TUYweDA2dWM3QlBCTWVkQmNRYmd6NXc1WGJ2cWJ2SHFkR09nMy9XcW82d3cx?=
 =?utf-8?B?OUdhWGlJdWZBdkNOVHU1MkFINmhad2Z2dUM4RWttNG1BeWhoMzFnVjJTSHE3?=
 =?utf-8?B?S3dLUW9rTE5aVHh6UmdRU1JmdjlBcmpBZlJxM0crdHRGM3JtOXNKdDY2cVJh?=
 =?utf-8?B?Vm9CNVBGMkRqdDBpVTMzMFJJN3poQlhqRVVzSWlMVlkrYXdGdVlXclZOWmNk?=
 =?utf-8?B?OXZQMEN5U1J3L25sUFdLS3NDMVdFdklZWVpTbWJpbFJpcHlCdzNmOHplUUxu?=
 =?utf-8?B?VXhiaUZ5TDM5R2liaG9LQnlqOHZjelFWTXA5Rjk1K3N6RHo5RExBcTZOK2RT?=
 =?utf-8?B?SkpqS2FrVmRCQWIySzJjSnMwa1J2M3Z5YTU5QUtxMmtMWDNRdlhaTVVGUVVH?=
 =?utf-8?B?WmZVL0gzV1lSWDV5d3RvS1BuUEgwNTJYOXlWVmgvci9XUGJqeVE0YTZIYUhW?=
 =?utf-8?B?blhxYzVOVWNKcXd6UlZ6Q3ljMjViWVdGYmUrSEI1SzNzaisrVEtJWXJCeXhX?=
 =?utf-8?B?Uld4R2JuSE81OG9mUjg4TGk4T2l5REJlZE9uL0VZQklGU2NTZXIyZmltR3g2?=
 =?utf-8?B?YkdCSlpMWVdQdjV5cVdZN2JXTjYxVjB3akFZZk1pWkxKaHl5TmRXK0hiNWFT?=
 =?utf-8?B?OFlMSk15N2MveUtCRnE2UGRpRXJJVkdvQS9YUlR5TW00TFQ5L0E1M1BlZzk0?=
 =?utf-8?B?dzdTUmFIZGJZOGx4RDhaSE9vcmY1YTRqeFBNRm1oR2NoU1o3NThQcmxQUXlj?=
 =?utf-8?B?SldvTVp4V2xNNmxNVzZVTGx3OUxQRGxadGxwa0lvdm56dHI3QkRqUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 039c49ce-8ebb-44d4-21ed-08df57be74d3
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:39:22.6371
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I+8CJaWan6iLOBYAuJmIfklOzycdYMdK4OdLWmPKnqHf0szGTV50g5xqnCHB1wGPI0MP2p5njHs1aB4IJpnDQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB6782

On 11.12.26 13:39, Tobias Schaffner wrote:
> Every build job cleaned the remote sstate cache before building, which
> lists the whole cache and takes up to 3 minutes per job. Move the clean
> into the sstate-clean pipeline, which runs with ONLY_RUN=sstate-clean,
> e.g. from a nightly schedule.
> 
> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
> ---
>  .gitlab-ci.yml            |  8 ++++++++
>  ci/lib/gitlab-ci-base.yml |  2 --
>  ci/sstate_clean.yml       | 25 +++++++++++++++++++++++++
>  tests/README.md           |  1 +
>  4 files changed, 34 insertions(+), 2 deletions(-)
>  create mode 100644 ci/sstate_clean.yml
> 
> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
> index 51da0ed..bd90fea 100644
> --- a/.gitlab-ci.yml
> +++ b/.gitlab-ci.yml
> @@ -93,6 +93,14 @@ xenomai-4/evl:
>    rules:
>      - if: '$ONLY_RUN == $CI_JOB_NAME'
>  
> +sstate-clean:
> +  extends: .parent
> +  trigger:
> +    include:
> +      - local: '/ci/sstate_clean.yml'
> +  rules:
> +    - if: '$ONLY_RUN == $CI_JOB_NAME'
> +
>  lavacli-container:
>    image: quay.io/buildah/stable:v1.41.4
>    stage: build
> diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
> index ab44ba5..54ee392 100644
> --- a/ci/lib/gitlab-ci-base.yml
> +++ b/ci/lib/gitlab-ci-base.yml
> @@ -35,8 +35,6 @@ default:
>  .sstate-prepare:
>    script:
>      - kas checkout kas.yaml

This can now be moved under SSTATE_DEBUG as well - done on merge.

Jan

> -    - echo "=== Prepare for sstate at ${SSTATE_LOCATION} ==="
> -    - ./isar/scripts/isar-sstate clean "${SSTATE_LOCATION}" --max-age "${SSTATE_MAX_AGE}"
>      - if [ -n "${SSTATE_DEBUG}" ]; then ./isar/scripts/isar-sstate info -v "${SSTATE_LOCATION}"; fi
>  
>  .sstate-lint:
> diff --git a/ci/sstate_clean.yml b/ci/sstate_clean.yml
> new file mode 100644
> index 0000000..a80fe53
> --- /dev/null
> +++ b/ci/sstate_clean.yml
> @@ -0,0 +1,25 @@
> +#
> +# Xenomai Real-Time System
> +#
> +# Copyright (c) Siemens AG, 2026
> +#
> +# Authors:
> +#  Tobias Schaffner <tobias.schaffner@siemens.com>
> +#
> +# SPDX-License-Identifier: MIT
> +#
> +
> +include:
> +  - local: '/ci/lib/gitlab-ci-base.yml'
> +
> +sstate-clean:
> +  stage: build
> +  tags:
> +    - build
> +  before_script:
> +    - !reference [.common-config, script]
> +  script:
> +    - kas checkout kas.yaml
> +    - ./isar/scripts/isar-sstate info -v "${SSTATE_LOCATION}"
> +    - ./isar/scripts/isar-sstate clean "${SSTATE_LOCATION}" --max-age "${SSTATE_MAX_AGE}"
> +    - ./isar/scripts/isar-sstate info -v "${SSTATE_LOCATION}"
> diff --git a/tests/README.md b/tests/README.md
> index ced3d54..e7a3c00 100644
> --- a/tests/README.md
> +++ b/tests/README.md
> @@ -121,6 +121,7 @@ The following variables are used and set by the CI system:
>  - Build settings:
>    - `BUILD_OPTIONS`: Optional parameter. Used for triggers. Overwrite to build the newest ipipe together with Xenomai or other combinations.
>    - `SSTATE_DEBUG`: Optional, set to `1` to print statistics of the remote sstate cache before and after each build.
> +  - `SSTATE_MAX_AGE`: Default is `14d`. Age after which the `sstate-clean` pipeline removes remote sstate entries. Schedule it, e.g. nightly, with `ONLY_RUN=sstate-clean`.
>  
>  - Scheduled lavacli container build (not needed if using official container):
>    - `CONTAINER_DEPLOY_TOKEN_USER`: Username of deploy token for uploading `lavacli` container to `CONTAINER_REGISTRY`.


-- 
Siemens AG, Foundational Technologies
Linux Expert Center
