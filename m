Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900926;
	b=jV36sNVttWO+IDlJhXF18PwdekfFSJEDezInogycNV052O+EDPBkRrPkuVm91Q+Ixx/G
	 n6cnEXtAByQtkOhP5AUCmLgH/Bvv/bRl2l3LW1ABGcDC1QgR9D9QcgqQQwbrXpj3NVEBq
	 UT9GEcgRvcGH88y68C14SZIhOXgs55Tdth7MZ1m+tTY1EuI7rqNxVBdzs4VKFFyEeFxnY
	 VfERPxgZ4t9tIWYHrrsFfAScQ6xeSI5AlAI8j7bxBSteDqp7SWFwYDnV1T0AQNGZVRlAj
	 p9WOQZUUmCXoN8k04wTMvQzJu9Ujp8WcXyLwOluBFdfak0LJv5zMcjimK3rZ5RMPrfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900926;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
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
	bh=19VB0dHKbbLcSh8ke7KDpFbuzgGZDV/dQf1f08a2az8=;
	b=bnwnshbUBYrIstnkMy16313CRZSDh9J8bx25GBy1+hsusZgf9b/yxRqQZOJuts9gtG2u
	 nIwLf1wPFLS6nyr0wGV0/OjqtL4kIh27WbNQ5ZRyDDqZEljsmTXUwlS/qUdrzWXHyzdFe
	 XomfZPY5J0O1SMhMvgSXnJeH6upxXl7MJdtrQM6+oS1fDYPYhQSfn1phFDBN9GzA02fET
	 +X+aMoaDHXgEMqnVIQkdnhnWAY2HpTESsMukWsPiywE2umJYxTygJKPkeWyWtd2DDc8XI
	 V6kkNklFRoT75dDseSlHo1aDvOPyYwVroOQHqz2DvxGbGGK2wGhPFMEimLueQ/oWeKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=dPTeqc0a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.42
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012042.outbound.protection.outlook.com [52.101.66.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3236606A325
	for <xenomai@lists.linux.dev>; Thu, 10 Dec 2026 11:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3236606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=dPTeqc0a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GJY7QceL3zhGYKbzI1N2nqbypLuE9zftR6kkCxaRQXxKSwKxXtpV3vsrZM5nru3EksyrVmSNli9G5zLeQKgVGEvtyI8YIEFzoO0d/XbiCZIsOZowsy50Md3Sj8kSfaTscL/3TSXUupqJJbA4GKVwA0xGROnoZ8lqBt9ZWsnvu/7AWkKI4iiif7q9+pnQRV7SWAeZ0eyYQouw1RbW+tp0e65pSXeRLkaKRYHazYnv9/8CLwcoQQfq5RZImNOqOiE20TNz0tVs33EZvzNee85M/Fi8qe15NP81FKVK3ql8st/gQ4fo06TJYtyEJsvzX1kHKTcOfLdCafdTcCqOrQGtYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=19VB0dHKbbLcSh8ke7KDpFbuzgGZDV/dQf1f08a2az8=;
 b=HudHjh0IR7uYPnTr4G+iwguGDyrFOnk4OKRtnVH5JVCE9CJYrCrzETjupE07GzmItoR4CMGdV+qeaPVmnoNiHgTHVrlQ02Flty7VZTofglj9EK6WFxYD8szBKASUV9xVvG7n6dnP7a6/U/c8e8A2C7kRAiqXxmg0uP2IfuFwk3wlFvLEggPmLeQXWdqhP7m8Vqs4/SB5SdUXR8JXlTEdVc8M+f06CHiBAxhuw203o3Q4XEsGyRf17MbczL/8+0uPkfPSGKY8KtbxbZOy2IRRKW+O9ZG7nc1N7g838lB9l3Jf9hR9vO2PjX9I+3ai7+jYF50afoiy7RilXkwEEQQPcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=19VB0dHKbbLcSh8ke7KDpFbuzgGZDV/dQf1f08a2az8=;
 b=dPTeqc0atexcklqq8mPYJcyFEmSSz6zPPun0JVwvNEnoiPBx/UXrm4kpEHi2XxRU9519CZv51oPdoSnxfsfQl4wACD8zzXBdtSaUoUozQg0EIvliDlEzfeKuN6ufoTamN7HUV15+ybmKiQPU30Zz/c1KoKCaY5OyR32gizg5Fci3m5gtDPcsKhJs93VwT1V0gGKeIf8Tfa0QYhzJLy+YsmolaTikw1GCb0MohKf41y91ArNPQ5tWt1wPEbSbu0mUlP4hurodZN6lwtpM1uhV6extv1EBzDUe6JPJx238i09VxiJHXOQXsMPPvvDIfDC42dCXKaPsWIp0qEZgAeaXrQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PA1PR10MB8406.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 11:08:43 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:08:42 +0000
Message-ID: <4ebd9a2e-2e0f-4692-948a-faa9f2022025@siemens.com>
Date: Thu, 10 Dec 2026 12:08:38 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] cobalt/sched: Fix double charging of SCHED_QUOTA
 runtime
