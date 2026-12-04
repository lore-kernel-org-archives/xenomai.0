Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796375648;
	b=xFlxcrAyvXi7yi4+M5A4BvuTw0HLRdD41YEXjQtcbGct89xbr8bu/PB36L0MR8ASXuFx
	 OqR0mpRJNDq/v1iueKrX7JVDghgivgWFGt1u3WMZz8hy0Jzw0LhwMPEuVyb51KivDzKyi
	 f3LCDWbP7egspNP3Zxjb9+G9mfUPcNBIGQavwcl1COJZoLWW082srs3HTsY847SirURL8
	 tosUQrcX9umRb1jklsy7ATYKQL1FxRQcCrgQRp/3CJkrfYPC8ZK8Sx9Ok6XqiH5cUyozc
	 NcUFp5nVfOZzZZjZeHJDZWv8Use/fmfDu7kRsyOrPaaQL+fwU5+yKeGYsPqN8zR65Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375648;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:Autocrypt:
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
	bh=/c+MGDNtc0Mqolnt/a0nzxUUqXf0AUWAQCQJTCCjCk4=;
	b=MYX23Maec3wcV65gII/o/FfMLKawSji/QBzkJSOhTjfsncdyw/E+UOLnuSAJywyHmiVB
	 ZO6IeX4N45IUGoREmU1rd9Xqzodumx8K9TCFvY+pRGw5LfhScxtUdkGF9OtBjxQNsxXkN
	 cLk9z46RsQoeBYH2utMtFMiykQPzPCJHtkHR1R0Czf5B2MlJixZ9hZZObbcF0FgBFlfQm
	 wejGv+fVhH11d4Q0x13k0OSTj1Gw2w93TVjpdVLZZrN2x2mOwTGeugbCXJHCspLyC7bmx
	 VlSWWjYZ1Fv0CgBwgM1HzvdTiAxbF8xqg/Bl6zIC9ctfjtGbuGY0eCEZULdgTMIfUYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=guOwF1eY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.15
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010015.outbound.protection.outlook.com [52.101.69.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9F2606A322
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 09:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B9F2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=guOwF1eY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OOlJLPAEYjWrMgaAfazitpHpVQSjdZmH5F+5tUviL3K5d4gL/rfWHjW7cktADu+D3D0D57lBCOGYyXWCWTXotfl2OsEcYqNWaO2IQAAUNzbGqLOOvim9tsMUefTrikuRONVRfzO7rpoSg9j9uLUrmbfU0LmGZ5p+Xc+own2p9tbQ29eQaQBE2UUaloTMzu+8JFlZZPzIzTrrkiUGCSYKdLVam+55O5LCjeMlxYNdVuvWl821DM6ibaGqE2r5wlH7vpO9ySnrf56aEnuXDOv6T3MtcNLyKDMAc/o6eih1WkdKGc19g2qznzygqup+6KaZaRnR/dUBBCQ7gR75k0UNBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/c+MGDNtc0Mqolnt/a0nzxUUqXf0AUWAQCQJTCCjCk4=;
 b=FwDcH72zsQa9d03QO806liA+7EhirErdccWdK5a7v8cOba5CTA2uaSVJLbb8Va1cluUXE2jxy0rk4PMCBtBrQ1+zkLURHu2FX9kzhEIs5HHvdo7V+yfi/XQGxcwESKI5W7nGisTp41qHg9yaIGYBqIAH8CmEQrBmIzGRthg09sHS7qtg3R3A9LydMq9P2PCW4diazJlEeQfHUTTYg5/f8q0PP0PVudND6tmTNXcBS5h7SgqbI9qclUkel2Jul4nNKpSMxTBY8QcUjPL8F57rk0Bm7lloYN/1XXsiaKGgTAIXuckS8PFI77bflS9HeEAtUB3sJxOUD7/V1H5eeks28w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/c+MGDNtc0Mqolnt/a0nzxUUqXf0AUWAQCQJTCCjCk4=;
 b=guOwF1eY6rOXpgw76yFiD0PVkm6rWgOBJQvCQIuxeFonw7Efhq1kIBEFYEcbisjgad1xWZAXDEkLn31K7w0THcG5vvUCz3SN1ngRKh3B67VEqzYzCEpSE6xTPBIuCSUPotLS2yYBVZjY18VKqpwYRRAxf0wWilvK/IQMCswSi4/ntssO8flz8ojm35SwLh9+JsWTWdvNT12pH8CAghXIm8wcHwLN3EjBywwmJIhd32Pm7cloiqLTPEnm+iApv0WDYpesXnOBsjG9LB3wWcxhIbhTl1CRvNXX1+rpTZjvESA9MTOtvtqxVWiaL78NYjXus4Rh4FowG8vGkMty8eLUkg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by GV2PR10MB6282.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:74::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 09:14:03 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 09:14:03 +0000
Message-ID: <657599b1-2424-4a07-a7fa-1113fbf7918e@siemens.com>
Date: Fri, 4 Dec 2026 10:14:02 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC v2 1/3] ci: extend lavacli container to run
 LAVA QEMU jobs on the runner
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
References: <20261203122355.788811-1-quirin.gylstorff@siemens.com>
 <20261203122355.788811-2-quirin.gylstorff@siemens.com>
 <6728f4b8-8c31-4993-9e56-a298f0f57c14@siemens.com>
 <c4cafbcf-e43a-4649-af7b-00817e9c9f8d@siemens.com>
 <9371818d-df8a-48e8-97be-5b795846fad3@siemens.com>
