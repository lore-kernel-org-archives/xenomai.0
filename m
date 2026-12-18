Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601671;
	b=LKGOTHOOp0OZ16WP3Y+HeywIrepZdPsy51V/AE1epMu3VKE+fO5WDP9HnJaBo2gerQZ0
	 2Ol7P3CvTCO3vJhpasgtD5cwdqEsywIa23L81ageJV11KNhTfpIRf7UL7Pgm9O0lgMWou
	 4e/CyOEwHXDs13OkTDDetQrPSX9shJff8yh/F5ftJivNU5CO/4wCj34pKMx4cAZUDzP3v
	 wcdaGDywQO7oYOEHYNc783VK4h7WGCqJ4M6e2EaKEFnrKv9XdCE8EN/9jMRO+mncKQA1p
	 oG4oh0i1SvPP5uIgRZ2lBPJWkvzZAPeKSMTGziLJ0Lx6TqAPEfoQkgLvUKujRowXb3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601671;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:From:Content-Language:Autocrypt:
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
	bh=SpZeHpIsFbHi2SCxr0fyyxMKmY4D+XY4zQLbNtb6RxM=;
	b=aZ23zXQziRBjA4wPKOjfapk/lY7g/e6MKe4goRhXDg0KbYSk5iq+YpD5OfOuJPvz+HmM
	 cYMZbNtdEaYbymPqbZCBJt1oQm1eVWSXl89Dt/bCobIAwNIRhpFSQJL9iH0S+qr5RMf2F
	 7PPn/1Spuf5H1wKnFK5mfEO9ltWa/n/pbQ9YA0Y8PfLM+ZnQKvyQfxvclpzaWdCji9e1+
	 BDVbNZJOMfhlOb7fZunVP0IjXamtJQxNfYxZFs2QjwxSz7uLundGqz/4h4C/LIDPghirb
	 d6bVX35NIj0dU/J1g+MdCcOCzuDSWsgDPVxyVTJqf3a3Of5JdtgGPJFwWxD+QIOOO/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=hfA2E5UW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.71
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011071.outbound.protection.outlook.com [52.101.65.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75446606A32D
	for <xenomai@lists.linux.dev>; Fri, 18 Dec 2026 13:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75446606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=hfA2E5UW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EgTeUugSXM0gs5mMGKvp0sYvwUz62qsTfJEXIYEKDFtYh3GRkUsNbOb++0dksoGZnh9KgA9uCjJ3ReiPB8ZhtXhgEQbB02bE3KAxM+yq7Lbr2g5v9nxd9UNmJqKe08HpD9vYsqzCsX8Xr9RUpuirbzMzqRu3p2TUJsVBECxt8qCUC/c1NsQqT4eevefLv5Flz9k3AzIsR1sO8bi/MYQTIIYjukc7CM+feNevuxlhY6XhPUeIFvxUbZktewLrDLT0ck917m/yhKYrwW/TJVhae0SiYg1SzarqmgRWC/ffd0eg/5drDC7bU5hhB8iWuKHu/PjV5pw+hL5U5J2ty+UZUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SpZeHpIsFbHi2SCxr0fyyxMKmY4D+XY4zQLbNtb6RxM=;
 b=pGAfkZXEEk2B+yi5MVrjTG5AqLhJQcPOX6BBJTe+SJH9+3dmjXO10Y7JxEaM7CkFxUIii+8+bnm81g9eU8DFaSwsALZqnxV9omxSi040OAt2iwLvzr5tj2GTOl5SWCVUvRtbONMkEeCINiRJ38NcEMsXOxdOAESsbkzIJfhgLk5htBJ/ZBC6ppiDJ9pjeYBksoT8HX/KPEmztig47VzUoiezHRbtlGCms844IMsjeIgg5bE/MAQJYYFo0yCp6iN+gDVopHE6TMuUHIwpjvj9zJgHP8zM5K433+vvNlxTRqnznnMR1Pd2g5FJmBubGtR5aYX/9sZ5CXGYX8Tm3LUtyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SpZeHpIsFbHi2SCxr0fyyxMKmY4D+XY4zQLbNtb6RxM=;
 b=hfA2E5UWCpV08pSMJp+WtlMF93xS/wdimXcdINNToeAKsikJWcpaPJOevkHTxaCrfxbSSHoUIo9vychERb7sV/LXHEm8oKhRrOXa6Tzfog0aGtTKBQNSpbvCxuN6FMEC6+oYeQm4khPwlPVDmdrjTL6lWyuOX3vHdSABOiMfna3EAVfOLl95kpHszxzx/0a260KGEDgU/f9VEWS3wxSlIEa5us+ps8m3AUnDPREcRVfTOm8v/nKxr0gwqnNVPXd0m7v5rry6CpUY4nFXeBpgIPrY7odFHHtrp89o+HY+oHixEZy92cIqXfeejx/9GNlKcBB1ZjmknoAwaqDs+ZcfTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GV2PR10MB735537.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Fri, 18 Dec 2026 13:47:47 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 13:47:47 +0000
Message-ID: <f0ff8b21-e6a4-47ee-a46c-c83407f28c71@siemens.com>
Date: Fri, 18 Dec 2026 14:47:46 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/5] Cobalt build and time64 fixes for uClibc-ng
To: Yegor Yefremov <yegorslists@googlemail.com>, xenomai@lists.linux.dev,
 Florian Bezdeka <florian.bezdeka@siemens.com>