To: Guangfeng Wang <guang_feng_wang@163.com>, rpm@xenomai.org
Cc: xenomai@lists.linux.dev
References: <20261209071834.35980-1-guang_feng_wang@163.com>
Content-Language: en-US
From: Jan Kiszka <jan.kiszka@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261209071834.35980-1-guang_feng_wang@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MN2PR15CA0054.namprd15.prod.outlook.com
 (2603:10b6:208:237::23) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PA1PR10MB8406:EE_
X-MS-PublicTrafficType: Email
client-request-id: 92f32850-4658-48eb-ad8a-eeed5b265029
request-id: b50c278d-29f2-438f-7a03-08df56adf374
X-MS-Office365-Filtering-Correlation-Id: b50c278d-29f2-438f-7a03-08df56adf374
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|6133799003|55112099003|18002099003|11063799006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|56012099006|261021123027099003|261009223027099003|261102123227099003|261009221227099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4vEmHsN/ZynLqcDm4kaF1t4j7HehFmYp63yk5b/bHIFNObDGfSs1BqS5WhjbfmURtMMSmy6pqGs0WYt681E8er6+HOhFX9P1hWA6vdxtY2zCL0wpajEfXIZRdGwzw0OCDm6igFchfDFQ3iZ/z1I8grVUvswF9Yf+/iSDyS/WT3riHGeGZD8nT86nknWspv68qsNyxmXfgY2w0kYT7artUb82qeJOHzpB/dvxuCgSz0p7yvSbTlIqDxejEjYgNA9wg5iIDEf++PypHMEwyFtGwjV2K9z7Dxo+oGN/I3RifD61YM31Q+cPx27qii9ihb8GO9kCR3JFAxlsV5293+ApcsQ1wIlGZ02vdj1Y7Z4Yw+Iiqies5XmzhpS0Rbq+lEEZ9J2ctWtHy4fC0RM/Fyat7Rd7gBoJ2HcZWgD2VP5L/NlvnMsZBGzO8GGokqnrjRet7aXn9R+ZaIoqOag8AfwIbELSvpMPHDljx/NPa0moC4idovq9gxx+70TjZ+Dn0JjXIz8qZ8LsnlqBkw75nP1Og+XA1K/CvU3iq47wFTSJa5tEv7RDjn8W1FkIXpbGJPIoZSr1Trba4FZBSRZ4UV+ul+W/1Df8Igbiiq4Lgizjn2sh12U7tg1CGJaQMRBIfQGs
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(6133799003)(55112099003)(18002099003)(11063799006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(56012099006)(261021123027099003)(261009223027099003)(261102123227099003)(261009221227099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bytKVUthc2lzY1dqR0NMZFF2RFczZHM3YWtTTWpIMDNxaTdwOHpZY1lEZXRY?=
 =?utf-8?B?RURDR0ZsSk1jNldXN2tBbWdQdVN1WGVFUTJqZXdSL0JHaWZyN0JZN3Z5RVFI?=
 =?utf-8?B?WWZwTHlDejJ2Y21wVjVURldHSyt6NThvOG1lbTc0WVlGbkd5Z3hnQUoyVjNW?=
 =?utf-8?B?dXkvbU9kSTF0UTdTUmhvaWFOWkQ5dHZVSmtlbjdEaTB1aVVrNW4yK0FYYW52?=
 =?utf-8?B?Z3dKVVJ6WlcvTHNZNFo3LzlPc3F2dEg3ajZUL3lZS3BwZ3dSUXhUdTdRT0tz?=
 =?utf-8?B?STZHYkRQMnhiUnR5V211OTF6aFh5Zk1LbEV2cW5jUFVYQkk0QnZMMTNLUklM?=
 =?utf-8?B?WklNWllxaUVJbm1BcUUyWU1jaXBqby8vT3R3RThkWlROZ1VHTDN5U29MS1Bt?=
 =?utf-8?B?Umg1UXlZV0NGNkxZMXZQSTBabTZ0RkcrSFRpQkI3aXA2NVZkeGtzRExZaHd4?=
 =?utf-8?B?ZFhPSXVnYmd4a0pEdU9mV01hUEJyU1dkVERWNDYwU2FEOXBEK3Z1NkRQVU5H?=
 =?utf-8?B?VnJKOUVDQmlTUCtBRzhFVStVMGpDVUhrNngzY0ZROTgzYmQvenFpOUJqQUo2?=
 =?utf-8?B?Y0w4OFg3VXVVVHVIcTA0QXd1RmNvNlBFYXlDMmx1c285cy82SXBpTHN5czN4?=
 =?utf-8?B?c3JRYzg2VGJidjZ4cFV5VzBQNnpENU9VSStGckRkZ2t3bmRIa1Y3OVNpODRt?=
 =?utf-8?B?d3dUcVdSOHdjYkt4MnY0OTBCcElsYVNrV3lyVERHR1pxK3ZpZWsxOWxMZlRn?=
 =?utf-8?B?U2taSFFJVmcyNVlxWGxxdXg5LzRtTXlCcTFJWTRKQ2NxYlNVS3J1TU1NdlVa?=
 =?utf-8?B?SUZ5UTZVTi9JWU1BUVUydlhNNG9ZNU04NXM3RnNFUStKTWpKWUM0Vmx0eDdW?=
 =?utf-8?B?dEl5UkJMcEFNU3ZpWjMzNzE0T1RtUFpMckwvSms1Y1JJeFN4cURvYXByQ3dj?=
 =?utf-8?B?VWZCRmNIYVhxQjYzZDNTR2J2M3BmTE1yamZUSFF0Y0FXRjkzRnZ4S1lSNCtt?=
 =?utf-8?B?MHdpQXdYbDQySDRXZHNPcHlIcjJlMHVPcVF2UmFBdVNCTHZGVTJHNWUwZi9X?=
 =?utf-8?B?dXZsMXhnVmd1ZHprb0lPVU9lQTBiNzBHSDBpWWxZWEdQYVg2cG5xY3BCUUZJ?=
 =?utf-8?B?N1BGRStZNmg4R3BTcFhYM1JFOEpkd2xiRmllSGsxcHF2SkRMMTlWRkRLQW9G?=
 =?utf-8?B?ck9XUjhGRWIwb09IZUl1RGxURU94VzNxblkwaG5BcC92eTdCeXQ4b05WUWNw?=
 =?utf-8?B?cFcyK2ZSN2FUL3VUanpRL3l1ODJwdlJmS2lpT0N2dkxFZkhxb2lGYnhZTi9Y?=
 =?utf-8?B?ejBOazZjYkkzaHpMVko0RXVRbjZsdEdqTi8yL2l2S0l6UGN0QXI4cElQUnRS?=
 =?utf-8?B?ZWpkcytMdnJpUng3OFRySCsyemtMUnFnbTllSE1ZcmxGeVQ4b05HQXZiczQ5?=
 =?utf-8?B?YWVONUtMSVlDcGpiQ0JOQ2FPbis0TFR3UUQyMnE3VTRGZ3hRWGdvL3BXWVBk?=
 =?utf-8?B?aGZEcE1ucDlNUGd0c2FIdEJkeFJjVHYyb3oySXkvQTJkV29SeEJaTk1EMGpZ?=
 =?utf-8?B?bHdQYzNIUlJTSWJlTkFuRjc4MmMzOXdCekhkVlJMVGRNcDlFQzRFaFp3TElY?=
 =?utf-8?B?U3pqZDg3d3lsZXVISGpVVXpjTFhQN0RxVUtWSkFsTU1RRUdVMEhBNGlPc2I5?=
 =?utf-8?B?VUgxRFUrcnFha0twY0ZReWMveUxGL3lCb213RXluVmNDaVk2Sk96clhGMkQ3?=
 =?utf-8?B?TXZPNkU1V0JTWTJIalVYNklqNmphSk1MZkZhOVdDb1duU3ptV2I5OGFhS0dV?=
 =?utf-8?B?c2RXYkd1aXozNXc3eUtqTTVabEs2bno2R3RVQk13dFpQamhTd2VMa01kbjlY?=
 =?utf-8?B?M1NDRTJJbDd1MWhKbVUvMmNVMVBibk9pU25lWHNLWk8yRWk5ZHh6c0dOMjRo?=
 =?utf-8?B?SUo0WUtnM2ZTNUdqL1NFMUJaV1c0L0dwNXNKTjluMFJjUkVpT2UxVXZMcDZa?=
 =?utf-8?B?Mmk5NW8rMGNhdW1vajlzK0xKUDNNc1AxZ3hyVUs1N001NllPSWk4cWJzMEFm?=
 =?utf-8?B?SlFDclpqa2czS2RkbS9POEZ1STJqVGp2akZKSkJMekgyb3NrMnRDTjVjU2Ra?=
 =?utf-8?B?SElZNExuSnBSV1pTa0tPL3NpYTZvdWxKMmJTcWh2TFlSVlRkalVBM001bE5B?=
 =?utf-8?B?YWFVeTMyNjd2bm1TbXo2NGtrUTNUNWdtNC9VV2NQRCtHVTBPYk50VVJVSjM3?=
 =?utf-8?B?eHFqc2dXQ244cEV3elg0anhkYWN1N0RqcWZzZHlqSWRLd0c1QjJ5RG5DTzdN?=
 =?utf-8?B?MHlZbkNlUVIrQzAxY25KeVNyZGtrTTBVa2E3elQyUmtoVTJXcUVhUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b50c278d-29f2-438f-7a03-08df56adf374
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:08:42.5573
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y0NySNUMJGr64czbU5hoFyBy3nhxrpGy+Ry547EkgekNOdnMpdnTr9RenMTKY9Hz7lhj2Zvpu+xDwzdbGq6U8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8406

On 09.12.26 08:18, Guangfeng Wang wrote:
> This series fixes a runtime accounting issue in the SCHED_QUOTA
> scheduler and provides a test to verify the fix.
> 
> Test results with a quota of 60%:
> 
>  Kernel     Baseline    Observed   Result
>  Unpatched     59.8%       30.4%   FAIL
>  Patched       60.0%       60.0%   PASS
> 
> Patch 2/2 is for testing purposes only.
> 
> Guangfeng Wang (2):
>   cobalt/sched: Fix double charging of SCHED_QUOTA runtime
>   TEST ONLY: smokey: Check SCHED_QUOTA runtime accounting
> 
>  kernel/cobalt/sched-quota.c                |   1 +
>  testsuite/smokey/sched-quota/sched-quota.c | 381 ++++++++-------------
>  2 files changed, 145 insertions(+), 237 deletions(-)
> 

Thanks for looking into that, but SCHED_QUOTA has much bigger issues,
see e.g.
https://lore.kernel.org/xenomai/20260620161531.422484-1-rpm@xenomai.org/.
I have backports queued locally, but I ran into inconsistencies over X3
while testing them - and then lost track.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
