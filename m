Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796279058;
	b=mqcr4jiwl4iwZOT/pOEwfSbFh1hPUVhC7DZovkwDtU+eA/G5ujHy9B1Z+1BNIQ89aDP4
	 QAniw+326wZfLH/ZTu2GyMwWSgvhQc+MttKmzhXaWllgDKP+y4jvwyMg4btkGvOe7+HUD
	 H8w4DTs4OikttTYZ1CaAdlstkXwJcHAxj+YAt2mvyrX+tfP39wfpfKi+6cJGeF4aA2soQ
	 sOT3Qsyf/bd/lfGSZKWnbs55RgqhmtT4fylcNIEE9SB781BYbmfbWrwb+UxXLV+kv8nTL
	 nOOHASPDGIzhHvhMvmqy1/H3w2X9PiS7KAuvsflCq3XdLqIjIG3M9XVGtiFM67pCPOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279058;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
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
	bh=Y9PmnThI/1r6dTVaHNnSEld+7Tes5IUNkXq2HFVI9v0=;
	b=W48uGT85NfYfHoUzAS5QPKHP9Pm7DBQHM2Jyeq6eebtsvKE90wusTWcj1prSdtakqYWi
	 OqIWPNhFbFLA8fz2+id/sH6pGWZ/OtQW/Ekof385hWcTqO6qvOTov03uHLE5Xm4wsbc9u
	 lKCno1VnzjR4LB/LrWajgSL5Qou784YY0ZVf0PQcJTF6kSB2doNM99ZFfp+ZyZoysMMZf
	 l4gL/2TIlNxdhUUXlNT6l/PCUBzapCRuJM7oPKajU7IwwGdGcVNr4UxGm1BFh6HMPV5JL
	 oEkEB+Ts8d2jD3ehZMTZb6H04fASC7d9NeIUbeAfe5do0ejQismRaO8gcWPlEJsBIJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=T5DSpvkV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.14
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013014.outbound.protection.outlook.com [40.107.162.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BD9606A32C
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BD9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=T5DSpvkV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aIhH2TZkEXEu6QRDWCabENK/NP8ACW1A2RZ+3FNjjQBSajcJgl0Jp97Of8OZWrr14HTH9o8ib17eflVcR/91UBtd+vX/wk2uqihHXVh6fHAMggbOVROW9cWzdjpTNeaFeA4QDtaOB1LoRDKWCdmmxLOfjYy0G/KHnfH95b5U0UPWI07kNWhwnHNMPmPPCY/0hjBYpfksF6Fk6WkNyXGw8xjpPYy3U/B0OjDfUNAdR1KETVnC4V70m2qdIatFrYzFHZ0OJDGxdPTcdzCiE9VRrMh5RWD+UMisyqFYYyTmT1bt490yFudtx3sdoILSnzIi8aj4xNGvspk0ymJF+15PGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y9PmnThI/1r6dTVaHNnSEld+7Tes5IUNkXq2HFVI9v0=;
 b=YagneYGwA7vOxxQKUmOrG3jLr3WS3BYWD2mT6P3EfZA8TRPs9iQ5jyQ9pskv/0XLh5LiY997xpQOMyUN+PiASZevy+Mf3oyanAbGTvlsLsnJhiticqV5aZv/mWaLIdunmF3I+ggUkQisunigekmfZchRyYQ58D2bA/3LwR26gs77aOZcYFyR84C/xbOHhT1ibQemSEnfaWDSSDP3ziRA3pNW1aJUivQ3Iz2JIaMbN+rLdR0tp+RwiqjTbKdRP8EfzzpCHM/aDRG2/SB/O0uxAINYKHUPTXULpSHqMhE9L8CskV9NyCRrI3Qoj++H6AKTKNNqL3aaKEz5gk0w9fYicQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y9PmnThI/1r6dTVaHNnSEld+7Tes5IUNkXq2HFVI9v0=;
 b=T5DSpvkVnvX9MbSXkBevVu8Ox02Zcodi6JuRXnyj/5KrXPOWQmQ58uLrsRphQTThzo6LbuX2+yIFJm9vX8tdbhDQ7l1zJvFMnMGGXpkc94AHkDQt8yqQxb2KJTZuJMe2PPBElZt6HHCWbF1VA7EhaSu1p7ECcFCy7B+vBFF8IKsIM5b+1sI8Q3YYazEKLdLr7xa5n6veuup6Op1TF5gCqt1oGBdPCXDdmtiBGFIXuPVcExNqJP2OEu2IFmNuovjr12GWotziASDpC/gSpwmwd8zvEN+odlj+RPmYJ7DSei/3vt5mAk8RA6/TPIbn3l3RoEdg9HAN+4dy8imRuBSJMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PA1PR10MB8538.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:44e::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Thu, 3 Dec 2026
 06:24:13 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 06:24:13 +0000
Message-ID: <4678c569-cbca-420c-aeff-e17b208e2dea@siemens.com>
Date: Thu, 3 Dec 2026 07:24:12 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] lib/alchemy: update documentation on thread personality
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 xenomai@lists.linux.dev
Cc: upstream+xenomai@sigma-star.at, Richard Weinberger <richard@nod.at>
References: <20261201205757.2921621-1-rw@kernel.org>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261201205757.2921621-1-rw@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0110.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a8::6) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PA1PR10MB8538:EE_
X-MS-Office365-Filtering-Correlation-Id: b20ef71a-281b-4eaf-1f9b-08df51060cae
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|6133799003|22082099003|18002099003|3023799007|55112099003|11063799006|10067099003|56012099006|5023799004|261026121527099003|261022105027099003|261021123027099003|261028144727099003|261021135927099003|261021121427099003|261102123227099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	Ozg0NObXU2f3MGlh84+D51MK0s5ZVfsJLhUROpIgfbw/ZZ6S1bYtYUzM0CK6UNQpKC729q414G+KdKEVnp0KvSY2UHBTboMfbJUIjWijSnx2DieKIbmhS6LwHn7rnisyvYRaYQ4xW9tC+SGjeMqMojFwzxuCP28oW0irSAEpOKN2J4EATJkmVvakuSYtW+nygQ6fBCtzCEi9+biJZdunxiSp0eZvmy5mAKuVKCqAhBGoyYTpysusNNMUnp4YuMxUeg4yzP7erKNFUC0wR56JXhmNPUbhctCCM7RTiH9OA+HI1U6vVcYUkt73D+4/ei5jvd7yuvAtXjB5uv3PEV6Eh7UlAG+eqtKLPBGqOCd6Pc0EF6XnuJJxoahGtjeGVM+05kl66Aby8ttGAeE5J7tr+6hfZyDcZjmH4NCarM2hN3nMsDc9EMeK4mWcQKhrQlbkqBnzbNHq8BJn4VELgEWQq1ir2PjDzAkbHF4Kmn77qlGMBjeQoaaLRBTdQ7iYS6sRpi+o75G8mi32AG1/TQycZYtIgIbY8dUO9BufwAGYg8GGyiIsM0SKwuhfUfiuxlkSsWjirp/99erNyGAL7M9OzgT27TYLvnnsTQVmimK02taXuybUgXRKQ7M2GkSKpFHXfp11rusjxNVOrbi5D+jn1UgEnPn5dDiAyCTSdz6uEmU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(6133799003)(22082099003)(18002099003)(3023799007)(55112099003)(11063799006)(10067099003)(56012099006)(5023799004)(261026121527099003)(261022105027099003)(261021123027099003)(261028144727099003)(261021135927099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dlg4bk9uTGUzQ2wzbFA4RUZrM1N5Z2Q4UUlwQVg1QWNXWDRnMHh5a1dCSjR5?=
 =?utf-8?B?OGhnclJPUkdTMzhYNmR6RitoSHJRaHRGZ1lUK1ZzaVA2cFJNdEJNT0JQYzlN?=
 =?utf-8?B?aG5kd1k4RjhQampjUUNXMXJhbmJNQmZCTTZpbzJ3NTZBNTFPcDUwanBSRS9h?=
 =?utf-8?B?YzdKVzI4ejRQYi9TbVd3WlNiV2kvbWVjOUNOaVIrbklWUGxERzVTTm1FVXdo?=
 =?utf-8?B?NmI2M2t1ZmZ2bjF4VWNGc3VrVGJ3VU1xOWswRGVab2hncWcvTjlRNklGa0Vr?=
 =?utf-8?B?VXAzemhScVNleWNIa2s4M0tiRzN6RUJ4UVdjb3ZERWV3aTVSYjVSNzZSNGFJ?=
 =?utf-8?B?R2R6TnU4dmFpWVc4T0JpMktlSmR5ZURTUzkraTRqVzMycmt2MVRRV2lNQVFK?=
 =?utf-8?B?U2Z3ZkJjdHNVMndFQy9meEFSbnViZVo1SW9VY1dNTWtFOGpEdmdMUm9ycnBp?=
 =?utf-8?B?SVU4RlNha1hOaTc4eFNWektwZEFMdnFVSzVhNUtWOHFLbUlTdWNSU0hmbFdW?=
 =?utf-8?B?dlo1L3RnVWM3Z2kxL0VmNktoeUJHNjlQeFYyRlZjN3VjR2kxdVBTWjR0alVP?=
 =?utf-8?B?YlVHcnVCRE9TRDJoL3k0endMV1dvcUVaOFhHZGVqbVNvYlF5dEpOTzgraTNI?=
 =?utf-8?B?cjV4NVI1YUZVZjhtUktBUy9pU2VUWUhscFpxVktJRTBaQk9rUWg2eWRRdGhU?=
 =?utf-8?B?eWFmZEFCREdlN0pPM0wxZHIyVEdWWjg1Z3hlQXhiNldnZmozZ1IyVHZFSFFU?=
 =?utf-8?B?YU91YUJ2akphZGNwY0V3OVZGTUo5WWJnejU0VUlBYW1HaEgrK0UyQkluYm8x?=
 =?utf-8?B?THpBUDRnMnJ4WmJ2aTM2MDNRTHhtemtyRlg1ZUQrMEptSHp6eGxqNGpyU1RY?=
 =?utf-8?B?c1AyQ3JPN21TQWVKLzVJa2ZrNWJmdHRVSFVjbmFNME1NUzhHZTJoUmRtSTVE?=
 =?utf-8?B?b1NVdmJNeXc4WEFZOFMzam5HU0VtQWwxd0NyNVM1RkgwdEphSlpqMUZXZjQ5?=
 =?utf-8?B?TEhaQjN6UXk1R0U3M1Jpa1pHSUpqN2pxU01TdGhQRmpEREJ1L0ZnRWwxNjZr?=
 =?utf-8?B?bG5JK28zQ2NzcitOTDFRQVliV0craTdTY2dJOUhDb25mTmF3eUpSQ1BBVHJl?=
 =?utf-8?B?NFErSVl1QlZGZ1RhNzZ6N3pIR2F3OEpVTDd3N3ljUGFlV3hvMlF1NGhZSkYv?=
 =?utf-8?B?TmxsTHVMVFQ1N1BOVFNxcUdlM1d1MWo1aU80L0hEZVZPeUovMDVlUGwrdnlL?=
 =?utf-8?B?RkJ6UExMZytHVXhEZU44eFBxQjNhbkZHSVZuZ0xxcVhNaXJQT2l4QzV2WTRB?=
 =?utf-8?B?eEhDekRSVXlJaC9mbFJTTHdDZ28yWHlWdElRcVRHaU1Lb2hNT3FYcnlTWHdR?=
 =?utf-8?B?MEQzeXlKMlVEa2xEVW41OVdtTTFaREk4Rm9TMzNobkQ4aU12ZkY1RVErVG43?=
 =?utf-8?B?TXB2THlVdnMxT0RlMzN3K2pFM2pNaGMyNlZwNS82OS9CYmVOa2NWTm5lbk9w?=
 =?utf-8?B?NnRZMFV1eDhIbkJ5elkrMldyaWxoOVdCR3VZZHB6WlhFV2JTZmNTV20yM1Jk?=
 =?utf-8?B?dzFiWW5qbEVrSnVUbGV6QXlQTXYrZEZOQkVPSkhSelBkajlNVjNCQkZieDZm?=
 =?utf-8?B?cWloUWYyUDZSYnR1ZXhpQ1Flb09SRnNIQ3VmU1A4S3hHZXYycHJYekVLbE1k?=
 =?utf-8?B?YTZSWUFjSzJKT2J6Vzk0WVpoZHg1TVArbDJuOElKdjdRM3dkZVJ2dGFZTlpl?=
 =?utf-8?B?amJKRHVaaHRjbWdLOE9ENmMwbFRvcyt0T3k5ZzBqdkYxb2JZVzBPSVFFT0c3?=
 =?utf-8?B?SG4ySWJSN0JXK0U4SE9FR21LUU40U3hqV1ZQRWt4VlViUngvbk95SGd6cTZu?=
 =?utf-8?B?OEZGK2NNZXozVWhoS25meXlwbTJ6MVZYNUNmUEhQU1FMak91QjRLd0VPdGE5?=
 =?utf-8?B?dXJ4ZW1qWG55UEF0MEV2SGhoMkVVVnlVaFVsS3huU2dMR1VNdjJiRmhJNFA5?=
 =?utf-8?B?N2RXN1NJdU5hUnFHb0hzc2dCN3RiT1VHRUdmSXpUYW1Tbm1CQmdSUGJwdVUz?=
 =?utf-8?B?NzdpTVFaa0xQaTJpRmplUThQZVp0aDVLbDBtNnc4aXM4MklQNEZsQlZSS1hp?=
 =?utf-8?B?V3o0bVdyaDkwWEx1WmplTVNKclgxNHFQZW9DdVFyMmtFeFdMdDRMSE5ScDFu?=
 =?utf-8?B?Yld5dkw5YkpZL0pZWlpCZjZDZFVaZUtTS2Nrdk1OaHQvaS82NmNWTWZ4cmJr?=
 =?utf-8?B?UHBKUGVoak1GekU1Q3RFNXV6bU8zay9MbWo3czBzRUNiNGRJblBtWHpMbVFu?=
 =?utf-8?B?LzF1WEh3dUtHcjBQRG5zeHZLUldWSy9qRnBCSmtpeitvcW5JT3VDQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b20ef71a-281b-4eaf-1f9b-08df51060cae
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 06:24:13.5325
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UjN0WD1G3uk3Z0a6Un9NgI8WNkYULeO/P/1cmB2YTA2Ow+IxKas4wLboNImO34v7shGIaKItat36QgEtymgtTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8538

On 01.12.26 21:57, Richard Weinberger (sigma star gmbh) wrote:
> From: Richard Weinberger <richard@nod.at>
> 
> The documentation says that many Alchemy services can be called from
> a Xenomai thread. This suggests that any thread personality works,
> e.g. a Cobalt/POSIX thread. In fact, most Alchemy services work only
> when called from an Alchemy task.
> 
> Signed-off-by: Richard Weinberger <richard@nod.at>
> ---
>  lib/alchemy/buffer.c |  8 ++++----
>  lib/alchemy/cond.c   |  6 +++---
>  lib/alchemy/event.c  |  8 ++++----
>  lib/alchemy/heap.c   |  6 +++---
>  lib/alchemy/init.c   |  6 ++++++
>  lib/alchemy/mutex.c  |  6 +++---
>  lib/alchemy/pipe.c   | 12 ++++++------
>  lib/alchemy/queue.c  |  8 ++++----
>  lib/alchemy/sem.c    |  6 +++---
>  lib/alchemy/task.c   | 14 +++++++-------
>  10 files changed, 43 insertions(+), 37 deletions(-)
> 
> diff --git a/lib/alchemy/buffer.c b/lib/alchemy/buffer.c
> index b9526304d..dc031792b 100644
> --- a/lib/alchemy/buffer.c
> +++ b/lib/alchemy/buffer.c
> @@ -203,7 +203,7 @@ fnref_register(libalchemy, buffer_finalize);
>   * registered buffer.
>   *
>   * - -EPERM is returned if this service was called from an invalid
> - * context, e.g. interrupt or non-Xenomai thread.
> + * context, e.g. interrupt or non-Alchemy task.
>   *
>   * @apitags{xthread-only, mode-unrestricted, switch-secondary}
>   *
> @@ -425,7 +425,7 @@ out:
>   * of this service.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @note A short read (i.e. fewer bytes returned than requested by @a
>   * len) may happen whenever a pathological use of the buffer is
> @@ -665,7 +665,7 @@ out:
>   * upon return of this service.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   */
> @@ -914,7 +914,7 @@ out:
>   * the specified amount of time.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   *
> diff --git a/lib/alchemy/cond.c b/lib/alchemy/cond.c
> index 4409e3f5b..dbed500eb 100644
> --- a/lib/alchemy/cond.c
> +++ b/lib/alchemy/cond.c
> @@ -96,7 +96,7 @@ static struct registry_operations registry_ops;
>   * registered condition variable.
>   *
>   * - -EPERM is returned if this service was called from an invalid
> - * context, e.g. interrupt or non-Xenomai thread.
> + * context, e.g. interrupt or non-Alchemy task.
>   *
>   * @apitags{xthread-only, mode-unrestricted, switch-secondary}
>   *
> @@ -357,7 +357,7 @@ int rt_cond_broadcast(RT_COND *cond)
>   * more valid upon return of this service.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-only, switch-primary}
>   */
> @@ -458,7 +458,7 @@ int rt_cond_inquire(RT_COND *cond, RT_COND_INFO *info)
>   * the specified amount of time.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   *
> diff --git a/lib/alchemy/event.c b/lib/alchemy/event.c
> index 8ba76f333..4b21b000f 100644
> --- a/lib/alchemy/event.c
> +++ b/lib/alchemy/event.c
> @@ -37,7 +37,7 @@
>   * user-defined event flag.
>   *
>   * When a bit is set, the associated event is said to have
> - * occurred. Xenomai tasks can use this mechanism to signal the
> + * occurred. Alchemy tasks can use this mechanism to signal the
>   * occurrence of particular events to other tasks.
>   *
>   * Tasks can either wait for events to occur in a conjunctive manner
> @@ -158,7 +158,7 @@ fnref_register(libalchemy, event_finalize);
>   * registered event flag group.
>   *
>   * - -EPERM is returned if this service was called from an invalid
> - * context, e.g. interrupt or non-Xenomai thread.
> + * context, e.g. interrupt or non-Alchemy task.
>   *
>   * @apitags{xthread-only, mode-unrestricted, switch-secondary}
>   *
> @@ -379,7 +379,7 @@ out:
>   * return of this service.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   */
> @@ -583,7 +583,7 @@ out:
>   * the specified amount of time.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   *
> diff --git a/lib/alchemy/heap.c b/lib/alchemy/heap.c
> index 140fdc656..80ee3e29b 100644
> --- a/lib/alchemy/heap.c
> +++ b/lib/alchemy/heap.c
> @@ -204,7 +204,7 @@ fnref_register(libalchemy, heap_finalize);
>   * registered heap.
>   *
>   * - -EPERM is returned if this service was called from an invalid
> - * context, e.g. interrupt or non-Xenomai thread.
> + * context, e.g. interrupt or non-Alchemy task.
>   *
>   * @apitags{xthread-only, mode-unrestricted, switch-secondary}
>   *
> @@ -409,7 +409,7 @@ out:
>   * return of this service.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   *
> @@ -639,7 +639,7 @@ out:
>   * the specified amount of time.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   *
> diff --git a/lib/alchemy/init.c b/lib/alchemy/init.c
> index c3da26eb8..80fba2488 100644
> --- a/lib/alchemy/init.c
> +++ b/lib/alchemy/init.c
> @@ -40,6 +40,12 @@
>   *
>   * This interface is an evolution of the former @a native API
>   * available with the Xenomai 2.x series.
> + *
> + * Throughout this API, an Alchemy task is a thread created by
> + * rt_task_create(), or turned into a task by rt_task_shadow(). The
> + * xthread-only and xthread-nowait tags refer to Alchemy tasks: other
> + * Xenomai threads, such as Cobalt/POSIX threads, are not Alchemy
> + * tasks and may not call these services.
>   */
>  
>  static unsigned int clock_resolution = 1; /* nanosecond. */
> diff --git a/lib/alchemy/mutex.c b/lib/alchemy/mutex.c
> index 6bec2d9bb..1ae77dcd7 100644
> --- a/lib/alchemy/mutex.c
> +++ b/lib/alchemy/mutex.c
> @@ -96,7 +96,7 @@ static struct registry_operations registry_ops;
>   * registered mutex.
>   *
>   * - -EPERM is returned if this service was called from an invalid
> - * context, e.g. interrupt or non-Xenomai thread.
> + * context, e.g. interrupt or non-Alchemy task.
>   *
>   * @apitags{xthread-only, mode-unrestricted, switch-secondary}
>   *
> @@ -286,7 +286,7 @@ out:
>   * of this service.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-only, switch-primary}
>   *
> @@ -492,7 +492,7 @@ out:
>   * the specified amount of time.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   *
> diff --git a/lib/alchemy/pipe.c b/lib/alchemy/pipe.c
> index a266a380f..17bbdc82b 100644
> --- a/lib/alchemy/pipe.c
> +++ b/lib/alchemy/pipe.c
> @@ -42,7 +42,7 @@
>   * byte-oriented streaming mode from real-time to normal Linux
>   * threads for optimal throughput.
>   *
> - * Xenomai threads open their side of the pipe using the
> + * Alchemy tasks open their side of the pipe using the
>   * rt_pipe_create() service; regular Linux threads do the same by
>   * opening one of the /dev/rtpN special devices, where N is the minor
>   * number agreed upon between both ends of each pipe.
> @@ -69,7 +69,7 @@ DEFINE_LOOKUP_PRIVATE(pipe, RT_PIPE);
>   * @brief Create a message pipe.
>   *
>   * This service opens a bi-directional communication channel for
> - * exchanging messages between Xenomai threads and regular Linux
> + * exchanging messages between Alchemy tasks and regular Linux
>   * threads. Pipes natively preserve message boundaries, but can also
>   * be used in byte-oriented streaming mode from Xenomai to Linux.
>   *
> @@ -77,7 +77,7 @@ DEFINE_LOOKUP_PRIVATE(pipe, RT_PIPE);
>   * opened the associated special device file yet. On the contrary, the
>   * non real-time side could block upon attempt to open the special
>   * device file until rt_pipe_create() is issued on the same pipe from
> - * a Xenomai thread, unless O_NONBLOCK was given to the open(2) system
> + * an Alchemy task, unless O_NONBLOCK was given to the open(2) system
>   * call.
>   *
>   * @param pipe The address of a pipe descriptor which can be later used
> @@ -126,7 +126,7 @@ DEFINE_LOOKUP_PRIVATE(pipe, RT_PIPE);
>   * - -EBUSY is returned if @a minor is already open.
>   *
>   * - -EPERM is returned if this service was called from an invalid
> - * context, e.g. interrupt or non-Xenomai thread.
> + * context, e.g. interrupt or non-Alchemy task.
>   *
>   * @apitags{xthread-only, mode-unrestricted, switch-secondary}
>   */
> @@ -421,7 +421,7 @@ ssize_t rt_pipe_read(RT_PIPE *pipe,
>   * return of this service.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   */
> @@ -637,7 +637,7 @@ ssize_t rt_pipe_stream(RT_PIPE *pipe,
>   * the specified amount of time.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait}
>   *
> diff --git a/lib/alchemy/queue.c b/lib/alchemy/queue.c
> index 0dba63f2b..76941dd6d 100644
> --- a/lib/alchemy/queue.c
> +++ b/lib/alchemy/queue.c
> @@ -183,7 +183,7 @@ fnref_register(libalchemy, queue_finalize);
>   * registered queue.
>   *
>   * - -EPERM is returned if this service was called from an invalid
> - * context, e.g. interrupt or non-Xenomai thread.
> + * context, e.g. interrupt or non-Alchemy task.
>   *
>   * @apitags{xthread-only, mode-unrestricted, switch-secondary}
>   *
> @@ -793,7 +793,7 @@ out:
>   * return of this service.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   */
> @@ -953,7 +953,7 @@ out:
>   * return of this service.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   */
> @@ -1159,7 +1159,7 @@ out:
>   * the specified amount of time.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   *
> diff --git a/lib/alchemy/sem.c b/lib/alchemy/sem.c
> index e88c6e4d6..f25f74262 100644
> --- a/lib/alchemy/sem.c
> +++ b/lib/alchemy/sem.c
> @@ -167,7 +167,7 @@ fnref_register(libalchemy, sem_finalize);
>   * registered semaphore.
>   *
>   * - -EPERM is returned if this service was called from an invalid
> - * context, e.g. interrupt or non-Xenomai thread.
> + * context, e.g. interrupt or non-Alchemy task.
>   *
>   * @apitags{xthread-only, mode-unrestricted, switch-secondary}
>   *
> @@ -361,7 +361,7 @@ out:
>   * return of this service.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   */
> @@ -536,7 +536,7 @@ out:
>   * the specified amount of time.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   *
> diff --git a/lib/alchemy/task.c b/lib/alchemy/task.c
> index 73844d34a..0ab2b9335 100644
> --- a/lib/alchemy/task.c
> +++ b/lib/alchemy/task.c
> @@ -389,7 +389,7 @@ fail_syncinit:
>   * registered task.
>   *
>   * - -EPERM is returned if this service was called from an invalid
> - * context, e.g. interrupt or non-Xenomai thread.
> + * context, e.g. interrupt or non-Alchemy task.
>   *
>   * @apitags{xthread-only, mode-unrestricted, switch-secondary}
>   *
> @@ -563,7 +563,7 @@ int rt_task_join(RT_TASK *task)
>   * @return Zero is returned upon success. Otherwise:
>   *
>   * - -EINVAL is returned if @a task is NULL but the caller is not a
> - * Xenomai task, or if @a task is non-NULL but not a valid task
> + * Alchemy task, or if @a task is non-NULL but not a valid task
>   * descriptor.
>   *
>   * - -EINVAL is returned if @a cpus contains no processors that are
> @@ -661,13 +661,13 @@ out:
>   *
>   * Set the calling thread personality to the Alchemy API, enabling the
>   * full set of Alchemy services. Upon success, the caller is no more a
> - * regular POSIX thread, but a Xenomai-extended thread.
> + * regular POSIX thread, but an Alchemy task.
>   *
>   * If @a prio is non-zero, the new task moves to Xenomai's real-time
>   * FIFO scheduling class, aka SCHED_FIFO. If @a prio is zero, the task
>   * moves to the regular SCHED_OTHER class.
>   *
> - * Running Xenomai tasks with zero priority is useful for running non
> + * Running Alchemy tasks with zero priority is useful for running non
>   * real-time processes which may invoke blocking real-time services,
>   * such as pending on a semaphore, reading from a message queue or a
>   * buffer, and so on.
> @@ -810,7 +810,7 @@ undo:
>   * @return Zero is returned upon success. Otherwise:
>   *
>   * - -EINVAL is returned if @a task is NULL but the caller is not a
> - * Xenomai task, or if @a task is non-NULL but not a valid task
> + * Alchemy task, or if @a task is non-NULL but not a valid task
>   * descriptor.
>   *
>   * - -ETIMEDOUT is returned if @a idate is different from TM_INFINITE
> @@ -1127,7 +1127,7 @@ int rt_task_same(RT_TASK *task1, RT_TASK *task2)
>   * @return Zero is returned upon success. Otherwise:
>   *
>   * - -EINVAL is returned if @a task is NULL but the caller is not a
> - * Xenomai task, or if @a task is non-NULL but not a valid task
> + * Alchemy task, or if @a task is non-NULL but not a valid task
>   * descriptor.
>   *
>   * - -EPERM is returned if @a task is NULL and this service was called
> @@ -2147,7 +2147,7 @@ out:
>   * the specified amount of time.
>   *
>   * - -EPERM is returned if this service should block, but was not
> - * called from a Xenomai thread.
> + * called from an Alchemy task.
>   *
>   * @apitags{xthread-nowait, switch-primary}
>   *

Thanks, applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
