Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796387228;
	b=1zKJkOJVmvNeeGTbBQG4F0zfyAd2rdSlP/CyEqw7MzPJ6qoRqnMJIjtnxKIpaWc//iJW
	 vYcH7cFkmTQgzTmI1WbQfL5PxoK4fSSF3UtDc1RVn+XkaCOX+nXJe+UTR2RpJrhFo7+UO
	 xfl9LDHf+xwAF4T6cbDGwUOAdeSMpvQYSq6syNqvl6zWlYSNdQBn3kurIaUJFzcuR26mT
	 XME5VxBC3YXNGwm6Ha/K3aSL+C53I982vpKvD9VY+EWmNIJY5khuhn9g+eijW6cVmLkdK
	 OxfX4mlPxrwD1pB7qwBBhoIW8pKt4CmrG7/Dw0kUE0iCSusiWBqW8tWoY6pJSaFFNuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387228;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=Gu9HEekXQfvg5rbtNr1gdJu+0VFG4Kr/Ddbzpo+mavg=;
	b=LkIHXO30Y+LXAwvMUi2SZGWiLBiLw2TXrTJTGmpMeI1qyoV/XP9rICruA+7e7/5/8o3m
	 HdVF8tSLXWFd/k3uqG0rH5cgDgAXLIrXSJPyaRkkLsQ9pycWQZSPf6Sv50XfFuewcrRNc
	 VLWj/uvIocc2L8UsSIEw/FGtGMAgc89g0eh4A4tLMHKO5POdeJzi0iO0W4+37S2zXBcxi
	 1o3cDlxLuEBO1DQY+RMdkULJvsJPq8nrhnSnRg7xTY0URykfPP0EV1zphYSP4vGNf85uN
	 CU1b66sHRXN00O/7YVxh5NYX6XjymPQeI1qPj03gF6dh6IbOOTznrPsduarroq0UtMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=JvFvNhq5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.62
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012062.outbound.protection.outlook.com [52.101.66.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ABC606A322
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 12:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8ABC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=JvFvNhq5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kI3A2UEqoHd/4gug0VrkHLruVDekOe7KrtyYoAOeKThs7TzrqEgwuLQRnspHIKUHn2dvqWw9Jmi2P6I27AhgR8xxhT4/1FC4lPVLU7EDPdru3GPLOVIIf4bk/R7TIJJF04AObVOP3cGV3oh49fVOvCXHsMdMs3hECB1qWSSlBZMJpISFkYPC+6wffd8wlBwdFjZi58k5XtrB4wl9G3dDAU2i1Br7nLymu1zN3RYO2gVeaS1PgE2zjXpHPWJhqkFnW33MbwbFz9in7KABEblT3hLZDVQ/0l0IiK81MSx1NZA6aNAcx33kbzuIESQR4AR4YNxaRvrmKeGYfK30tu+ChQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gu9HEekXQfvg5rbtNr1gdJu+0VFG4Kr/Ddbzpo+mavg=;
 b=TxvLAf0YPE4eavtaEtj3Uyxt7J0wKNMOzUQbjxnb3PDwmw+WXWBKGz4RkB1Uq/cLl0718gwvP86lKkxxqXo9z7BoT9uZke6TK0yl/kXneyrVn9OH60pdIfnn/nSCRlO8iAagK70S9lM5LP1CYweSTsjYyN080JEVD8Np4DDI/8W1G5s01zoyb3pRoMNkA6YO9azBrXu5ZXQ6gF9AuIo8Orf0yMBPhhkre5rg3ix6OdCK4PMb9NTsERaKs7aZZVkAqxA1G/P/owfDXgxCGWN6RkDD7LWdFiqP7w8Ir3HqFeW1Rv+7igmp7YUrPaD0b3QQdOr3FoyxXxbAM7NOJHs4MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gu9HEekXQfvg5rbtNr1gdJu+0VFG4Kr/Ddbzpo+mavg=;
 b=JvFvNhq5n/bYn/+1Q6U/2bLKBPAHyH9xPexkAxwFQuixBgHyhw4A3Nlcj83fok50zctZ+TFlZMAGextivXdRnM0D9sl98wCjx6xuQBE3nR6m2k7gUs3Bz1GyvsP6xn5QqDV0OQJgApcOcZUbs3DATFZ5pVayXSmF/hHZgwaq+ut4vqXrphswHE90Okp4dJTiKTQR/q9k/cCWRsg5/nmylAuSM3XSKV9vr9y9ZrUHvtYI29ZGGUlnvWE2WFbSppKpbKcOWaGlNkhHr6kljJKSOyfOxm6GJszKjTUaVQ/MfmdASc40GHmP33Gc09wwTDmn884vgvvWlOvGDlcQPWhRdA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by GV2PR10MB6091.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:af::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Fri, 4 Dec 2026
 12:26:59 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 12:26:58 +0000
Message-ID: <72299119-db6c-4835-9b62-368857f3b053@siemens.com>
Date: Fri, 4 Dec 2026 13:27:27 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 2/3] scripts: add a worst-case latency
 report with a regression check
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
References: <20261130125217.1391611-1-tobias.schaffner@siemens.com>
 <20261130125217.1391611-3-tobias.schaffner@siemens.com>
 <333ee2e2-6eeb-47c5-a859-5b7a8e489d65@siemens.com>
