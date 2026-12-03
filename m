Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281949;
	b=tLXwddcsCe7Abr4xY5/D3yC+3EReB8t41nTT+nLnzXF8ofso0RJSkYm2mBnyfM7o2sbl
	 TzQ2gBsG35q2o7wyCLdd//Ixiye7TfuEeD9L532wbGX//aMmyUtSwBwS30mnlX6zLxRkv
	 WCArv/7TfLY0DXtpVsd9fBmgrB+qT9TqF/TOmeJ9otA0rVQ6k+B9unXwMQ6vVBT1f5+F6
	 xf4ZvByv8IH0d/aZtOuGPcBL/Iv5cpDXgLc4iVfGTj2Wfjd9mq15QjIT95H6xGKFwLCaO
	 dl89DWNrIzAqSsAEpu/JwFd1k3dRBFztcfwNt60UxXUTDj11LoBPhVXFuwk+ZOkf1Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281949;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:From:Content-Language:Autocrypt:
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
	bh=4IE4MMvg1WP0Twm4oeXW0c5zqjXMWDUe5OrlsNkzT5U=;
	b=hdmcGgQ57U/cExJuXbBhQANyHN+eiYQd3EoM1ZTh7LofuM9rVRbMvUTwx5B2sPe8dn1I
	 vOof/KkVgKngpEMCiLEm4r3QSF4YAYGikXDHsDhLeNi+MPuBLGdxiCoy13ebaJi5rzyqK
	 Cby7Ffw7wMU5G6AVE2HEjwUAxvs1cFLqp/gKOvxkzYirjlNoeTDjF5aDQiWdcukw18nNg
	 bbFdLk6EQkdz8bc4OgAGm+wuSejZDqN85wy9iMrXT1+Y3IVfspuFN73yCZ9/S310yq//C
	 ZwVCu8dBHZjl79CGNvDm/9MzSNTN48rTgVEuLv9CThbhMLMM02LOsRCHdY00pCCy8Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=EZIRTkEj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.61
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010061.outbound.protection.outlook.com [52.101.69.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A48A606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 07:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A48A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=EZIRTkEj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cI450a2ZJFfwuleWpp3KmsGBlgbQmd3bVS86vP9eRfRbiBkI3bt/WChhv90NnJVz2P9NepDz1X6wrzlckrCBT4hB3nioBM62DXtZIitpO9IVn+vqmqfhg4MdK0cXEOpyeMI/U6KzrKeW6/zZNVoSZUJDNzn9lGlbz4IHhTJLk2jWc56fWqWGbbDdH9EW5iRTxAmT1gSbUgcnZBz9VM+xon1/Bdnd7okOfbwLEMcOZ9TY+hIjUlzlyuBCAMioLj+lnd06uuSLXnVoLN25ltMC65/JldcOdPgsMZR2WMnlAF1DvCXo3YbNm9P1Lp6yQW3uQZsxSi0Uy+freyyqBYf0SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4IE4MMvg1WP0Twm4oeXW0c5zqjXMWDUe5OrlsNkzT5U=;
 b=F+BZVk7Kvk9fT4INS6RnAblyPXUNovIZaEOzjlfvwpD7ZmypWygw9W5VM2T5jzfi0ICWMKZGCYZqXVuNLAq/+2reTKpwwlc/gKCQWo6GhlDIMNPkQ+KZwA6CO48FbSXHoDSXzSnRMGnYqfM9FvhDAKWCfRRFP7ybjzxz4Fb3B04kV39bANjdWBn61A1/tofKPmwZuGViIvC5Dz3DxC71rPVmWOhZNEq4uCjqMqcTOspdh4R8IbPbrwQ4rK+74v49LVPCN4Z7/RnIpxBmHgJ1Zxf6+qbNkZ3Zonc+BfBOtMipta3IipyxQNS3FCrE3iF/+lmYnUBdts5Ib6doySNGuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4IE4MMvg1WP0Twm4oeXW0c5zqjXMWDUe5OrlsNkzT5U=;
 b=EZIRTkEjCig9t/40k1RMu6zbnmGJwZNIeq0JJgzImrLIk/GyTdQZu3i8oKL0WLnQ7t+W8LpHuoxT/y2Nf8+kqkg1AOYc8N4qTlKVX6rBEdYzi3p3otjwfx9f5Cuu+8pFM7/ZyoCJJdNkVYnne1vUBRDZifWORpf00tfYKbk8lYXLSg7gmU684xvfzt9hnVqMdo1BcFIshDNDJfcMzFgFToOUlB8NVv8WCBz2y+1HbABBkY9YKEjhc8SjvaDz8YkZLts3MhpuW2i9XTCCRtACC4Q8b6L73xL2PC8XlaEF1CBLbQDbKqRms22SmwGnM7kerclyefMhbzBLdRZCmC43Ng==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AM6PR10MB9208.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6d1::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:12:25 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 07:12:25 +0000
Message-ID: <400789d5-bb1c-42d3-a152-78e63a30c520@siemens.com>
Date: Thu, 3 Dec 2026 08:12:24 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC 2/3] scripts: add run-local-lava-tests.sh
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
 <20261202123559.582019-3-quirin.gylstorff@siemens.com>
 <85d8d642-219b-4bbd-a5e5-9a96f916d224@siemens.com>
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Content-Language: en-US
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <85d8d642-219b-4bbd-a5e5-9a96f916d224@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0298.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e7::7) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AM6PR10MB9208:EE_
X-MS-Office365-Filtering-Correlation-Id: 1031dad1-5b66-41e4-04fe-08df510cc858
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|4143699003|22082099003|18002099003|3023799007|55112099003|261026135527099003|11063799006|5023799004|10067099003|56012099006|261022113327099003|261026121527099003|261026130827099003|261028144727099003|261022115727099003|261021133027099003|261021123027099003|261022105027099003|261021130227099003|261021135927099003|261021121427099003|261102123227099003|261022075727099003|261102130727099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	9LD3W4ul/MMBOs+v+Ap4zHspfM/Ok+CtAI9BTvn4jw14Ef+FPqZV7gq00ZAqPTdGc82jJP2mDRwYmCYwit3AstfQYh/iAPgSNo1smwO0oPp0gTQJI1XYA91v+oOsrIYwzgMM4kzmSpo0CFrzZNNRn434IPFByz0/0VcPrfcxXCbwUgzsCr7VpoP/a1nJC9Pje39P9nNN/QKh1WLwj0I9cqq4LLLrOhuGVML3/m9pe/e1/yaT1y9Nmq/Gau743bhBgVbzYpMfM8kq7Vs9W6tMqxs15J3j3iGbF05ayIP4SKYoBkSjYw7lxJjOUSAfAG2sDagUWhslcqU+xsTuuIqaG3uzZiK49MCumJIvraW65IPXjcrbeutJeEekyT7Gl0jFoNik6Lv0WOtfE9qtbbE1wgJ6RwwS5Yi0ej4wKMpQyxfh8qiXav9mqjVh1MukK5K8P+yMJ6FKQNVmoFy882iTyKgXNbT8vGPml05pMNw03ee8cXh1YaNzcwoheV/1IzXkpcr8wb+0NhYttmbK4QZ1zUHa2NyG6AvxVfpxyZpXF4W+HW1sjQ1iRMNygjoWt7ZumtDgtOxYK2y3Q5hhg/hbRftHh9azdvlrSnQgmSXiBFs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(4143699003)(22082099003)(18002099003)(3023799007)(55112099003)(261026135527099003)(11063799006)(5023799004)(10067099003)(56012099006)(261022113327099003)(261026121527099003)(261026130827099003)(261028144727099003)(261022115727099003)(261021133027099003)(261021123027099003)(261022105027099003)(261021130227099003)(261021135927099003)(261021121427099003)(261102123227099003)(261022075727099003)(261102130727099003)(261026140227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UEd2WHBLMGJQVnNuamI1S0x0M3RxUWFZQlQzc09VaVJHNmZaczFSK0huRjVs?=
 =?utf-8?B?VFo5V3BQRDNPTEJ0alI4L3ArOVR6cUREdFo5YWU2b3E2M2paVzZKYjhJMzFS?=
 =?utf-8?B?YlFrMG5tWE8rSVpJRFVSYndXN0lFZWNRYXBVMlgyczY5bHBBTEk5SlhqZExU?=
 =?utf-8?B?WU45b1hCalcxSGVWdjBPWlAxQkNUcHU1MzhVQjg5YXVoaVEvV2hxYXZHTmdR?=
 =?utf-8?B?ZEp5Y1RROEYvRTVqT2tGOVFjOS9ISFd2QjlLODdETFViSDZhNkJwQmVnTG1T?=
 =?utf-8?B?RHBqMSs0SFJFSWhGaUpmM3pJUi9sMW0xOWRyZzN6MEtnYnpLR1FzdzF6SHR2?=
 =?utf-8?B?bWl4cHFEczZYbzFHeDduQStyUjltS00vLy9oTTEvK1cxZ1Q3YlRQaDdzS1RD?=
 =?utf-8?B?SWVXcUc2Vi9LSlVrK0pOc3RpUUF2Qm13NFg2Q2hEaTJxdzgycmtPeXJLS0la?=
 =?utf-8?B?SklsbCtZNit1dndodW5nNU9pSDYydmVEZllHdUUrUmVUbVF2QmJESllVbVlE?=
 =?utf-8?B?eWNyL0M2VnNVOWpHVmRGVk5COVZRaDhYWWJsNkpyc0VqSnVDc2NQSlRNaVI2?=
 =?utf-8?B?cmpkNTM0ZkV3c0cvWERHY0pJNE1wUGowSElJZWY1WGNiQlRnYitRUmszRmla?=
 =?utf-8?B?NEVKSGlHWlpCVmhsakZnYjZZR0lic1dSOUlyRldUS0VMTGVoZ1ZjcnFpUGhV?=
 =?utf-8?B?OGRJUUxveU9lKzBUa2VxTHJTcmZjN1FmdEJjSkZaZEpiR2s5U3g5WVp4V3pE?=
 =?utf-8?B?WnJNRjJVMW1ENktoZHVuRTM3LzB5ZkYzSWQxdEZaK0djNGdDUnkyNm0rL1Zv?=
 =?utf-8?B?SkhVckYycEIybzFnSTEybTJsblQvOGNybTQraGh5dE1oTGVNSHh2Z3FETy9p?=
 =?utf-8?B?UFpHdE8zQ3R6cFBmLzUrcnJYUGdveEloQmR3NTBtcmJ2ZTdOQzN6NmFXdmcv?=
 =?utf-8?B?STJ0OUZ4cjR4d0IzUVd1aWd5UmhxMGZPWkx0WmJwaEhrZkZtSGdNMFdJWWtX?=
 =?utf-8?B?OU8xUlVxa3ZHQ3U2ZWNhWXlYT0lZNjRXSEsrZWcxM3hyRU5hNnFEN1gvLzJC?=
 =?utf-8?B?cEpJMk9jMC9QOVNMQ2dESWJ5YSt2YU9NTXdteS9vTWlPVHM0L1FxeW9uTkhs?=
 =?utf-8?B?VS9GVFAvdjBhekFNb3N2b0FnZkxMVlVXdGc0TFoxUXA2Q3dxSnl5RFpiTG9k?=
 =?utf-8?B?TXdNTk1pVzlGdGlXR0xDalo1Nk94eHg1TW1UNmIxZmVhMnRkeFgzZFBtcjBm?=
 =?utf-8?B?Z1J3eTFRZTduNmxESk5qc25FdlpFbGJmc0wzcjg3MXA2RXk3Y0N1OFZjTmV0?=
 =?utf-8?B?OFltUDl4TnpoOU9sTnVpZ0diVEEySEV4SGhFaVI0YU5YZTg3Y1RuQVdNR1Yv?=
 =?utf-8?B?b1FTeTR3NkdWZS9hNjl0bjZRRUZRK0xCcHVZdTVUUllDRjRzdkZ4ZEN1STVy?=
 =?utf-8?B?SVcyVnVXc29BV3RWZ2RrZk9xQkYyVlVVY2lVZVlaait3QTlpZllGc0NTWUFO?=
 =?utf-8?B?NWkrV2NzR3RCcmZERlpmNmdadGg4OEdSdWVoeThGTlMySyt0M0RZTDJvbEE2?=
 =?utf-8?B?Q1M1ejExZzFieHFDbmFnUmdrekJFSDlkV0d4M0pjMmViV0tRTG5BSnRHUWhB?=
 =?utf-8?B?dUhQbWMyY050WGtCbjZlcWVmVDEvRzkzZlYreUJPZ1VtY0hEeVFxTVNRdmFP?=
 =?utf-8?B?aCtYTmMwaGxVTlZKcXNhQVJ4NVg0OHdOVExaK29FTmVteG9QalBzZk1DYWZI?=
 =?utf-8?B?NXpscDNsM0xlNDJUR0hUZ1ZCYmxxcGRLUTVYSmpPblBScUsxdjZLWGRWVWVG?=
 =?utf-8?B?UHltN1cwU0lhTVdWSmZBbHgxN0FtNnBDNzZxbDg1T2tBTmtub05BVnk3Z1di?=
 =?utf-8?B?WjZ0dmE0ZTNDWXNPbW50MXNqYVJnZFBBMkQwMklKWVB5eDFuL0RwWXh3OXRL?=
 =?utf-8?B?QmRxL3BZa3FLY2xaTHRlUlJSTndsWVJ2U3NYbDdBWldrN25JQnNlM2F6OW11?=
 =?utf-8?B?THJIY0lqOVMvTk5JejRMak1MOCtZdUxUVVFZZTBvU044Z2pJRnFlSU9NZXpL?=
 =?utf-8?B?TllBU3hpZnVKTXVaU0lvSDk2OW1TamRsZTBDYmp5bDlNSEw1RjdPUVAxSHZK?=
 =?utf-8?B?SDNYSUZ4cDZ2WTVHaVVCcWRxQjlLRkpTQm9vcmNlb2QvcExPWE1iUndiSGVv?=
 =?utf-8?B?dk5LblpydDNnaG1tU2o4MC9ZYUFaM0xldFpGRDV2dHV2eW9yRkZRLzNMOFp6?=
 =?utf-8?B?Y29TdmJXTGZtRWVrZXNWaFR3NzlybDNlajdyT3F5NjVNQ01WR2VwWmJVZmI0?=
 =?utf-8?B?Y3pONGo2NURQcnJraFVUdW9xNndUOG1ueGVNMFNqZXNNZ1FnRzFLNmhMK3dm?=
 =?utf-8?Q?Lq7+22GJE4qfP29Y=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1031dad1-5b66-41e4-04fe-08df510cc858
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:12:25.3789
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bk/xHOVhRa+6r/mbMyZ0qiqJrzKLEh8k98LA/Fe2Fq3U6Osuz5zEZm17s0SuZNclexmD4G9MpjNqFIX7+klnShFrWpnAkiRke3jWA8Sr1EE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PR10MB9208



On 12/3/26 7:39 AM, Jan Kiszka wrote:
> On 02.12.26 13:35, Quirin Gylstorff wrote:
>> Run a job definition from tests/jobs with lava-ci-run instead of
>> submitting it to a LAVA server. The environment is the same as for
>> run-lava-tests.sh. The job file is rendered with envsubst for the
>> variables of the template only. Setting DEPLOY_URL_OVERRIDE tests the
>> artifacts of an earlier pipeline.
>>
> 
> Does this work with non-QEMU jobs as well, e.g. if I would spawn it on
> an RPi for our RPi artifacts? Just to ensure that we get the script
> naming right...

You cannot let it run on the RPi but in theory you could create a local 
setup with lava-worker installed on your machine and connect the RPi to 
your machine. Then  run some tests without connecting to the 
lava-server. the intention of lava-run which we use here is to test the 
lava-worker setup.

Quirin

> 
> Jan
> 
>> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
>> ---
>>   scripts/run-local-lava-tests.sh | 55 +++++++++++++++++++++++++++++++++
>>   1 file changed, 55 insertions(+)
>>   create mode 100755 scripts/run-local-lava-tests.sh
>>
>> diff --git a/scripts/run-local-lava-tests.sh b/scripts/run-local-lava-tests.sh
>> new file mode 100755
>> index 0000000..5396c9d
>> --- /dev/null
>> +++ b/scripts/run-local-lava-tests.sh
>> @@ -0,0 +1,55 @@
>> +#!/bin/sh
>> +#
>> +# Xenomai Real-Time System
>> +#
>> +# Copyright (c) Siemens AG, 2026
>> +#
>> +# Authors:
>> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
>> +#
>> +# SPDX-License-Identifier: MIT
>> +#
>> +# Run a LAVA qemu job definition from tests/jobs on this machine with
>> +# lava-run (see ci/lava-ci) instead of submitting it to a LAVA server.
>> +#
>> +set -e
>> +TARGET=$1
>> +if [ -z "${TARGET}" ]; then
>> +    echo "no target was given"
>> +    exit 1
>> +fi
>> +
>> +test_definition="tests/jobs/xenomai-${TARGET}.yml"
>> +if [ ! -f "${test_definition}" ]; then
>> +    echo "no test definition '${test_definition}' for target '${TARGET}'"
>> +    exit 1
>> +fi
>> +
>> +# S3 artifacts, same location as used by run-lava-tests.sh
>> +artifact_url="${LAVA_ARTIFACTS_URL:-https://d1a54g2tyy2hl.cloudfront.net/artifacts}"
>> +# DEPLOY_URL_OVERRIDE allows to test artifacts of an earlier pipeline
>> +if [ -z "${DEPLOY_URL_OVERRIDE}" ]; then
>> +    : "${CI_PIPELINE_ID:?CI_PIPELINE_ID or DEPLOY_URL_OVERRIDE is required}"
>> +    : "${BUILD_IDENTIFIER:?BUILD_IDENTIFIER is required}"
>> +fi
>> +DEPLOY_URL="${DEPLOY_URL_OVERRIDE:-${artifact_url}/${CI_PIPELINE_ID}/${BUILD_IDENTIFIER}}"
>> +export DEPLOY_URL
>> +
>> +: "${TEST_RUNTIME_SECONDS:?TEST_RUNTIME_SECONDS is required}"
>> +: "${ADDITIONAL_TEST_TIMEOUT_MINUTES:?ADDITIONAL_TEST_TIMEOUT_MINUTES is required}"
>> +TEST_TIMEOUT_MINUTES=$((TEST_RUNTIME_SECONDS / 60 + ADDITIONAL_TEST_TIMEOUT_MINUTES))
>> +export TEST_TIMEOUT_MINUTES
>> +export ISAR_IMAGE ISAR_DISTRIBUTION TARGET TEST_COMMAND
>> +
>> +echo "Deploy artifacts from '${DEPLOY_URL}'"
>> +
>> +tmp_dir=$(mktemp -d)
>> +trap 'rm -rf "${tmp_dir}"' EXIT
>> +job="${tmp_dir}/job_${TARGET}.yml"
>> +# only substitute the variables of the template, the job contains shell code
>> +envsubst '${DEPLOY_URL} ${TEST_TIMEOUT_MINUTES} ${ISAR_IMAGE} ${ISAR_DISTRIBUTION} ${TARGET} ${TEST_COMMAND}' \
>> +    < "${test_definition}" > "${job}"
>> +
>> +out_dir="${CI_PROJECT_DIR:-$PWD}"
>> +LAVA_OUT="${out_dir}/lava-out" JUNIT_REPORT="${out_dir}/report.xml" \
>> +    lava-ci-run "${job}"
> 
> 

