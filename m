Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797525859;
	b=n+TRKV2+S8A2CRDLw75GyZl4wIPUf1Z2Px87nwouuTstvGHmTSXyegB0SZWfIkRxkVUa
	 He57RliRH0e7DaZkM5jjJEZ50jJAArB5LwnuExzbcNZoMsuyya87FojaDA8OdntNuq61z
	 QVBx3ceQmCjJ3FGM8CGcUbPZ4M6tFw0fiV2GcTrxHAdj50LzEJNkWHEjnKrbRkCX+O5da
	 Y8VD5FT/fpRGqVENlKLeRgBfFkXLm0Gu7VOePGCM7CCks+XcrFt2X/cA9VHUQdjYKxXbj
	 kudb0COuF+5DTtRlA0fww2NzQmgZrDn0qRvEFWmfUXYh+hCmeuPm7u2yLP+w6RSbjyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525859;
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
	bh=3I0A0dkMc7g+Eor3dh34PaohLTkF4s0OGcpfanWet3c=;
	b=mijGoVk0UJ8/gBmhD37gdA8inUqXI8pxQczVZzmdDy2tpI3dTuDI/T7yNxddhJESaUsH
	 IP8DAiyP8aoYmugYYYBiGSTv8KCFF69I4Lma8Nt9zxnaiKn9ewFNyZ/NXlqK8oDK4rK7F
	 1qfPXx3V16kHyaOXqlMsuArQuswk2XpkaGiDvJUqHiJyMbVMPY5gkrxEUo6+t/VCrcpxL
	 TJIGsKwf9QFMnB2b83Efcvm6A1UF/wvB300aNU1Bud/XlFWdkTtRc/3vm525pWOFczqRV
	 FgJeoQ4rJE6HRn6AG1HiunPQf33IfPFntxhKYVkvYZvotJJheC+hetV/mB0/RndAU2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=KLU1UjL8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.59
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010059.outbound.protection.outlook.com [52.101.69.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1795F606A31D
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 16:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1795F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=KLU1UjL8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=snKByITc+qfOWM962qj6aXWoUH5M58/uAR3U+WRu//hRbDeZNsdzo/FTWF777Z3+PdIl8zpqtNKk9GlOSC7D2KhNpI8fAYqIZZcI7UIQ+hKbGBqXqo63cflviwr3RQFy4FlkWdUywFo0+gnpBZPtqpMm7yNk2YvHTc5/boIbALytdPRIF1ysUjJhGzlh0aI51SN9WmZ7Vs+vCRDq3IFsUi8o++/U6mxvsU4SklddjwXWw/EiyPZYPFfFqmbrCc/SCuxuVVudLvkemBH4S9347Rw2AM1B2EkCAiksWeEoxG82dHJxDpMCl7jPQKHnN0ypJF1Vdn3Fiob0qAMsk/Ualw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3I0A0dkMc7g+Eor3dh34PaohLTkF4s0OGcpfanWet3c=;
 b=xsHDfsVows7tvQeTK2CXR/I3c4tv6RKGm2Inb3tgEzAxQhMsNm4JwmemGhNMdmWHYmrJ4rR7JN+iJU/ZGAobK0O/AhsPLq7er766lD68MUNLCs0s+lvORih+Bo4QZs/q8D22pl0dd/oCczFGRKi8M3/F69zMY95Saro6Wn/QgP6ESAdiLe9XNAXfP4YBpAigo7gMXeuo8McTiNs1QTtrL/ZqsfR/eb/nUSRcoBV+YraFxuwCeHyDtup6dXTV3OiIKhgDD3omZsoXt6ql3xit34IEROes+D+5UQqUlFTuDdMEylgRbJmtYpphnjN6uvLpra1m+IeONcoqMkdaxZL7Yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3I0A0dkMc7g+Eor3dh34PaohLTkF4s0OGcpfanWet3c=;
 b=KLU1UjL8t4Qab2p1XW3pdqA15cuhakQ+kVuFZ+uKoDj7x7at2tvgO04UHm9YyHG1V9rS0gQxTmRlQ4hh7SfiErf9KNTrE45whvYYURGIrHHSWAXnur5jgPxekxuCj2NBE6grzO0bew2+3HrJ+UElr/fcrfsaqwoDMf/u0SRuHZg119gIraGtzs02WTmxmsM7m9+TCXHPUCcIR30nrmYY/6bPvv5Ph0IeWnWg/r/whuZ98xZk/l5sfenxkObyE2UETzMZOovhdUWI4sydreb3NzwUOPulQLQ9eFE04kmvtX9DkZGQLdlJ/0FzYze/0A8MmR24yvcBef3HMp0maUKS8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB5680.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 17 Dec 2026 16:44:12 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 16:44:12 +0000
Message-ID: <f90dbde3-9b55-459d-b34c-c786ffa77efa@siemens.com>
Date: Thu, 17 Dec 2026 17:44:11 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86: dovetail: Disable hard irqs before returning from
 faulting 32-bit syscalls
To: Florian Bezdeka <florian.bezdeka@siemens.com>,
 Philippe Gerum <rpm@xenomai.org>, Xenomai <xenomai@lists.linux.dev>
References: <01c74398-bff4-4e17-98b3-f5e1278651a5@siemens.com>
 <46061f390507043587b95b14d637902ff86387da.camel@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <46061f390507043587b95b14d637902ff86387da.camel@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0083.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1e::18) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB5680:EE_
