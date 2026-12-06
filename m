Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796546328;
	b=vtC/dFMKD+8C4bAeJJ+F2Ti8DPWGaM3KTQ0aed7MxIsJ8iITerPyUlqPQMgvBdsGgPa8
	 zs3kRypSEjcLmZ0t0KA0YvWsfY1dXv7IQZLqaDYBeEvBawKt5ZoUeNWwwp2BoRNMCcJrb
	 hwbkLS5RRjqNKCl1wu1gYLapV5yI5PXkUKdkyi/1qzLkE1SwOcrj4yRSykFVfvaT0LnK9
	 0UFNGKtRIUdKUPLx774KrvbwOiQWLcqARS2OK/oVEFr7F8LNbhL3+cq/NqPitEz+GDTmn
	 e9eq2LXbiXDIDwTIvAXOOgI3mTTUZzJeK36Ikf8ZiggymCd2PJGmiS96l5sXqknkqEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546328;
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
	bh=G1ZsHdtvxsxqa6Or3adD+rS4mlCrqOGSlbTvW2rgMu4=;
	b=D+C6zXvIrWP1TJxF6OnovvuFV5XvhMMzUN2CgLY0+Jnl3JsEfDoPHOsEFcGwbviYzm9v
	 mt4d6L03vao48MxpwkaU1LLqevsDwXzMBEz7Zk7uold6fgwU6zYPgVEdjlgmPxY+mivIZ
	 LY6iMEy5QnLirO/pgIYjYe/BeiT1P86oOxXxwvNBUaUoERczG2AnMghhl3/CLQ71iOdLs
	 igKk1piL3xRyP9Pu2mgeKkS8/Lbrbr3OsbAMhsknh5JQ+Nm0vfRoUiK94V11NrhBOUOoh
	 OYEoCGlogEAkmMt6rzMN0oUZJD60trS7IdC1c2z1iTz+yhINOhKO3GH2muCrpuTcssA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=jFfGcTzS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.14
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011014.outbound.protection.outlook.com [52.101.65.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E3E606A31F
	for <xenomai@lists.linux.dev>; Sun,  6 Dec 2026 08:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=jFfGcTzS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oHCbe9nJ1kfxbXWhi0yut9nU+kscm/Vql/5/PZVIQfDCrGMko0JJVEBr3ZkmRbhFatgV2Jy8Rwhs1IH/cEMQcY2XhCDGBfG5cR35Ak0k2K31AFKc263qetvgHEddP94xSqN1NnuXLNJwV+A2nzyqQjY8dLNbr1u0G7mJuxt5jb9NMBu2D4iYRVQmOirKBaRSKAcFQ8xUhuu2yTpWhk1pRmlzvmsKqWNzvQno0I50tF585BlAX/9SKIMmZrOphCbwEa7zrxx1nEhP4bOIycact7l17q5vtnStCtFxtjy/mI4jkhA9nzeiuKiIln4sppXEV0ILCXsG1GDu+mCudDnRvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G1ZsHdtvxsxqa6Or3adD+rS4mlCrqOGSlbTvW2rgMu4=;
 b=XPtb+Xun51v4swVx+yXSdR1SZgiRavXTBxCO81DRRnD6gzxL1semRgbQxfrwPrSbMrB6ySQKKNJ+o47uHruIP9PUk52ofreDo8MPF4Ic9B2RK8PWHeO7AUggAN6+ZVgPKZ1bViFS+zroPVKanmhnVmD+/htVAFo7Hs68hFPunxrmTLWz3n3kOMQ9d4S/LmkO6flRDta/FpdJ6Myhj5cg/AdQEHBYO/Ch14yZXhEGY5O6uOfpTI6L2iAszUR7NXcRU4haU6UHBAgEIJBIcJ/XrI2I7QHN2V446Ef44vYfQKY6NBdy4wVu2kn/LialtwNvEUjqSK34WvS0FbhHeOnMrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G1ZsHdtvxsxqa6Or3adD+rS4mlCrqOGSlbTvW2rgMu4=;
 b=jFfGcTzSPQ32ImAcuQzUCBYYpgGiVyL4u8NapJuYUaCfAaHb62GTOZ0SU+4Jb+1btcuqWp2OdwyzkrwmFKL+xp3oHBOBMe93GdLV0I6j9+1VZWGpCRWnUAgVnDYKEs20fxKvQVa0VPbVAYXT2IKzHQPRgDIkLFywyhhD8k1By/xZ0QzejT9fEIBdbvyjXHJJvzrgMSvUlMtytAUW51ijHe3i5gCeQWdd+bKaXA7zpkrprgGvq8yjF9Qxj/N/6v22VmdvSNnmPVAzn4WmammhYtBlu4mZRkaa/t0gZFtSZYrmcgk/uO5NlkjINMk1STht4Tazslj4k0jV6LDw83zK9w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB7025.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:41c::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 6 Dec 2026
 08:38:43 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Sun, 6 Dec 2026
 08:38:43 +0000
Message-ID: <1e63ea6e-0e0c-4877-8e98-58774d69cb7a@siemens.com>
Date: Sun, 6 Dec 2026 09:38:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][PATCH v3 1/3] ci: extend lavacli container to
 run LAVA QEMU jobs on the runner
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>, xenomai@lists.linux.dev
References: <20261204123424.78279-1-quirin.gylstorff@siemens.com>
 <20261204123424.78279-2-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261204123424.78279-2-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0027.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1c::14) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB7025:EE_
