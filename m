Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797060183;
	b=V2lGs6ndPKFTD3H+haoX+jrvTQZ1ky3Qc+w8r3Y7ubNvVAaOdErtU/GIGyIbIx0ILEeD
	 gZJbb7lhtmj2lEgEhGiG233AvB5SAuDPVgJyBtE02GpJd8OukLN06lzhA087sYuVBYE8M
	 XlFmXfK+HKlPk+eMQ+akFKNWfgj+9pKZMPlsbjhENHw6eaWjrJY+hilPzTGuLSfsxCRLL
	 yFE6sbTMYrCqyrefc7l2bdsA45zuh0GRE1ZR2z5S8Ly5+mUlG1Qs4XFCU2OIGEXLWlU8X
	 H5cDnLPJi+18ZYpKQvVyzt8jXUyqecVfpHJi8steeko4UKjb4DrxRIFLXmHSg+KGBvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060183;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=Bj5Ay8VHQHhasXtNWvRgFLY+L9FiLqWdOEZ29IVu+O4=;
	b=n7q+7uitspzychZVsAQDP3A3g6dfmQrjCrtt7raVIJkrSdCtls9gVOh40ctWsxHYF1za
	 6IEAzsq2sexWuY5Od7oOBBVf8+EOM18I7zcxc4CQaGpm35lIp32ruYNnHPJctEheSGydM
	 QKzsFYZgfpA+a/gsYafZ9KAQoPbZ1g3TAGzKZCtc0B6Voqb1yTJ2gKLeQRAXrp6xhvmBv
	 PbrFmSg/XotcSoe+I6wZ4mYwVrIbaPGtdoUNiQcb3863AKhUM08wyUi0CtLCfr5vhU9A7
	 NBsH4mJ7fR8zj5mcIFGjyRPtKl0QwxmoA9u1RgP2j687do96ERZKjs14tckBKMHV98Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=HmkrU9lo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.7
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010007.outbound.protection.outlook.com [52.101.69.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF32606A31A
	for <xenomai@lists.linux.dev>; Sat, 12 Dec 2026 07:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=HmkrU9lo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dTHJeqStt+OVYMhvS7SX1Z+Kn1abKFPSiOtk0/9/nH9yJtLHq6ByWAkwnJhqOt07Pg3q9/xNRl3kVle68xw93VpB+JgIXPxr7eMll5D+K6Eo00M5x/UUithXutwt9C93RJncNweTiB3eJ+2cU9JjTnRx0FMCaCTyJguvbmI5pEi31zHXOn9nqEtMAV5XZ+ttimDFxxMo+ORwK2TNHRwem6db6UI0BVlJrcDZ3UFajvLW4egdolUbrFvmKV9v3uiKmQqPs2Yjtxxv3rHN77TPpKBmowzBNzD/mt5Df/ga4Wm/jp2hMb9uBge1EGn7fF38UXVjN4KndJ/rAZV/znH+Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bj5Ay8VHQHhasXtNWvRgFLY+L9FiLqWdOEZ29IVu+O4=;
 b=BE5npWZfsFvfZAZiMW+rzQKJfRMX1+uKDwwWMzGUaJOGO6i4jPh2SK7bRKTuPLU7wysn+677ofAWxntBK+BWPKqjAUEiM91hcggKW7X9Bkvx5hrJQXugpzh4sLHxVdSijlNlMeh1TdeuwQtu64g+nR39peD8iF3yLNZBU4t8mNiL0EoftVxdPOroAZwoYhrQ7NNbwVl1zjnBcEFUpBDcD4Z/SQ8UCbETM8sjYIcbYmAY0q40doOy9MU1/wPgwjV5IN/1lUF56x5xhwcbrdOsFv6AdAv7mVOfpy1j8AhImYQj810mTPNJWZzR+sfCQ/LKcaqHZmwpe+2LwdHiN2svNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bj5Ay8VHQHhasXtNWvRgFLY+L9FiLqWdOEZ29IVu+O4=;
 b=HmkrU9loDZEv5PR3wJYMGKSSXFDJ+nCZVKkplklOSnZDlm50CX0cROmY09ToSAIYmC6UTjtFZiGP6M7C4UoIKpetoffjIz7hJNttmaidYMiiaJJTEnpcnc+RYNctS/0kR17KhwM4Sq/ivVlgJpMajdCpU5WJ6I6bCyupi8cNxcyiJlAVeOghUZY8AiD9yFYqupm8/vnkTJgtjtuvWVHaVuulnwT5hBnQe8QN+tGE8/g5SA+w87rbadX7ZULkTHMn5Iw8Ah9p0mHWLGQ5HT5pOxkQg/kgKrhbW9D3m/R57L8bwh/dsiNZK6kzmQKOHJzWlNK/N1a+u5CJKoDhCldHwg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by AS4PR10MB6133.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 12 Dec
 2026 07:22:59 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Sat, 12 Dec 2026
 07:22:59 +0000
Message-ID: <347fe209-0c8a-4c23-8726-9ec3458990f8@siemens.com>
Date: Sat, 12 Dec 2026 08:23:30 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 7/7] ci: keep the ccache of each build job
 in the S3 cache
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
 <20261211123932.568075-8-tobias.schaffner@siemens.com>
 <cccd5cb9-8fd9-4c2f-afe9-7fca99878759@siemens.com>