Content-Language: en-US
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <9371818d-df8a-48e8-97be-5b795846fad3@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR2P281CA0136.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9e::18) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|GV2PR10MB6282:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f7df287-9a0d-49a6-479b-08df51e6f0c0
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|4143699003|11063799006|22082099003|18002099003|55112099003|56012099006|261021121427099003|261021123027099003|10067099003|261022113327099003|261022075727099003|261022115727099003|261021130227099003|261021135927099003|261026130827099003|261009223027099003|261022105027099003|261021133027099003|261026135527099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	U2H6kelaXFois3sxNQxpE8y5RiWN/7UgP5sCGCnC4K/rdrnmBMLXR4VBAN7voj5y0p+iBicdV3JoPjAmaXnK5iWUk9T5mOLyb57BqOIoBmyWU5rLnn5Adx4CM5Hp8bSabV4Edp1L81R8rdClwciSjnXV8XDKwCkOeF+Ajljw+GvnF5RNiBm9AK+81JE71UmOg9v37ynBxWhnTQ6kd9HPwhFdy//KDmvBA+a9ZANfvX3UkSjmZPEIj+ss7kp4h2mBYxJbrHTEtjV3zvU7sw2qL4zA/Lk2h6mlOznnNEagJgpn0Rto27wBGdLd2qhA5xg62RrJSwHEE3/F+FN88UzmJskY6w/zRzcBrspkW+uQwrZ1HSWfzS/eyw/J+sMkZAxAbxBD01+rHkw1hdW9N7fpAUePZgY7uqHQbwnrqLtK/KHPjUZVXdg2o3gLsKTOJV3CRijbOp2IfFNeyPBHvPatkMG6U53gUxcXDVGMCS1xM3qDsAuR8r4L/alKiUfVSL9woGctnu9I3Hz3qWq4Fg7wp04ui5UxPVMLwyCI/qgf2IZIJvg+bCYOAJotpI3COVXqphtFLqEy5bCTAVK+YVz8sqC4eanuBhDOvPfDQxy0xMbLi/LhrQNp9ezv/YUI6ZxqnWX+KTJ4v1Fc98ia8vkB3YPif9FE2mj4NywGNuxUS70=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(22082099003)(18002099003)(55112099003)(56012099006)(261021121427099003)(261021123027099003)(10067099003)(261022113327099003)(261022075727099003)(261022115727099003)(261021130227099003)(261021135927099003)(261026130827099003)(261009223027099003)(261022105027099003)(261021133027099003)(261026135527099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NlJTSmxSdDhDbi9Dakd3TmpEYXAyTnI0V1pqUFdVcC9OUUlBYWxvKzYxV0s4?=
 =?utf-8?B?U1pYQXNock4zbzdFTHhiczlYOXdYOUl0cHVGTzIwYnYvejRsNU9wOVV2Vnpl?=
 =?utf-8?B?TnF5OHgyTTZCSnNVUEtnWGF1MjNNSVJPdXl4U2I3dXJNcXRTYlZadmVTaHRy?=
 =?utf-8?B?TWkzZUZTZHc0Z01OeWJKN3J2Q2dqSTY0RHp2aitYa0VDb3hadndXSDg1TzBQ?=
 =?utf-8?B?MVFIUlY0WEtDT2QrZDBZUzVDODV3TE00Y0xJd054ZnNoOUVBVzZWM2UyUVZW?=
 =?utf-8?B?cUhKV1BYR2JRbUFkdk1ibG10ekEyN3NMQ1NycVFPVGRZVWExalpIamVSeng5?=
 =?utf-8?B?VGpGWWd5ZmxEUEtNMEJvVUFCY1FHZWlxUW5oQkwwL2hlL0J4NWxRSzdHVWsz?=
 =?utf-8?B?eHNVUHFmR0p6R1BXUFBDQUYxeUF2MkZZTVQzTzNVWlI1bW5ETlZpVmpmcmg4?=
 =?utf-8?B?RGEyNW9QL2pUeWRpNHQ1TGpjUUZHSThRZGlYRVNjZmpVWkdGRTFpWkE0YU1V?=
 =?utf-8?B?amh4N0dXcEZGUmVuOHNxWXpDZklJeG1qN1hpYSt0bDZ4OWlCcUpsek13MWxJ?=
 =?utf-8?B?cVR5bGZlMzliTVlmUFozR1BLN1dlSnJOaGJQRTBLN0JCS2RKMFg0eEJOb2h5?=
 =?utf-8?B?Zm9TTFdyLzZ3NzVKNXZkSmdSaFJhZWtpbjBoV2UzSUs0cnZWQStTejNxTkFE?=
 =?utf-8?B?QlVPK3I2ZDZ4Q2sxWitsaDk0MjM0bHB4QmNYZXhuM2VQbU1PNFhQaHNOMnVr?=
 =?utf-8?B?aG1FYStVNjlGelB4Vnkxc2JkZ2V0M3B4MXlWdTVLUFl4V2ZUb3V6Q2J3RlA1?=
 =?utf-8?B?T1hqVlB0YmI5U2JHYmFqdGk3RjBTYVExZ0E1MittSnAwU0ZrQlFVdUcvVXRW?=
 =?utf-8?B?WUtvMi9xcXlJQ2dUMGVSNHJMNndodUZzcllHNWUrcGs0SjFmaG5GZHkxeU5X?=
 =?utf-8?B?dzlzbjU5cmZZcG5sL2t0QUJIQzBlYUZrQVovV21RcGdJcThPSFlWK1d1YlMx?=
 =?utf-8?B?U0hvVWN0bTJUaHhOeDdKMUErd3ltMlY1ZTlzeFpGVTJkYU14VnlRbTE1US9p?=
 =?utf-8?B?STJkRm1sdS9FdHV5NHJPMlBiQnh0YmZ1ZXpSUDhYbGJGTzJyVGFNNHY0c0ZQ?=
 =?utf-8?B?Z3FKdlZTN29hb1kvN0t6bExITTNJYUJRYTBIRUM1Uzd2OGUvRUNza0pIV1JB?=
 =?utf-8?B?RVVpQXlHd09ubDNGSi9oc3VSK0U1aWFUc3pHOUtSZ1JvTy8rbnFKdFovejY1?=
 =?utf-8?B?VjJIc28vOVVwTVNrVW1FL09hMlgwZVoyaklXRHhGZmtkOW9SajR2MUIxQzJ2?=
 =?utf-8?B?V2I1aUZ6SlhlczdMWlJMKzhReGFZdjZBaE9PN1Q0YjBHTE1BT0IzY1B5cVds?=
 =?utf-8?B?TzF2bW80WG5ZRklnbnpESzRmV1NLSmJ6Wjk1cFFYNFRaMTBTeGRKK1pwVXJy?=
 =?utf-8?B?T3FEeWxTZnNTN2ttdFBnZDg0cXhteHBmZ0pBdW5odjREekV0WjRSZURjTS91?=
 =?utf-8?B?TE1xUVplMzJnREhWeExsMEQ1MW12RGtBYVF5cHhPSUltRnVhWUQxZzJOOWl3?=
 =?utf-8?B?WDBqMUR3SGRmOTFlNVlVWHR6S0R4bXVCWXJnS1lXK0UzY2Iva3Y0Z3o2TjlX?=
 =?utf-8?B?RlkwVHFUc0phY3g4NmxHaXh0RWs4a2J4SXAzd1FjMXVaRDlxVWg1R1BOdzJw?=
 =?utf-8?B?RXczV0Rnd3Z1RnJFVHRucG5Ia21zUGVCcFByNnFwVllIdXRzQ1pTWFh4amNI?=
 =?utf-8?B?d2RnVERzWTArcHBFS3pseFNMRjlMMlRuZTJWZCtVNkF3NjRVRTlIbkx5LzFL?=
 =?utf-8?B?YlBCajRDWTY4Z1ZKRXFRSW5LZ1U3TFRaWnh2WnJpSWpCRitYdnVzNFBDSE9v?=
 =?utf-8?B?d2t6QmpDanh3Q0szR0VCdk5BOGM0RHMxQkNLT3Z6WjZqbnZXNlBSQW1SSjZh?=
 =?utf-8?B?QTM5d01nYmgySWtaOHlYZndkWnlERHp2bUt2V0kzZFJtbVlzQmoxNFBtUkQx?=
 =?utf-8?B?RVYzblJuWEkreUJMaHFWbitGTGNwd3hTeTJCWFFmM0RQcmROZWwxVUZ4a3dR?=
 =?utf-8?B?bHZXdUkzWWVrZk9XYW8zUDVRQkZac3lNU1g4T3RqMnl0c0dORmdBYUJ0dklM?=
 =?utf-8?B?RWs0RmI0azdBN1g0aDRzbU5NS3cyamkwUk45TlM3T0xGWXVxb3dXRlVsTEpV?=
 =?utf-8?B?ZlVPSEZIY1VlUnhaQmFGK1htRVFjWWVJblYxS1VyQUl6ZDdqdnZUanR0Z0xH?=
 =?utf-8?B?bjNaV3dTd2lvZ1ovMXdmdi9VZTAvU1JaRnNJQnZDNi9ZS2VKamNLemc0S2JB?=
 =?utf-8?B?U00vUDRsNllxdDN5T0hTODhkcGFwQmtNVjU1MUIvUVpFQjFNZW1BNkQvdmVN?=
 =?utf-8?Q?iIiEGlnS3Ihdga3M=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f7df287-9a0d-49a6-479b-08df51e6f0c0
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:14:03.6428
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DTBBW0vDBNgDZzqJXjDKD1Jo25BTY7wixoVkvkyjlw2G8/rPea1lHD60/PPSDqZ9+cM2uyoWBCJgZj1QU/jE4/jtETcuJqZM/NpozdpR5rQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6282