X-MS-PublicTrafficType: Email
client-request-id: d04d8144-9977-458a-bf9a-379e6f703224
request-id: 021fb851-c69f-4d01-5e59-08df5c5cfad4
X-MS-Office365-Filtering-Correlation-Id: 021fb851-c69f-4d01-5e59-08df5c5cfad4
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|6133799003|55112099003|56012099006|261021123027099003|4143699003|261102123227099003|260925021311599003|261026121527099003|260925021911599003|261021121427099003|11063799006|260925022911599003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Hc4aFkeBthAt7bTdc+AO3Ou0MoQe0SwDP+7XF4cNhwe0+2DiHaZsFhiWCSsplgsMisFLncPGTAqRCSZ6JYhUGDS4WnsNU7LKS+Z2PA7GKISoJQ20llRvJPTYXsl2N8hth35lDeXi1ubgaIEL8kHHjYZ8F82l9w6CyrsMQXuC6kdfuseqSlryiPoGSNbJnnp79YkXiW3CHp/0W0q/D+UFkDZJaNqAF2f//5DShYAo903g8Ay1oPMDCbNGzIVbVpqaf+c/zBQ2UO4lnkPLI5j/rHGFmRUnmaiMSk0iXN88ahNtA+TjGY2pLjQdS510V1I/rgJzdXLEGPXeMzL4MHbcWi5h/gy/1zRCaUc0wHk77pFLRF8FtLS2BGPdKCLnFyusl1fq4/aZhABDtpn/GkISx5uS9P3CV1appAuZdjgvsK0HpwdPBz+QVyT2XQFr1YRQ4yCSutvGXcvr2z0E+lI1EiQ8M3wE2Q9gzHSb17r8c6QGXHJhQ2qBX0V1bpmW0X+eS5ffZHOd/7QXlf82bR272eLBiFX7AShYlF2hAWzuIukA8iNnpXc9NdvTeB8o+OR22Y5jkUgoP50N4V0SaM+bnLEVt8sX6kUJ3f8EuJkhrirCrEqTwhZLM4MWb9/svW6NkaMF1Dn8szF5BaLCYOSOgDgpKVSBgDeS5SHUVESvAEs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(6133799003)(55112099003)(56012099006)(261021123027099003)(4143699003)(261102123227099003)(260925021311599003)(261026121527099003)(260925021911599003)(261021121427099003)(11063799006)(260925022911599003)(261022075727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cytlT1NheHNxQjgyUlczSC9WRUd4MTZXMGQ1K0s3SDcxWlFzQ2Z1emNSQkRL?=
 =?utf-8?B?QXIxNGhtY3JyRGZVaWxjZ2MxVkRGQWU1eGVaQnNkVzM0TG1JOW1mU0JhaWE5?=
 =?utf-8?B?aXhjcENvNk1rUVdYQ2QyUGV1TzBhRjd1OGhyc3ZoU3dnUHlFdk81QkZHT0dp?=
 =?utf-8?B?YTVmRnpWVkRKbjNyZzJ5UXkzK3NWTmdxT05GV3hEVlRML3VDdjJ4RllmbDFQ?=
 =?utf-8?B?UGpjYW9hK2VSRHVTWHhrV0E5RmhrWWZ2dExvaURDUk9MVDZmanF1a2Iyazl1?=
 =?utf-8?B?S1BFeW9XZkJmdzZDbm1iSm0xQ1lzQXEvaE9aa2VTT3UyMmFNV3ZOamIzL0tv?=
 =?utf-8?B?dzJCSGg0aE96L1R1cE9haGVRdzJsVm13NFMrL3NoeFlWbWlrVUl4RTk0M05X?=
 =?utf-8?B?ek1wa0ZFeWI2NFpNNTIzSUlkSmsrRkpBeHd6VWlxb29XQU9Lcko3Q1g5QTg5?=
 =?utf-8?B?THR5WURpV1oxZ2F2VStCZm9mdGo2azFQMzhMYUUvVUpvQ1RaandSelNhUkxZ?=
 =?utf-8?B?cmpNL0lqUFlwVlZkb3NnYlZDSm90TU56L29ES0xlRWs2NzY3NUFuL1M0ZXBD?=
 =?utf-8?B?VVBhUDBpY2x3Ti9ZYmFnQUFMcWZtcDkrM1d3UG10eDVOdUN0Y3NlZmVncXgx?=
 =?utf-8?B?YllNUXJtY1VNMlplWjdwb3F6TFhsR3ZoQzJZMWI2YWIrNmZFb0FtQmFJbkZL?=
 =?utf-8?B?VjdlL2dNY092UVFoUkJaZEFvQ092cGJpVG5pb3U5UE9wbVc0amlmdnM0Mmp6?=
 =?utf-8?B?SWRNSHY2eTVwamd5RlY5dTdiSXBUaTBwV2RQYnVNV3B6VGE0cDZUZWFVL0o5?=
 =?utf-8?B?emV6cndHVWY4VTFPRk15bkJKbDlVUnJNWTNTOGN4UmJSL0h0SFJ1ajRNcTd0?=
 =?utf-8?B?N1Rnd3daakxvOTJKZVNocE9GSnZOZXAxLzl2eDIwV0dQYnZ4S3UvVzg2aG5v?=
 =?utf-8?B?aThZb1dHeVplQ0I3R1F2dDNISEZjM2lFZG0weVdtU0Y4L0J3aCtxblM5OElx?=
 =?utf-8?B?Z1FMUlI5Zk9uazBrT1l4c0QzNlFYbkMrV2tqT2xUM0NOREw0T0RoYXZsZno1?=
 =?utf-8?B?U2JnbjlXOEhQaWE5OGQzRG80d0Q5UDhiSTRvaXN2MkFUdjRpMjQ5eS9YekNn?=
 =?utf-8?B?NFE5bUkyUnUwMGpLOGhCdDkwdzBGWXVDeVp0TWZYNmNSTU02dm9IYWJaNk0z?=
 =?utf-8?B?Q3BGY0dDWjhJWHAycE0yVi9mVmZwNUc1L1FmcG9xczJrM05rUnloTlVWWVZ1?=
 =?utf-8?B?WnoydVVRSXA4Z0VVTEVQZ1dzS0FOS2pkV1lvN0F0RHNDSHBhNnJyRmZma29T?=
 =?utf-8?B?U0NnT3V0SXpsbis5RXkzRVlhNGV6b0xReDMrNlpsc2kwNks5WU9jaVE3aTg1?=
 =?utf-8?B?NkF6eDg3TThyMm1XREFEUWVPamhEcW96Z1BZRFRXeWx0MEF2SFZrY3Naa0x0?=
 =?utf-8?B?TUN0MTllYmJCUXY1WHNCTk4wUWZmbzg4dlo5T2tiYVk5c1djSUMxc2I0VWFz?=
 =?utf-8?B?alIzRWxnRFY1ZDFpYk44SmkyUTJ2aUxmOUpWNElpeDBIMnNTSEVwWVQrM2dv?=
 =?utf-8?B?MTQ2bmVaMFQ4M1lGVGpadmgzKzZjNXNydmpOd3h3SzZ2NjFLcy9lVUN6Y3FL?=
 =?utf-8?B?dmpVaWl5cGNWZDRHSExzcW9HYkJLRUw4cW43QTZuMGRCTVp0RDFLWUJSdlpO?=
 =?utf-8?B?M0ZJeXZGTVhYK3N1bVJZc1FjWkJHMHdFR0EvbktLWGZFY1ZadGdLTkhsR1JL?=
 =?utf-8?B?TmNHalo3cEtPMGREY051d1NvM0l5UkhySit3T1NvUEFZcW5TbkVRUE5Sc2M0?=
 =?utf-8?B?emVSSVlzTmJYZyt3ZkJLWHhDeEpoYUpiVDl0RTFydXg1RU5vTkMva1VFdVMr?=
 =?utf-8?B?bGRhVGdKaC94ZGx0dnRhcmRhRkdoSjJHUjlDM1NJVTQyVjRvdHpzMUp0R25j?=
 =?utf-8?B?VUVrMG1MMFV4VVVQTVBPU1VpOGFiL2NvUVFGckZmc2Y3ZS8zRFJZMDlLOWtT?=
 =?utf-8?B?djdHeDdtcW4zQ1FOWEJKY1d0UjM5amU4Z1dIU3lZTWliS0tJN3hsbFVqZjZk?=
 =?utf-8?B?emtpOWxZMmk3MHlPbHhScFlQQzkzRmZvS2JaUmsrVWI5cHc5OHQ4cUIwaDg0?=
 =?utf-8?B?SjhjOWg4QTQ1YlpJNkZFa3FoOUlZRkRabTk2RmMyNGZZYWxUMjlZVEtPL0l4?=
 =?utf-8?B?c0kybnVpRXdOckJNWDR5aWpPbTdHckZ0ekFGaS9adnczUlRKSEpUU0lJVTdQ?=
 =?utf-8?B?cmVVTW9td29oQXFYVXhTL2dhT2FJU0xsT0Q5RjJpUUZLeEN1c25XVVZkaUlX?=
 =?utf-8?B?c05LMG9JWGlQL2M0bEJmK0ZDODdKS2JjOC9INndSaGV2akI0R3hNdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 021fb851-c69f-4d01-5e59-08df5c5cfad4
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:44:12.6069
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g8AtpBbEMoHZO0ZoaFsvXkiIIVu2chc5T5yxObbzQU/W0XRlHnqvPa19Qjw7mqG7zeQeadTZ9sszJOtEv5InNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5680

