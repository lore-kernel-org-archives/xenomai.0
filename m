Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796112610;
	b=mnMTyBdiNtCRLhCn05r2As9LZlQ6swVQMPqWGR9LdbNfRhMgmNOzWS/zZCmZC0srQwWG
	 13kJNr6tMX21xBJwgyaqK9ONV5sfLFZX6TQYfTvhCf71O9YOASPi46nHRXlErMbr4zNCe
	 OGKmBPx1p69OqbmpaDR6HPoYh1X/kpCXLnwfkL1PfpJ2uKDw07m7j/w7HvFl71pRlXJHr
	 6OGoUUGgB2hj5gZkdz2gq11tFT5QEDPmjWlwYR37bWLINz/dPJ3K2qZztegMs+nyP4g3f
	 qMdPAHTzMogpxv57m9wEqOJS6QtmkeSl8PrPeEqy3nvVYsPy5XWWj8FDR9G7wdwDtDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112610;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:To:Subject:Content-Language:Cc:Autocrypt:Content-Type:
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
	bh=QCjE4XKrvWBFSxqqxuuBWVjfeaAZtcYlx1VV1brnyU4=;
	b=mZ11Z/UgnEjPzaXEAuG9kI0E6MQf652xkBxDjdyRpftN870D3bLXA8sZUUZGhfl69qei
	 cZX0tQmKOHE/Zca9i8dlXKTlSTQBg5vtyNdaJ1z3g9HkKFhNQ6TIkKuiIzvxBLtO9D8gy
	 ARaq1GSwsOwTxInnwtBBEz81Q2G8ocueDEBQNC1vnPVtwFoSVQYQwgUrgyYzyVw6H8u3H
	 DxqlGBB2RCbdcMrJ/PgmD7XO8mvIbbhSd5RLiBGTd9bI/gWhUyuBacSA6JiBvEDbyNee1
	 EjXJZgdUCwmbP/49mM7NPgahx40zvoSqg2bFCqNk2poxoYYzBEp+ooyro6sDcIfXyVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=leEuCV7A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.32
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010032.outbound.protection.outlook.com [52.101.84.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E770B606A320
	for <xenomai@lists.linux.dev>; Tue,  1 Dec 2026 08:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E770B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=leEuCV7A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=brAtC+Cwa50N9DzcgMIVk1wEzDi30QCfaOr/5U+HuamIPLXQ0is4iX8x3B0Bn5NEbQjIKPGTh8i3g0o+m6bF/eqjnR2/C4l0R1hbs7t7LUuK0S7n61AJ8sBNjhqcfmdXm3iaezYKmzo3yp9+sd2/6EUw1t6ijQq4EPOYRRoVTtNABs60bKl5kv5NXWfsuL5NFlEKTeFSUjGxGr9XRtDghfgINtssJZCojBUJZ9KGW++iPBBvD40bAxLVOPdAtVQ641MlkC2cJ6h5l7OkgCqm2XVZ46E4GBPR887Xjn38Eo5OVYNJ6v7wbvln8Q6m0IJFZd5vQt1Eq9DEoZYLxRlXlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QCjE4XKrvWBFSxqqxuuBWVjfeaAZtcYlx1VV1brnyU4=;
 b=IBmVEwgZsyDIiy5HMdWFqd/o8o7jyJMGNEDYg9o9EtgRzl4uX4/+aWxufI4acFVEie/okqANYaaVN7HqO1BP0V3+cDW30nHOc5EQ46a2+4FqT03XDvGR61tZ/KjaEd+NePcPznw60et4scqIGlQobNk1e/8SjVOLt5bfxeiwa1nb7VHVwRgUk3GnsCBVphOmJOP/KMI5xpIQVDfFOwqqo8LcHMGWcd2/BBXIuJbeJl93hwT6KbH4MbpPOJQtx63KEe6ndb0h9nTnJYqbYEHkP2DXOYyrFB62ZStpUq4pHjIyw/SpaLS+Ss+vdXyeL8SG6CeBrdz2aAHJ7dsfNqB59Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QCjE4XKrvWBFSxqqxuuBWVjfeaAZtcYlx1VV1brnyU4=;
 b=leEuCV7ANZX+y1f93mNCehUTilyp2OJpc70aay4Jd1zEUNMfJYxUUHzvY+Xx0xxIPZ9sfT4D0UocEzU3eYPnsUpJrLtb5Lgq11fCX100j+vgZHasa1650V5qw1UqtEePghuUhsZQk/wbDTyOTJB1SWHa60q5Be8pwoGKB0bhkHTQ3S4clz0sd/dgWAel0lCxrD6YZdXH1ewfxmXCQESktAvHaDGnc7Lz01kwKJibJVAcrdtUi0SvKyS0vmOx6ZW/HMjO6aUjDWLgby3S5gETSICfw8V04ct65/u1yWquXp6qSPTpukkK+6UxXjLKkf0jFbBUa7/IlJzzIapv8rUolQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAXPR10MB5160.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:288::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Tue, 1 Dec 2026
 08:09:53 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 08:09:53 +0000
Message-ID: <a4d72697-2731-4ac7-94c2-7f8538218fbb@siemens.com>
Date: Tue, 1 Dec 2026 09:09:52 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Xenomai <xenomai@lists.linux.dev>
Subject: [PATCH v2] smokey: y2038: Fix up error codes
Content-Language: en-US
Cc: Guangfeng Wang <guang_feng_wang@163.com>,
 Florian Bezdeka <florian.bezdeka@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0116.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:bb::16) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAXPR10MB5160:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d252f82-110b-417e-3608-08df4f827a87
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|55112099003|56012099006|261028144727099003|10067099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261102123227099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	IxjF2h+mg7mmMNRnIBtmEEo7KJT2qLJ30yUK04G1TQQgyfeYeTAWOQZt86ssLY9Rv8vLvUsWvtqvjPPP4hqY4pMraaAo3CZ1OlNfJMCJoi82U9dC9xT8+ybPJvryaoLyGyFDPdY9qj/H4ycD2ZrrrPknSJ4Nm1+sK2M+/WPIwUEoxsAxAvJsGOQO8quAUlKZ7V/MtkLi2sOWgoiiEMSBhRgZVYYtiE72NCgHuFkIBJW0fCZYYfAcyQFPA6ZzHsjCem7SsqDN5ju3rv2N7blaxcStFXhJHVwCu9zOLjJyvPEJIOarSxUFZZIKHHvWsVhmq7n5QI9CotMsZcGk42EyHB6DrLRAI0aquvxFfNMJ968hryXg23HYnz3SXlli5jdbw68joYQLrmfGRvekkwaqy0v0rl9tezldX+VTPEzGw21vn5z1Y7zk9IuXh1ZMp3VTrQw9o6V/16tjTTw27MYsiL67z9M+F8j0RQuEK/6k3+IH2vr9jETn3eic8WN6glMYwcPldtzWQe8Q4c/adMJCPEoep3VAsk5sXhvPiJZ4eze3WjsY8rs5h2eIO28jEADywXBYpoiviWsyFKWOsCsf53Pq6qstO2HA6zA+1bzDxPTaDER9DZbJeEVBgrKUBjuddxS8M0RM1Q0swvgrhHWtfh3Y0aOoDzqLn7eS37TJbLg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(55112099003)(56012099006)(261028144727099003)(10067099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?LzlpVGpodWtCTU5BMVUrODcwVU9PVEEyMm90MUhrT1dnUWVOUHFDQWxRdWE0?=
 =?utf-8?B?cmdMeWtHZEE2aENCSktvSEc2TjBnOHlBVmVYaUFzcGY1R29HdVpmcTArZGNG?=
 =?utf-8?B?eFAya3dtdStQbE9MSGVuU0Z6eWxkZWtRaEpkdTByNUNhcWwzS21EYnR0UnJR?=
 =?utf-8?B?U0g0OEhUQ2NJTnkrL1QrM24yeWVsREJkUW1EYmhVc1M0UjBiMEh2akxIZVU4?=
 =?utf-8?B?L1BHSkVUUmpLOHZ0RGRHT2U3SE1tWnkyNTdJUWkwM1UveWxqUlVBMDN2T0xr?=
 =?utf-8?B?SGZhR2NiclgvTjNmQWFFcHJRSTlNb0p3Y0xVV0VvNjhtL1dQK3dhUm9FRVVF?=
 =?utf-8?B?Umcvd0NaSGg4dWQzOHZidHJYN0N3N1VSQnRHUXBkaklXcHh2WTN3S0pFSHJ6?=
 =?utf-8?B?MFlrMGhaMTRHaXBiK0s5L2VDV3U5NUZlcDJtQ2Naa2tveEcyOHdiQWlqNm1M?=
 =?utf-8?B?U3FNRTRENWhISW1hSkU0Rm11TUJUT2J1U0wyLytiVGlmbUtKQkFBb2NJd1Rk?=
 =?utf-8?B?c2VjOVZHT3NyeStBUTlGWXR6SWtkeEV4QkZLTnZkOENjUnQ5YjYxcXZVNDIw?=
 =?utf-8?B?Rjd3cTZEM3dON2RCblFzbnh5T3RLdHFjYUhvSkhpMkZuUnBJaHVzbWIyc1dz?=
 =?utf-8?B?bVBYSkZDaUJncDc0OU94ZGpoREFocXBhcWNRK21OZmRHemFpZ1ZjeDJEb2Jt?=
 =?utf-8?B?STg0R1hPcncyNVJkRTJKQkVFS1R4WHNPY1c4OVMvY3hGYUloUnZTYmhXS1VZ?=
 =?utf-8?B?UCtZNEhmalYrUW4wWXFIUFVFWk4xQ3NGd2pwWkg5NjJ2QUJjWTV4bXY3c05t?=
 =?utf-8?B?emtqQUNwZURoVGFXY041U2RuSG5TQU1TODVCWEpEN0lwOEFOTVFwMlRnbVdZ?=
 =?utf-8?B?cXU5eTczTGZFaVQ5dDFiUzhMeWFWVGVZTGFzVVcwdmtxMHJWaFlZeXNhMmI1?=
 =?utf-8?B?bEpLNE1XejE0aWNOYytSSVVTeFJVS25LYVVwR0U0WXlkdWZDUDJoWlNYQnIz?=
 =?utf-8?B?Zjg2ejc3cGtjRkZCc0hCMzEwOU9NcmlwRlQzTWUzSHh2eGE0N29xMlNoZEw3?=
 =?utf-8?B?SmQ5MHNubjl6Q1lHSDhSU3lBZUl1a3ZBNDVVdlBvaE82MjUvU09pcGkzQVVU?=
 =?utf-8?B?VkRmVDcrVEc3Vi80OXVGd0ZOYWo0TUR1RitOSlpYSWNQdVlFVWpnK1Z6UGli?=
 =?utf-8?B?UG80Rkw5eDA4ZTVwUE53ZWMyeko4U0JpNUtYYWllNFI5bm5MZ01FZU52aFVR?=
 =?utf-8?B?eTRlSy9SZU9SWmZnNlNzYTJuc0gwWHZZKytQQ1pyY2d2cTdsdjBzWVdZVWZN?=
 =?utf-8?B?TjBra29GUi80cGtnSFJIem8xV1N5RGJqU0NDbWZEVGt6U1p6RGVFcGd3ZzZm?=
 =?utf-8?B?alpyUHl5YnQrbkdDc0VYSGxYY2RaMk13U0ZtL1Y3S2JNb3lmcnpFSitDblQ3?=
 =?utf-8?B?T2Z0V0hiNTVwZkNWYVV2NkpKd3lod1ZjV2dVaUt5cHRQRFFoS0l4NUNQbXoz?=
 =?utf-8?B?aWJwQnJWZmpIQWlsRTRZNTZoVFVRQmVKMFNBKzhPQ3NDVklQRTcwT0dQNTEx?=
 =?utf-8?B?Z0hoTC9qVkNwNk50dW4yUW9xWUxvb0k0d3IxRE0zY09GRGFzK1lsZWtMVGs4?=
 =?utf-8?B?NkdTbGNTRWQ1dC9pU1NyZVFQaUNlZFk3bXV2a3hGWkovbmFyTFVqZ0trcFgv?=
 =?utf-8?B?UDdrOCtSSGVSRkJOb1Nad0hHTGRJTkxxWjhsNDVNenc3aFQveVZhY1YzMysx?=
 =?utf-8?B?eGxCTTY4RlFzYTExQVVPeTFrZENEUE9PMTB4aWE2ZG5TWFFLWHdKWThCbGx4?=
 =?utf-8?B?V3F0V2cxaVFiZTBqN0Nldlk0SHJkZWdiTWZ5eElyTUpDcGtmQzZTMVl4Z1JO?=
 =?utf-8?B?dmdEMnNhT2VtNG1SMmhmYWd2alhKb2hzR1lOOTFzUVp2Tm8vTTFCWStteGNT?=
 =?utf-8?B?dG5VU3NqZkRFdmRQdVFuWWFOdGRjdmhKd0hHQzFKaVZ5ZUFqcGVjRDJub0dQ?=
 =?utf-8?B?L1JYbW5yNzRLTVFnVnVFRXdycHFsUFA0Lzg3WjZmVWY0RmZ0YURYN0FRcWVn?=
 =?utf-8?B?SGU3eTlPUzVmQXBIMTRlWmRpWmhjcnowUThtMzVEWkJkMVFVMUtFRk10ajBV?=
 =?utf-8?B?bFhuMnlyd0Z3TlRuS1ZHSlNJakJrMmNQQkgvMk8vOFVXaGpKMVFDWk9LbTlk?=
 =?utf-8?B?VFNhaU1UVS9ERnF4d2NhdTNUYTZab1B0L2xOWGszbHU4Rkk4SmNUV3VNUEFU?=
 =?utf-8?B?dHNKZDRWeG9CdFRiUkE2WEJzOFBzN3VLNjE4bWVxbzR6VDNGOFJxWWt6aVQ4?=
 =?utf-8?B?S0trN0dmTTJXNTVqV3A2NW4wUG9BRTV1ZFB5MHZ0eUpPK3BXS1ROUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d252f82-110b-417e-3608-08df4f827a87
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:09:53.0605
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gxYjcUDLB0a+B2fb+EG5hOe+U1Ye8or5TG4w7l4anSMlPVk8A2vFf5+WhlftIVAxhMr6RH7qpj0q6AHKXzcNqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB5160

From: Jan Kiszka <jan.kiszka@siemens.com>

clock_gettime is returning the error in errno, and pthread_mutex_unlock
is using positive error codes. The caller expects -errno.

Fixes: 037495e487b5 ("y2038: testsuite/smokey/y2038: Adding test cases for mutex_timedlock64()")
Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---

Changes in v2:
 - fix typo in subject
 - add fixes

 testsuite/smokey/y2038/syscall-tests.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/testsuite/smokey/y2038/syscall-tests.c b/testsuite/smokey/y2038/syscall-tests.c
index 49903cb3ad..35887aaa42 100644
--- a/testsuite/smokey/y2038/syscall-tests.c
+++ b/testsuite/smokey/y2038/syscall-tests.c
@@ -429,7 +429,7 @@ static void *timedlock64_thread(void *arg)
 	int ret;
 
 	if (ctx->timedwait_timecheck) {
-		if (!__T(ret, clock_gettime(CLOCK_REALTIME, &ts_nat)))
+		if (!__Terrno(ret, clock_gettime(CLOCK_REALTIME, &ts_nat)))
 			return (void *)(long)ret;
 
 		t1.tv_sec = ts_nat.tv_sec;
@@ -443,7 +443,7 @@ static void *timedlock64_thread(void *arg)
 		return (void *)(long)ret;
 
 	if (ctx->timedwait_timecheck) {
-		if (!__T(ret, clock_gettime(CLOCK_REALTIME, &ts_nat)))
+		if (!__Terrno(ret, clock_gettime(CLOCK_REALTIME, &ts_nat)))
 			return (void *)(long)ret;
 
 		t2.tv_sec = ts_nat.tv_sec;
@@ -457,7 +457,7 @@ static void *timedlock64_thread(void *arg)
 				       t2.tv_nsec);
 	}
 
-	return (void *)(long)pthread_mutex_unlock(ctx->mutex);
+	return (void *)(long)-pthread_mutex_unlock(ctx->mutex);
 }
 
 static int test_sc_cobalt_mutex_timedlock64(void)
-- 
2.47.3
