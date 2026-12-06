Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796546574;
	b=3bnkihb+xLCJ2w1ug3Y9jubVZ+NpbnVzW1QYSFpx/bgWNL2AlH61yzZHCAnCnlvJibsf
	 DV9vrG4TYq4RjgliaVw0cp0RZipaxtyipFjTStNyoOaxKj+Kn46hQLYOTnKEIXZgLotmF
	 yFZbVckBLaWUcuvRwMDqaRrZBvexMM1K27msIJg81o2VKuvnenPzNIvso67vccY9cH7Ce
	 8ipKCbCvP9H4ECpftD3WrPvah8R9SBvSAuwzHcFgnoxHmObFmBlGbr6/T5Ndy2aYu+IOD
	 ZurROFPxu3O75dqSoFM/09gdGB0B1EEYkdlRjm0ZQ99tXwLOwyHWLKg662AFKB+bHPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546574;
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
	bh=w7E2gi+eDf5njJlpspjNQMnh7mDwIFw93YSn6KV/IvI=;
	b=l7JrMQW7rp76jbXgZUYs/VpiTJZHIcHjuZu3E3wIuYH+PDuoUKHTKwBAgL1YV1V37TFh
	 zTIzRPyvGLB9Wj2IRodAkpBZ8HJIa0BO+Jm87nBU/k28mDWsVG7TBYlxUa9Gyou173x3I
	 7RNYOjZgWr6+MuFZzvU1oYlWibx5WYTdH0oxi1d8dPy1iAimefXls6GH4BWArz8PqGkZA
	 e3x+8NRCL6csNzhQ6rNYlcqMwaaJFuFsq6Jz2ZRpdhPofNLxVjMmo87U6Jc9a2mynnviD
	 Sog2vOVH2VnMb70GU8kdfhVcGu9oY9uYuHdQjo5Gowy8d+t6uFXpEoZsc2guShIjE2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=wNOigoCe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.8
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013008.outbound.protection.outlook.com [40.107.159.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ED2606A31F
	for <xenomai@lists.linux.dev>; Sun,  6 Dec 2026 08:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3ED2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=wNOigoCe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K0hyLWEDfaLeiPMQwxzqywDfpjSG/W1BZ496sllef3GKS6/3glbhsJDSA+jGs2FDaxbdSO4vCCxSMZGahNXoNAaSEx+A6NnrtpgReZghC1VGYbrvfHSI1gcJHTQ9JpYqPy75YBngP+sp1HZxXg7gVObPg8ntms3unDf9YL30QTHdo4yE6K3Ip8592tV0ZWFan8e7uZIdnZ7i42pRa6RT6ym/0kyhWkO2hAiA2Anrt0IwyH96ouGlmEb1lQxmj/C75f1+/2a0zRtdrXNljKdgnFHLpr3IurgHB/cCM/Hy+Ifj6dqvXxDq9Hw3WzxRV8p6aP10b29iIR6IKZVwIHeAVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w7E2gi+eDf5njJlpspjNQMnh7mDwIFw93YSn6KV/IvI=;
 b=n9GjSRd5rT7gaK6IRSglMj1dzVHfXebxLnBHpjx03umV7ffeo5E/h2lSXKbEWgWw72GjqCc3RnM857U1BlwjWpuNmWqpP3rWty0tzq8bvicucP9molksvRxLkpv2u2+RwMuaSj3L0saAeKRJrUni7Y/9zebkb+JdI6JNufNlYsZ+IdHG9ugIv9rFHqv9/2xKyh51lv/bx+mC5bvlfd1Bu4qGrbUV3lcdlt9dEap9NKg6qNfD5k3N10bSIoRbRPq/2eYl71II5QZiWWsLxeEFwJQlotUgSq3VSdHUX6LQjkqtqvxwHWbcdViqqfvR7bqhGYtnR/dB9lQNgPUbtTwEXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w7E2gi+eDf5njJlpspjNQMnh7mDwIFw93YSn6KV/IvI=;
 b=wNOigoCeT7rueHQh2Lqz6LbGTmWvGUjfd0ft3HgtmQAMWBW6TVI0KBB6OL4sJOuJO2QpgGBcL9w0g19rqo5No0K2mTptNqwrE7ACCqnVqbf2CftomRXE2FaHPnUzVU5rvgOJnKRtuZpOO4digcMaq3ner1vP/YCbGrX0n/az4f+YxmCNXdn7MirH8WL8S7UdnaEgX+4+AmfIla0uoO/LYcQgutrlCXs5FRNIh3SwrGx8Hc2HJ7TLV+WoHukc0YF41HudM8ArZB5ajkZHfE8AF72DvB96apF3G3/hBzp4AqeenRvrQqNgk0wZsol+Zz6uG44jATlLixuPl8QQJLQg4Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB7025.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:41c::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 6 Dec 2026
 08:42:50 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Sun, 6 Dec 2026
 08:42:50 +0000
Message-ID: <6d2da254-10ab-41a3-95cb-846d85a7bb3a@siemens.com>
Date: Sun, 6 Dec 2026 09:42:49 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][PATCH v3 3/3] ci: run QEMU tests with lava-run
 on the runner
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>, xenomai@lists.linux.dev
References: <20261204123424.78279-1-quirin.gylstorff@siemens.com>
 <20261204123424.78279-4-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261204123424.78279-4-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0021.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1c::11) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 86bef2a4-8a0f-46c8-ebde-08df5374e93f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|55112099003|10067099003|56012099006|261022115727099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	5R4rlG4+lBQnr5xpSx12bs+ZIbdu0QIshqYBKyU7v4f1n8IJikHU8IKXhLF5lfpNd12cfezLcpfREmyK8vi/qiY4QYzFW21la5cWU7fB8Xg3k29ZiTnz+Xq8O8O6K5OQmSgRGL3K/qxZYebpMxJHl0N3HoLepgH6jLOydZSrQ0naEvpvGFT8Fl0JpO6r+XFedZ4NP0b1gBxiSMsGSDH/5XDItcJ7I0BsmVQ8pLvokLNyCkhq37XLr0J3eDrtDck4CyIrRtwx7rQEAj0EPab2Kq1zxMkdg6ZN4bc6xDRNehmMGszFyMKA7HG6jXlM7cs2+DcDFoF2wErTMGw9diHaNiNk+XFFypuwdlXU2Ia0ofTNGv1ngSYLEaX3M/o0ABWDOtFK8XPFLjuD36Z411LAZG8VIcKjmR74E2f4CHEOvgwuBbMVlUW1c0Q3MD/14crRUz7zaD1zd2ji1fkfN+vQ9SB6gAOuB37d99aDa0vnnTxXNJ6+wQdN19FbIT0owVIuypmczzqFzk5WspfZsHZQkvu3ukUxWzl6T9IAry9a6KaN5GTLgYwdePDf0UVwzDD9aRxIvQriblqm3tZ3BIWw5Yi6CDDxUE4OJtC4DiNdStbnLX5Y6Zc+6UW1ERxHwENw
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(55112099003)(10067099003)(56012099006)(261022115727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WmpEMGZ2VnI4MUUyclNFalJCeEd2em0wcDhhZEVodkc5MUFyM1dsbW1iNlFy?=
 =?utf-8?B?ZzJRL0VoK2J6bXg2MDRZRUNzSGtQdzB4MXc3VnJQTDdTU2VhY2g2MDcxQkla?=
 =?utf-8?B?UUIvS2duS0MxNGdOQjRkbnBMTHdUM0lOejE4Sm5xTzV2bmlwMzFubFlpclFi?=
 =?utf-8?B?NWpzRlhBTGl5eVRDZWxxNW00RzNBcTNMQmh0T1ltaHlQeHdIL2NzQ3ROMUZ3?=
 =?utf-8?B?WEtYU2Z6djdLWG1VL096K25jNmJ0N2pRZFcvYTM0YUs0QVlQTGZpaDJyUllC?=
 =?utf-8?B?K2szMlFsS1V4NEdVdVUyVzh1OFBhRkhKNnYrZXNuV200OHkzY2x5aDY2cmxz?=
 =?utf-8?B?M0JBb2c5TkxyOWxFQmhsYjR3R1lYMTJJNWNkWk1WY1JweVZmdys0TkpxSE9R?=
 =?utf-8?B?eXM0VnRwcm9NOTdTQ3o0cE4wc21BQncxeUpqWEpBZGtZcThLY3lGQjRHK2hh?=
 =?utf-8?B?R01LSWQzaGJ5dUtGNXR6OEp4MWtwcEFzaXNFRGgwWkVhTjVqWEJQd0toNXgz?=
 =?utf-8?B?UlM0MzNjNmpORDBhYXc2cGorRjhjOW12N0NkL21Ia2pKcW1XTXU3OFhWK1NW?=
 =?utf-8?B?VEZBMmJFMFlBWURCSFhMZkZQZ2pJdElqRTVrVjJFc21iTldRbGN4dktzeTRW?=
 =?utf-8?B?VDM3U1pqM3FsenUrYTZWUmJqSGdzbU9CZ0pJZ1hWTi9WeWhoVUk0OGRvc1Z4?=
 =?utf-8?B?aEVCek9tSTF0NG9renpWWjVpeFRUZi96M2QxR3psMEcyR051N2JPbm9zZ1p2?=
 =?utf-8?B?YzlYQWl5dzEzakpqNzc4WlJMeGprQzVVUjFOL3lZR09uVVNIS01xdGFSK1Qv?=
 =?utf-8?B?T0F2NDM2TGIvNmhtWXpDbFF2blR0WWlaRTZhOW1PVnNLZnBtVnV0VldqT05p?=
 =?utf-8?B?U3dHSHc5S2R5UmxjR0xBUklkT0d6MDE4MU4yZ1VhaVAxNU5TVFdpNm8rT0I4?=
 =?utf-8?B?TEtSc0N2SVZveGdMOVFlRTMxWTZLNVV5Q2tUWjlzUDVubkZQaUFPYmtmVEly?=
 =?utf-8?B?b0tLdFF3bXRBOU9DWFllcTFGRGl0WUJOQWdDUFhGdy9oSFFyNlpJYW1VSWta?=
 =?utf-8?B?N0YydE55QlVIdC9tcXlQdzZJQzlqeDVjK0FNVityTjlBQzFoSFZ5Y2E1alFl?=
 =?utf-8?B?dGR4dkVwY2JOd3diWWVvU1IrUFBQMmlkeGc0bWNqQ1JVaWpOUkZOSGxOYWlB?=
 =?utf-8?B?MHV1Tncyc2w5SnpNb2l4U3E0dGYzSjZlYnpIUnAybWZwSjc0eXJNUmxHVnpW?=
 =?utf-8?B?Nlo0MUJaNW5GenZYenhLVWE3TmdUT0dISTMwZnczVjJ1Z05tMk8wRDNFbzlJ?=
 =?utf-8?B?YS9uWHhFWVlJcW5LY1lDV05tNnlNUjdsN2ZmQ2l4dGZETm9lN1BiWFdpb2Nk?=
 =?utf-8?B?SkRKMlJIM09SSjg1Tit6aWltL3F5UFc5eXZOOWpKTnlhM2hEYXdLTTN4N3pJ?=
 =?utf-8?B?SDU4WmNzTHNyMGloMTluTlBGQlQxVnBZS3RJSUt0T3VzVGZ3QlhKYm9aTDBU?=
 =?utf-8?B?K1BjWWEzRzM5UjFucGhaZDNFVE9wVjB2dUhlVlRNcjk2NVBHNW80YjNXOUpY?=
 =?utf-8?B?d3F5UjRwMjJlYXBYenBGSXVESUY3T242RHFpOUVxWlpXbVpSdXpWSFZnVzlZ?=
 =?utf-8?B?Y1E0bTJPVG01cnpzUE5CZHZ5VDIybXY0blVpQy9LOW4zYzh5LzJLYjZicFVl?=
 =?utf-8?B?ZXA1UW1uOFc5SXBNRW1Da2RicEQyZnZtclRjQjJlei9PMjNEbVl5ZXVhMnpH?=
 =?utf-8?B?WGNGSzRpUXcxbFFOYkJ6SEZXOEFuZ0MxTm5sR2p4SW8zSUo1Ri9FZnhZMWww?=
 =?utf-8?B?NDlaZ1dhU0VJUXVPcTZmazdCRlpZYWVNQUNzOXBvaHYwcVBHYTUzdUdJb3k5?=
 =?utf-8?B?dDl1cnRDS3QyUkJGUUpoQitLdEpLNGxlbVRNZC9uWHkwU21hSGkvdUxwYVpE?=
 =?utf-8?B?THdud0tnd1djUFNPeTVadjMzUDlNZ1hFdEpMRVhKRXJ0aityZlUrVStKd1JM?=
 =?utf-8?B?WVdwYUV0QjViL2JjVmlaNnBmZE1DRWNGTWxZZ0loUjJrcm4ybWJhSm9CWXhl?=
 =?utf-8?B?eWJFOGNQSEZGcjc5OXFvaXBZZ3B6VWxvcWYyZEh4c29oTHpQeWlSd3ZURmZO?=
 =?utf-8?B?T0VFVVJJZjkvTmcxS1hUdGpoVzlXSk9nTU5qWHMyeUlwSWU1dFpneWp6ei9l?=
 =?utf-8?B?MnJUWXpkNGxZWEtQMW9raHFJY0RvRmVVOVJidUdyV240WmRtZ0x2aTh2aTho?=
 =?utf-8?B?QUVybEUvMlhFdDl3TzAxTmlQMjJUQXFoMmJ0bG9FMkhXVWgxRjdzMnZ6ZzNt?=
 =?utf-8?B?QWNwY2l5STNOWEVFelB4WUNCQjlRMDJONXA2dlR1UTYvZjR4OG5WZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86bef2a4-8a0f-46c8-ebde-08df5374e93f
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:42:50.5478
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MIdwC1viMetSFSollJODDDdSNX01TEveE+nXD3UQkZVuYMSfPpQrDCPNuHfD9N5nObs6+MgnjPhGG16GvQlfqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7025

On 04.12.26 13:34, Quirin Gylstorff wrote:
> The QEMU jobs are unstable on the shared LAVA workers. In addition, only
> two QEMU instances are available in the LAVA lab and its workers are
> often busy with other jobs, so the QEMU tests wait a long time for
> results and slow down the pipeline runs.
> 
> Replace the lava-test jobs of the QEMU targets (amd64, arm64, armhf and
> riscv64) with lava-local-test jobs, which run the same job definitions
> in the lavacli container on the CI runner. The jobs keep the rules of the
> removed jobs, including LAVA_TESTS_ENABLED and the kernel selection with
> KERNEL_VERSION_WITH_QEMU. Results are published as JUnit report and logs.
> The boards still use the remote LAVA server.
> 
> Infrastructure requirement: the amd64 test runs with -enable-kvm and needs
> /dev/kvm in the job.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  ci/lib/gitlab-ci-base.yml | 82 +++++++++++++++++++++++++--------------
>  ci/lib/kernel/4_19.yml    | 12 +++---
>  ci/lib/kernel/5_10.yml    | 12 +++---
>  ci/lib/kernel/5_15.yml    | 12 +++---
>  ci/lib/kernel/6_1.yml     | 12 +++---
>  ci/lib/kernel/6_12.yml    | 12 +++---
>  ci/lib/kernel/6_18.yml    | 12 +++---
>  ci/lib/kernel/head.yml    | 16 ++++----
>  tests/README.md           | 32 +++++++++++++++
>  9 files changed, 129 insertions(+), 73 deletions(-)
> 
> diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
> index dbc3e26..ce56e32 100644
> --- a/ci/lib/gitlab-ci-base.yml
> +++ b/ci/lib/gitlab-ci-base.yml
> @@ -118,30 +118,74 @@ default:
>    rules:
>      - if: '$LAVA_TESTS_ENABLED == "true"'
>  
> -.test-qemu-rules: &test-qemu-rules
> +.local-test-qemu-rules: &local-test-qemu-rules
>    - if: '$LAVA_TESTS_ENABLED != "true"'
>      when: never
>    - if: '$KERNEL_VERSION == $KERNEL_VERSION_WITH_QEMU'
>    - if: '$ALL_QEMU_JOBS == "true"'
>  
> -.test-qemu:
> -  extends: .test
> +.lava-local-test:
> +  stage: test
> +  image: $CONTAINER_REGISTRY/xenomai/xenomai-images/lavacli
> +  tags:
> +    - build
> +  timeout: 2h
> +  before_script:
> +    - |
> +      echo "--- KVM"
> +      ls -l /dev/kvm || true
> +      grep -m1 -ow hypervisor /proc/cpuinfo || true
> +      # jobs that request -enable-kvm fail in lava-ci-run if /dev/kvm is missing
> +  script:
> +    - scripts/run-local-lava-tests.sh ${TARGET}
> +  artifacts:
> +    when: always
> +    reports:
> +      junit:
> +        - report.xml
> +    paths:
> +      - lava-out/
> +    expire_in: 1 week
> +
> +.lava-local-test-qemu:
> +  extends: .lava-local-test
>    variables:
>      ADDITIONAL_XENO_TEST_ARGS: "--vm"
>      ADDITIONAL_TEST_TIMEOUT_MINUTES: 25
>    rules:
> -    - *test-qemu-rules
> +    - *local-test-qemu-rules
>  
> -.build:qemu-amd64:
> -  extends: .build-qemu
> +.lava-local-test:qemu-amd64:

Just keep .lava-test:* as name, and you have less to rename elsewhere.
There won't be a qemu as lava device anymore, thus no need to
differentiate by name.

> +  extends: .lava-local-test-qemu
>    variables:
>      TARGET: qemu-amd64
> -    CACHE_ARCH: amd64
>  
> -.lava-test:qemu-amd64:
> -  extends: .test-qemu
> +# non-x86 guests are emulated (no KVM), expect long run times
> +.lava-local-test:qemu-armhf:
> +  extends: .lava-local-test-qemu
> +  variables:
> +    TARGET: qemu-armhf
> +
> +.lava-local-test:qemu-arm64:
> +  extends: .lava-local-test-qemu
> +  variables:
> +    TARGET: qemu-arm64
> +
> +.lava-local-test:qemu-riscv64:
> +  extends: .lava-local-test-qemu
> +  variables:
> +    TARGET: qemu-riscv64
> +    EVL_TESTS_SKIP_PATTERN: "ptrace-sync"
> +  rules:
> +    - if: '$XENOMAI_VERSION != "4-next"'
> +      when: never
> +    - *local-test-qemu-rules
> +
> +.build:qemu-amd64:
> +  extends: .build-qemu
>    variables:
>      TARGET: qemu-amd64
> +    CACHE_ARCH: amd64
>  
>  .build:qemu-armhf:
>    extends: .build-qemu
> @@ -149,22 +193,12 @@ default:
>      TARGET: qemu-armhf
>      CACHE_ARCH: armhf
>  
> -.lava-test:qemu-armhf:
> -  extends: .test-qemu
> -  variables:
> -    TARGET: qemu-armhf
> -
>  .build:qemu-arm64:
>    extends: .build-qemu
>    variables:
>      TARGET: qemu-arm64
>      CACHE_ARCH: arm64
>  
> -.lava-test:qemu-arm64:
> -  extends: .test-qemu
> -  variables:
> -    TARGET: qemu-arm64
> -
>  .build:qemu-riscv64:
>    extends: .build-qemu
>    variables:
> @@ -175,16 +209,6 @@ default:
>        when: never
>      - *build-qemu-rules
>  
> -.lava-test:qemu-riscv64:
> -  extends: .test-qemu
> -  variables:
> -    TARGET: qemu-riscv64
> -    EVL_TESTS_SKIP_PATTERN: "ptrace-sync"
> -  rules:
> -    - if: '$XENOMAI_VERSION != "4-next"'
> -      when: never
> -    - *test-qemu-rules
> -
>  .build:hikey:
>    extends: .build
>    variables:
> diff --git a/ci/lib/kernel/4_19.yml b/ci/lib/kernel/4_19.yml
> index d0e532f..175be39 100644
> --- a/ci/lib/kernel/4_19.yml
> +++ b/ci/lib/kernel/4_19.yml
> @@ -16,9 +16,9 @@ build-4.19:qemu-amd64:
>      KERNEL_VERSION: "4.19"
>      CACHE_KERNEL: ipipe-x86
>  
> -lava-test-4.19:qemu-amd64:
> +lava-local-test-4.19:qemu-amd64:

Avoid these renamings.

>    needs: [ "build-4.19:qemu-amd64" ]
> -  extends: .lava-test:qemu-amd64
> +  extends: .lava-local-test:qemu-amd64
>    variables:
>      KERNEL_VERSION: "4.19"
>  
> @@ -29,9 +29,9 @@ build-4.19:qemu-armhf:
>      KERNEL_VERSION: "4.19"
>      CACHE_KERNEL: ipipe-arm
>  
> -lava-test-4.19:qemu-armhf:
> +lava-local-test-4.19:qemu-armhf:
>    needs: [ "build-4.19:qemu-armhf" ]
> -  extends: .lava-test:qemu-armhf
> +  extends: .lava-local-test:qemu-armhf
>    variables:
>      KERNEL_VERSION: "4.19"
>  
> @@ -42,9 +42,9 @@ build-4.19:qemu-arm64:
>      KERNEL_VERSION: "4.19"
>      CACHE_KERNEL: ipipe-arm64
>  
> -lava-test-4.19:qemu-arm64:
> +lava-local-test-4.19:qemu-arm64:
>    needs: [ "build-4.19:qemu-arm64" ]
> -  extends: .lava-test:qemu-arm64
> +  extends: .lava-local-test:qemu-arm64
>    variables:
>      KERNEL_VERSION: "4.19"
>  
> diff --git a/ci/lib/kernel/5_10.yml b/ci/lib/kernel/5_10.yml
> index 5561e6b..9406ede 100644
> --- a/ci/lib/kernel/5_10.yml
> +++ b/ci/lib/kernel/5_10.yml
> @@ -16,9 +16,9 @@ build-5.10:qemu-amd64:
>      KERNEL_VERSION: "5.10"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-5.10:qemu-amd64:
> +lava-local-test-5.10:qemu-amd64:
>    needs: [ "build-5.10:qemu-amd64" ]
> -  extends: .lava-test:qemu-amd64
> +  extends: .lava-local-test:qemu-amd64
>    variables:
>      KERNEL_VERSION: "5.10"
>  
> @@ -29,9 +29,9 @@ build-5.10:qemu-armhf:
>      KERNEL_VERSION: "5.10"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-5.10:qemu-armhf:
> +lava-local-test-5.10:qemu-armhf:
>    needs: [ "build-5.10:qemu-armhf" ]
> -  extends: .lava-test:qemu-armhf
> +  extends: .lava-local-test:qemu-armhf
>    variables:
>      KERNEL_VERSION: "5.10"
>  
> @@ -42,9 +42,9 @@ build-5.10:qemu-arm64:
>      KERNEL_VERSION: "5.10"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-5.10:qemu-arm64:
> +lava-local-test-5.10:qemu-arm64:
>    needs: [ "build-5.10:qemu-arm64" ]
> -  extends: .lava-test:qemu-arm64
> +  extends: .lava-local-test:qemu-arm64
>    variables:
>      KERNEL_VERSION: "5.10"
>  
> diff --git a/ci/lib/kernel/5_15.yml b/ci/lib/kernel/5_15.yml
> index 768200c..5f87b51 100644
> --- a/ci/lib/kernel/5_15.yml
> +++ b/ci/lib/kernel/5_15.yml
> @@ -16,9 +16,9 @@ build-5.15:qemu-amd64:
>      KERNEL_VERSION: "5.15"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-5.15:qemu-amd64:
> +lava-local-test-5.15:qemu-amd64:
>    needs: [ "build-5.15:qemu-amd64" ]
> -  extends: .lava-test:qemu-amd64
> +  extends: .lava-local-test:qemu-amd64
>    variables:
>      KERNEL_VERSION: "5.15"
>  
> @@ -29,9 +29,9 @@ build-5.15:qemu-armhf:
>      KERNEL_VERSION: "5.15"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-5.15:qemu-armhf:
> +lava-local-test-5.15:qemu-armhf:
>    needs: [ "build-5.15:qemu-armhf" ]
> -  extends: .lava-test:qemu-armhf
> +  extends: .lava-local-test:qemu-armhf
>    variables:
>      KERNEL_VERSION: "5.15"
>  
> @@ -42,9 +42,9 @@ build-5.15:qemu-arm64:
>      KERNEL_VERSION: "5.15"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-5.15:qemu-arm64:
> +lava-local-test-5.15:qemu-arm64:
>    needs: [ "build-5.15:qemu-arm64" ]
> -  extends: .lava-test:qemu-arm64
> +  extends: .lava-local-test:qemu-arm64
>    variables:
>      KERNEL_VERSION: "5.15"
>  
> diff --git a/ci/lib/kernel/6_1.yml b/ci/lib/kernel/6_1.yml
> index e79365e..daac943 100644
> --- a/ci/lib/kernel/6_1.yml
> +++ b/ci/lib/kernel/6_1.yml
> @@ -16,9 +16,9 @@ build-6.1:qemu-amd64:
>      KERNEL_VERSION: "6.1"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-6.1:qemu-amd64:
> +lava-local-test-6.1:qemu-amd64:
>    needs: [ "build-6.1:qemu-amd64" ]
> -  extends: .lava-test:qemu-amd64
> +  extends: .lava-local-test:qemu-amd64
>    variables:
>      KERNEL_VERSION: "6.1"
>  
> @@ -29,9 +29,9 @@ build-6.1:qemu-armhf:
>      KERNEL_VERSION: "6.1"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-6.1:qemu-armhf:
> +lava-local-test-6.1:qemu-armhf:
>    needs: [ "build-6.1:qemu-armhf" ]
> -  extends: .lava-test:qemu-armhf
> +  extends: .lava-local-test:qemu-armhf
>    variables:
>      KERNEL_VERSION: "6.1"
>  
> @@ -42,9 +42,9 @@ build-6.1:qemu-arm64:
>      KERNEL_VERSION: "6.1"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-6.1:qemu-arm64:
> +lava-local-test-6.1:qemu-arm64:
>    needs: [ "build-6.1:qemu-arm64" ]
> -  extends: .lava-test:qemu-arm64
> +  extends: .lava-local-test:qemu-arm64
>    variables:
>      KERNEL_VERSION: "6.1"
>  
> diff --git a/ci/lib/kernel/6_12.yml b/ci/lib/kernel/6_12.yml
> index a9bed87..e9fb79e 100644
> --- a/ci/lib/kernel/6_12.yml
> +++ b/ci/lib/kernel/6_12.yml
> @@ -19,9 +19,9 @@ build-6.12:qemu-amd64:
>      KERNEL_VERSION: "6.12"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-6.12:qemu-amd64:
> +lava-local-test-6.12:qemu-amd64:
>    needs: [ "build-6.12:qemu-amd64" ]
> -  extends: .lava-test:qemu-amd64
> +  extends: .lava-local-test:qemu-amd64
>    variables:
>      KERNEL_VERSION: "6.12"
>  
> @@ -32,9 +32,9 @@ build-6.12:qemu-armhf:
>      KERNEL_VERSION: "6.12"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-6.12:qemu-armhf:
> +lava-local-test-6.12:qemu-armhf:
>    needs: [ "build-6.12:qemu-armhf" ]
> -  extends: .lava-test:qemu-armhf
> +  extends: .lava-local-test:qemu-armhf
>    variables:
>      KERNEL_VERSION: "6.12"
>  
> @@ -45,8 +45,8 @@ build-6.12:qemu-arm64:
>      KERNEL_VERSION: "6.12"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-6.12:qemu-arm64:
> +lava-local-test-6.12:qemu-arm64:
>    needs: [ "build-6.12:qemu-arm64" ]
> -  extends: .lava-test:qemu-arm64
> +  extends: .lava-local-test:qemu-arm64
>    variables:
>      KERNEL_VERSION: "6.12"
> diff --git a/ci/lib/kernel/6_18.yml b/ci/lib/kernel/6_18.yml
> index 88e3915..18ec6cf 100644
> --- a/ci/lib/kernel/6_18.yml
> +++ b/ci/lib/kernel/6_18.yml
> @@ -16,9 +16,9 @@ build-6.18:qemu-amd64:
>      KERNEL_VERSION: "6.18"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-6.18:qemu-amd64:
> +lava-local-test-6.18:qemu-amd64:
>    needs: [ "build-6.18:qemu-amd64" ]
> -  extends: .lava-test:qemu-amd64
> +  extends: .lava-local-test:qemu-amd64
>    variables:
>      KERNEL_VERSION: "6.18"
>  
> @@ -29,9 +29,9 @@ build-6.18:qemu-armhf:
>      KERNEL_VERSION: "6.18"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-6.18:qemu-armhf:
> +lava-local-test-6.18:qemu-armhf:
>    needs: [ "build-6.18:qemu-armhf" ]
> -  extends: .lava-test:qemu-armhf
> +  extends: .lava-local-test:qemu-armhf
>    variables:
>      KERNEL_VERSION: "6.18"
>  
> @@ -42,9 +42,9 @@ build-6.18:qemu-arm64:
>      KERNEL_VERSION: "6.18"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-6.18:qemu-arm64:
> +lava-local-test-6.18:qemu-arm64:
>    needs: [ "build-6.18:qemu-arm64" ]
> -  extends: .lava-test:qemu-arm64
> +  extends: .lava-local-test:qemu-arm64
>    variables:
>      KERNEL_VERSION: "6.18"
>  
> diff --git a/ci/lib/kernel/head.yml b/ci/lib/kernel/head.yml
> index e5af966..8572e8c 100644
> --- a/ci/lib/kernel/head.yml
> +++ b/ci/lib/kernel/head.yml
> @@ -16,9 +16,9 @@ build-head:qemu-amd64:
>      KERNEL_VERSION: "head"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-head:qemu-amd64:
> +lava-local-test-head:qemu-amd64:
>    needs: [ "build-head:qemu-amd64" ]
> -  extends: .lava-test:qemu-amd64
> +  extends: .lava-local-test:qemu-amd64
>    variables:
>      KERNEL_VERSION: "head"
>  
> @@ -29,9 +29,9 @@ build-head:qemu-armhf:
>      KERNEL_VERSION: "head"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-head:qemu-armhf:
> +lava-local-test-head:qemu-armhf:
>    needs: [ "build-head:qemu-armhf" ]
> -  extends: .lava-test:qemu-armhf
> +  extends: .lava-local-test:qemu-armhf
>    variables:
>      KERNEL_VERSION: "head"
>  
> @@ -42,9 +42,9 @@ build-head:qemu-arm64:
>      KERNEL_VERSION: "head"
>      CACHE_KERNEL: dovetail
>  
> -lava-test-head:qemu-arm64:
> +lava-local-test-head:qemu-arm64:
>    needs: [ "build-head:qemu-arm64" ]
> -  extends: .lava-test:qemu-arm64
> +  extends: .lava-local-test:qemu-arm64
>    variables:
>      KERNEL_VERSION: "head"
>  
> @@ -55,9 +55,9 @@ build-head:qemu-riscv64:
>      KERNEL_VERSION: "head"
>      CACHE_KERNEL: evl
>  
> -lava-test-head:qemu-riscv64:
> +lava-local-test-head:qemu-riscv64:
>    needs: [ "build-head:qemu-riscv64" ]
> -  extends: .lava-test:qemu-riscv64
> +  extends: .lava-local-test:qemu-riscv64
>    variables:
>      KERNEL_VERSION: "head"
>  
> diff --git a/tests/README.md b/tests/README.md
> index 214d55b..e4e4505 100644
> --- a/tests/README.md
> +++ b/tests/README.md
> @@ -22,6 +22,38 @@ After the [LAVA setup](#lava-setup), a test can be deployed with the `lavacli` t
>  lavacli jobs run tests/jobs/xenomai-qemu-amd64.yml
>  ```
>  
> +## Qemu tests on the CI runner
> +
> +The qemu targets (amd64, arm64, armhf, riscv64) are run without a LAVA server
> +with `lava-run` inside the `lavacli` container (`ci/lava-ci`). The job
> +`lava-local-test-<kernel>:qemu-<arch>` fails if the test fails, and publishes
> +`report.xml` and the logs in `lava-out/`. Physical boards use the remote LAVA
> +server.
> +
> +amd64 runs with `-enable-kvm` and needs `/dev/kvm` in the job: the runners with
> +the tag `build` have to provide it, either on bare metal or with nested
> +virtualization enabled. The other architectures are emulated without KVM and
> +are much slower.
> +
> +As before, the tests run only if `LAVA_TESTS_ENABLED` is `true`; this applies
> +to the qemu tests and to the boards.
> +The container is built by running the pipeline
> +with `ONLY_RUN=lavacli-container`.
> +
> +Locally (needs `/dev/kvm` for amd64), with the variables of the CI job set; the
> +pipeline id and build identifier select the artifacts of an earlier pipeline. Add `:Z` to the volume on
> +SELinux hosts:
> +```
> +podman run --rm --device /dev/kvm -v $PWD:/w -w /w \
> +    -e CI_PIPELINE_ID=<id> -e BUILD_IDENTIFIER=<identifier> \
> +    -e ISAR_IMAGE=demo-image \
> +    -e ISAR_DISTRIBUTION=xenomai-demo -e TEST_RUNTIME_SECONDS=300 \
> +    -e ADDITIONAL_TEST_TIMEOUT_MINUTES=25 \
> +    -e TEST_COMMAND="xeno-test -k -l 'dohell -m /tmp 300' --vm" \
> +    registry.gitlab.com/xenomai/xenomai-images/lavacli \
> +    scripts/run-local-lava-tests.sh qemu-amd64
> +```
> +
>  # Tests
>  
>  Currently, the following tests are executed on each target:

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