Content-Language: en-US
From: Tobias Schaffner <tobias.schaffner@siemens.com>
In-Reply-To: <333ee2e2-6eeb-47c5-a859-5b7a8e489d65@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0154.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b3::11) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|GV2PR10MB6091:EE_
X-MS-Office365-Filtering-Correlation-Id: 46aa6cd6-9016-441b-1872-08df5201e42b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|10070799003|1800799024|4143699003|22082099003|6133799003|18002099003|3023799007|55112099003|56012099006|261022115727099003|261022105027099003|10067099003|5023799004|11063799006|261022113327099003|261026130827099003|261026121527099003|261022075727099003|261026135527099003|261028144727099003|261026140227099003|261021130227099003|261021121427099003|261021123027099003|261021135927099003|261102123227099003|261009223027099003|261021133027099003;
X-Microsoft-Antispam-Message-Info:
	rVqWTzx/tb0N5Wm2iv0NROD1ldnjJq+TH7frP6XP7E8APfVP2m0LhHGMnFo2cbnODCSUjFJyPkuR9grudIU0MhoY0N3Vz8OIgZc3EH2dRz9L8M/EvRQuCcMmHFVJkBSiBn7Ldo0Ezbjv+KBxloXgABwd+bpAFFXaJP8j7zkPvovAG1s10KdyZm20YBgdxLivmBWI28bMECxseB6tH//sqGYCQJ+GzC5VPgjsDmeb7PkK3uXKGcYL+dwvJDtDwVqNVbhKE/+L2paD59AtkdIhHAhKaxkgcO9UOQUPjKd0qGZu+jdVr+n++JY1dOnArydXTv+UDdtf0iDDGlPAJrYcQuoDb/4Wpt4nb1G47BUzEnRP8n/VP3qpcHfCvxhjtespspWWsMNLopq3BXGOuQG7dSopjxYya8YkWJDfLaqryeHK7JJdBURO3a2tLJNMPl1qjGIMNW7+NMwga9RE2T0u3AtCgqoGjSnhCKaxGr+HIp60R8q9mfGJavrRjSKirG7/GV2qq8/ydTo02+4Ij2QvpPhvxitFmTn9oKkazDyFaVH5877Ju9weSeGS0uSI+XgBSI9yvynKuGMCpJeBiK/C66o++2KGnOImLRtL+wAWQtrJ4rARsyHVG0enJmOWpY+a0ancpG+BxYFpa3i070XQCvJBIviQGYKCgVnbHOxD/Kk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(10070799003)(1800799024)(4143699003)(22082099003)(6133799003)(18002099003)(3023799007)(55112099003)(56012099006)(261022115727099003)(261022105027099003)(10067099003)(5023799004)(11063799006)(261022113327099003)(261026130827099003)(261026121527099003)(261022075727099003)(261026135527099003)(261028144727099003)(261026140227099003)(261021130227099003)(261021121427099003)(261021123027099003)(261021135927099003)(261102123227099003)(261009223027099003)(261021133027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NndrZCtUa2kyaE95SHVXcTAxVDFRSzJaMWR0bTQ3a0JBMXFsTE5XRU1BMUJX?=
 =?utf-8?B?ZXdwR3daZE5OeHZxMHRrUGJmWWJxMkVSSDJ1RTZhVkZQWXR5RGNESVVWdUlK?=
 =?utf-8?B?b3orZjVnWW41a1Fnb2EzQW4zTmV3NGViU1p6S29iZFRPc3dRbWI0SVl2QlB5?=
 =?utf-8?B?M0RDUWpMWUE5YzVmOUF5VFF5NExjSnFrZ2FYK2hRcG1tQ0JqUWRQcndhbGYz?=
 =?utf-8?B?dXcrcnVLWkE3dEt3cFo1VVJITGQ4ckt4TVB1UlVCdmVYU2FEdWxxUWxKajda?=
 =?utf-8?B?RTJEMm9TUm5BOHJMQ25JeXI2L2xhT0NXRUYxMDcrR3J5Tmx1Wktib0RNTFpB?=
 =?utf-8?B?Z1BwN1g0TU51S2VxNUxqeGt2Z1UyMDVMNmVZejRjOGVKNCtwV3kxYVdkVFlC?=
 =?utf-8?B?d2EyVG1IT2RDRGsrM05wVk1DKzVVVGM5Zm5xdHBDTG5xSUU1NFhRY1diMnZQ?=
 =?utf-8?B?VkhDWFc3eGxrWnlIQVdiWlJvcEhQMHNrR1dWcVZvSFhjZGVpZTNIcUJiMXdS?=
 =?utf-8?B?T0s1cTdvNG85bXdNTUw4b2hhOVA5bUlUc2RWK2YxQVBFbUpnYk9aYkNZcDQy?=
 =?utf-8?B?bDdQZFk5TGxCVWFhSy9CcEM3VGNVUnFIeFhIV3cxbmRtc0pmb2RMZFJSQi9t?=
 =?utf-8?B?eXpyNzk3SEoxZG1wSFBYc3d1QTg3dTV0NUh1YzNweHZmV0NIRnV0N0dmVjRU?=
 =?utf-8?B?Q3owMC9jcFE3QUROYkZNWEIxaDdiS3BlckFJOG4wNnNWWk1Da1RIUENNQzRu?=
 =?utf-8?B?dGxWeGdHTi9aTE9kdlM3eHRxTkE0TVNVUTVjWWV5eGFKOUtxRVBHbzJJWHcr?=
 =?utf-8?B?UEVyTGc2VDV4d1VEUU15SUN4TUhQM0EzellEN2FlT3hoK1MrMXVQZkpmdGZP?=
 =?utf-8?B?US9TWFpMdUZ3aDhvNXYxRlk5eGJhKzNHb0xSZllPeFk4TFRDRUtTUURUODQw?=
 =?utf-8?B?WmZObXdsVWgxdFV5QnBPdGN0LytYRy96SXRmVDhnSjd6RTZhSUNsckRTN2Nv?=
 =?utf-8?B?czA1enA2aXNLUGljZVlERGFHTzhuMG1lb2pRdVQyMVF6KzR3c0FMZndtUmUv?=
 =?utf-8?B?RFZxMFhadUJxa3d3RlpQVHpHMlN3UldzTUwrMml0dXBpVWtXZkVyTGo0UC8r?=
 =?utf-8?B?eC9GdzRvVzFOWmxuamZwQ2NSU3NybzIxY2R5cEFUbEt3WmovREZoWDB5WU1H?=
 =?utf-8?B?U2RiSEFGMHpvOXBMRXR5NjJ0N0p4c1hIVWphRmRJa0I3YkgwbE9neFNtbUxm?=
 =?utf-8?B?akI4RFJzMW4rWG9JMStaV2FKdW9jRE9oajIxdGZpME1ZRkRaZ2tMTEZlc2Fr?=
 =?utf-8?B?R0tmQVJTMXRmZFUrd1NDeU00Wk5nWW1GZ3FKWDJzQlFqdVRidEl4N20zR0U4?=
 =?utf-8?B?UU5saXpZdFhBenZCMy84dWo1dzhNcy9IQmxoaCs5NjgwaDZzVTQ2NGp3QUVM?=
 =?utf-8?B?MmhxL0J0ckR4VU1jODArYzJhTlJyUnpXa3lMZDhKMkFCa0ovRHVZTDVoMnds?=
 =?utf-8?B?c2xMeDltKzM1ZmNlc0UrRUpGTXNENGY1eHFOR1MzTUw4ZDkyQkV2bFdFVXZW?=
 =?utf-8?B?b1FMS1NsS2lwZUxjSzN4RDh3MVh6YUI3NEpSVjhMT1ozSVNLZVdvT3NvWGRz?=
 =?utf-8?B?WmZrRHNVMFdabGx2Vm9QUjIwL1NQdGI1RGd6dzB6TmZSREY4SXhkQkxwZEZM?=
 =?utf-8?B?cnFUTzRLQnRyTHY0TW1vRzdNYmkxWkxzVVRLOXZuUFkzMTZtUHNYWThxWXFn?=
 =?utf-8?B?UkdjYkk2NnR6bDMwMkhITEs2bGVES2lPS3kzZlMzVisvZUZNRjc0U05nN1Jw?=
 =?utf-8?B?UTNZY1RoajA0NitYTWdCQUNNOEJQNmtFSURHTUtFYStlQ24xZll4ZnZKYXVQ?=
 =?utf-8?B?TUJ1L0tHSlBKeU80U3paeG9McjhMRFdacmhlbzdZeGNUUVMwcTZMT1ZxOWNJ?=
 =?utf-8?B?c1BOY1N6MXFzSXVqZVNiRWxzODlzWUFDRUdHdmtqTkpZZ2NCSGNuZ1d4Qnd0?=
 =?utf-8?B?MTQ1cVFaeG9BcG9uWHBCdmFzTzB2ck5jVkIxbWVpK3plNFZ3WVljK1YxT3k2?=
 =?utf-8?B?bXdFWk81anRFZmZzNWdrRVFQWHI0TC83OUFIcTUrZFVOdXJpdEdMZW9OTHpI?=
 =?utf-8?B?VStEbHlSclBGbGxYVkUwcUJ6bnZUaW5KSkRlMXlka0xIcXdYUWI3UEtCcUdp?=
 =?utf-8?B?UTJ6c0l6cDFwYXovSTBINElydi9kZFlXMWE3OHFhVUVCaDhsNlVjdjlSc25t?=
 =?utf-8?B?WTJoZWcwd0xnSFp3WU9MYko1dnYwM3RDSkJrbnl4TklRZ3BPNkxtWGtqLzFL?=
 =?utf-8?B?NnUxZC9GTW5CWHhwZzNQalR5L3A5ZVNhOHdQejhwM1FXOW5Obnpob2M2dmFy?=
 =?utf-8?Q?oMRItJ4X/ivaKnWb7moZ1QeAj2URp9A8Ou17UyaDtWAmU?=