On 12/4/26 9:34 AM, Jan Kiszka wrote:
> On 04.12.26 08:48, Quirin Gylstorff wrote:
>>
>>
>> On 12/4/26 8:12 AM, Jan Kiszka wrote:
>>> On 03.12.26 13:23, Quirin Gylstorff wrote:
>>>> In preparation to run the QEMU test directly in the pipeline to
>>>> avoid the bottleneck of only two QEMU instances in the lava lab.
>>>>
>>>> Extend the existing lavacli container:
>>>> It is now based on the lava-dispatcher image and keeps lavacli, sudo,
>>>> curl, jq and
>>>> xmlstarlet. In addition it contains lava-run (lava-dispatcher), the QEMU
>>>> system emulators for amd64, arm, arm64 and riscv64, the LAVA QEMU device
>>>> templates and a small wrapper, lava-ci-run.
>>>>
>>>> It runs a LAVA job definition without a LAVA server or worker, fails
>>>> on any result other
>>>> than pass or skip, on a failing lava-run and on a run without results,
>>>> and writes a JUnit report.
>>>>
>>>> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
>>>> ---
>>>>    .gitlab-ci.yml              |  8 +++-
>>>>    ci/Dockerfile.lavacli       | 17 --------
>>>>    ci/lava-ci/Dockerfile       | 49 ++++++++++++++++++++++
>>>>    ci/lava-ci/junit.py         | 75 +++++++++++++++++++++++++++++++++
>>>>    ci/lava-ci/lava-ci-run      | 83 +++++++++++++++++++++++++++++++++++++
>>>>    ci/lava-ci/render-device.py | 45 ++++++++++++++++++++
>>>>    6 files changed, 259 insertions(+), 18 deletions(-)
>>>>    delete mode 100644 ci/Dockerfile.lavacli
>>>>    create mode 100644 ci/lava-ci/Dockerfile
>>>>    create mode 100755 ci/lava-ci/junit.py
>>>>    create mode 100755 ci/lava-ci/lava-ci-run
>>>>    create mode 100755 ci/lava-ci/render-device.py
>>>>
>>>> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
>>>> index 51da0ed..bf60c78 100644
>>>> --- a/.gitlab-ci.yml
>>>> +++ b/.gitlab-ci.yml
>>>> @@ -101,7 +101,13 @@ lavacli-container:
>>>>      before_script:
>>>>        - buildah login -u $CI_REGISTRY_USER --password
>>>> $CI_REGISTRY_PASSWORD $CI_REGISTRY
>>>>      script:
>>>> -    - buildah build -f ci/Dockerfile.lavacli -t $CI_REGISTRY_IMAGE/
>>>> lavacli .
>>>> +    - buildah build -f ci/lava-ci/Dockerfile -t $CI_REGISTRY_IMAGE/
>>>> lavacli:$CI_COMMIT_SHORT_SHA -t $CI_REGISTRY_IMAGE/lavacli ci/lava-ci
>>>> +    - buildah push $CI_REGISTRY_IMAGE/lavacli:$CI_COMMIT_SHORT_SHA
>>>>        - buildah push $CI_REGISTRY_IMAGE/lavacli
>>>>      rules:
>>>>        - if: '$CI_PIPELINE_SOURCE == "schedule" && $ONLY_RUN ==
>>>> $CI_JOB_NAME'
>>>> +    - if: '$CI_PIPELINE_SOURCE == "web" && $ONLY_RUN == $CI_JOB_NAME'
>>>> +    # keep the image in sync with the scripts used by the test jobs
>>>> +    - if: '$CI_PIPELINE_SOURCE == "push" && $CI_COMMIT_BRANCH ==
>>>> $CI_DEFAULT_BRANCH && $ONLY_RUN == null'
>>>> +      changes:
>>>> +        - ci/lava-ci/**/*
>>>> diff --git a/ci/Dockerfile.lavacli b/ci/Dockerfile.lavacli
>>>> deleted file mode 100644
>>>> index 58f3cc2..0000000
>>>> --- a/ci/Dockerfile.lavacli
>>>> +++ /dev/null
>>>> @@ -1,17 +0,0 @@
>>>> -#
>>>> -# Xenomai Real-Time System
>>>> -#
>>>> -# Copyright (c) Siemens AG, 2024
>>>> -#
>>>> -# Authors:
>>>> -#  Jan Kiszka <jan.kiszka@siemens.com>
>>>> -#
>>>> -# SPDX-License-Identifier: MIT
>>>> -#
>>>> -
>>>> -FROM debian:stable
>>>> -
>>>> -ARG DEBIAN_FRONTEND=noninteractive
>>>> -
>>>> -RUN apt-get update && \
>>>> -    apt-get install -y --no-install-recommends sudo gettext-base
>>>> curl jq xmlstarlet lavacli
>>>> diff --git a/ci/lava-ci/Dockerfile b/ci/lava-ci/Dockerfile
>>>> new file mode 100644
>>>> index 0000000..c321cc2
>>>> --- /dev/null
>>>> +++ b/ci/lava-ci/Dockerfile
>>>> @@ -0,0 +1,49 @@
>>>> +#
>>>> +# Xenomai Real-Time System
>>>> +#
>>>> +# Copyright (c) Siemens AG, 2026
>>>> +#
>>>> +# Authors:
>>>> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
>>>> +#
>>>> +# SPDX-License-Identifier: MIT
>>>> +#
>>>> +
>>>> +# LAVA CI container: lavacli (for submitting jobs to a LAVA server)
>>>> plus a
>>>> +# standalone LAVA dispatcher that runs qemu job definitions with
>>>> `lava-run`
>>>> +# directly on the CI runner - no LAVA server, no worker.
>>>> +#
>>>> +ARG LAVA_VERSION=2026.10
>>>> +# commit of the tag LAVA_VERSION, checked at build time
>>>> +ARG LAVA_COMMIT=9c1b4c2c679667cbf252ebb9658c6de4f27ccefa
>>>
>>> Using both version and commit is logically redundant and even harder to
>>> maintain. Maybe it is better then to rebuild the container, including
>>> the original Dockerfile in our own.
>>>
>>> But now this whole thing is pinned, and we don't get implicit updates
>>> anymore via the monthly CI runs that are scheduled for this container.
>>> Question is what we want here. If we pin, we need a renovation job
>>> instead, not just a scheduled rebuild.
>>>
>> Mhm, i can use latest + master branch. The commit is only for the
>> device-template which we can use free floating.
>>
> 
> I would rather suggest to use releases for the repo but better rebuild
> the image ourselves, rather than relying on the pinned Debian version of
> LAVA.
Ok then i will switch all to trixie and install lava-dispatcher from bpo.

Quirin
> 
>> The only thing i cannot change is the bpo selection of qemu.
>>
> 
> That is regularly updated along with bpo updates.
> 
> Jan
> 

