Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797594929;
	b=3xswpF9f4rjbkvEIz2pBIVNr7Mbq8ariWIZyJEjQYLrTOHjiUBM6zETRTcYTw9yiRLO4
	 KcwQV9sNDE/00F8u1beOJyU38tkhRQvWlM0FT/1srNAow4yeji7XUP9exk1AZkzLnj7F4
	 yIo2Ekgs1nF0A2o+sGAWnT2/AHmY0StUH+z52LzU+B4e9N1iHIrUP+kirLJrk1visRhvr
	 Bymf9DiNVEkPUGdNHEbCkLn7RIX4tW5qVl0Z32tCy5sacly7uDPD0BvaI1eswh4enI7CN
	 lxW1pAQITEvU6Mnd9l7OHempuhW8guFSRTdby9D+nnHDuAnkLgebVF/QZkoCg6k5uWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594929;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=ugBIX8zZ/QZYRtrgYA1WATVd4YoClyvKmCff7v1z+UU=;
	b=yvsGNpbkxUUTlNBabzcNOBVOq5CeuAtoiIOBGUaf353FuBciUMJF/e+gszN5Q9QB5Ic+
	 +w5tQ97vv7ChXexyEj3dP1ZzkTsNltOjKpxpTSLMHGWFjE9dkD94OFKlXHSmDQJmtRE9h
	 ah0od++c4O7IEz4KymkHbRmVQP/ItQrczcSf3E0j5LENLxCCTEaMkRydPpO4z2sI3qhWq
	 yMFM4e8fGHdGYUmnHGvJ8V4PGsgA054ktRtLxq5nDZ+2VfM4Etlv5Rz3b3E7c6aYV2syI
	 rL/GLGIA4x+eWPYu5azfJFJABKMm97iVi2EwP2kKKAgD3DFBSDFhKJBq/W2DIFnXJuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Y+Xl8lt2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.25
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010025.outbound.protection.outlook.com [52.101.84.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBF0606A32D
	for <xenomai@lists.linux.dev>; Fri, 18 Dec 2026 11:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Y+Xl8lt2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PLLJZO0xoFVNfoVt7iEBZCwQH99OiUDz9yYrlDMdYz/b4hzBNUZRSpG0vrnFYgVHd4jeANM+WZcFc7GYPFVAfbtvRv3lVGW1/DgcAKIYVXDE6wYqVbKx666NNoX6so7+I0/ymVjHxltQ89CnDhC9zkbWxgZBpqei65usMxLOicBkXtChQY2UUEjvvy0wO1G01yPLT73kBDQjnIB/8T61Wby0RTRvPiUEtm24bw4m8yuW9rcO4g0YnAUlL+U2jOaKDykXcmnySdX8Rtbh2h1YetUg14iFEvZfdu+9Wme0bts8YMzZxuuzGjRFKa8V1K21FAZEcxJlv8yxbzJ8PtZAOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ugBIX8zZ/QZYRtrgYA1WATVd4YoClyvKmCff7v1z+UU=;
 b=ynH0nBcSVvAYqUYv4El7HGTsRBrFwZ4hvUMNMDLUvQg5COIgvqddbQb299JWniPbDBinx40T1vFkdGD7StG6FMZSfwejn0w6EmdSJdepRCnypEuOIXLLirVHNkVMO4BIfZQuIWXFErylLwQtmN/mFL3yttWgza7QFxAe9Sd8D6N9lixmw3/LYVQopOOfii+XVwJHhhO59PaqJ89UipBKvDUmcR3DTXcxzbglbKKZCxOvsSl08b8VyGf0xqUjHo8k4E/06F6cgEHkzbq7cSXHPXYL17q2kcxbhG1DmXj2Tcr92G1trLRFDTVYxyBnuEEGyRZZnNZ1nYLUhyD+f8JKLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ugBIX8zZ/QZYRtrgYA1WATVd4YoClyvKmCff7v1z+UU=;
 b=Y+Xl8lt27xqw6Rv12+snFIf6eegDXCcrf6mr1dNqHPi1wOcMXFGHii2uf62ONZNh81NymLGZ4hDwzcIoH8/9iHuyyFu/LDEsdL8EJ4mAqobyEPzd9c0ceNiEmdRQ84opyNv2X+hPnfxMSIuKgzEBk4yeJ9NboL6HpDseSjk9loWkDeyGW17OrMASeYQQehqO+qVmTmucyrLy2S4zWD+mQQ8wvqp3qib5PnNKPZXgnjuIouigSIhirwPecUd+zlT1r6G+wlBGar+vculQ5uufwgacUHxBMGKlAoTRxBfP9cMf7oageDC1k90SdW95gsmN0dnveqG0JQJb+9vXWez8Ng==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by GV1PR10MB8993.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec
 2026 11:55:26 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:55:25 +0000
Message-ID: <831dfe55-0b83-4b13-8c0d-ba7d82411b7b@siemens.com>
Date: Fri, 18 Dec 2026 12:56:00 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] riscv: irq_pipeline: fix endless trap on oob break
To: Philippe Gerum <rpm@xenomai.org>, Xenomai <xenomai@lists.linux.dev>
References: <87mrq32ar9.fsf@xenomai.org>
Content-Language: en-US
From: Tobias Schaffner <tobias.schaffner@siemens.com>
In-Reply-To: <87mrq32ar9.fsf@xenomai.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0188.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ca::13) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:3dd::5)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|GV1PR10MB8993:EE_
X-MS-PublicTrafficType: Email
client-request-id: a64db675-66a3-4b05-87a8-feae012cdfb3
request-id: 45d537b9-74fa-43ba-0fde-08df5cfdcda9
X-MS-Office365-Filtering-Correlation-Id: 45d537b9-74fa-43ba-0fde-08df5cfdcda9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261009221227099003|261009223027099003|3023799007|22082099003|18002099003|55112099003|56012099006|261021135927099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021123027099003|261022105027099003|261021121427099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	S1H5kwbP7xu5meLjP9jgsWW8+6irlZ27Vllpkz3uTzxOgZUzLALe3v2NGRLn0veSL+mF7k/a4/v75uoecFUt+GW3XFZFCmAQoVmb/aquk8v/EoL/gC4wOX4CNABJv/pR4YMLU1zszO2uaxVoQuA98cdS1AOmlmUqJHp1aflAUzS7HPyh6Ny85nf+z4E6rOCew2dQNSpxbqfIavS3iR263Y5PWWh5AbQoEjXvag4OXTJIJZ3v4SnBRYcIGtDmdn8SWsO9Pbo7dRX3odskHE+9TvV638+u+cZ7R5ntFEXmFZVjL2OlQEWidj59y1nr1d6X3inWlrHs5/MAitUuOG1ukDdR8nG7qATHnLVIx6lIGmNzmJKtuhc/Ot4rrs5EFiC7a26XNG9DllL3yDQSbzqkMtDUM+bjRrERRCBfrlrP8XpcjnaRKCmPtqDlQ7WbNQe1a9AHNWcrkj48SuLKMbgIZOLc8y6yWW3QW9ponyJn1LJv0n1WsIF/5wERV0Acj0dYD9CJmFuO6MTQU1wUyQH7ZNgAzuFPrUqmcm2oduCg3atG1pKAlgvWGkI8Vxh87ajsRSKQZANN5Ce+3naaMkKqOP1SRFoFOiAxF1WJKUyvmFajEj+QnKgG0rD7NuQEFSA+
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261009221227099003)(261009223027099003)(3023799007)(22082099003)(18002099003)(55112099003)(56012099006)(261021135927099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SG84a3VJMkJhaFNTVEtRcW8wTkVkZWkvSDNKVXlTL3c5RTgzOW9La0RDaXNz?=
 =?utf-8?B?ZVBjUEx5alJOODJlS2dwQlY3eFlKTGZDdEFOOCt6ekZBeVJkQklCQk85bUl4?=
 =?utf-8?B?V2NtRkN6bUo5UDNtNFN2R3U3R1p5VWZDU2U4QmFRTTZRdi9uUURMN1h1a1Ra?=
 =?utf-8?B?WloyTlBuL0dLcEx5c1M2VHJRUVp6QlQ4QzQvTVBIcVcrOElZcDBOTytoRFJQ?=
 =?utf-8?B?SHpGdmtwMU96Nis1enQra3hvMTRydnZXSFNONGwydG5pblhrWUFhRjBZNkxZ?=
 =?utf-8?B?YnovM3dJZXF3blJJNU5zOUlqZjNCc3dWczhmaHUyTUtxTDkwNWsvdlNydTVX?=
 =?utf-8?B?RTVXRlNiTlh0RE9Ua2xuek93ZmkyRms1OG8yem1xTklIVVl6MlVWTGJ2QkpG?=
 =?utf-8?B?SE9vL04yVVJFd3pKRXcwbjNiQkZVcnpBVjdzS29GOXU0M2N3eE14djB2N0hH?=
 =?utf-8?B?eG8yek1SMzBZZGJwcnd2bWkxdGNERmlIRSthZEl0bEpMUWlhaEN3ZGVhOFJE?=
 =?utf-8?B?cUZxT2MwWlhNWVd2aWFtTG9iRG1DbHRSNU9SK0Y1c1E2WEF5cDd4emROOTNY?=
 =?utf-8?B?UEZiaHFYSno4RUdJVGtVTnkzclh4RFk5ak1Ja0t1OU9KdzFudUtlZVM3RnMv?=
 =?utf-8?B?S2p6UEZDdGp1Y0JpRVFUUVJuRTdOUXZTUXEvWitLdUxGVE5yYzBhT3l0dy9L?=
 =?utf-8?B?bHcrUkNabjBMcFpNai9VWWNMWWdBSlJneC9KQ3lIamtSZnhlUkNoVWltRWRI?=
 =?utf-8?B?ZUNYOHRMK3lNbHhtZm9BOFFUUGpLZWtqM2ltb3RWWUd1eUxQalF5VDQ0ZkhT?=
 =?utf-8?B?em13TWozQ3ltSE5XYWpleStsWWdwOWZYNmtnR3Q4RWt4QzRWSVFWL29hQWRn?=
 =?utf-8?B?eGw3NnlJK3VQb2xTNEgyYmMrempuNytWR2hjZW4rRmxsUDV5QVNwcE0rVFVi?=
 =?utf-8?B?SDZ3dDNGT0FYNnk1bEozekJwM3FZUlRWRjNJdkszVlVLK1JYMGo3Wld0eFVQ?=
 =?utf-8?B?K3QwaUJQM3VaZi9Sc2RMR2VYUWE2WDd5Vy8rT0lWVUsyWGdMemh6MlNTWU1N?=
 =?utf-8?B?RjA3NlFycnlVRWkxVDBEZGd2bzB6YTJ4STR4L1pHSHdBT3ZRZVU3RnNaMkdI?=
 =?utf-8?B?MDJaWWVtdUFaM3NlVUl4Z1E0enpPUWtCeHVtWUZEM3NqS0RJYy9Wc2pzLzBt?=
 =?utf-8?B?M2kwMWNBRHhEeUxCTGZqUlJpcmFKem5lUllQcmlLQkRvZnA3MDQ2RkRQdWtT?=
 =?utf-8?B?MEc2RVdvVEdSbU53Rm1CbGxvRG00c2pJcFpZOUIwRlNVaGtsMlNrTWFZeVFP?=
 =?utf-8?B?bDR0NDBkcXM0cGwxOUdxaitXQkM3NHl4ZnJNUzBicEt0d1FXY0tQMVZYUUQ1?=
 =?utf-8?B?UVpXMGpUNGkzWjVlbEFGMGU1Mlo5N1J4VmVRbzFDUllCdTRFSlpmdU5kTmMz?=
 =?utf-8?B?b3gwWGI1N2NBdW9KcFpQVnVWUzdDNHI5djg3Z0lGeE9ncnllNHZQNjZhRlFv?=
 =?utf-8?B?V3BFOGJMMm01Q042U1MrcDdlNHMvZDVRRGxvMlpDTmxLWUNtMHJaNjFJcVFl?=
 =?utf-8?B?ai9NWWh4d0UvcU9YSDY4TitvODBCbGhZMVJFQUlJNjd4ck9MalluZjMyQnJE?=
 =?utf-8?B?bkZuRDBDYm5hemIzVmZ5a3pmLzZUOG9keEhwdmV0ZXVuRnMydktVTHR1NC9j?=
 =?utf-8?B?dXZCS1JzU0FPdG4wYTdVc2JNdE9sWGh2T05GNm45SmpzWXhqTm93QnlHZEVS?=
 =?utf-8?B?WGxoc3lNcFdMNFczelU4WVhWUnBHSUdvRWRLdTczNXhzeU5iS0pNSTd4T2Vs?=
 =?utf-8?B?YnJYekZNVzlxck1wZW43WVgxSVl2akpBSko5OExhemhRZ3ZobEtGSzAxNVNt?=
 =?utf-8?B?UHVmOVJWejM0Yk44d0lVRWwxWWcxTHVyeVArWUpSaXpSa2k0VTdzcXU5b1ZJ?=
 =?utf-8?B?OTcxbEFXbXBKaEhkNzVocllqVlBZSFVpYkpFanMvMlJicGxnQWJ4Y0l3bElt?=
 =?utf-8?B?cVlTMCtrN1RKZ0xEVk1BOGxpQlVTMWw1VjVWMjBkUUw2SDJBVGljS2Izd1NQ?=
 =?utf-8?B?OGRPeHpKU01uYjJKWC95WFJYOWoveXprTy81RlJmMmVOTFFWWUU3L2xGUVR4?=
 =?utf-8?B?bDB4NnYyWmxWakxkdGVzT0swczkzSXpoakZ0eXRIMXNnaUhyS2ZqTFBzYVFB?=
 =?utf-8?B?QTJPV1NKaTVGdmM0YzNvM1ZMN0hXN0l6Z1gxYnQ1YUh2MGI1aCt3Lyt2Vkdi?=
 =?utf-8?B?aGZCVFBMZHZOdVhVRXlsNXpDUVY2bmNEL0NSanJOWHpYT043RDVXMFlSdmE4?=
 =?utf-8?B?R3l0TDZKUHRpcmYvcXd6YXhqd0FWL08welhmYjN6b25xcGRYNmoyd2ZDQ1hm?=
 =?utf-8?Q?fawOjBbdcxxXqWFw=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 45d537b9-74fa-43ba-0fde-08df5cfdcda9
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:55:25.8239
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LeQFpSwVRmo/lc0Eo8TkiuARRzoAivs1Sd0gzdeIE3TysmMTZrRnRevv0jQAiBIBwXgvbzluBIaOgZQm+yrD58SU9879CKLJIMoqJWBRz80=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8993

Thanks for the patch!

On 12/17/26 17:39, Philippe Gerum wrote:
> A failed __WARN or BUG assertion on the oob stage locks up the CPU,
> trapping forever on the same break instruction with hard irqs off.
> 
> do_trap_break() runs handle_break() only if the companion core switched
> the current context to the in-band stage. This never happens for a
> kernel trap, which is handled as an NMI, in which case the core denies
> the switch. As a result, the assertion is not reported, and epc still
> points at the break instruction on return. The same goes for any other
> kernel break on the oob stage, e.g. a kprobe.

This is different from x86 and arm64 right? They notify kernel breaks
outside of NMI context so the core can demote and run e.g. a kprobe
inband, aren't they?

> Report a failed __WARN assertion directly from the oob stage, then
> resume past the break instruction, the way x86 does. Die from the oob
> stage on any other break.

If I do not miss anything, any oob kernel break that is not a WARN dies
with this patch. Including the kprobes. Is this intended?

I tried to address this in in patch 2 of my series [1] by running the
handler anyway. But that would mean kprobes run oob, which may also
not be what we want.

May I ask you to have a short look at [1] to help synchronize our work?
I would repost the series only keeping patch 1 and 4 for now in favor
of your patches.

There will still be some open work on the riscv pagefault handling as
discussed with Florian following patch 3 in series. But I would do that
as an follow up.

Best,
Tobias

https://lore.kernel.org/xenomai/20261121165933.57310-1-tobias.schaffner@siemens.com/

> Signed-off-by: Philippe Gerum <rpm@xenomai.org>
> ---
> 
> Supersedes "riscv: dovetail: fix endless trap on oob warning". We need
> to handle both WARN(), BUG() and other break insn sources.
> 
>   arch/riscv/kernel/traps.c | 45 +++++++++++++++++++++++++++++++++++++--
>   1 file changed, 43 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/riscv/kernel/traps.c b/arch/riscv/kernel/traps.c
> index 897fb63ff10b3..29ba61ca25f47 100644
> --- a/arch/riscv/kernel/traps.c
> +++ b/arch/riscv/kernel/traps.c
> @@ -37,7 +37,7 @@
>   
>   int show_unhandled_signals = 1;
>   
> -static DEFINE_RAW_SPINLOCK(die_lock);
> +static DEFINE_HARD_SPINLOCK(die_lock);
>   
>   static int copy_code(struct pt_regs *regs, u16 *val, const u16 *insns)
>   {
> @@ -109,6 +109,9 @@ void die(struct pt_regs *regs, const char *str)
>   		panic("Fatal exception in interrupt");
>   	if (panic_on_oops)
>   		panic("Fatal exception");
> +	/* We cannot kill the current task from the oob stage. */
> +	if (running_oob())
> +		panic("Fatal exception on the oob stage");
>   	if (ret != NOTIFY_STOP)
>   		make_task_dead(SIGSEGV);
>   }
> @@ -356,6 +359,44 @@ void handle_break(struct pt_regs *regs)
>   }
>   NOKPROBE_SYMBOL(handle_break);
>   
> +#ifdef CONFIG_IRQ_PIPELINE
> +/*
> + * We do not switch in-band upon a failed __WARN assertion, since it
> + * might have tripped in a section of code which would not be happy to
> + * switch stage. Report it from the oob stage, then resume past the
> + * break instruction. Any other break is fatal, the core would not
> + * switch us in-band to handle it, so die from the oob stage as well.
> + */
> +static noinstr bool handle_oob_break(struct pt_regs *regs)
> +{
> +	if (likely(running_inband()))
> +		return false;
> +
> +	instrumentation_begin();
> +
> +	if (!regs_irqs_disabled(regs))
> +		hard_local_irq_enable();
> +
> +	if (report_bug(regs->epc, regs) == BUG_TRAP_TYPE_WARN ||
> +		handle_cfi_failure(regs) == BUG_TRAP_TYPE_WARN)
> +		regs->epc += get_break_insn_length(regs->epc);
> +	else
> +		die(regs, "Kernel BUG");
> +
> +	if (!regs_irqs_disabled(regs))
> +		hard_local_irq_disable();
> +
> +	instrumentation_end();
> +
> +	return true;
> +}
> +#else
> +static __always_inline bool handle_oob_break(struct pt_regs *regs)
> +{
> +	return false;
> +}
> +#endif
> +
>   asmlinkage __visible __trap_section void do_trap_break(struct pt_regs *regs)
>   {
>   	if (user_mode(regs)) {
> @@ -369,7 +410,7 @@ asmlinkage __visible __trap_section void do_trap_break(struct pt_regs *regs)
>   			mark_trap_exit(regs);
>   		}
>   		irqentry_exit_to_user_mode(regs);
> -	} else {
> +	} else if (!handle_oob_break(regs)) {
>   		irqentry_state_t state = irqentry_nmi_enter(regs);
>   		if (mark_trap_entry(regs)) {
>   			handle_break(regs);
> 