Content-Language: en-US
From: Tobias Schaffner <tobias.schaffner@siemens.com>
In-Reply-To: <cccd5cb9-8fd9-4c2f-afe9-7fca99878759@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0325.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:eb::20) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|AS4PR10MB6133:EE_
X-MS-PublicTrafficType: Email
client-request-id: c1749dda-eed5-48c5-9f4e-4ecc974ad712
request-id: 14391486-2bfa-4b1d-6ee9-08df5820c004
X-MS-Office365-Filtering-Correlation-Id: 14391486-2bfa-4b1d-6ee9-08df5820c004
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|10070799003|23010399003|366016|1800799024|22082099003|18002099003|55112099003|261102123227099003|10067099003|261022075727099003|261022105027099003|261022115727099003|261026121527099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	6zvomlc3Qk6asmbXWfCwj1vvowj2MxomAywt/QcdDqbwMKkU9RwQ08mBydpc+f4C2QXboIDD9EIVVpPT8fQTFjcWe7zDo3CyEuItDae/+ve5wRh4TiGMfkh+69IKYowNY92FbSrK+VzpVY4gPOzkSeB0hJdPChVX0Se2IODGv8TQrxZeoobxg+0TREzKX3ZqGN6cHK30U9OZZpEpp1L2/i2fe2QikOl+mFXlyTX16javpfqNDoDhW/70J9sx84snH9v7bM39QvZMx6mUKiQZFNiey51d6kXlN4yGMPrpVpPmsJNrKw+M/mruBc5n5/Nju/eT/1TBDznd7jyq4QBwaJBEMkFC/lgfuhWq5wYR7lQ+K5SGtGw4ODmpfxlOugy4uFxnR4lATEayP+9kxD/xV+P0vplib1ahZpjBvmG5HtpQuNqP3YOLHelGJKt/ATg0FXGa9GA8dvBNHuBO6wlO6WiYNfRBZ81xadCG8emO7ISXB8JgLoySKpTnf4yQz3DoFaIbGGaBVJcc2YWOAuvYqdJD54VRX9yvM3rfc/cz8tKldEkt0kLIsPxlSyqUlC97ZOhDOKjf76AVHlqG265RWol6TN+B49HblFgqp+RCnuXWIjVOtXnuiGzsO3y88OJVs2CVzfltHryDVK1rBlAQR/soldkZDCp3gcOSYRtspRw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(23010399003)(366016)(1800799024)(22082099003)(18002099003)(55112099003)(261102123227099003)(10067099003)(261022075727099003)(261022105027099003)(261022115727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UUFkMFRkQW1BdWQ4SjNsOFo2SUpRR20rbGhUQmZzQTVYNUZJc05pK1FNaEZH?=
 =?utf-8?B?dTJGSm5ZZnJwaTI5UzNheXMxR09pM2NnNE5zaE1sajdyc0NNNm1IazBZUkZK?=
 =?utf-8?B?WGd2VXVRV2xMRWhQNVQvNzI4THU3eUp1YmlzWDlUYzAyMCt4eW8yZkt6RmJS?=
 =?utf-8?B?L1JMUysrN2E5UVk2ZzBCc3ZncWorUVQ3TUI3dTlCZzBQRmsvR2grOE1TMmNG?=
 =?utf-8?B?TXNLL2x4aUpVZ3lzQTFQdTJUeTR4RVZwdWlnajN4Z2lvVjNWOGk3VGt2Q0hN?=
 =?utf-8?B?RG9xam43WEE1MUJYSzZJV3lMV1U2TzZsYlRrUXNPREZtclNpUFV6bVlqbXpo?=
 =?utf-8?B?ZnF2OUFWWkVyVEd4MlJLZVFkQnBab0o0WnB4MFRaVDZzYURSanBEaE1nSHNT?=
 =?utf-8?B?RXdDU2xpbldEaXB2UHhTS0swRmdIbkIvQVhKTTRRUXNhQjNacUpteldrb2tx?=
 =?utf-8?B?dEEydGdWdHkwcGhYK1d4OCs1b0hCc2F3NWpHcVBJNHYySjRvUjVMc25ySDFp?=
 =?utf-8?B?WVdLa05GQ0pXaG1WcXdNTDNIN3IxUDR2d0syS2Z1TURLM2lhNmduZGlXUWxy?=
 =?utf-8?B?UE5ic1MxNnZEcmVDNEVUR0JWbEFZempqNWxYT0xQQ2hBLzQ3ajJXT2NtV0JL?=
 =?utf-8?B?ZlRLNGxHM3dDOVM1MldpN0JSa3oxcStqVmFUWWlMZlhHSzFSTGplRUpZeFlw?=
 =?utf-8?B?SjhTdDNRdG5INk1GYmdyL2Y2YzJqMlh0Y1RHbVAwTkF2RDJmUnIxMHE0YlRO?=
 =?utf-8?B?ZStzck1PbUFzNDE1ZUg2ckMwQ28yWlMrcHFkV0szdVVIazFqQnB4ZzVJanpi?=
 =?utf-8?B?QzU0ZDRKZU1RSWREQVRabmR5aEFKL0Q0OFU5bjVyQzlTeW9wNlR0OFhoajBB?=
 =?utf-8?B?MXdRZnU3RnZXMUZKZU1lZWNFSWJjN0FNWjFTOFVYMUEwS0ZmanR4SnF3TzBa?=
 =?utf-8?B?bTBJelo3djZJdEh4eXBrQzgveHlhT09NK3ovRG1Pc2g5SHd1SHZwbXdjaUlV?=
 =?utf-8?B?YkJFekpibEZoU2t2MWRYd2VwcXkwTVlYUFBkVXhmaTl6SVo1N0JSVWdzMVBU?=
 =?utf-8?B?SWdhMm5pU2F3YWx0R1RWY3VYTWsvSGlqckpDVkxWSFovTC9yV3I4L3lyd20w?=
 =?utf-8?B?VEZod3pXaHdiNG10L2hWRXUzaHFLazc3QUtEbFlDck5xMVlHL09CbDdFb0pm?=
 =?utf-8?B?dmRuZWpCMW9XMi9XRDFyT2Z1cUM1OVJpYVBZa1JvTVVGUXRGYUw2aFJzZnRT?=
 =?utf-8?B?a2VjZ3BuTXdOM1k0bkVCcXhKVTFLR0N0UWdBdjFmdXhoRUx4Y3dUN3pUZS9G?=
 =?utf-8?B?YTdxeVZpQ1g1ekMvK0h3ZHZVdUd0VjVyd0I3WHVjYTZQNm13SHYzTTVpSDlQ?=
 =?utf-8?B?bVdTMi9leDk0eUZOY2RsSmtudGI4cFIyLzZGanFMd3JibjlMZzdENCtUem1p?=
 =?utf-8?B?OVdLZWM1VVhFMHBqQUZIazJsWk1hL3REbEo5eXZ5TXVMbVhWWnhtNm1KSlZX?=
 =?utf-8?B?dldpaUhJYTFma2dFZ2dhYUpJSWNsd3ZMTHh3SEk1cFRoQURHVmw2RGpaaE9M?=
 =?utf-8?B?blVNbk5xRXVqZHJsTTJzNUlZcXQyYzZzVE9MMTR4V25TS0tsbzBQNzhFUUJY?=
 =?utf-8?B?ZHdnNDVkbnlHN0ZDNHV2UlRTTWJKa0tQbVdZQllpM0doRGdvcG9GaHloUHV5?=
 =?utf-8?B?R0FtOTVwaUNNejVtaXpWZG80Q0REdW1LaTRDRlAzM2F6YXlHNXl3OU95MnFa?=
 =?utf-8?B?dE9zNHNBZ3c5V3R1SmNQWHkvRUZKQTVLeDdTa2tiNXpHREczNGkzTkpIWkVH?=
 =?utf-8?B?R09mM0w1bmpaZnErYUFuUXZsRFd3aHBqWjVac2xLeFR4TmdnNjdEenFwRWI1?=
 =?utf-8?B?WVlTQ1RVb1FTQUtXcnNnNERXNnl1aVhIL0ppMlVKYkRTVlU2R0luUlF3dGhl?=
 =?utf-8?B?QVErbUhpOFRMRVVIdTUwK1NFVi9YbEM5WjZscXVCa0hmWWhjL1ZERXNob2Zq?=
 =?utf-8?B?ZVFwYUJ4UzBMV1VSWjdRV05oZHo3a3RxRzVJdHZ3eVFJVzVkSkE3blFXZEdo?=
 =?utf-8?B?QjFpUFFTbHNyWHBoVjhHVDR2MVdmZmNPcU1KNjdRNUJrNHMyOFo1a3c1L3p4?=
 =?utf-8?B?UlphNFVYRnhrMUZZNjlrenBYbjV1Y0tmbVloNERNY2ZadlVxMVRXdUVaNXJk?=
 =?utf-8?B?M1BCYm1INGlLUGxhWEhyQWFISmQ5Zy9ZMWp3aTdRZEk0MzFYRmRRL2t1RFhy?=
 =?utf-8?B?TzFkZ3AyOGRQVnFzOUdMOWloTldqbTFWT3o2N1c4OG8yUzVjYk9mWGdBc3hs?=
 =?utf-8?B?cjd5ZDF1eFFzMDg5NmwwVXF2QTRBZi9PL0tDZDN2ZXczT2Ntb3g4MG4yVjdM?=
 =?utf-8?Q?9ZyVxTct0L9OLuOudwNxto0JJMlT52pDmtCY6jP7gYUm2?=
X-MS-Exchange-AntiSpam-MessageData-1: bocG6FYM8k+LE4EAQATKD27xCNPbkWLObaA=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14391486-2bfa-4b1d-6ee9-08df5820c004
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 07:22:59.5140
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J7VJBnKOxFqEfUocLJO5O0OcSQKVVCPpp2AclSFW4d/FJ1cVSKpKMGByBS1OheNclbdD0o6oiBDnWJp57oEO4A2o42o7R4zyyELkWmQU9Ms=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB6133

On 12/12/26 07:53, Jan Kiszka wrote:
> On 11.12.26 13:39, Tobias Schaffner wrote:
>> The ccache was below build/tmp and lost after every job. Move it to
>> build/ccache and keep it per kernel source and build job, as each has
>> its own objects. sbuild compiles as other users in random build
>> directories, so let ccache create writable files, restore their modes,
>> and ignore the build directory in the hash.
>>
>> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
>> ---
>>   ci/lib/gitlab-ci-base.yml | 4 ++++
>>   kas/opt/ci.yaml           | 2 ++
>>   scripts/s3-cache.sh       | 2 +-
>>   3 files changed, 7 insertions(+), 1 deletion(-)
>>
>> diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
>> index 3736110..af885ba 100644
>> --- a/ci/lib/gitlab-ci-base.yml
>> +++ b/ci/lib/gitlab-ci-base.yml
>> @@ -56,10 +56,14 @@ default:
>>   .s3-cache-restore:
>>     script:
>>       - scripts/s3-cache.sh restore "downloads-${CACHE_ARCH}-${CACHE_KERNEL}" build/downloads
>> +    - scripts/s3-cache.sh restore "ccache-${CACHE_KERNEL}-${CI_JOB_NAME_SLUG}" build/ccache
>> +    # sbuild compiles as other users in random directories below /build
> 
> It's not random, it's a namespace. The AI missed the
> 
>      unshare --map-auto --map-root-user --keep-caps ...
> 
> "trick" that we are also using for cleaning in Isar and kas.

Yes that makes more sense....

>> +    - mkdir -p build/ccache && printf 'umask = 000\nhash_dir = false\nbase_dir = /build\nmax_size = 2G\n' > build/ccache/ccache.conf
>>   
> 
> Why 2G? Let's keep the 5G default for now and watch the cache size as
> well as our bills. Can still be adjusted, though ideally via the env var
> then.

This is already using about 170GiB in space and traffic on a full
pipeline build (see the cover letter). I decided to prefere the
earlier dropping in favor of the smaller size. I guess the builds
should be very similar most of the time as we do this per job now.

>>   .s3-cache-save:
>>     script:
>>       - scripts/s3-cache.sh save "downloads-${CACHE_ARCH}-${CACHE_KERNEL}" build/downloads
>> +    - scripts/s3-cache.sh save "ccache-${CACHE_KERNEL}-${CI_JOB_NAME_SLUG}" build/ccache
>>   
>>   .common-config:
>>     script:
>> diff --git a/kas/opt/ci.yaml b/kas/opt/ci.yaml
>> index e5e1909..d945c18 100644
>> --- a/kas/opt/ci.yaml
>> +++ b/kas/opt/ci.yaml
>> @@ -27,6 +27,8 @@ local_conf_header:
>>       # CI rootfs are packed and thrown away: skip fsync in dpkg and the man-db trigger
>>       ROOTFS_APT_ARGS:append = " -o Dpkg::Options::=--force-unsafe-io"
>>       IMAGE_PREINSTALL:remove = "man"
>> +    # outside of tmp, so that the CI can keep it between builds
>> +    CCACHE_DIR = "${TOPDIR}/ccache"
> 
> Err... no. CI only does one build at a time, and we do not purge the
> build folder before starting this. Dropped.
> 
>>   
>>   env:
>>     AWS_ACCESS_KEY_ID: ${AWS_ACCESS_KEY_ID}
>> diff --git a/scripts/s3-cache.sh b/scripts/s3-cache.sh
>> index 8d29649..f030958 100755
>> --- a/scripts/s3-cache.sh
>> +++ b/scripts/s3-cache.sh
>> @@ -55,7 +55,7 @@ restore)
>>       mkdir -p "${dir}" "${state_dir}"
>>       echo "s3-cache: restoring ${object}"
>>       if aws s3 cp "${object}" - --only-show-errors |
>> -            zstd -d -T0 | tar -x -C "$(dirname "${dir}")"; then
>> +            zstd -d -T0 | tar -x -p -C "$(dirname "${dir}")"; then
>>           fingerprint > "${state_dir}/${name}.fingerprint" 2>/dev/null
>>       else
>>           warn "restore failed - continuing with a possibly partial ${dir}"
> 
> I've rewritten this patch to make it simpler.

Thanks for the cleanups.

> Jan
> 