X-MS-Exchange-AntiSpam-MessageData-1: 85V0ioadEVNIPjgOZke9ytN8ZPtGznUzvBE=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46aa6cd6-9016-441b-1872-08df5201e42b
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:26:58.9193
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iboWQvowUEHoo+1TFy3OpyYb78jqm5TzPGVxyByTT8v/w14ijPimJCcDURbqyu2zlVsay19KTwkXIGIU28J/S9DxnH2f6fDSjrynuyGIwEM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6091

On 12/3/26 11:37, Jan Kiszka wrote:
> On 30.11.26 13:52, Tobias Schaffner wrote:
>> With LATENCY_REPORT=true, run-lava-tests.sh ends with latency-report.sh.
>> It reports the worst-case latency of latency or latmus as JUnit test
>> long-term-latency, keeps a history per build and job in S3, plots it
>> and fails a run more than LATENCY_MAX_INCREASE_PERCENT (20) above the
>> median of more than 5 results. Failed runs are not uploaded; to accept
>> an increase, move the history file away. Runs without a result fail.
>>
>> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
>> ---
>>   scripts/latency-report.sh | 101 ++++++++++++++++++++++++++++++++++++++
>>   scripts/run-lava-tests.sh |  11 ++++-
>>   2 files changed, 110 insertions(+), 2 deletions(-)
>>   create mode 100755 scripts/latency-report.sh
>>
>> diff --git a/scripts/latency-report.sh b/scripts/latency-report.sh
>> new file mode 100755
>> index 0000000..959fab6
>> --- /dev/null
>> +++ b/scripts/latency-report.sh
>> @@ -0,0 +1,101 @@
>> +#!/bin/sh
>> +#
>> +# Xenomai Real-Time System
>> +#
>> +# Copyright (c) Siemens AG, 2026
>> +#
>> +# Authors:
>> +#  Tobias Schaffner <tobias.schaffner@siemens.com>
>> +#
>> +# SPDX-License-Identifier: MIT
>> +#
>> +# Usage: latency-report.sh <target> <exit status of the LAVA job> <LAVA log file>
>> +#
>> +# Reports the worst-case latency of a run in latency.xml, keeps its history
>> +# in S3 and fails on regressions. The result of a failed job is not uploaded.
>> +#
>> +set -e
>> +TARGET=$1
>> +MIN_RESULTS=5
>> +
>> +# "lat max" of the RTS summary line printed by latency and latmus
>> +get_worst_case_latency()
>> +{
>> +	grep -ao 'RTS|[^|]*|[^|]*|[^|]*' "$1" | tail -n 1 | cut -d'|' -f4 |
>> +		tr -d ' ' | grep -E '^-?[0-9]+\.[0-9]+$'
>> +}
>> +
>> +get_latency_history()
>> +{
>> +	aws s3 cp "${latency_url}" latency.csv 2> aws.err && return 0
>> +	cat aws.err
>> +	# a missing file means a new job; without s3:ListBucket, S3 reports it as 403
>> +	grep -q "(404)" aws.err
>> +	echo "date,pipeline_id,job_id,build,commit,worst_case_latency_us" > latency.csv
>> +}
>> +
>> +get_median_latency()
>> +{
>> +	tail -n +2 latency.csv | cut -d, -f6 | sort -n |
>> +		awk '{ v[NR] = $1 }
>> +		     END { if (NR) print NR % 2 ? v[(NR + 1) / 2] : (v[NR / 2] + v[NR / 2 + 1]) / 2 }'
>> +}
>> +
>> +# more than max_increase percent above the median of all results
>> +is_latency_regression()
>> +{
>> +	results=$(tail -n +2 latency.csv | wc -l)
>> +	if [ "$results" -le "$MIN_RESULTS" ]; then
>> +		echo "only ${results} results in the history - latency not checked"
>> +		return 1
>> +	fi
>> +	median=$(get_median_latency)
>> +	awk -v w="$wcl" -v m="$median" -v p="$max_increase" 'BEGIN { exit !(w > m * (1 + p / 100)) }'
>> +}
>> +
>> +# the history, with the result of this run highlighted
>> +plot_latency_history()
>> +{
>> +	gnuplot <<-EOF
>> +	set terminal png size 1000,400; set output 'latency.png'
>> +	set title '${BUILD_IDENTIFIER} ${CI_JOB_NAME}'; set key outside
>> +	set datafile separator ','
>> +	stats 'latency.csv' skip 1 using 6 nooutput
>> +	set ylabel 'worst-case latency (us)'; set yrange [STATS_min - 10:STATS_max + 10]
>> +	set xdata time; set timefmt '%Y-%m-%dT%H:%M:%SZ'
>> +	set format x "%m-%d\\n%H:%M"
>> +	plot 'latency.csv' skip 1 using 1:6 with linespoints title 'history', \
>> +	     '< tail -n 1 latency.csv' using 1:6 with points pt 7 ps 2 title 'this run'
>> +	EOF
>> +}
>> +
>> +write_latency_report()
>> +{
>> +	job_status=$2
>> +	latency_url="${LATENCY_RESULTS_URL:-s3://xenomai-images-artifacts/latency}/${BUILD_IDENTIFIER}_${CI_JOB_NAME_SLUG}.csv"
>> +	max_increase="${LATENCY_MAX_INCREASE_PERCENT:-20}"
>> +	wcl=$(get_worst_case_latency "$3") || { echo "no latency result found in $3"; exit 1; }
>> +	get_latency_history
>> +
>> +	failure=""
>> +	if is_latency_regression; then
>> +		failure="${wcl} us is more than ${max_increase}% above the median of ${median} us"
>> +		echo "FAILED: ${failure}"
>> +	fi
>> +
>> +	# the job artifacts show the result of this run also when it is not uploaded
>> +	echo "$(date -u +%FT%TZ),${CI_PIPELINE_ID},${CI_JOB_ID},${BUILD_IDENTIFIER},${CI_COMMIT_SHA},${wcl}" >> latency.csv
> 
> So this is recording every run, never cutting off historic ones, right?
> Not an issue in the foreseeable future, just to clarify the logic. Might
> be worth a note in the commit message or documentation (see below).
> 
>> +	plot_latency_history || echo "cannot plot the latency history"
>> +	echo "${TARGET} worst-case latency: ${wcl} us"
>> +	printf '<?xml version="1.0" encoding="UTF-8"?>\n<testsuites><testsuite name="latency"><testcase classname="long-term-latency" name="long-term-latency">%s<system-out>worst-case latency: %s us</system-out></testcase></testsuite></testsuites>\n' \
>> +		"${failure:+<failure message=\"${failure}\"/>}" "${wcl}" > latency.xml
>> +
>> +	[ -z "$failure" ]
>> +	if [ "$job_status" -ne 0 ]; then
>> +		echo "job failed - latency not added to ${latency_url}"
>> +		return
>> +	fi
>> +	aws s3 cp latency.csv "${latency_url}"
>> +}
>> +
>> +write_latency_report "$@"
>> diff --git a/scripts/run-lava-tests.sh b/scripts/run-lava-tests.sh
>> index f8c070a..5a9b5c0 100755
>> --- a/scripts/run-lava-tests.sh
>> +++ b/scripts/run-lava-tests.sh
>> @@ -82,7 +82,8 @@ echo "Submit lava job"
>>   test_id=$(lavacli jobs submit "${template}")
>>   echo "URL: ${lava_master_uri}/scheduler/job/${test_id}"
>>   
>> -lavacli jobs logs "${test_id}"
>> +{ lavacli jobs logs "${test_id}" || touch lava.failed; } | tee lava.log
>> +[ ! -f lava.failed ]
>>   lavacli results "${test_id}"
>>   
>>   # add test report download
>> @@ -93,6 +94,12 @@ url="${api}/${auth}"
>>   curl --silent --retry 3 "${url}" -o report.xml
>>   
>>   # change return code to generate a error in gitlab-ci if a test is failed
>> +job_status=0
>>   if xmlstarlet sel -t  -v "/testsuites/testsuite/testcase[@name='job']/failure/@type" report.xml; then
>> -	exit 1
>> +	job_status=1
>>   fi
>> +
>> +if [ "${LATENCY_REPORT}" = "true" ]; then
>> +	"$(dirname "$0")"/latency-report.sh "${TARGET}" "${job_status}" lava.log || job_status=$?
>> +fi
>> +exit "${job_status}"
> 
> I chatted with the LLM about it, and that raised some
> questions/concerns/suggestions:

