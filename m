Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795946972;
	b=HODtlJ+c1y4pUJ7Nko0L1U/FdSwSXDKwB7eQi3Sp37XxQAdgDYGPD28peOtdaI/MSzWX
	 tQ5u0stCMuUrO0b7JCLQG7R8TdnE5iOTYaWbC+l+HZIqmJ5TbSCfMIuYD6oDQHSjIQYkE
	 yx2yCNk2ofNRwTr4eGr5eMcwf1r973T3lPOx3oJfFOuJFCoxG6yPftDO2+HbsTAB9bhv+
	 JXO8+g/7owUoA0XKiWV8M/+yIM05Sj6ob7g0X1ChmiNaVBmjMYjyY8G2QjoBiz6to2jAv
	 IU6o9jhCclvs1KmP18JLL0kYYFHgkNGhCD/If2bNy1yjq62JRoyMHWcofgwit5O4eOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946972;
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
	bh=r/bm+4Lic9M8em7vO4mVExV6l6uo9vhwqFupbRTZYBQ=;
	b=oV2nnRj69JViCMqW4qQeOpScaO5w07lLO87zdsmabyQgDPihQsS7G+PHn6sJuOujw2p6
	 +sQux95gb9Cr+dcA3z96g1ANr9Crx+WaSiQw0jOmt9U0ImpbJibpucCUDIU4jYehyFpic
	 RemuIGVeBbUb5yiLYVu/W/0I/EBWQv5MhnrbC/XQssko10DPQwBXLh7fwyeCAbsJ9hgSM
	 84PTfmdfuMB7TLz6pUIq5M2m+mbipazoyqpI42fC2dQ43MJnWg/OdUx14aehNdtJjR7gJ
	 FODS1qdlC79pDZUFubv1gG7saDPBB9tJiyqhBu+k8QTc//7oFvmMb039EhCBqSAQnpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ByWh6gNE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.37
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013037.outbound.protection.outlook.com [40.107.162.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A21D606A31C
	for <xenomai@lists.linux.dev>; Sun, 29 Nov 2026 10:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A21D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ByWh6gNE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WbCwrjfY8Ro9GiVr13DzjX/Eh6bIG2VYH6XoPkTwKZxzf0PjMyuyvL7YNxnauC0p0xuVkuQcQ2J4IUpB39g+M8dWyMmKdsJczYUyhPd4p3aIhkzzmoAy8IE4YMajFE+/lY6gJfL+l4E0uly+pc+7nZkm0ZO5gHl1G5ezJgw3f2GiX843YWIulxhrwY2eRKMiZTBqp/TmBD8uJLh7w5vC8Nj+aWBEa5x3plD83U8ciT2GClgHcAIqD5LkoEhSb9zSjq+b87H35kjxbVKHyTZeFX2NiMceQwzMJdzqQGbuTxmCFDj+o1Y5PjLGzgsDWc6yfMbUa9iiqPmhMML7YFgp6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r/bm+4Lic9M8em7vO4mVExV6l6uo9vhwqFupbRTZYBQ=;
 b=XczqEUshXtY/GHP71ZU7TZ98bQCPs8cce0QNZV3dgzOmw9PbhZVPElZqBjKKJESEVNxfGa2ZIQJLymRP5LmpLMn2di+QlUGCZlte7bE8ariEURHg8BdG4XJAH0QWkaD1pLacC75NvWc3EL3uFmwvufaT90jpnDg08JiQDESgF2iln3zy21wNWFyyI5dPrHEYvcnu4IjPcEU6zZW5gu2A2M6Q1Z7j/PH6tWLBrR6YMpHSwTR2SvC8lHrk4s2Xg7Uxme14ddpKJtGPyv/w9I5vwukVT62nniOHhDTPk71pnbpiurjTyCgdIqh2iV7iUlp9FRyt9lVOEHflnbY3iYSm0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r/bm+4Lic9M8em7vO4mVExV6l6uo9vhwqFupbRTZYBQ=;
 b=ByWh6gNEYmRuZtdAKHnTgHE9P8K8zEOnYrHhs4uhWMC46UCVMKBfxlr/e3O1vBOr7pG8wL4/YEhTMosTP5XIotLDwMjnA0I80NOSKWadwtjTnXNJQTFfLyzdBJ378MhQXDS1FYULL/W9dn4gbtwm3HMdEz0BgewBWYNnjeMZ1tUt3cPC6WDFhV19HZ1rw+KksnYkJMYc+tsZUegXmrz+ZtOFODAwaOzNN1thc2CcnDaz9nI4Tp6UhzUMNvuUNkillIfIwarAVKR6GYSo0zA/mbCmlzK3MZr+uWgeIxYWMeL92Us0VMK+IdmMyMpwQ9K9cGn13zDLjzw3KSSUBMpljw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GV2PR10MB9770.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:353::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Sun, 29 Nov
 2026 10:09:27 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0662.001; Sun, 29 Nov 2026
 10:09:27 +0000
Message-ID: <69ac153f-1f0e-468e-a0ca-03eb0f27ca83@siemens.com>
Date: Sun, 29 Nov 2026 11:09:26 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cobalt/posix: Remove duplicate clock_getres trace events
To: Guangfeng Wang <guang_feng_wang@163.com>
Cc: xenomai@lists.linux.dev
References: <20261128144319.2612-1-guang_feng_wang@163.com>
Content-Language: en-US
From: Jan Kiszka <jan.kiszka@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261128144319.2612-1-guang_feng_wang@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0129.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:94::17) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GV2PR10MB9770:EE_
X-MS-Office365-Filtering-Correlation-Id: e2b6931b-8624-433f-727b-08df4e00da18
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|55112099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	FlZvVtH03Z344NtLEG+vSn9UCAjsvZvkgRb+ypdXIFOUTBbZ4S5eaLUwtF516mt1TcDoe7GAYnB6zRqyaQRSfqJzHgKPf+2z5aNSvjqLN8Yu8pryITO7/CSCH5Y6lB29CPZlGorfhXTaHczcZaPzK7Do/FtOEWsKRFjpL92lpP6D5SqbYU6EeSKWGRcuJ8qV0PYsL2kbArOlltpnxQJ3Y3aKTC5A7AQ4aMPNABEEN1y6IdRLCYdJTipAM2QN9hxMhxOuQ3dxTS4HJrMVVkhn0JrrcSm8ceHbM29rvP/xOL1tXTPSxmx8RvBQB6iSxbmkWvM5s2zoHaED0WocQrzyBxaqHXaj20QWqXxHBeRO2ys0frsd44bZMEzQUO3NqP8scsUomdBGF5q5NNUwT+Mr/NpdpAZ5pvBq86q/1oCzRtb3StWU4SHgmX977+6figKnF/tw8lNFOLOW6Zkh1yk+j1ciOpcULMQuzcYYlzUyeZu7hEhyQbzoz+fi5EbDX2PNbxRENq4w9LjL0EcMBQ5r2aFas/oKp3yDd8nU+Lf+9KXxNKxgy1bLrvFIGHDaid3F4XRGBtxaZoBkg9vCdQj7RxY7AelU0cPK/5g7ONsE6B3asRAMSgel/lotg4f6RsqwoXX3/4V6wb0y3sOekF68n/VmiGxbx9ymg7EB/QBVsv0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(55112099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YldoMVpWN0Y1b09udGl3VW1uaE41a1pMMzRHSk1jY0dMdmhrZUVNRzhsMDB1?=
 =?utf-8?B?VEFWc0xrakZkendLSzJ3Z3RyeG1QTmNMbnJwY2NlZ3I0N0JvRkhBcEdmVGZN?=
 =?utf-8?B?elBLdFdhZ3pDa3N6VlJ5N1JCa3YrMlcwSkh6RmlGd3FRWU44eVNZQlY0Ri93?=
 =?utf-8?B?ZEYxY3pRZ29pTXRuQzJCU2pYSWFHbVBiQ0VhM0RQT0FPODVxMUVTMXpoVW9R?=
 =?utf-8?B?bEVFUVhOWXRUN3lES05wR0JESGNtYmh0LzBCN0lESkQ1QW1ndWJCcjZscFVO?=
 =?utf-8?B?cjgvRURRekdkNDFxVTlnbG03aE01c1RjZlVoZWxDRU1IOVkrQ09GeFR5cEhQ?=
 =?utf-8?B?c2FTT2tyMzBoK3hEODZlajM2ZTQ0YkVFdHVBZG5hN3pBQURnNUM5Q09iMkg0?=
 =?utf-8?B?OEprbm1sbTJ4NUFLNGQwWGlsQlg5T0k1ZmptcGkrSmpNZVloQXhZRTZreDNn?=
 =?utf-8?B?dCt3SkoxQXJtYXFWY0NzUTNzTTJNZC9IWnFWR3YxUjg0clVaemthd0pVMXV0?=
 =?utf-8?B?c0VoMU1oSzEvc0ZBcHZQdWZVWWRWM0NLTm40MFNDMXNONG9NR1JKNWRHcWl1?=
 =?utf-8?B?QkZTRkpIZEg4OGROeWRtTWRXQW9KdFMwY3lhMHR2cjFCNFJlSDFLaE9xWE43?=
 =?utf-8?B?d3VYOWg4QmMydDlCWit6WGZFdmpac2pPWG1uUjQ2aGVCQ0RrRnUxbGpacS9r?=
 =?utf-8?B?ZHdSL2U0Z05LUVNmdG10M1JBeU5tQ05DaEhLa01XMDZuTVFmZkhsdEhxeGw0?=
 =?utf-8?B?Syt4Mk0xNzhkT3FNZzExa0Q3UWdWeFZBTFl4MGFIQTJPTEh3U013bVRMWHlS?=
 =?utf-8?B?dVZ3YWloalRtVXQrSXBsNFlnaG9hNUw4TmVqb1BMRWNZaFVnRzZrWUVkaERn?=
 =?utf-8?B?SENUdEs1QjR1Wi9PSEc3UWZZVUpncjZsZ3VYRW5RRkRndVFPcVA1anhXd1k1?=
 =?utf-8?B?L1BvOWJWSUFHTlAzMGNiYmgzRzRGY3JVQUIralNxTWpEd2VNQ2xoRm95SjBU?=
 =?utf-8?B?YWlqeFozejFaeE5HM2RLVVdxWVczTU03ejdneFhkWHFJNGNnczBxK25rNU50?=
 =?utf-8?B?WDREYzdBUjQzdzRiWVRQSVdOSDd5Mm5SQVFIemhSS1RWQTdPYlUvU20waEZr?=
 =?utf-8?B?N0VQcnA1MTQ1eUhhRUt1Q2VDVHRBK0g4eGFXNHZ5UitLN3U4SlRBNG5QVFFK?=
 =?utf-8?B?czhGRXlIM2N6MDUwSHpLTVFEVlVpQWxENXk3QlZwbGRkZTRWTXdENUh1QVIw?=
 =?utf-8?B?RzdHUlpxOFpSZUtya0t4RXNvdmlBbzhadkx6cHAwUVZDbEJqZVVINnRnS0Mv?=
 =?utf-8?B?ZG5LUDhzVDR2RWZOSmxnMXE1WVM2TUpMWExueEw5bzJJWVhCMEZpdmEvemZN?=
 =?utf-8?B?UWh2VWxWWXJjNFZqNHNhbmZEVGlJUmpmYzVSN09IM1ZidklVdUtLa0NyUjZh?=
 =?utf-8?B?UjRESWt6NHZqbm1EVEdKcExqWWp2aHpBS1UrVUt4Qkt3SkdIUGlINExaRlhm?=
 =?utf-8?B?V2MyNlluOUFic1lMUG05SlNmbzh6UGhDcHEranFrcXlaR2NRdFQ1eHJFSWxm?=
 =?utf-8?B?L3hKMWovc1Y2NnF4cVRGUXVGK3R2a2liWVNNZk9lSnJNNE4veEVDTUUyWWYy?=
 =?utf-8?B?UDE0dlZFL0VmL2RpbERkQkU2WHRPb2Y3RWJ6MHoyVTlldmc2b2NLbG1RdDhG?=
 =?utf-8?B?T09sK1hkMzhNai8ycDRlTHA4MXcvOVhHa2hXb2F2WVNqRkVBYW9rWDRDWlMx?=
 =?utf-8?B?bDFUaTd5cTdya2hyd0VFdUxWZE1Ldm42K1VYNjRQNEpjMXhCWFp1ZE1hVElB?=
 =?utf-8?B?Y1FnekE5ME1OenhtTFNqL2QwYzBaZHRvUGpVUzNTRmUxaXlRQXZPTVNEOEtM?=
 =?utf-8?B?b2p3UGk3NDlOK2dEM0cvQndwOGZDZHlnWEpNZTdzT0kwZTkwbmJEVzBaT3VY?=
 =?utf-8?B?Y1M1NnRZdWNnKzRoRVAwdW5qTGZGdkFMS1pMU3Q3dDB2dXluQXZVSUNwSktV?=
 =?utf-8?B?ZEdKSDJLQXBmdlRwWjZkZjV6aTZ2a2xIemRsVGRJdk1lU29haDRZYkdRRXEy?=
 =?utf-8?B?V3l4RXV6RXA3R3NqR3puSTIyTkVxZHBoNnBZa095ODhyOG5HT01vWVBvc1dz?=
 =?utf-8?B?R3FWMEJTUlJTYm1zcE1BaWRlYmxXYWhIc3c1d2c0RHZaWTNaTjRLZ3ZURHRX?=
 =?utf-8?B?bFdmN0JiZTI5NlhmUGhXOWEyemRjb3R6VzRBYnUvdGgvTUZGWkJhS3piN2RY?=
 =?utf-8?B?ZXNzZHViV1NBOUxyclJ4dEJPZCszZ2x6cXRIczlINU1qYjVkL3BtK2x4SjFH?=
 =?utf-8?B?UnQyUkFWNGxVR20vWXBpMHJEUDQxbG9OQ3BPUHhmTkdGcXUyeERodz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2b6931b-8624-433f-727b-08df4e00da18
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 10:09:27.7071
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VErAw4Ipbd8GanpNoIjvuzIE6E3H1MHExic/luD2jBjh2O/sPmZwVREkj5KzM4ljwOcrgWNMuRGqY4DTsja+1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB9770

On 28.11.26 15:43, Guangfeng Wang wrote:
> Both clock_getres and clock_getres64 emit a cobalt_clock_getres
> trace event in their syscall handlers, although
> __cobalt_clock_getres() already emits the same event.
> 
> Testing on native x86_64 with Linux 6.12.90-cip24 showed
> that ten successful clock_getres64 calls generated twenty
> events before the fix and ten afterwards.
> 
> Additional tests covering both syscall interfaces, three
> clock IDs, NULL pointers, inaccessible user addresses and
> invalid clock IDs passed before and after the fix. The
> number of clock resolution events decreased from eighteen
> to ten, with unchanged return values and clock resolutions.
> 
> Fixes: 8325e4c3076f ("cobalt/posix/clock: prepare for 32bit syscall emulation")
> 
> Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
> ---
>  kernel/cobalt/posix/clock.c | 4 ----
>  1 file changed, 4 deletions(-)
> 
> diff --git a/kernel/cobalt/posix/clock.c b/kernel/cobalt/posix/clock.c
> index e6c187ca4..696705bd0 100644
> --- a/kernel/cobalt/posix/clock.c
> +++ b/kernel/cobalt/posix/clock.c
> @@ -88,8 +88,6 @@ COBALT_SYSCALL(clock_getres, current,
>  	if (u_ts && cobalt_put_old_timespec(u_ts, &ts))
>  		return -EFAULT;
>  
> -	trace_cobalt_clock_getres(clock_id, &ts);
> -
>  	return 0;
>  }
>  
> @@ -106,8 +104,6 @@ COBALT_SYSCALL(clock_getres64, current,
>  	if (u_ts && cobalt_put_timespec64(&ts, u_ts))
>  		return -EFAULT;
>  
> -	trace_cobalt_clock_getres(clock_id, &ts);
> -
>  	return 0;
>  }
>  

That's another old one, indeed.

Thanks, applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
