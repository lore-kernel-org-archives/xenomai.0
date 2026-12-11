Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002909;
	b=udWY49R5gW1kZqTK0ucjSY+AT21xw3ZMTxSfBDv77+D64biQHSzROKty0/tBlbyAjBiw
	 CzIRwcnCJ1XS9OmwnGtII+KKpZmBxfAm+buqefEOaS/gT7CFzbIDul+dEqruIeqdUg3Vm
	 xpihPQ2CBPPLM6nT2bpgBzmXE8ZRx1mAqmwFIGN0BwSnBS56T6QWEOkma0Co+IbTsukkf
	 KveBMqPDaeXzjM+h58WbFtltPX4JrtVigYrQ9ZmGol1ShI/6iv2Ywh2D9xq4YXbyaZSep
	 b7JI7dZm0mLwDU625dAWO3A2R1CtLNP5ynCazZZqnraEj9UEhAS4T2v5jlzxpa/mvKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002909;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:Cc:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=poz/qEFRlcnMqLV2kHqwu/WQnLKHsjeMtiWG3ukIelI=;
	b=1UYXZIcXwad1zFee7rDJQkIVrfMhVay9G6GYS6Qctzj48loFX9kiCfO5Bn50HNWUIhGM
	 my1FQTmsM1fSdaiPyNCuNbj1a/178jrN2Csd2huwVgju3NvMxjqo6Vhlf/Ex26k3CjcuX
	 myqxC9Qg8Un0cqN3fiQUy4KQTRtx0nzJcaHD2L86+TGLJh0Qd1750xGvOvjh7u/Ucd0D2
	 SLeBJdeP/885Bnpq6OwnMLarLi/fw1M5JiKkFfgK5SzZ7G3OtLzoacX9AHNpBPNSxZLca
	 0v/wJOB2rZPqJ0ooKjhoZKGdf2/i0Elbmk+lcwEMWgkHfgt6NILU4iohzShnb+boC7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=DIfbLQss;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.19
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011019.outbound.protection.outlook.com [40.107.130.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8034606A329
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 15:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8034606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=DIfbLQss
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k4m/bJEtXlGDoK5+WTgsuEF0U1lNq7WEn5bsQR6+WooiUK5GP+ZxGzntPhvtpgrCISM7OIYsQtyBtCSJJ3UoQZpGOevu14QWicBAdAL4pDHbUX/HmgauOnbnLr2EoGc2kHAE1Qd8Je6PrHEXnm7AjaMRWNrRHGvlfmJb2yULwtsiPskBIzcFnAtURO+/8AOwXbi6+xEfr21+yj9XdnxVxU+PCIzuj45f36THq9Armuff9ugnTCE7+qI+s5FZ4KjRoW3WB1169IAitfZa8PrxnHfjSWgYE+TTIAvgZB9iWmVU8IljH/+HaGYan9rLHd3KD62f8EqgCykz6Vpha40L6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=poz/qEFRlcnMqLV2kHqwu/WQnLKHsjeMtiWG3ukIelI=;
 b=Tlatkv1pLf4f1eegcfBgh2758P48STfcU8AFSmc40Upn7WkLTUv0+DSktBsB9s8x0k0ABTsL2PnK14Ig5qkIBXNA1Ws8qQKwnaCLhWfCk++AnDMO+iuU+IQKGOUlziiax6Lh9yN0hBofAgsZxsmcBXWnhqP8fvbs83+ASVmdtwn8unKcyPcWnsIB/2u7v/Zp/JiCeiLi1QIRsSYj9BmPT9BoN1SCMR9M++cJ2kSczs/XvY3gT+3JjqybVuyd35BiJxTHA2im5suWg7Oa54j4Z/cEscg8cQ5Q/buygh9dGfKDgqucR0u96u7ZlBr8LP+KqtAlwuvT3NDU6Uy9iTxU1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=poz/qEFRlcnMqLV2kHqwu/WQnLKHsjeMtiWG3ukIelI=;
 b=DIfbLQss1ktPtWKQtF8/xJ8NAX3FP5rXfEvuII7AwtEmYbmFhyFSsaiEq9HkFAxPxVOI3qrQtuv39HcVR/Yf6vkFoekgtff/wZKcLq01fSSl8QalEDMXWpma2Iaqq/rrPTrKvCuK7pTKhb7qqzAz0igauC0uTSxjr4507BZpRQ3XIGHKnE/pxIEVut51LhaHrtGYdcI/geu4EG+s0ceR4uy4A4aFviLjrmHZU2Vk5SOYVjUuhGSea5L1uOFD0FkqQ4AXkdWBy7En3cAV6L1x2K16AZR5adZtopWtJX5ePDuWxgKIZZ7jNmky7Qfwlyy0iWKP/zDzp9MSDw5HLPPHEg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by AS4PR10MB5943.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 15:28:24 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 15:28:18 +0000
Message-ID: <574025fa-b47c-4017-b023-07319104b567@siemens.com>
Date: Fri, 11 Dec 2026 16:28:48 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: Dovetail: Possible inconsistencies in trap handling
To: xenomai@lists.linux.dev, Florian Bezdeka <florian.bezdeka@siemens.com>
References: <7a4e528b7d85722f502dbaa3f8ea5ccdf3989f82.camel@siemens.com>
Content-Language: en-US
Cc: Jan Kiszka <jan.kiszka@siemens.com>, Philippe Gerum <rpm@xenomai.org>
From: Tobias Schaffner <tobias.schaffner@siemens.com>
In-Reply-To: <7a4e528b7d85722f502dbaa3f8ea5ccdf3989f82.camel@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM0P309CA0001.EURP309.PROD.OUTLOOK.COM
 (2603:10a6:20b:28f::35) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|AS4PR10MB5943:EE_
X-MS-PublicTrafficType: Email
client-request-id: c3e92c73-e2a6-4e41-9838-a1d70a68a420
request-id: 37a053c0-0256-47de-f44f-08df579b61fb
X-MS-Office365-Filtering-Correlation-Id: 37a053c0-0256-47de-f44f-08df579b61fb
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|1800799024|376014|366016|23010399003|5023799004|11063799006|56012099006|18002099003|6133799003|55112099003|22082099003|261026121527099003|261022105027099003|10067099003|261028144727099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	H7Xtc6PKiMmeZcuRRvKO9hjKED7zLjETBAJWPxs5Exeq6qiEkzA90aven/NfcnVPIqdlIWm26th70zyL0qD1VPvdC9nF6x0J11BZBZoRz8VNNvuDgikKIi8GD7KnxfpcjuAMVXh4PtGVF4e2Q0coP59fQn31mQ8hDLjsQRoQNubJcbm23zdsgKoA4O5bDGf8RakGT983KiusB73EjG8is3zBmWbhhPXxwYNKsGQO1enL6h2kxZu3wayGUTUznB/Uxk43GU9ZyJusYvwcN9XLkST/sbmE4B0y8A9NwyGLbfGatX20hyRauYB1XsGXmPzEiGT+saznr0r3AN1+MK4d7JWEFy/ZMwiWRNtSVxaI4F7T+J21sspj3TRBdFz01uemF/liDFkP2s0AlxasRxJ3k4aOyQctzsOOMU9axC2pfYtPEL/idJ2uCmtt540X/ttMgGQsJ/h7cJDueUYI5aASt/3L6BKgy4QYNxsOeXJ6tbAX3rKEUCIF/ACW54OZTHTb4yb56d19Tq5cl0cn7UQ16ApbXZwQI/uzc2GplU4b++/7cNJbUHj+uemFetIyw8ihrxYvUGg1QIZChT1660ZT0Wn+PvVgBCIyspYQTJVkbEgzEx//AJPGopJCB34xd5Lv
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(376014)(366016)(23010399003)(5023799004)(11063799006)(56012099006)(18002099003)(6133799003)(55112099003)(22082099003)(261026121527099003)(261022105027099003)(10067099003)(261028144727099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eFZIWWpkYno0b2hKeEJld2k4SFdiUFNCM0Rkc1lrUGt4SStTNDlhZm9kU09v?=
 =?utf-8?B?ZFBjWG5heHNGR2xRRGxDd2pVSXJsdVBrRkYwSGxaVU9vemR4cStzelhKeFIz?=
 =?utf-8?B?ZlBZS29aWVd6ZVZiQlFQOG1SWGxkU0NucDh5aVZwTS9CdWlqM0VlUEZPRS80?=
 =?utf-8?B?SWF4eS9YVmR4TVBxd2F2c3lyWHVoVUlKYm9wazlVQlhaZ0ppaGhrbERTN0FY?=
 =?utf-8?B?UE5RaUFKRGx0M090blVqR0JDTnNTTFZmSFlTK1pFbENzYldtQjZ6d2FXSUJV?=
 =?utf-8?B?bEtpSUFkbDFpdjltRXJhQXErQXExUWpXOHRjamx2NUVTckdxNUpCbEtKUmh5?=
 =?utf-8?B?ZUhXNytDRkdpU1hwaE5YSjgzSFZBYXo4L2dnYXhlOHdDa0lQbGl2bGZuRzQ5?=
 =?utf-8?B?RUZOd0xHZXMyV3ZRN05qWGJmbW9rK2NKSU9SaEQ2cnRjNk5XSng2TmpQaHUr?=
 =?utf-8?B?NE16Y2t2UzNKNUdwU1h4VzZqSVdpdkthN0xVTUpHRmIzRWtxY0ZyY1hvdzB0?=
 =?utf-8?B?cCsvUmhMd00xbzJpbVZOOEJJOTZ3VWJHZThEZ0V6aTBEM04vYnBVL2NCdU11?=
 =?utf-8?B?dW05Y09GSW12MDFPZWVJdURBQlo0ODdlcHZoSjR4amhVUVJyeFZuR2t4RlB6?=
 =?utf-8?B?WnFxdnd0aWdiTmZmMjZZSmdqcWRNaEdkQkhhUU5WVHFlMk02bHowVW0vUU5t?=
 =?utf-8?B?aXhqbVNIa2wrYzZyWlRrSHNPcCtudlB2ZlhUL0psUXZ4RzgzekdpL0ZVMmFO?=
 =?utf-8?B?cW1BVUpSbWhnNmZuNG12QnN6KzR5bUpVWHQvS243OE85OG1wRVJuajhHREtp?=
 =?utf-8?B?QnkvOEQ3bEZmZktSSlJaSWREYzNqMHRFLzF3S3pUWVBGREwxbjZJYi9iNzJR?=
 =?utf-8?B?ZGtsYmJVaDBXdmUrUUlQTWdSa1hQWkZKNFJaSGlzNXhDeGlLYk15V3ZnenNQ?=
 =?utf-8?B?QjRsL1J5ODFJaEd0MkcveFdIMDdJYk9TQml4dUJDTGlvRWpvWUw5TVpsM3Fj?=
 =?utf-8?B?bVBxZ2Vnc3ZEUzRBMytpZWlGRGJSSjB4RlJ1MnFSc1paemFaQnVBZXpiYmVJ?=
 =?utf-8?B?UmZEb2JOR2U5SzNTMi8yWHF4dTJ3blgyVVZ0ZTlIeHpIdk5tcEFpYmlYSFlW?=
 =?utf-8?B?Q1dzS2dJb1ZSRG5FdTFiaUk4STY5ZmJ4STFNT2xsYWdXQ09uK0FCOVZaTVZD?=
 =?utf-8?B?cE9kNStaYWtXK2tQcUtFNVUyYkhxWEVhTm83bHY3eVIzRW1LeFVBT2RwTW14?=
 =?utf-8?B?RVU5U2tsdmlVb3Y3MXJ5OGo0SnAwekVVa3dQVzgyRHRCbmxuZzBtTDhxYTJO?=
 =?utf-8?B?NDh3dzJkTDZXN0JuQnUxeTQrTGlRUUloZ2lsRVdCc3kzYnBBd2lncTQvVndl?=
 =?utf-8?B?WEcrSTZZMWN2cVJ3YS9HRjkwSE0zSVhNKzNRRmkrQzhyVVBPZVVieGFhYUw5?=
 =?utf-8?B?OEZtSzh3a0t6VCs0NjZsY0w0Q2tja0dWSTc1Q1Y0NmZHdzRhTjljdkR1NUox?=
 =?utf-8?B?VE95bDExUHR4TzRpaURzN21hbDFUaUUzVUVGQjVEL2QzajJuR3R2WHd5QW12?=
 =?utf-8?B?Z2tUS1hDcHhMOEpTOTY2UUNjM2toaE43T3JDUnZ4MEZBeUZEaGpqMU9ieHRp?=
 =?utf-8?B?eDlMYzJvdlRrYlRQWHJwQklLU3F0K2l2TUNxUVRZc2RTOE1ETkFZVC9lR2FD?=
 =?utf-8?B?UktxTDZkWlpEdzkxaHV3Q2ZBL2ZUOFFSS2lCNHg1dVBCUHlaWjZOQVllWEFz?=
 =?utf-8?B?UEpIUGFwTEZVL0RBbHJWYjMwWGxQZVR0QngrS2RlS0xoOFpuT0puNUhZMGRW?=
 =?utf-8?B?Z2ZlWkxRSFBkYlBrcXRyVDgyWXBBZ0tGUTQ1TnJIYU5zMEsrUXM3VUhOazFE?=
 =?utf-8?B?NVcxN0QyUFFwTXZRY1hlclMvOWtUMUFlL1NTZ2h5SkkxRlRMaTJPTEdSMEVs?=
 =?utf-8?B?UTIxYWxiZnIzVi96Mmo2N216MzUxWGM5OFlpdkVwRkg3MDJSR1VMMjhFWTNU?=
 =?utf-8?B?VVlFY3J1YWZYZGlMUFl1b3EyRWFtQklscjZsNk1MMEU1ZFlTOVlqQXo3NUZV?=
 =?utf-8?B?aTBQMStuR2M0OG9TaUNoWGczdzAremtCcVhPV3IwQTZpVHE5TmcyWVBiRm1N?=
 =?utf-8?B?VDlOMXhEcEVTUUQvMVRocnM5QVVSTThZVTNOM2VjOEdocWQrc05hU2JKZjFQ?=
 =?utf-8?B?cUJzVTk0TWF4Q0lwdHN6VUFnRXdmdXBRdTdmT21wRUZSZG1hNWVGSTk1YnJn?=
 =?utf-8?B?UXdTK3F6bk5hMThKc3BNT0hrOGdXTW9XaFdXVXV1MjFFdUNTcldoemZRUEc5?=
 =?utf-8?B?NHVmREMrd0tXaDRnWndXYTlGUXNXWElUSnQ0a1hBNWlyMTMxOUt6MW1NM09E?=
 =?utf-8?Q?YUyRtNSYm1mks8eCZkqvzaWP/JKCkivgTEpTdePgN0j6N?=
X-MS-Exchange-AntiSpam-MessageData-1: KDhNHwHP5TWZbR/XtfbNyYeuQDlhFdEdT5Y=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 37a053c0-0256-47de-f44f-08df579b61fb
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:28:18.7009
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OaXUMIE10dXl2H46bR7PIHyCq+L8R4Gcojoyru47rMLWn4uBQHz8KQnzNBpazc8S+SnS4R6aBoPSxsl9n625FO+1lsBethjyw6G0Ld5a65o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5943

On 12/11/26 14:32, Florian Bezdeka wrote:
> Hi Philippe,
> 
> triggered by the thread [1] started by Jan, and also by some recent
> "fixes" for riscv regarding the trap handling, I went and compared all
> the entry paths.
> 
> Turned out all the archs do it slightly different, but I don't know why.
> 
> Here is what I found, handle all that with care, it's super easy to miss
> one detail:
> 
> 
> x86
> ===
> We use the common entry code, which stalls the inband stage. Later, when
> calling mark_trap_entry() in the trap handlers, we will enable hard
> IRQs, leaving the inband stage stalled.
> 
> I assume this is how it should be.
> 
> 
> arm (and all archs not using the common entry code):
> ====================================================
> We enter/exit the kernel using kentry_{enter,exit}_pipelined(). First of
> all, when entering arch_kentry_clear_irq_state() is called only for
> inband, which is a problem in the demotion case. The AI finding reported
> by Jan is real. Patch pending.
> 
> First, when comparing this implementation to the common entry code: Why
> do we skip processing the IRQ log on exit? Is that just missing or has
> it a  reason behind?
> 
> Second, we never touch any hard IRQ mask, nor stall/unstall the inband
> stage. Just missing, or reason behind?
> 
> 
> arm64
> =====
> Same entry code as x86, but unstalling the inband stage when the parent
> context had hard IRQs enabled. That looks strange to me. See
> arm64_enter_from_kernel_mode(), which is only called for traps as soon
> as pipelining is enabled.
> 
> In addition, the arm64 implementation of mark_cond_trap_entry() does not
> enable hard IRQs (which the x86 does...), so I assume the unstall
> operation has no real effect - besides possibly corrupting/correcting
> the inband IRQ state.
> 
> 
> riscv
> =====
> Skipped for now. We followed the x86 implementation, but a couple of
> fixes are pending already.

Thanks for writing this up. This is valuable. I was about to rework the
pagefault handling to be more close to x86 mostly out of confusion.

Looking forward to the response.

Would be great if you could put me on cc in communications that could
be valuable for riscv.

Best,
Tobias

> 
> Input / comments highly appreciated.
> Best regards,
> Florian
> 
> 
> [1] https://lore.kernel.org/xenomai/20260707-wip-flo-v7-1-arm-pipelining-fixes-v4-0-057b8af5a2ca@siemens.com/T/#t

