Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378106;
	b=OOsC2RFkkLODuuMNBj9aPHehFJTTYgYSMW/NsflVuX/tM/LIbHpSudht9pgAAELEm3eT
	 Sr+VKpeHxLUgNdlPxQvjwZTnzPNaQaWoEUMt889vy65TtILf/BPi+ULn9H1XrgQeQqKM+
	 MQfVcPS5Ppp0n2fPGBDS87DLGP4122G35NN/ZFq6iEdBUTc7lmSbUTRaA5qrUR31ASRgO
	 Ys/kGY2bE3Dz7KdAh/pTSOThOx87vTH8ETpqv2/5uJBnOpiaMqZmv1AE/x7rJnk5RqXiW
	 Y3Oj8wSqXxximDvV0NuZZnYWHhTbIha7yNXKIQOQUttnny9A0ZtEIBHxVjE8P+GWcOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378106;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:To:Subject:Content-Language:Cc:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=CrcdtQPHmDKsMhhWpBErDLUfh6GBfEpSlUrhMk+HBok=;
	b=wNonL7TzYuk1mHw0h8yx9UF9rq2H8WmcYht8Bt/IfTk1egSx+8Nij5ySF1jq8POSPu4V
	 +Wf/daZNIdXih4wGUlYq90lZHzqUhiUoqrE+j2LQbP7llCKNVSv27VyxBA3iA4i4VO0Re
	 jXOXfICQ6Iauk+LjeZ6PUXdXGAIv2jrmVG/E7+5z5ZOgwTRPufVJttSvhAQSocloKJfQN
	 4Ac0E6MnFVA+H7eXc4dDjHQpOzqftFbWxXaizcCJpEY0Mud1hz9QkEwlgID0z9a/p7w8A
	 mZajdBjaDvpilou28ae3tkQTdTG9hmrCRSkyRVKK56+zAxX06YDcJPA2rCwGt9qp3zQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b="KsTnDL/H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.44
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013044.outbound.protection.outlook.com [40.107.162.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5E6606A322
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 09:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=KsTnDL/H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S+Wwm3M+KmhrUSJuJ26gUvGVvSCaxNBHCWKG+L4FSyy0l9t3bY5zarq1A6ZcQ00Q8ephPpOPZnIuAYY9DG7HHFjhlsEZMMl5oatk0Dkfnboyi4VS9dIsIMiQJQwk8IymK59fQyA5aOu+/xKpQZSf6DRNaYF98l6joPOWaglJyT0qitytKZ7r7Q9bqpbNAEx2xKfyWRcezEwE2ICLU5Wz1Rf+xcfZ6TjVmgp0djix9dxj49IYRAizIGKpztGA9a1KCyc4KZBnw+2gbgnGvQKlfW8g5DNWSgMO1OmXTCpuROm4hXzTQEsGGZshV4wovPuL7ukXeEeyb5CB63w4Norqeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CrcdtQPHmDKsMhhWpBErDLUfh6GBfEpSlUrhMk+HBok=;
 b=ydDH4/x/Pdqw2IqfSYFsED2YhMpQhkYbwH6AgjgbstyQaw8pd/HW9c7HFN6gTyzxNRRWvaGHDiLc7Hk37TXcefcM5n4pVDZDMrN47ZWbCoW1rHD+fEz4S3OiIFfenvzFwpKposPRhXWaDMZln5rx55Ddnm1Fi5rSYvV+DK3TrqhVD+Noh2Z65vc6ehdIgWchTs0sxxkGPiEX3TkcNfZkOgzhWcfJqSoyDNzWi2IrY0xORLXU/OWb1U4C9+1sc0T0PGf9/Cr4weTx5Qwp9eDOIqn7hkdjzpQwemE6i9ustp1GagvO8xSVpm4gVOo0S7GSA5QpVUUYi0rTvLyqwClw6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CrcdtQPHmDKsMhhWpBErDLUfh6GBfEpSlUrhMk+HBok=;
 b=KsTnDL/HTq7E5qe8gw2u5MDrSh/AbgLbGcaadewyD8KFyfT9KLwo2Ue3Q7/huv7irQ+/b1FGAa3tB93vb+gn/GVfwkn446ZBMkfzdHCDcBH2vvzQpusaLWiaVUMMUO9hht/sM2lD8QKfa7+w2lBaE6AR7SRyW1wSta7RZNRuXRVpJscMKsSWvkPvoGCeqnFn57XYf6DSrLGSaytxHwcNsKZ3K4yuzQAV+wxOh+tivGTYr5drBVJnO/c1gDGDGNwUc9xL8wvXgb9gDwd0wOxXXn8FZ9JaNgV6EUvV8ZfDGA+VqJ5O1aG45c03z0a9Zz/SqGLnC2aLHCjoH9vRt1V8/Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAVPR10MB6790.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:2ff::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 09:55:02 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 09:55:02 +0000
Message-ID: <1c558e5c-9a75-478c-970c-a50d5ec28b06@siemens.com>
Date: Fri, 4 Dec 2026 10:55:01 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Xenomai <xenomai@lists.linux.dev>
Subject: [xenomai-images][PATCH] ci: Rename USE_S3_BUCKET to
 UPLOAD_BUILD_ARTIFACTS
Content-Language: en-US
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0075.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::23) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAVPR10MB6790:EE_
X-MS-Office365-Filtering-Correlation-Id: 4dfae572-b190-44db-6111-08df51ecaa7a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|55112099003|261022115727099003|10067099003|261026140227099003|56012099006|261026121527099003|261022075727099003|261022105027099003|261021121427099003|261021133027099003|261021123027099003|261022113327099003|261021130227099003|261021135927099003|261102123227099003|261026130827099003|261026135527099003|261028144727099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	xE0rW9OcaA4pV5F9zsjue65tZ6OwUgLmM/qDgxMjJdMoszw4WXOFuKvzagVH6iCNb3Ri9xaVtvaUCpzzNOIJ9NLE/Qrzpt6C5oBsa5fkmIbaTtxQCTeSLzVJ+kE9JfHmrUj18jyVHwK5SVo7Ct0+a05upDaHuAfCQu5YnjN6O+daWHCCiWgh3EGMTv36LyXNNdXim5WCfDa3XXyG0eM+TM4amcNJz7vomEn8y51JlLnQPucLq7SHwlocLn/XxlY5m+DYPjUvzshbaOGB+X7Qz26mx8+AsgccKgz75IgKnz4l2PpJhxzTpzC+tqBFm1+08Bn6yZsev6eHg23+fkP4k1zgHCuS3RcJLybJWNn9YKkeTEP+vC5DOPMv/ITsevZMJP3jgOBxj8DmcOjsRwcpgSThmhUxI8WiUt9iyT1XazSf5wzkeF0wO6VsXTcEQ+SRvTYlEEnJO+Zoya6t3UsKT1SMnHNBPLOhl0l2HtOl8lwOCdIhRdjAVuvN5A3pZNzmBxUYG6PapQCPZoqmz34ktsfruEYv95pwjk9IaeHl/74fr6Dg2h6hkBm4fuJieWK34mcSbulO9YyB4B43F/wBBQENzNV+k+lHVuFpr87j+71kU4LKs5mOUbkrNckfCwzK+QrDmAZqDyPxU+nfP98m6g0r3TzGi8PzQHw1NPmUvLo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(55112099003)(261022115727099003)(10067099003)(261026140227099003)(56012099006)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021133027099003)(261021123027099003)(261022113327099003)(261021130227099003)(261021135927099003)(261102123227099003)(261026130827099003)(261026135527099003)(261028144727099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T3ZtQmZPZjM4SVJ2QkNjSzNlbCt0UFVYMWdkMHRLcjA3VkVGbnArYlBxTmdt?=
 =?utf-8?B?SHQzZHBBc0Fib2plcktHZUJ3SUlGb05YRk1nUUo1Sis4WEtTNHkwd3ZBU1Zv?=
 =?utf-8?B?NHFQbUF3MXh6Uy9WakIyTjYzQkh3amJvLzQ1WDNialRvc0NZMEpJenNpMjIz?=
 =?utf-8?B?MU5FR2NYRXVCTDdkbFBOMTFjdDVWTFV0VHhKcVNzdUZWSThyejFwSVI5T253?=
 =?utf-8?B?aFd6OW15YXpHMTZMeWM3YWJQc0N6N2d0bi95VGJPdGdTN1UxUzVmOGhwN0Zz?=
 =?utf-8?B?a1MvenJGSmhSbVY1WllBajlCTUM5YTlxanZJSUtydkZ1c3MxbzhrNkF5eks1?=
 =?utf-8?B?cXpzbmczZ0d0aC9sVDZiR3Zra2JqdGZUelRLNVQ1NER3c2VETHh2K1d3Z3da?=
 =?utf-8?B?bXhBUGJZSzNmalA1VVRKRktKeVZKRWdSK2UwVVY0S3ljVU9rQWQ5djFOd1Nm?=
 =?utf-8?B?L3hSSC9XVlNqaFlGWDNQb2wyV2hiUWQ1ajJtUTRjN0QwOGpIelZjQVh3Rzk4?=
 =?utf-8?B?VlgydGxZSVpQQm8vWHBONTQ5T3Jub2c5YVpoVXZSbThsVzR6bHRZdnlKTjNt?=
 =?utf-8?B?MDdIQytibWpYUEo2ajI5K2RlWGFLRm4ydlZzVURMaU9naGpVWHlkalZqYVMx?=
 =?utf-8?B?UllobFpmTDlHbFdpMnRMSTVKQVVoZjEvSXlpQ1dkTTZheVMrYzRoVjk5c21R?=
 =?utf-8?B?TlBQOE95dndicW9nYjBtSFhtR05HYUVFc2c4cnU4cXVJRDJDRGxqaEYxc0RP?=
 =?utf-8?B?Y3hPVkFHWi9pQnYxWTB2L0hqVFkzTGwwNlZjUVI5TUpHSENiTlhXdzV4Vm9N?=
 =?utf-8?B?MkJKQStPbGE0MG1rK0l6cFhUYzVuSVhzR29aZ1Q0NTlZTkpoeHRNU1N2eDZt?=
 =?utf-8?B?OUQ2VS8rSWdUcXBLMTVTMDhVYWtkNkZ0YysxbnhONkdKOEpXbFpSQnhzc2ZL?=
 =?utf-8?B?N0MrYytuYUxRVG5PY3VBeU83bklOaklOZ3V4NHFwc3B0aVF5eGsvRXc3eExB?=
 =?utf-8?B?eXhZZENqbVRienRjRUtBa0wwZ2R2b09VVXcwVFhPcCtYVnY1TC9FYlptTzZT?=
 =?utf-8?B?THlGTzFpN2tEZzZHdW4xYi9SYXJQZ2tlTXl0NEZKcGdQVDlRV21TNUR1RjZU?=
 =?utf-8?B?WTNsUk0rbHR1V25Ic2NZRlNGckJ4d0RXQU1obkhMOE5CZFJwZGE1dE1JTzRS?=
 =?utf-8?B?ZTVjeTIxcnhlSWFLL0dLNkZ5R3loSlgxMHFQRjZoM1UxNFFMUVJkSVErdk9m?=
 =?utf-8?B?amxKYWNvclBLbTRFeUdBODJNaHVVSnNFNzdXSG5HYVMrSWhJMXpGYWFZVWtR?=
 =?utf-8?B?LzMrUDhpaGZsSENhTnJBYmhZTldJLzMwRUlKNExtRFZJaVNxcnRTc2c2ajcz?=
 =?utf-8?B?c3ZKWk1lL0xUVEpwNUJzL1NuVWk4dG5IRVozQ0FiZWJrV2pyWDhBZjMrV3NS?=
 =?utf-8?B?ZWlYaDc5MTY2aUlGUmVibVp5MmhiVXBMeWFRM3I5UzlCZzRzdmR5aENuQVlx?=
 =?utf-8?B?TDNMNS92bm5xb1VINTJXenRvREd6dldOSWJGMlhRcXF3VlNwRzBnZ2NpdW5l?=
 =?utf-8?B?ZkJ3anA3eHkvVFpXYSs5dDZFY1J5TVBnQVRlYlRUenhTdnJhSmlMMEZWRnY4?=
 =?utf-8?B?UGljWGVhTCtrMlpqQk1QemtLMTlBaS94VWRYbDVqQS95VW42L0ZQc0RLQnln?=
 =?utf-8?B?dzdsUmJVY3ZiYkswYk1aUzVudTRselZLVFFLLy83U1JHSnNqOXlvNmFDRXMx?=
 =?utf-8?B?dWVJMmdheHRWNGJJZnQyQmxrNmpZVlJEbDBhdDhhSzlaUjUwZlJ3MEs4MWcw?=
 =?utf-8?B?WVlZWkc4Ylg3NjVFLzJVU25VbXkrNk5wckZhZFdSUmplMkxaVTU5N2xCZUFt?=
 =?utf-8?B?bDg1R0MwZWtWZk5oZWV5UkE4aGd0bnVYWGkwRG1iNENCaTlheWI0SFZjYjRv?=
 =?utf-8?B?d3MzMmJVQzdKdEdNZUN2M1lvbEZ0NEhsVGJNYXcxZXNEM0xTaUk5NmcvcTZU?=
 =?utf-8?B?VlZPTEJrZGVub2RjeEpCODZyL2Y0aUV0a2MrNUlWbWVVTHdaTnJ6YVhBdjJa?=
 =?utf-8?B?cVJHUlR6T3liNE1kRWUvSXkrWWRvUk5ZU3k4Sk05UFYrYXVQVHJtMjEyTkZj?=
 =?utf-8?B?Q2RmOFJNSWYrUllmMlhJajdqakJjTjcvc0lyNWhTd0tRdTEzZk9PQ01sRnJT?=
 =?utf-8?B?MitEMnZrQS9tMDdqMlE1UGU1cklvVmwvM2ZHZ21KdXByM0o5NTc3cnJZRVRB?=
 =?utf-8?B?N2NUd3VHdWxna2ZjUmQ2MU8vR0VGQTBaMFhQSi9VV2pBNW9RZWp2a3Y3WVpp?=
 =?utf-8?B?ZE1CQWIrU3djSGV0c3VYeDNLbXUrNlVVeDV6M1NZQ2w5aUw1SDhFUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4dfae572-b190-44db-6111-08df51ecaa7a
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:55:02.5076
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AuesTSnUU9743/JbBHbkDJBr5Z7bsVHIk7Hi46QVXQcaP5YYtnsaKOwmbtR6yJWD8z+mPPiGRKYua2gQQczADg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB6790

From: Jan Kiszka <jan.kiszka@siemens.com>

More telling name, specifically as we are now using S3 also for download
caching.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---
 ci/lib/gitlab-ci-base.yml | 2 +-
 tests/README.md           | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index 3516ab3..dbc3e26 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -85,7 +85,7 @@ default:
     - echo "Building kas.yaml:kas/board/${TARGET}.yaml${XENOMAI_BUILD_OPTION}${LINUX_BUILD_OPTION}${BUILD_OPTIONS}:kas/opt/ci.yaml"
     - kas build kas.yaml:kas/board/${TARGET}.yaml${XENOMAI_BUILD_OPTION}${LINUX_BUILD_OPTION}${BUILD_OPTIONS}:kas/opt/ci.yaml
     - du -ah -d1 build/downloads
-    - if [ -n "${USE_S3_BUCKET}" ]; then scripts/deploy_to_aws.sh ${TARGET}; fi
+    - if [ -n "${UPLOAD_BUILD_ARTIFACTS}" ]; then scripts/deploy_to_aws.sh ${TARGET}; fi
   after_script:
     - !reference [.sstate-lint, script]
     - !reference [.sstate-upload, script]
diff --git a/tests/README.md b/tests/README.md
index 5ad52fe..214d55b 100644
--- a/tests/README.md
+++ b/tests/README.md
@@ -113,7 +113,7 @@ The following variables are used and set by the CI system:
   - `WAIT_FOR_DEVICE_TIMEOUT`: Timeout for device health check. Default is 10 minutes.
 
 - Image deployment settings:
-  - `USE_S3_BUCKET`: Set to `1` in order to upload build artifacts to AWS S3.
+  - `UPLOAD_BUILD_ARTIFACTS`: Set to `1` in order to upload build artifacts to AWS S3.
   - `AWS_ACCESS_KEY_ID`: Key ID to use for uploading.
   - `AWS_SECRET_ACCESS_KEY`: Secret access key for uploading.
   - `S3_BUCKET_URL`: S3 URL where to place the artifacts (synchronize with `LAVA_ARTIFACTS_URL`).
-- 
2.47.3