On 17.12.26 09:31, Florian Bezdeka wrote:
> On Thu, 2026-12-17 at 07:30 +0100, Jan Kiszka wrote:
>> From: Jan Kiszka <jan.kiszka@siemens.com>
>>
>> The 32-bit syscall may stumble over EPP fetching from userspace and then
>> returns via the swapgs-iret path. That one requires also hard irq
>> disabling, thus local_irq_disable_full, to avoid corruptions via
>> interrupts hitting the window between swapgs and iret.
> 
> The exit code must be called with hard IRQs disabled. Clearly a bug.
> 
> Reasoning: What exactly is EPP fetching? All it needs is a hardware
> interrupt, no?
> 

Another typo: EBP - I think that is a syscall argument, normally in EBP,
here pushed to the stack.

> irqentry_exit_to_user_mode() has the necessary lockdep check, so would
> have been reported correctly.

...if hit during runtime. Probably need a syscall while having the
userspace stack pointer corrupted.

Jan

> 
>>
>> Reported-by: OpenCode:Opus-5.5
>> Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
> 
> Reviewed-by: Florian Bezdeka <florian.bezdeka@siemens.com>
> 
>> ---
>>
>> Changes in in v2:
>>  - massaged subject and commit message (was too late yesterday...)
>>
>>  arch/x86/entry/syscall_32.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/arch/x86/entry/syscall_32.c b/arch/x86/entry/syscall_32.c
>> index ed0324198676f..59a04d86aa1cd 100644
>> --- a/arch/x86/entry/syscall_32.c
>> +++ b/arch/x86/entry/syscall_32.c
>> @@ -330,7 +330,7 @@ static noinstr bool __do_fast_syscall_32(struct pt_regs *regs)
>>  		/* User code screwed up. */
>>  		regs->ax = -EFAULT;
>>  
>> -		local_irq_disable();
>> +		local_irq_disable_full();
>>  		instrumentation_end();
>>  		irqentry_exit_to_user_mode(regs);
>>  		return false;
>> -- 
>> 2.47.3

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