Hi Jan,

> - " A 403 on the first run blocks the job forever. get_latency_history()
>    only treats (404) as "new job". The script's own comment notes that
>    without s3:ListBucket, a missing object comes back as 403. In that
>    case the first run fails, no history is ever created, and every later
>    run fails the same way. Either state s3:ListBucket on the latency/
>    prefix as a required permission, or handle the 403 case deliberately."
>    - please check

a 403 leads to a failing job with the aws message printed which is
something like: "An error occurred (403) when calling the HeadObject
operation: Forbidden"

I would keep it that way. It is a sound error message and from my
perspective it is correct to fail the job to make sure we don't silently
skip recording without anyone noticing.

> - " Missing documentation. tests/README.md has a "CI Variables" section,
>    which should list LATENCY_REPORT, LATENCY_RESULTS_URL and
>    LATENCY_MAX_INCREASE_PERCENT. It should also describe the required S3
>    permissions and the reset procedure ("move the history file away"),
>    which is currently only in the commit message. It is also worth asking
>    whether any bucket lifecycle rule could expire the latency/ prefix,
>    which would silently reset the history." - ack

Fair point. I will add some documentation.

> - "History can't say what was tested:  The commit column records the
>    xenomai-images commit, which barely changes between scheduled runs.
>    The kernel and Xenomai revisions actually tested are not recorded. The
>    pipeline and job IDs only allow tracing back as long as those logs are
>    kept." - this is indeed a very important aspect to reconsider. Results
>    should be keyed by Xenomai (cobalt, libevl?) + kernel major version.
>    And we may provide some tooling to generate an overview over all
>    versions after doing major updates.

