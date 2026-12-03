Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282094;
	b=tWC08f9uB2AbGhO4Xc8c6h+OQ/o2n1AEBzAscRX7ZOzr+gKSBFtSmKYDnot6IlLnfpAS
	 /nDVoDcV1tv2S6Q+ZGlcD2TfZ3thOXHAnOvx8Lipg5gg6TIgBle4via8eL/S3fUTdjwNk
	 IlFa/BiPGBDJOXk/OSH1/sulIIZF2iEHFVCGBL/xR6ts30/YTLP/3DeStx1D5b+umUjfq
	 2ZzQ5kHwYrOlvK+zCgnSozWQRc8hOASB945XMhqiLDbWq45umHK0qfv4VFEJcDP/l5SeU
	 gguajc+YDRj8INU7ZW3YLEACZDCIXgsUqvwOoINawIjsneDmRjWQUq8qr/JSBbcp63Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282094;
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
	bh=4C0cRk33e9y8rH3fZZfmBnjyLDJDh9SP6uVn+Y3lfzY=;
	b=kD3A/woKGESU9dI7oTfgVEZ00NxA67xA3xoXzn6PSnE9TE7AYxfL1pXDONMwqgpzNyna
	 8gutN1a2QM0c4Ns76Fmo+3dlij13S8+/A19z+r2lCwtG+YW3lbSKLutB9fHiDn85z2ydc
	 QmuBO+QJkfXOIDMWXEdboWj4PZuxnfg3daFw7o0VHY81i4t2N8l4dATIxJn4aCHR/TUyT
	 o45rYd+coLIvuUH7R0hRVj70W5GCVtlTA9OKbaCVnzZEWaFUj/ej4cKQqYOnB4Cvb2n9O
	 wI160/GVKvO13OcHpAHkQwGRts/cuJnf4TwoPxXSFO5spjeu7hc+MoO+lyPaBmxxN8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=IzpR6b27;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.52
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011052.outbound.protection.outlook.com [52.101.65.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323B3606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 07:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=IzpR6b27
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=STc51UfiZr2yW7kZUNPZYnMz368NLOT704dT5Gypr4M+Vx+tLusPLWhiGIT4LN8paY0vKA6jQueZSf/nQmVXKe0sG0owpLRNoKzK50NAh8pkKNveLUVPNbOew8G2RvW6D5mTaeiHaPHeVJmgLuU0CrB3a1fzG/eHlgL0ve3URO/YcLu71PTMb/Ie7xullMqs/MamjnnvrJD9C5nMwBCzWzzprX1EPCokUU06l/41LelbGWl4C0lO3o/2tAodHejJF13G4Q6bm6DwtR+Ev/Em9qvWwIlo5pJnhuI/1A2p82bBgIwBgG9V5Qp+3hZQQKSXK+hwGqdmdEs/3t0uNWsbKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4C0cRk33e9y8rH3fZZfmBnjyLDJDh9SP6uVn+Y3lfzY=;
 b=CaXBU+EGon9cIcUE2aZ4I/IZFokS/vGHpx6nKj6H4R9eyIJYLgGzmohfINaDH7CNe6YsQQ6zjV5n8T/xdxnyi2PSqTEE235nN0TwZVVFiBvHFjLvddJxOC7YEqbELJHEIPeiSqDH+yIlrMOD04WPOtpk8Jav7PgHIGRPu8nZt0pMJ9u+otgnlBLpjg+4X+5aO0KPjwHzPVNJ3/3owyqs6Jt753bj564p8UxtuRoXKTco0Vzy+eovvBQ9FNUZlJnZwnaV/a9D1riO5RMVglOeXQyi0ObSubzSrS1WBL8pD3qikPqycqYyX48tAxOzGe4LlN6E4qB5K0WLgZ3IOoAg7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4C0cRk33e9y8rH3fZZfmBnjyLDJDh9SP6uVn+Y3lfzY=;
 b=IzpR6b27bunD1Ehu9040bvZBUs2WGlolCYaurC7InZIp3gLGvGv1XLMzTYGNTIDhZiIgsIxc06no5GhTQbj7GIph/U5BRxJtjJt9XnNxR6Hme5upqmg8fH6rkXRJ++wljdtLAlxYgEF46RkzSpDddVJtm5tn+B5ubPpSE7F/A+kEZxkFNitwQbEu/nezXa183aYfr6lekTA4eALYrVi+d2/qb7UkN7L/qwiWO8QyO70tD84YyYKjj1XJtpdaDhEj4Qzp/Pm/6LcfAO0uH/ftuguAgp/DHZFsiM1zyhfOHUqJerBiidLd/FiGDR0tvSfd+5MZ1P3iJ4Xz5tfKpwy5lQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by MMZPR10MB426865.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:190:37::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 07:14:51 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 07:14:51 +0000
Message-ID: <8818187f-48bf-4531-a034-2a292ffa55ad@siemens.com>
Date: Thu, 3 Dec 2026 08:14:50 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC 2/3] scripts: add run-local-lava-tests.sh
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>, xenomai@lists.linux.dev
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
 <20261202123559.582019-3-quirin.gylstorff@siemens.com>
 <85d8d642-219b-4bbd-a5e5-9a96f916d224@siemens.com>
 <400789d5-bb1c-42d3-a152-78e63a30c520@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <400789d5-bb1c-42d3-a152-78e63a30c520@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0096.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cb::10) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|MMZPR10MB426865:EE_