X-MS-Office365-Filtering-Correlation-Id: 328a75d6-9d6c-4f36-f4c3-08df537455ec
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|20052099010|55112099003|10067099003|56012099006|261022115727099003|261022113327099003|261022075727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261009221227099003|261102123227099003|261028144727099003|261026140227099003|261026135527099003|261026121527099003|261026130827099003|22082099003|18002099003|5023799004|11063799006|4143699003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	+jV+fOoqrePsFK+i0UwVymZTOVxT1B9TWkYll4WDt1zTuj0pz7B3kcQ042Hb1p5VDsCw1JYPBpRtCKNVPVVWZyRn12eDpC6wDiiu0LFBeNNCgEjPqMACezRuUPVkrxQr21KRdVHwUtnS1EXoZxypQiB9b7abItaqAIacMhM68IHykO3cnW19+KqdqXJFAN7Yvh3e9n+NkvH6zzdlbfjFqnUyNIopAuTZPYdRZlf0kJaDRUVhvMbZRPm9BG6K7qAyGgYhfRGfGLCJLzSsFgiFWW3pweA8BtpA6Y8F58ZnNhP6WiVce60WjO7XqMEvtpeWKJK45lHWeOe/iHNHfdDIY6zooY4nTHDaZNlzLr6RSAaorjbjfOJM4qMN6q80AKCcuaeX3GKj4Uee4vjLdhHhfcbwr0rL01WWNz+QchXWGcAWjWjHXF2BwiIIyBAXJSD69+fVNNyuIgWAfAhatd4vvYAhRaC9FmGyJN0A9MZuZnSbZ2KF6xAJK3WBqVIjaJ6N7rZlnYT5DvWAnWBfegAypJZ5IhxpqQjLE0KmYFxJBN7GFyDYYJPJebuuTydUWOeVKqii+NiMCg8VOmPsQuRAthr4iH3SETUygvmantrN4m2Jec6Si7Sv2JT0voxmfiNL
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(20052099010)(55112099003)(10067099003)(56012099006)(261022115727099003)(261022113327099003)(261022075727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261009221227099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026135527099003)(261026121527099003)(261026130827099003)(22082099003)(18002099003)(5023799004)(11063799006)(4143699003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U1VxYlZTeEZibXBNNjlZLzV6Ny8zOFBzYUk3MUNzMENHSDZ2YS9wcHZGL1lG?=
 =?utf-8?B?R282eGxpa29BNDk3bEliTCtyNU1SMWVmVDJ2NzRtVDdSYmhvL0NmMFl1dnhD?=
 =?utf-8?B?cEF4VG5CQmtKcHIreEVoSW9FUGNwcUNmWkEyYW02K0xWendxS2hLajhxV096?=
 =?utf-8?B?bW9sVEM3cisydERCN0x1RjNpRlV5bGNTcVJScTE2THBIakg0a0VxSndVL0pH?=
 =?utf-8?B?ek14bVV3dVpRVytTRWVXZHRXbTRRK0UxWXppTzJTb2VMcVRSM2VndlVPT0dC?=
 =?utf-8?B?TXpsTDNxNHRhSDZRNWNwOEVhdmt4S1BCdkJOL2FGeGVQNXcxOFpJbUJDNVVx?=
 =?utf-8?B?Wnh5U0RleFNSZDM3QVRDdVdUeGp5ZDFNcTVkZ3oyMm9IMGh6Y0RKSkdRSDJk?=
 =?utf-8?B?VHIyc0dNSVJubVNWK2QyY1BMdld5ejAySDhXMkpHYVVKYWQvNHZVY1M0Sk42?=
 =?utf-8?B?aGo1c1dXT1laR01YMGsyaGJmSG1mU251cVVobVQrT0N1WGt4bGdCc0FjTEVJ?=
 =?utf-8?B?dGVmQ0xVR0NVa3JXTVNhVmVQNUpHNmlnVWJSQ3Z0THhuZHpaWjVmRzNqWjBC?=
 =?utf-8?B?ZGJkM0VWM1pPNWJydjFQVTVVeUVZVFBhLzk2Y1h6UTdzZ3lwb0g5LyswRllL?=
 =?utf-8?B?d1lWc2YybzhZeDMrdk52YjZKazNEazFTV21xZ0JDSVdpZ1M4ZnJIYmNSUTVH?=
 =?utf-8?B?ZUc4d29vWWV5Q05HdFFQMzNsV3MrWEVySjNyR0g2cmdlUU84YW9lU3lRUFJY?=
 =?utf-8?B?cDRtQ1R5TlBtcHA0VW9mM2FpczhwU0RqWlNHQ2tFbmkwcU9PeGprODZ1WWhN?=
 =?utf-8?B?ZjlmVHZYNVNHVWEwR2diM0Z6SmJhTG9obGp2bU1RYkJ0ei9hVmpUNWlrQlYv?=
 =?utf-8?B?b3IvbDU4MStXOGRYZ0c0aG10TEFveHhxYzJySTBLWmhBUkNMWlVuUWFaRFVa?=
 =?utf-8?B?RDQzTEY5YUtqMHlabDJqNks1WEZsaDM0eVJqbXp1U2hSQm5pOXVXMzhkMmUv?=
 =?utf-8?B?SmgvMjZkS3NHcDFFcmtLbzZ0bFNEcFZJSko5dmoxZEdNNkZHRHJKZkdQSWJD?=
 =?utf-8?B?djhFeE5LZUlMSkRFVDBlMnhib1gydWYrcXUxOHhFM0dDRW5YVCtDTTZTNVFV?=
 =?utf-8?B?MzhISXBLQWNGTFJRVTBxYUlRUWNNSW5MRlhqRHpyMm5uR0w3OXZac3ZuU3NZ?=
 =?utf-8?B?eUgzRFdkUW4rZzhpeGtJckNmb216QmEvTXJpZmRjWGVXTFgrdmwzRDZ2SzVi?=
 =?utf-8?B?YnpvRnJkT3liZnZhRGp3aER3RDdCb2V0OWxqcE9BOEFQMlRDZkpWSmY0N3Nl?=
 =?utf-8?B?S1QxUmh3NjFBdThVYW5aOWovMXR4eGcvWUsyWFplQmJSaVRieXlsR2tybGlF?=
 =?utf-8?B?R0NlUXNZZjErRm5JUnduY3pqbjZxWDJlL2pnL0tib1o1MVVGTTI0elRrU1I0?=
 =?utf-8?B?Y0JLVFZXRFRsdUZuallndmpzWHJ6NXdBSGV2THljOFAvamdZK09YRU9LU0ND?=
 =?utf-8?B?VjMya1pnWllrTk04WTg2TjV3VU04SVJidXRJVThFSGVaakM4Q3pYaGloa1la?=
 =?utf-8?B?VDJEQ1BIOVJUKzlCdjlmbzV4Y2dSVVJwZGd6cThEQWtLV2tsaFA1Z0V4anQ3?=
 =?utf-8?B?RVc5WnhUOG1OejNUZ1dYTmRjWXhLc1plSHU0aVB2dVh2VUhvVW4vbjhNY2Zx?=
 =?utf-8?B?cG95dkhMT2hqYlEzWHRmREhDaUI5WEl2MkxFeDJIR1poNlpyYjk3TGRlYUV3?=
 =?utf-8?B?STNHbGNGT0hOOC9MYVg2SjR5cEF1dHlRK0RiQUdseVpCMjdkVzdKelhYZlQ5?=
 =?utf-8?B?MU1sb1pjemFYQ0NDQ2dJbW1EYmFaeG53am9MeURkSTVJdENQU2tTVjY5cVdz?=
 =?utf-8?B?VEhWQVJ2NWxUYjlWdHZMZTlXdVlvT1daaWpyWUFFL3FjK3gxc3dndTBMODFB?=
 =?utf-8?B?RUZGb1ArWS9aSzZNREluODRRcFNHcG9CQURyWVV1U3lzbVdydlc0azJ1K0pM?=
 =?utf-8?B?dXNRdEhDNFBtNjJMZ0JIUGlYTUVjRGpZRitHK01ZM29ucG5rQTFEa2lsd3Jq?=
 =?utf-8?B?b0JSajlRZ3hPWDRIakQ3YTBaVCtwdGlMT1dzQnpQbFFzV0Q5VlBNNlpvL0Nt?=
 =?utf-8?B?N3FHcmNZNS9BNkNibGVHU3lRMWlsYXV1WFRjVndHNGN2RTlnVEEvV1h2SXZI?=
 =?utf-8?B?ZlVCSVQ2T2Jpc0dZNmZVYS9nVlFBVzRQakk2bXNsUmIySzlyOGpncXNwNDlQ?=
 =?utf-8?B?Nm1jeDQ2WmhGaWxhVVVYUXVnSXJpUnNKWkZOT3g3NjdkWXhFckhxaW1mV1ZM?=
 =?utf-8?B?QVNUMWxIY2tlZVM0UHVtZVpaaUFDVW8rS1dtVmh2NXVjODhMM3JEQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 328a75d6-9d6c-4f36-f4c3-08df537455ec
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:38:43.5010
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qn8z+wsRLC8lrfBVQdOHfla5GPFFX6U+IR6H1E5luAW+bC5cU7/oayZlmC6CZkDFI/G55+I8pOT7+T0bSXS8nw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7025

On 04.12.26 13:34, Quirin Gylstorff wrote:
> In preparation to run the QEMU test directly in the pipeline to
> avoid the bottleneck of only two QEMU instances in the lava lab.
> 
> Extend the existing lavacli container instead of adding a second one,
> so only one container needs to be maintained and built. It is now based

Even if that causes slightly more work when merging, the container
should be renames to reflect its extended scope. It's no longer only
providing lavacli -> lava-ci.

> on the lava-dispatcher image and keeps lavacli, sudo, curl, jq and
> xmlstarlet. In addition it contains lava-run (lava-dispatcher), the QEMU
> system emulators for amd64, arm, arm64 and riscv64, the LAVA QEMU device
> templates and a small wrapper, lava-ci-run. It runs a LAVA job
> definition without a LAVA server or worker, fails on any result other
> than pass or skip, on a failing lava-run and on a run without results,
> and writes a JUnit report.
> 
> The image is also built for pushes to the default branch that change
> ci/lava-ci and for web pipelines. ci/Dockerfile.lavacli is dropped.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  .gitlab-ci.yml                      |  8 ++-
>  ci/Dockerfile.lavacli               | 17 ------
>  ci/lava-ci/Dockerfile               | 44 +++++++++++++++
>  ci/lava-ci/junit.py                 | 75 ++++++++++++++++++++++++++
>  ci/lava-ci/lava-ci-run              | 83 +++++++++++++++++++++++++++++
>  ci/lava-ci/render-device.py         | 45 ++++++++++++++++
>  ci/lava-ci/trixie-backports.sources |  5 ++
>  7 files changed, 259 insertions(+), 18 deletions(-)
>  delete mode 100644 ci/Dockerfile.lavacli
>  create mode 100644 ci/lava-ci/Dockerfile
>  create mode 100755 ci/lava-ci/junit.py
>  create mode 100755 ci/lava-ci/lava-ci-run
>  create mode 100755 ci/lava-ci/render-device.py
>  create mode 100644 ci/lava-ci/trixie-backports.sources
> 
> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
> index 51da0ed..bf60c78 100644
> --- a/.gitlab-ci.yml
> +++ b/.gitlab-ci.yml
> @@ -101,7 +101,13 @@ lavacli-container:
>    before_script:
>      - buildah login -u $CI_REGISTRY_USER --password $CI_REGISTRY_PASSWORD $CI_REGISTRY
>    script:
> -    - buildah build -f ci/Dockerfile.lavacli -t $CI_REGISTRY_IMAGE/lavacli .
> +    - buildah build -f ci/lava-ci/Dockerfile -t $CI_REGISTRY_IMAGE/lavacli:$CI_COMMIT_SHORT_SHA -t $CI_REGISTRY_IMAGE/lavacli ci/lava-ci
> +    - buildah push $CI_REGISTRY_IMAGE/lavacli:$CI_COMMIT_SHORT_SHA

By pushing the sha, we make old container persistent. If you want to
keep the previous version at least, implement some garbage collection.
For the last-but-one.

>      - buildah push $CI_REGISTRY_IMAGE/lavacli
>    rules:
>      - if: '$CI_PIPELINE_SOURCE == "schedule" && $ONLY_RUN == $CI_JOB_NAME'
> +    - if: '$CI_PIPELINE_SOURCE == "web" && $ONLY_RUN == $CI_JOB_NAME'
> +    # keep the image in sync with the scripts used by the test jobs
> +    - if: '$CI_PIPELINE_SOURCE == "push" && $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH && $ONLY_RUN == null'
> +      changes:
> +        - ci/lava-ci/**/*

Both not needed, we can simply trigger the schedule manually. Plus, we
will do that from next, not from master, thus this rule does not work
anyway.

> diff --git a/ci/Dockerfile.lavacli b/ci/Dockerfile.lavacli
> deleted file mode 100644
> index 58f3cc2..0000000
> --- a/ci/Dockerfile.lavacli
> +++ /dev/null
> @@ -1,17 +0,0 @@
> -#
> -# Xenomai Real-Time System
> -#
> -# Copyright (c) Siemens AG, 2024
> -#
> -# Authors:
> -#  Jan Kiszka <jan.kiszka@siemens.com>
> -#
> -# SPDX-License-Identifier: MIT
> -#
> -
> -FROM debian:stable
> -
> -ARG DEBIAN_FRONTEND=noninteractive
> -
> -RUN apt-get update && \
> -    apt-get install -y --no-install-recommends sudo gettext-base curl jq xmlstarlet lavacli
> diff --git a/ci/lava-ci/Dockerfile b/ci/lava-ci/Dockerfile
> new file mode 100644
> index 0000000..abcc2b4
> --- /dev/null
> +++ b/ci/lava-ci/Dockerfile
> @@ -0,0 +1,44 @@
> +#
> +# Xenomai Real-Time System
> +#
> +# Copyright (c) Siemens AG, 2026
> +#
> +# Authors:
> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
> +#
> +# SPDX-License-Identifier: MIT
> +#
> +
> +# LAVA CI container: lavacli (for submitting jobs to a LAVA server) plus a
> +# standalone LAVA dispatcher that runs qemu job definitions with `lava-run`
> +# directly on the CI runner - no LAVA server, no worker.
> +#
> +# Device-type templates live in lava-server, not in the dispatcher image.
> +FROM docker.io/library/debian:trixie AS templates
> +RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates && \
> +    git clone --depth 1 https://gitlab.com/lava/lava.git /lava && \
> +    test -f /lava/etc/dispatcher-config/device-types/qemu.jinja2
> +
> +FROM docker.io/library/debian:trixie
> +
> +COPY trixie-backports.sources /etc/apt/sources.list.d/trixie-backports.sources
> +
> +RUN apt-get update && apt-get install -y --no-install-recommends \
> +        -t trixie-backports \
> +        qemu-system-x86 qemu-system-arm qemu-system-riscv qemu-utils lava-dispatcher && \
> +    apt-get install -y --no-install-recommends \
> +        gettext-base sudo curl jq xmlstarlet lavacli && \
> +    rm -rf /var/lib/apt/lists/* && \
> +    qemu-system-x86_64 --version && qemu-system-arm --version && \
> +    qemu-system-aarch64 --version && qemu-system-riscv64 --version
> +COPY --from=templates \
> +     /lava/etc/dispatcher-config/device-types/base.jinja2 \
> +     /lava/etc/dispatcher-config/device-types/qemu.jinja2 \
> +     /etc/lava-server/dispatcher-config/device-types/
> +COPY render-device.py lava-ci-run junit.py /usr/local/bin/
> +RUN chmod +x /usr/local/bin/render-device.py /usr/local/bin/lava-ci-run \
> +        /usr/local/bin/junit.py && \
> +    python3 -c 'import yaml, jinja2, lava_common.jinja'
> +LABEL org.opencontainers.image.licenses="MIT AND GPL-2.0-or-later" \
> +      org.opencontainers.image.source="https://gitlab.com/Xenomai/xenomai-images"
> +ENTRYPOINT []
> diff --git a/ci/lava-ci/junit.py b/ci/lava-ci/junit.py
> new file mode 100755
> index 0000000..76e920a
> --- /dev/null
> +++ b/ci/lava-ci/junit.py
> @@ -0,0 +1,75 @@
> +#!/usr/bin/env python3
> +#
> +# Xenomai Real-Time System
> +#
> +# Copyright (c) Siemens AG, 2026
> +#
> +# Authors:
> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
> +#
> +# SPDX-License-Identifier: MIT
> +#
> +"""Convert a lava-run log (one YAML/JSON record per line) to JUnit XML.
> +
> +usage: junit.py <job.log> <report.xml> [results.txt]
> +
> +Every result other than pass and skip counts as a failure. A run without any
> +result is reported as failing testcase 'job' so that it matches the check done
> +by scripts/run-lava-tests.sh. The exit status is 1 if there is a failure.
> +"""
> +import sys
> +from xml.sax.saxutils import quoteattr
> +
> +import yaml
> +
> +OK = ("pass", "skip")
> +
> +cases = []
> +try:
> +    lines = open(sys.argv[1], errors="replace").readlines()
> +except OSError as err:
> +    print(f"cannot read {sys.argv[1]}: {err}")
> +    lines = []
> +for line in lines:
> +    try:
> +        e = yaml.safe_load(line)
> +    except yaml.YAMLError:
> +        continue
> +    if not isinstance(e, dict) or e.get("lvl") != "results":
> +        continue
> +    m = e.get("msg")
> +    if not isinstance(m, dict):
> +        continue
> +    cases.append((str(m.get("definition", "lava")), str(m.get("case", "?")),
> +                  str(m.get("result", "unknown"))))
> +
> +if not cases:
> +    cases.append(("lava", "job", "fail"))
> +
> +failures = [c for c in cases if c[2] not in OK]
> +
> +with open(sys.argv[2], "w") as out:
> +    out.write('<?xml version="1.0" encoding="UTF-8"?>\n<testsuites>\n')
> +    out.write(f'<testsuite name="lava-local" tests="{len(cases)}" '
> +              f'failures="{len(failures)}">\n')
> +    for definition, case, result in cases:
> +        out.write(f"<testcase classname={quoteattr(definition)} "
> +                  f"name={quoteattr(case)}")
> +        if result == "skip":
> +            out.write("><skipped/></testcase>\n")
> +        elif result not in OK:
> +            kind = "JobError" if case == "job" else "TestError"
> +            out.write(f"><failure type={quoteattr(kind)} "
> +                      f"message={quoteattr(result)}/></testcase>\n")
> +        else:
> +            out.write("/>\n")
> +    out.write("</testsuite>\n</testsuites>\n")
> +
> +if len(sys.argv) > 3:
> +    with open(sys.argv[3], "w") as out:
> +        for definition, case, result in cases:
> +            out.write(f"{definition}/{case}: {result}\n")
> +
> +for definition, case, result in failures:
> +    print(f"{definition}/{case}: {result}")
> +sys.exit(1 if failures else 0)
> diff --git a/ci/lava-ci/lava-ci-run b/ci/lava-ci/lava-ci-run
> new file mode 100755
> index 0000000..e24e4c3
> --- /dev/null
> +++ b/ci/lava-ci/lava-ci-run

lava-qemu-ci-run - it does not account for other job types.

> @@ -0,0 +1,83 @@
> +#!/bin/sh
> +#
> +# Xenomai Real-Time System
> +#
> +# Copyright (c) Siemens AG, 2026
> +#
> +# Authors:
> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
> +#
> +# SPDX-License-Identifier: MIT
> +#
> +# usage: lava-ci-run <job.yaml> [device-type] [device-dict key=value ...]
> +# Renders a local qemu device, runs the job with lava-run, fails on any
> +# test case that is not pass or skip, on a failing lava-run and on a run
> +# without results. Output in ${LAVA_OUT:-lava-out}, JUnit report in
> +# ${JUNIT_REPORT:-$LAVA_OUT/report.xml}.
> +set -e
> +if [ $# -lt 1 ] || [ ! -f "$1" ]; then
> +    echo "usage: lava-ci-run <job.yaml> [device-type] [key=value ...]" >&2
> +    exit 2
> +fi
> +job=$1; dtype=${2:-qemu}
> +shift
> +if [ $# -gt 0 ]; then shift; fi
> +out=${LAVA_OUT:-$PWD/lava-out}
> +mkdir -p "$out"
> +
> +# QEMU options (KVM, machine, smp, ...) come only from the job's context:
> +# the device itself adds no -cpu host/-enable-kvm (no_kvm=true).
> +render-device.py "$dtype" "$out/device.yaml" --job "$job" no_kvm=true "$@"
> +grep -A12 'options:' "$out/device.yaml" | head -14
> +
> +# Fail early and clearly if the rendered qemu command needs KVM.
> +if grep -q -e '-enable-kvm' "$out/device.yaml"; then
> +    if [ ! -e /dev/kvm ]; then
> +        echo "ERROR: job needs KVM but /dev/kvm does not exist"
> +        exit 1
> +    elif [ ! -r /dev/kvm ] || [ ! -w /dev/kvm ]; then
> +        echo "ERROR: job needs KVM but /dev/kvm is not accessible for $(id -un):"
> +        ls -l /dev/kvm
> +        exit 1
> +    fi
> +    echo "KVM available: yes"
> +fi
> +
> +# lava-run logs one YAML/JSON record per line on stderr; keep the raw log
> +# and print a readable console. The exit status of lava-run is kept in a
> +# file because it is hidden by the pipe.
> +rm -f "$out/lava-run.rc"
> +{
> +    rc=0
> +    lava-run --job-id 1 --output-dir "$out/run" --device "$out/device.yaml" \
> +        --skip-sudo-warning "$job" 2>&1 || rc=$?
> +    echo "$rc" > "$out/lava-run.rc"
> +} | tee "$out/job.log" | python3 -u -c '
> +import sys, yaml
> +for line in sys.stdin:
> +    try:
> +        e = yaml.safe_load(line)
> +    except Exception:
> +        print(line, end=""); continue
> +    if not isinstance(e, dict):
> +        print(line, end=""); continue
> +    lvl, m = e.get("lvl"), e.get("msg")
> +    if lvl == "target":
> +        print(m)
> +    elif lvl in ("info", "error", "exception", "warning"):
> +        print(f"[{lvl}] {m}")
> +    elif lvl == "input":
> +        print(f"[input] {m}")
> +' || true
> +
> +rc=0
> +run_rc=$(cat "$out/lava-run.rc" 2>/dev/null || echo 1)
> +if [ "$run_rc" != 0 ]; then
> +    echo "ERROR: lava-run exited with status $run_rc"
> +    rc=1
> +fi
> +# summary of the results, results.txt and the JUnit report; fails on
> +# any result other than pass or skip and if there are no results
> +junit.py "$out/job.log" "${JUNIT_REPORT:-$out/report.xml}" "$out/results.txt" || rc=1
> +echo "result: $([ $rc = 0 ] && echo PASS || echo FAIL)"
> +exit $rc
> diff --git a/ci/lava-ci/render-device.py b/ci/lava-ci/render-device.py
> new file mode 100755
> index 0000000..c117507
> --- /dev/null
> +++ b/ci/lava-ci/render-device.py
> @@ -0,0 +1,45 @@
> +#!/usr/bin/env python3
> +#
> +# Xenomai Real-Time System
> +#
> +# Copyright (c) Siemens AG, 2026
> +#
> +# Authors:
> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
> +#
> +# SPDX-License-Identifier: MIT
> +#
> +"""Render a LAVA device dictionary into the device YAML lava-run needs.
> +
> +usage: render-device.py <device-type> <out.yaml> [--job job.yaml] [key=value ...]
> +
> +Like lava-server, the job's `context:` is passed to the device template
> +(e.g. extra_options, machine, memory). Explicit key=value pairs win.
> +"""
> +import sys
> +
> +import jinja2
> +import yaml
> +from lava_common.jinja import create_device_templates_env
> +
> +TEMPLATES = "/etc/lava-server/dispatcher-config/device-types"
> +
> +if len(sys.argv) < 3:
> +    sys.exit(__doc__)
> +dtype, out, *args = sys.argv[1:]
> +ctx = {}
> +if args[:1] == ["--job"]:
> +    if len(args) < 2:
> +        sys.exit("--job needs a file")
> +    with open(args[1]) as f:
> +        ctx.update((yaml.safe_load(f) or {}).get("context") or {})
> +    args = args[2:]
> +for p in args:
> +    if "=" not in p:
> +        sys.exit(f"expected key=value, got '{p}'")
> +    k, v = p.split("=", 1)
> +    ctx[k] = {"true": True, "false": False}.get(v.lower(), v)
> +
> +env = create_device_templates_env(loader=jinja2.FileSystemLoader(TEMPLATES))
> +with open(out, "w") as f:
> +    f.write(env.get_template(f"{dtype}.jinja2").render(**ctx))
> diff --git a/ci/lava-ci/trixie-backports.sources b/ci/lava-ci/trixie-backports.sources
> new file mode 100644
> index 0000000..271f62f
> --- /dev/null
> +++ b/ci/lava-ci/trixie-backports.sources
> @@ -0,0 +1,5 @@
> +Types: deb
> +URIs: http://deb.debian.org/debian
> +Suites: trixie-backports
> +Components: main
> +Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