References: <20261130094412.1802041-1-yegorslists@googlemail.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261130094412.1802041-1-yegorslists@googlemail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P190CA0046.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:656::29) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GV2PR10MB735537:EE_
X-MS-PublicTrafficType: Email
client-request-id: cbd067b8-36e1-4064-8009-19224ca5c01a
request-id: 3e330a46-e656-4ccd-01f2-08df5d0d800a
X-MS-Office365-Filtering-Correlation-Id: 3e330a46-e656-4ccd-01f2-08df5d0d800a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|55112099003|10067099003|261021123027099003|261009221227099003|261009223027099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	NymdW4qxIRvg36BKG5f3pXvgX3J2R5LrTDLd1sa/zIQ3kETFASw0U0L5Str+6dpsLZqWtXMALhLYPZ076dKip1WL1iAvlr1Y9X5a1zKUEQdvO7vNbalavt0E2W2njiSBzREh22BufPH8Us4kIoWWH3m6Wu3C5yZiyAIJXF24yXtRBnRmFptA59GHHvykGPkZNzRbpswtHFO98agv81yq0voMbkmMEr+ePSSTh2vXkrqDOcL/2cjQaJObwefgqlxYwIzWKJqtiRGWA4u41T5TTDWl0AUyx3VM/TXgdtrIRTMJ8uBbFodmLE4QhEK3O0S/rBX0gZJEMFiJbZS3Zxe67N2zjBbQSME0IIiLGXFLUim1vN8eX+tLcdm4LOPmSfM4Q1OeJK5RcU5PmEvSUo1lmx0QZFWeyqx8+iLlbz2W+hPjsoxPTZ20XAH+ax682L5Eag8/M0hwsDVO7c0OcecPevs/g0l9KXaxG65583wdXZxlN+8OlGGb03V7kHOKzRwOdgde7UoWuNF0CAqSfs88xiDBZMy60r9BajGJYY0x16gfpgaDQJqNDFRqpVSVuZQ6zLQJJrWK2WxUcoiyDWeslRKWsxoEBdOyyuJiZKuHMXfVSXx39uwiRTxekB/kpJLJIQ3FcMKhBbWrMlMrZkoWBBmNnHWDOtY7F/6bwhskqzI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(10067099003)(261021123027099003)(261009221227099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ajZLUnM4Rk1wRVZia1ZnOW12QmtISjN0MzZoUVc4MWJEMUxFd0JuM0JFL2hH?=
 =?utf-8?B?VUt3bzczS1VCaWtsVUJDRzBOckgyTnBKVnJhVEZ4WTBra2pTRmpWYWEzdU1Q?=
 =?utf-8?B?STQ4TzhJK3dZMDk3NEdyNUdEWjl3Sko4Q2xGSnVydS84aVlNSWZyTWwrUlBq?=
 =?utf-8?B?UUpZM3phZ2ZPRFZabml2SUloY0Rubng0TUoySnNGZDhFeWEzeFRGTGtPL0FE?=
 =?utf-8?B?WVNvb2t4SmU1bzdXaFV6OHZXSnk2TWRUbUJUeTd2c1NmTzQ1dlZNcld6L0lv?=
 =?utf-8?B?OU5JTVFNZHBLMERTSWIxTXR3L1J1Q3JCOGdlTDV2NEM5cWhFT3gra2kyeWUw?=
 =?utf-8?B?UlRpeXpwdnUvR0szOEVMTmdrdEh3aTJmZWtWY2QyWVB1MUdpQkNrSG1GOGxj?=
 =?utf-8?B?VEp2TGNmeXYvMjYzZTBpTGllVmpDOHNIY3ZVTTV5b09kUnFCVUFiZC9qbWVK?=
 =?utf-8?B?cjlNamtkanFhdHlFSXpyRGNFRmZOa0pzUW5KQXFjWTcyQzhmdUZRQU9NNjE4?=
 =?utf-8?B?b1MvdTZldXRrSUk3RjUvSGltQlkydDBzeGZzNzB6Q0JZMVVJN0xkaEpPd2pW?=
 =?utf-8?B?aUZVZEErRzgrREhGbVZhMFNzUW5pMmc2V3k3N3lkOE94Yi9YVnVwWDBnR2pW?=
 =?utf-8?B?VEVZeEpkWUhJSzhPVkc5UElidlFtNzh1RUEvQ0RUTGNwUTlzM1phZHFFQmwr?=
 =?utf-8?B?b0ZINHhLNkJxLzVNSGxnNkZtSFlEdVh6ZDNJZkZ2UUs1T1lrSXlYU3FMWGdW?=
 =?utf-8?B?VENSOVNIUVhnV2dSR2RuRE1mUUFCemN2NzdQc1NFQVd3c3M4MmpiR3Z6LzdF?=
 =?utf-8?B?dHFZY0dwRmx1SWVsTXdJU0FnZDVJUjVMK0JyZllMNDR4TXZnOHJKU0xQbGtN?=
 =?utf-8?B?WXFTWEl1NEZkLzA5clRFVnpDVGNtbzBVd1gyZXRFSU9XOG1lR1drWTBwb1ly?=
 =?utf-8?B?RExOQXRZSHpHNFpuclZhTVBzWFVVMGNsMDErSGkreHUxQnJrRk9seUNDSk9L?=
 =?utf-8?B?eWc4QmhPQ2JKM05wdFVRQTJxR1N4cjNzNmFteUM1QURObGZ3UG5rMGpteVN3?=
 =?utf-8?B?dkZTRGV1ZzJqSHhxTmhlNGtqZktjN0ZiczIvYUlncnRiRTZTRFE0eG5tMG5W?=
 =?utf-8?B?MXJnZ2JOVmhoVktwbXBRVEpqR0RSSE1xWDVoRXFwSDZjcmpQbWZLNFdDei9n?=
 =?utf-8?B?S25ydkNwNlYxKzQ2V0ZhTnlGUTNKbCt6SUNFanUveFFvREM5aFJ2eG1SV25B?=
 =?utf-8?B?SHdtRWxkZGNJdmVlTzBlbHNjRnh4VkJSYWQ2NEpHOFMrTkRoQm5xTURDcUVN?=
 =?utf-8?B?M240YWFiN21xY1dFNTY0bEtERXZiUmZZNTJjYVVQSlZSanBrU0g2Zk9WLzg0?=
 =?utf-8?B?ZXZGajRvWDA4Zk9aVWVORDk5eS91VDhXc2VXMnZLUHMrWG9MdzVuTmQ1M3Vx?=
 =?utf-8?B?ZncwYmk3ckY4RnBLdUh0NWlLSmQ0YUNqQmJMWS9Pd3V2SXk3RnhxcFNHcXNl?=
 =?utf-8?B?WHVTc3pueXJXbVp3NEtqZFp2Qy90RjYzRXVHb3lnQWloY1cvb0tLTWk4ZHZZ?=
 =?utf-8?B?UmM1WmcxTkV2SzFxU3ZLYnRBT3B1TW9JMkFWMlBIRm5uQjgvekZpSk5adTRH?=
 =?utf-8?B?WE81Z0pvSWZCdEkzSUhVbTd3UlNjZk1HdFN5ZnJUalVMSDJ1WWYxU2lPQkJy?=
 =?utf-8?B?NXFpSmRKejQzc2twYlBmK2M1WVFZVzQ0VzJFY2FBZ3ZqcHB5cTdsTjVPeWtH?=
 =?utf-8?B?UnZRK3NZODFEcmU4TnBzcFRGOFkvc3VZS1MvUjEwTW5RWmZ4dWg2YjJFYkxq?=
 =?utf-8?B?QkNSdno2MXNnTk1jUUFUNWh3M3ExMnZrVGF1WXk5bVJ0MGJHdTE1REgrYUZt?=
 =?utf-8?B?SmRyVVU3VEJPN3BXZ0NqUG9SaWxzanBvemlNS1dKbWpqZUlTSDNRUm4xYmQy?=
 =?utf-8?B?dzRjeEIvMDcyZ0J5eDA1Wllkb2Z3bWtsUXoxdTVxSmNLVUlVZWNqZWFNMFk2?=
 =?utf-8?B?ZHROUHJhWk5wd0l6bHIwUVFrdWRpRkhXWlF2aUFLSjZmVTQwNHkzV3J4SG1F?=
 =?utf-8?B?VVU0aHhTekNuWmVnaStmSVp3bEhrOE1xNFovMVJobXArQ3hzWWVsdUN2cVRk?=
 =?utf-8?B?OEhqbVZSY2hDVXRlaFlCWEtIdXEwLzBRNSt3WWhXWktyMlJvSnE1UWZnQldF?=
 =?utf-8?B?Z0JmTHkxbSt0NjV1emR3T2c0VUpFM0VRZG1sRTJhQkpRczdlbURMU2haZXpa?=
 =?utf-8?B?dTlCYitIZVAxZUF1am4yOTBKWm04L3JZUzczaC9qajVxRHlNMGovdU1pVjJj?=
 =?utf-8?B?MHhkUE1ONC9OMno0Zzc0cUxqK1lNSnpXczEzMk9YZXV3Y0hhUEhRUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e330a46-e656-4ccd-01f2-08df5d0d800a
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:47:47.4963
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VV0apuyfbme5mQcsq4zuUiNQz/yvnLlzTGtpG/DYvlZttTFHP9gleKSuMxZDHYYxvNTqv3A9FbVptYonoyFowQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB735537

On 30.11.26 10:44, Yegor Yefremov wrote:
> Cobalt has not built with uClibc-ng since v3.1.1. Patches 1 and 5 fix
> the build. Patches 2-4 fix the places that pick the time64 variant of a
> kernel interface by checking __TIMESIZE, which only glibc defines: the
> clock_gettime() vDSO call, the select() wrapper and the clocktest
> reference clock. On 32-bit uClibc-ng and musl with 64-bit time_t, these
> used the 32-bit interfaces with 64-bit structures.
> 
> The other __TIMESIZE users (the symbol redirections in
> include/cobalt/wrappers.h and include/cobalt/pthread.h, and the
> *_time64 variant of pthread_timedmutex_lock_interruptible_np() in
> lib/cobalt/wrappers_time64.c) are about glibc providing both 32-bit
> and *64 symbols, so they stay glibc-only.
> 
> Tested with Buildroot's test-pkg on next plus the series, building
> Cobalt with the testsuite, RTCAN, Analogy and the pSOS and VxWorks
> skins:
> - armv5 uClibc-ng 1.0.59 (time64), GCC 15
> - armv7 glibc 2.44, GCC 16
> - aarch64 glibc 2.24, GCC 6
> 
> I also checked with a small test program that XN_TIME64_ON_32BIT is
> defined for armv5 uClibc-ng (time64), armv7 and i686 musl, and armv7
> glibc with _TIME_BITS=64, and is not defined for armv7 glibc without
> it, aarch64 glibc and x86_64 musl.
> 
> musl still doesn't build, for the reasons listed in the v2 cover
> letter. Since e14e0e562 ("configure.ac: Fix typo") enables -O2 again,
> two more errors show up with musl: the __OPTIMIZE__ branch of
> include/cobalt/uapi/signal.h uses glibc's siginfo_t._sifields and
> sigevent_t, and GCC 15 reports '*val' may be used uninitialized in
> lib/analogy/math.c:166 (-Werror). Neither comes from this series.
> 
> Changes v2 -> v3:
> - Added XN_TIME64_ON_32BIT and used it for the vDSO selection, the
>   select() wrapper (new patch 3) and the clocktest (new patch 4)
>   (Florian).
> - No special case for x32, as Xenomai no longer supports it (Jan).
> - Rebased on next.
> 
> Changes v1 -> v2:
> - Dropped the getauxval() fallback for uClibc-ng < 1.0.43 (Jan).
> - Checked the series with musl.
> 
> 
> Yegor Yefremov (5):
>   lib/cobalt: Don't rely on glibc's __OPEN_NEEDS_MODE
>   lib/cobalt: Select the time64 vDSO call without __TIMESIZE
>   lib/cobalt: Use the time64 select() path without __TIMESIZE
>   testsuite/clocktest: Read the reference clock with time64 without
>     __TIMESIZE
>   testsuite/smokey/y2038: Define ADJ_SETOFFSET if missing
> 
>  include/cobalt/wrappers.h                        | 14 ++++++++++++++
>  lib/cobalt/arch/arm/include/asm/xenomai/time.h   |  4 +++-
>  lib/cobalt/arch/arm64/include/asm/xenomai/time.h |  4 +++-
>  lib/cobalt/arch/x86/include/asm/xenomai/time.h   |  4 +++-
>  lib/cobalt/rtdm.c                                | 14 ++++++++++----
>  lib/cobalt/wrappers_time64.c                     |  6 +++---
>  testsuite/clocktest/clocktest.c                  |  2 +-
>  testsuite/smokey/y2038/syscall-tests.c           |  5 +++++
>  8 files changed, 42 insertions(+), 11 deletions(-)
> 

Thanks again for this. Lost track: Where are we standing?

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