X-MS-Office365-Filtering-Correlation-Id: f06034be-a049-47ba-81c0-08df510d1f28
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|5023799004|4143699003|11063799006|6133799003|3023799007|22082099003|18002099003|56012099006|10067099003|261021121427099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261028144727099003|261026130827099003|261102123227099003|261022075727099003|261026121527099003|261022113327099003|261022115727099003|261026135527099003|261026140227099003|261022105027099003|55112099003;
X-Microsoft-Antispam-Message-Info:
	VB47jGHsWvV3wkoNiwNLBmfnT81gUklOm6ghTuZZ7Ta30g4DGxY8swgxSjrsotVc9/Xp2pFUx3Sd2icpHhM7t0VJVC99h/Nxf9Xd9R4YukcI9L9FfXstdF0WdTh+iDWIs0E+3JL6c2gpFgoJB1QRXoLcQfUiMG6WHWKX3zN5JyFKjWMK3ztd+BQTIK2o9FkuRtzt647gLpru3ttmHOD4oNN9HMusLuUJcUUjj8hQH9Ca+WMWkigC2iBPediW8XryvT6Mw/XAczZ1eNrF0Xbay8yiMy1o0ip4E1o6CITTDRoQoB2kMHwYFykqkJ/Jz1TbEhoGH6MUkTy9vSIe76mlXY3CfvW28lq3tjIWlkoYcwZEEiPvveRsK/p3w7U+TPv+bfCPdsarWpuFPpviM+LOTt06EJia6rpI0a0AezFGQ813/KXAW3pFB+u+1ODAQBaMZALDpL/C8zDeAwm1zFSkdgDV06tDq69ANioo514VWEyeYsXJlEnW6hgS0FZL3G3LJ6V+kkbUZnglOvU5mpI6kqMtQmK+DaxGBRI2q36jbaY3xx01R+vcvwLpvPNBtReTbw5TN4kscpqx6/e4w6LgB+DFTDuNavN2aGPAIH1qG9bhxtYy/66d/Banyi4r9j516HGZd35y9GEajyx+CiCSk5Kkie5UvaMWItE4q6pqA0I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(5023799004)(4143699003)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261028144727099003)(261026130827099003)(261102123227099003)(261022075727099003)(261026121527099003)(261022113327099003)(261022115727099003)(261026135527099003)(261026140227099003)(261022105027099003)(55112099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bWovblBUcHYyV3M0a1dHeGYwR21Fa3h6VFhTZ202bVNjUmZ0T3laRHRFMTFT?=
 =?utf-8?B?MmJOLzRJdk9jVXE2VGQ4ZVhPakd0Ry92bDFseXpHVlRYVjhmZHlvWGFsd3lm?=
 =?utf-8?B?dXo5RVpQQ2YrRGU5YzJONmI2SUVmUzh1Nk1SNXdXak5DM3lhUy9QS2dOMVlP?=
 =?utf-8?B?K3RIOThvWkxyZHZNMzJiL25Lc1NyU0RQSmtxamd2L3B0STA2NjhHdGoweUI3?=
 =?utf-8?B?WmVPTGIxNnZ2MU1jaEd4RWNsTkdNTXlkTkVTcEk0cEk1ZnA4eFprQW5JeU8x?=
 =?utf-8?B?cDlXb2YzUEpPVERvOGpEWU5ab1VKK2pEZ1pEOW1pNFpubFV6WThLakdIRGVJ?=
 =?utf-8?B?ZEZLM2NpaEl1OE0vcERtUm1WQ0pISStlbkIrMnU2QWlVSnQvV2gzK0FKUk50?=
 =?utf-8?B?TTUvKzRpMmJmOFQwNEFmdm9JalByMXhmQ2dYc2pROUlsNS9WVU9XdVlpQVFF?=
 =?utf-8?B?cFhsSUQwdjIreVI3c2Z6V2pSWHB5bHNDSmNLSnBSZXU1N2JnM3E1UkNpcER3?=
 =?utf-8?B?aU5Tb2VwRW0zZVUxSUI1RDV1OVlESjdmY0Q4T3J2MloxNEh4NTcrdU1iOU9t?=
 =?utf-8?B?aHJFRmlaL3BTVXRTRFhhWHRzSDQyYmM3WGVlWUJVOVQ0L0g3ODQ4Nk01ODYv?=
 =?utf-8?B?ZFVnYVdpNjYvTHB2MzgrRFo1bG5BRWQ5dDZMNHl3UWlEWEY1OWlpYW5CSHB6?=
 =?utf-8?B?aGFwd2JYVFpqTklDdytuZmxqVHJXN0JBZjdGVTlnYTRlMTl4L0psQURrQURI?=
 =?utf-8?B?bzdtcndaZG1JZlFFdUhVNHFhL2x5NHNPNlhJS2c2aG5yRzQ5YUZCajZKS2t6?=
 =?utf-8?B?WmJxSlYwdHdLQWVtYmMxQ1RiQU9QaERkZ0ZIVXF1QzE5MTdLSlZuZHc2WldV?=
 =?utf-8?B?R3M2WkhseGYrQnJTako0djRDajdjMnMvNGgrZEFRUmEvdG43MnMyWmZoM2Fp?=
 =?utf-8?B?ZHkxSzNaeHR4dzhoeWNOMHR5T1ZWSUJKWkpHV0dJSXhUdGJ3Q3FIbDRPUWRV?=
 =?utf-8?B?Q0xGTmcrbGRZTTg0U0NKM2xlRnoxUXdldjd5MlV0MEpCZFdDNlh3d1E3UXFj?=
 =?utf-8?B?RUc1SGxIRTFDZE9oeWd6eVZVRHpFNmo5V3VOZzBmYllTVktnMWUzK0xxUVRp?=
 =?utf-8?B?S0c3U0w0UFJnNHpxNWloMHBtTFVJTHRzZXdsVXRnS2tTa3I2YVJGVUJ4dWdi?=
 =?utf-8?B?djlLeitqRUkwK1NuT2RrWXFSUFBaMVNvYkxtcHpmN2dBRUVxME1OOWRFY2Ur?=
 =?utf-8?B?ODhMREFSdzlJaTBPd0FjMjE4enZaakE5NU1hWEU2bENZVVJZbGxMak1MdXla?=
 =?utf-8?B?MytFZEVubVk0V1E5ZUhiUXA4Ym1vMzBoa2xsVUh2TEF1bG5TSjhzL0NYVE9U?=
 =?utf-8?B?Zk5uL29zMHo0OGNpNlVQUWNPZmRQN0JLN0NrSi84V1gyMitwR2JzRzU1VURa?=
 =?utf-8?B?ZTVtdnpscEcwRTFYRE9IeFZvbFJYL2I0Y2xnb0V2cTlKaGtVZFcrREthNktn?=
 =?utf-8?B?UjAzQm5DaFp6UDRLT2drU0EzZVpNQ1FTZzZRRFVROExqRUs3YmhpRnZSR3Ur?=
 =?utf-8?B?Wmc3bEU0Zi9oTG9NemxIdTY5T2dDMmZPYjBHaUFTWGxmVjZ3UGloZncyT1Zl?=
 =?utf-8?B?R2pramt1L0lSQnI4YnJ6OFZiRXUzQktzRkE2Sm04aVBsNFdXT3E3dTJVS2o4?=
 =?utf-8?B?b2d3aktrOEtrTmdVYzgrOWdDMXZIQjJyTzVFYXFOMFpUalhSeno3WGFtTG1Y?=
 =?utf-8?B?NkRxVlRGdklHVkxyTyt2dmVydmpyOWRWOXJKUExEYnVVdld6eEttWmxXdlpw?=
 =?utf-8?B?b1dNWEF4dE5mcWZDeDd1cEQrVFVhNW1ObmpuaFY0Q29SRTB1bzRKU3dzaGZZ?=
 =?utf-8?B?dHY0VDhKak8wMyt1ZzFTOXBiL0N0eDdFTXlENTdrVmNSZ1Flbi8zL1RmckVQ?=
 =?utf-8?B?aTB2RlVVVUdmbkQ4d2VZUnFKT3hWc2VKMmdxbXpiZ25ZS0pMMldmSUxpd0I5?=
 =?utf-8?B?OWlQSXdLV0NRc0RwVk9wdm5XWDB0TXIybkc1Smxwd3RVb0NiQXh1eTR0NjRR?=
 =?utf-8?B?ZFhxTHdZR2lieThhVzZnV2pxRXRDSTJPV1lMWEhhMHpvS3JsQ29FMnRwVS9H?=
 =?utf-8?B?eFVFRENBQmx3RVhwZU8yZ0lFV3F5M1R2UFpXcWM1R3p5anh2OVRmeE5EZ0R0?=
 =?utf-8?B?UUh5TzJRZzc4ZGpBR0ZVNzMyOVZzYVB5MmVPMHJJWHdxeUF0dmc1UlhrU01P?=
 =?utf-8?B?Z200eFBvMjQyVUdFTHlObDVGQzd2RXlyQmRDMFZzTGFFbDkyVDBMSG9ya0JE?=
 =?utf-8?B?NnljUHhycFYxTm9RdTJpazFFMTJJc2FDUHVhUDZRUFZBN0g4TWhMZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f06034be-a049-47ba-81c0-08df510d1f28
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:14:50.9668
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e/KDKxVCDiwye4hMia/wUZinoZXQLNwcXUv2JfsQWMg3Ih8Vxd+LCRxHukLVMhDOh74s9iuO6o5MN2EF/Xc+4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR10MB426865

On 03.12.26 08:12, Quirin Gylstorff wrote:
> 
> 
> On 12/3/26 7:39 AM, Jan Kiszka wrote:
>> On 02.12.26 13:35, Quirin Gylstorff wrote:
>>> Run a job definition from tests/jobs with lava-ci-run instead of
>>> submitting it to a LAVA server. The environment is the same as for
>>> run-lava-tests.sh. The job file is rendered with envsubst for the
>>> variables of the template only. Setting DEPLOY_URL_OVERRIDE tests the
>>> artifacts of an earlier pipeline.
>>>
>>
>> Does this work with non-QEMU jobs as well, e.g. if I would spawn it on
>> an RPi for our RPi artifacts? Just to ensure that we get the script
>> naming right...
> 
> You cannot let it run on the RPi but in theory you could create a local
> setup with lava-worker installed on your machine and connect the RPi to
> your machine. Then  run some tests without connecting to the lava-
> server. the intention of lava-run which we use here is to test the lava-
> worker setup.

But then these boundary conditions should be stated, at least in the
commit message.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