Yes. Valid point and this has to be improved. I think we need may even
need commit hashes of the next branch and cobalt/libevl. I will propose
something in the V2.

> Then the LLM was concerned about the 20% - or whatever we will select
> globally(!) - threshold. It could be too small for some boards, to high
> for others. And I would add to that that I'm also concerned about the
> measurement itself. We do the median over all measurements. If we once
> improve some configuration, it will take a very long time to define the
> new numbers as the new reference - old ones will initially dominate results.

Yes these numbers and measures are chosen somewhat intuitively but we
need something to begin with.
I think 20% are good starting point to catch an increase while not
failing the usual jitter. But feel free to suggest and discuss another 
number.
This is set in a variable to allow overwriting this individually by 
setting LATENCY_MAX_INCREASE_PERCENT as needed. But I guess this
fine tuning may have to be done in a later step.

Regarding the median over all measurements: Yes and no.
At the same time we are picking this very stable measure on purpose. The 
main concern was the other way around. We want to be able to detect a
slow latency increase over a longer period of time. Only looking at the
lets say last 10 results contradicts this goal.

Sure, there are more sophisticated measures that could to a more
complex analysis and I am certain that we want to reevaluate parts of
this as soon as we have some data that we can take into consideration. 
But for now I would prefer to start with some simple numbers and
mechanisms that are easy to understand.

Do you agree?

Best,
Tobias

> Jan
> 

