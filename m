Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037881;
	b=ONfARrdhqEcXipUkqNUoIKgdYld5WdPmMvqycIdMzuuoSzWN0gWkTzotGohfbMtl+7Cf
	 O4+Mbc8Dj6PHGJl0OUcrCiHNICTk/ck3LRJa1QV0LhrQp9BKH13vvKYUGruHKhpezhgyz
	 XgVayArG+kBsB6+ek+8P8twbBnknXPW4XzC4OBrf9IdXfqfJPglavyjfIS8bDmauJXcxk
	 ii6w1rDAaiXws1bn6/ba37EEXtUQdWGwXw01Th1ruzEILs7xtOf3HHi4UEOVahR3NmzHu
	 mC/CWpg4XP0mWCxuARIAsSUWneofhPkOWKmEtq2/QEEu4PH3YLkj4JQXU9DGjS94/vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037881;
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
	bh=3F5Kils+YKM9XWa6M2J9sHaVP1Gj12rM3IB5nvmV3nU=;
	b=abggm3RLO7k4W/gWdAh8SDcG7TTLgKQyHU4dQCjP/DFbRG8B4AQX6oI97+HrmrkcaElF
	 qyPltshMsozl/uGnh+3CenBBLYVrrgLcBkR+/8Oy8MtCX8pfXhRIBoIpXWucPbOhV2jte
	 y5Bk5n6TW5dqMFQ82kQQBOwTo1+b9spbErekBrc0/X0xY7x9WqnCmZddciCzx/t3kJPjo
	 uAWkAPxahQwo4PfKJitqC5T0d89EBI6b7aIzfOI9+QC4rI3+sPnNcbNHjl+882z8V+C/p
	 vOaQpER3X6APWCJBAywOdtqp/d0nPdxsX7EKd7sO+rlY132MxmOyrHR5hXmtIjpRM6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ME7wjdAw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.35
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010035.outbound.protection.outlook.com [52.101.84.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E786606A31C
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 11:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E786606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ME7wjdAw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ASOr8p2ozRdlSMXe7l//j9C7ar3UKZ2jf5z4xZby2qqME2wRj9MPmvgHfPwBjg8TmbadPsbGchDDSCnalKDSMppYlqJMq68vU3VrIONQXIjwsyu12otEwdaGV65h89UhtlPs7rG53G3WBORaxZFak1eVUbGzMoFhD5IxX8dueR9jhhchMw9gy3M3CA0n7+TSOvJrKSkfBCEa92Ho4m7tazVJE9ueFiqv81EKoZML5Dh2WRiUzjqPhsUOlc28aOSGz3p1wnzwbynyFdO/l1RoBsQ7EdV0995IsiQV4OrTUDpYoZNWyKe9qL4PefBgv895A3omFQGTVyYKqD6AVkYm2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3F5Kils+YKM9XWa6M2J9sHaVP1Gj12rM3IB5nvmV3nU=;
 b=ln8IVU88wKzxDoG9EV6DN+w7L/ivyOsg9VYlRxRzvVxgrcGjVRazCnN+UyR49PoT/3pDYmuXqKUilmkLQwYr7aqgUhZp/REdelBkj4aDm7eIuZt87VL47yBrC0PVTmxDjkTZjAGBaMd7xtAVptkWUeffcBHRemhbe/3bToWspVUNK3xWt+7r5jS1hRUpQqRmLXkwLW12ymABoNdwE1l661fMoHNVy9VWcJ+uvM/DcYd5tJg8/QBXNGppd60t2zXuXnecGwmbCTkAA2hN2Ej/mzeQjaeWbPxS5Z5CVUMAELJtR59JFjf7XMLWMHOzO7t6S3GQN+5MT84Vgs69ok/0nQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3F5Kils+YKM9XWa6M2J9sHaVP1Gj12rM3IB5nvmV3nU=;
 b=ME7wjdAwdJ917Sldp5H0Mvo8DypAvRiEmYvBN6roTpy+YY0JP0E8rns1ZxEmVA448zcYlmAEFtx7KAncH1+e6ktdZTCOhmw3APBv1V7Ck7G1jvTHWjg5cIH2GBX1k8uMhostBkRgwexCeQiTOHNCKbilwdIRY2n2owVh6NDZ58a7+wPgStI177dp1/vKzSNBoXNqW6R4RaJNyFsbuvs8RqLmAHdDCYaVmwTSJjCAXekhNAP9AjW6jXzLZimFOLbG7TniDdTPCPjvx9UL88ij6w99Z4BkPZB5I7ob656H0Ihhj9ngr4TcrEdouVe3Ans1phjLpELwHyUBEfs7c31Aaw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GVXPR10MB8959.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:1da::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 11:24:25 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 11:24:24 +0000
Message-ID: <0c12ca4a-d07d-46a8-a0c4-9eb380163692@siemens.com>
Date: Mon, 30 Nov 2026 12:24:24 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images] lava: riscv: run qemu tests on all lava
 runners
To: Tobias Schaffner <tobias.schaffner@siemens.com>, xenomai@lists.linux.dev
References: <20261130103917.1345829-1-tobias.schaffner@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 xsFNBGZY+hkBEACkdtFD81AUVtTVX+UEiUFs7ZQPQsdFpzVmr6R3D059f+lzr4Mlg6KKAcNZ
 uNUqthIkgLGWzKugodvkcCK8Wbyw+1vxcl4Lw56WezLsOTfu7oi7Z0vp1XkrLcM0tofTbClW
 xMA964mgUlBT2m/J/ybZd945D0wU57k/smGzDAxkpJgHBrYE/iJWcu46jkGZaLjK4xcMoBWB
 I6hW9Njxx3Ek0fpLO3876bszc8KjcHOulKreK+ezyJ01Hvbx85s68XWN6N2ulLGtk7E/sXlb
 79hylHy5QuU9mZdsRjjRGJb0H9Buzfuz0XrcwOTMJq7e7fbN0QakjivAXsmXim+s5dlKlZjr
 L3ILWte4ah7cGgqc06nFb5jOhnGnZwnKJlpuod3pc/BFaFGtVHvyoRgxJ9tmDZnjzMfu8YrA
 +MVv6muwbHnEAeh/f8e9O+oeouqTBzgcaWTq81IyS56/UD6U5GHet9Pz1MB15nnzVcyZXIoC
 roIhgCUkcl+5m2Z9G56bkiUcFq0IcACzjcRPWvwA09ZbRHXAK/ao/+vPAIMnU6OTx3ejsbHn
 oh6VpHD3tucIt+xA4/l3LlkZMt5FZjFdkZUuAVU6kBAwElNBCYcrrLYZBRkSGPGDGYZmXAW/
 VkNUVTJkRg6MGIeqZmpeoaV2xaIGHBSTDX8+b0c0hT/Bgzjv8QARAQABzSNKYW4gS2lzemth
 IDxqYW4ua2lzemthQHNpZW1lbnMuY29tPsLBlAQTAQoAPhYhBABMZH11cs99cr20+2mdhQqf
 QXvYBQJmWPvXAhsDBQkFo5qABQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEGmdhQqfQXvY
 zPAP/jGiVJ2VgPcRWt2P8FbByfrJJAPCsos+SZpncRi7tl9yTEpS+t57h7myEKPdB3L+kxzg
 K3dt1UhYp4FeIHA3jpJYaFvD7kNZJZ1cU55QXrJI3xu/xfB6VhCs+VAUlt7XhOsOmTQqCpH7
 pRcZ5juxZCOxXG2fTQTQo0gfF5+PQwQYUp0NdTbVox5PTx5RK3KfPqmAJsBKdwEaIkuY9FbM
 9lGg8XBNzD2R/13cCd4hRrZDtyegrtocpBAruVqOZhsMb/h7Wd0TGoJ/zJr3w3WnDM08c+RA
 5LHMbiA29MXq1KxlnsYDfWB8ts3HIJ3ROBvagA20mbOm26ddeFjLdGcBTrzbHbzCReEtN++s
 gZneKsYiueFDTxXjUOJgp8JDdVPM+++axSMo2js8TwVefTfCYt0oWMEqlQqSqgQwIuzpRO6I
 ik7HAFq8fssy2cY8Imofbj77uKz0BNZC/1nGG1OI9cU2jHrqsn1i95KaS6fPu4EN6XP/Gi/O
 0DxND+HEyzVqhUJkvXUhTsOzgzWAvW9BlkKRiVizKM6PLsVm/XmeapGs4ir/U8OzKI+SM3R8
 VMW8eovWgXNUQ9F2vS1dHO8eRn2UqDKBZSo+qCRWLRtsqNzmU4N0zuGqZSaDCvkMwF6kIRkD
 ZkDjjYQtoftPGchLBTUzeUa2gfOr1T4xSQUHhPL8zsFNBGZY+hkBEADb5quW4M0eaWPIjqY6
 aC/vHCmpELmS/HMa5zlA0dWlxCPEjkchN8W4PB+NMOXFEJuKLLFs6+s5/KlNok/kGKg4fITf
 Vcd+BQd/YRks3qFifckU+kxoXpTc2bksTtLuiPkcyFmjBph/BGms35mvOA0OaEO6fQbauiHa
 QnYrgUQM+YD4uFoQOLnWTPmBjccoPuiJDafzLxwj4r+JH4fA/4zzDa5OFbfVq3ieYGqiBrtj
 tBFv5epVvGK1zoQ+Rc+h5+dCWPwC2i3cXTUVf0woepF8mUXFcNhY+Eh8vvh1lxfD35z2CJeY
 txMcA44Lp06kArpWDjGJddd+OTmUkFWeYtAdaCpj/GItuJcQZkaaTeiHqPPrbvXM361rtvaw
 XFUzUlvoW1Sb7/SeE/BtWoxkeZOgsqouXPTjlFLapvLu5g9MPNimjkYqukASq/+e8MMKP+EE
 v3BAFVFGvNE3UlNRh+ppBqBUZiqkzg4q2hfeTjnivgChzXlvfTx9M6BJmuDnYAho4BA6vRh4
 Dr7LYTLIwGjguIuuQcP2ENN+l32nidy154zCEp5/Rv4K8SYdVegrQ7rWiULgDz9VQWo2zAjo
 TgFKg3AE3ujDy4V2VndtkMRYpwwuilCDQ+Bpb5ixfbFyZ4oVGs6F3jhtWN5Uu43FhHSCqUv8
 FCzl44AyGulVYU7hTQARAQABwsF8BBgBCgAmFiEEAExkfXVyz31yvbT7aZ2FCp9Be9gFAmZY
 +hkCGwwFCQWjmoAACgkQaZ2FCp9Be9hN3g/8CdNqlOfBZGCFNZ8Kf4tpRpeN3TGmekGRpohU
 bBMvHYiWW8SvmCgEuBokS+Lx3pyPJQCYZDXLCq47gsLdnhVcQ2ZKNCrr9yhrj6kHxe1Sqv1S
 MhxD8dBqW6CFe/mbiK9wEMDIqys7L0Xy/lgCFxZswlBW3eU2Zacdo0fDzLiJm9I0C9iPZzkJ
 gITjoqsiIi/5c3eCY2s2OENL9VPXiH1GPQfHZ23ouiMf+ojVZ7kycLjz+nFr5A14w/B7uHjz
 uL6tnA+AtGCredDne66LSK3HD0vC7569sZ/j8kGKjlUtC+zm0j03iPI6gi8YeCn9b4F8sLpB
 lBdlqo9BB+uqoM6F8zMfIfDsqjB0r/q7WeJaI8NKfFwNOGPuo93N+WUyBi2yYCXMOgBUifm0
 T6Hbf3SHQpbA56wcKPWJqAC2iFaxNDowcJij9LtEqOlToCMtDBekDwchRvqrWN1mDXLg+av8
 qH4kDzsqKX8zzTzfAWFxrkXA/kFpR3JsMzNmvextkN2kOLCCHkym0zz5Y3vxaYtbXG2wTrqJ
 8WpkWIE8STUhQa9AkezgucXN7r6uSrzW8IQXxBInZwFIyBgM0f/fzyNqzThFT15QMrYUqhhW
 ZffO4PeNJOUYfXdH13A6rbU0y6xE7Okuoa01EqNi9yqyLA8gPgg/DhOpGtK8KokCsdYsTbk=
In-Reply-To: <20261130103917.1345829-1-tobias.schaffner@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0004.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a::14) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GVXPR10MB8959:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ea48db2-a233-4c7a-7895-08df4ed47d0d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022115727099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	8DmG3PHtWN1WPLn5ypn3T9GcS0hXXe4QA/h9Of80PPb7GYoy/zoaMCbBP0dl7pyR6OhEsJRlfqqO2vBysVylmu+MypCqS5nWJQJhtsgJKFwMvytQwCiCBFgB1ZqBV5w1x4sOwrFfugdGCpxNDPWfo77zoCSoEMuvS+zOeAgnCSsKSFq8u5qc0x1trvrH5S24VkSLV6vwPA9uZtAXmHiIxibsD7udnGkLQMwdJBBIaTvLr9dHpqm0XlwnVSi63aS6Ke7b5KUk1wyagdKI5an3TIqovV6XEvbT2syj3+zI37ilTOrTFzReY/dWl5zxGu2LoauVQZXSFba8y/Bb4PxJpAxrl9nLQO9XuF+mk5xU0AzV3sD/j0dVbk18ILcX+xtn3JUsyKx6qjDZK0lTGGnTvMNgxa/qckiL+KSK5fCv1OJjNAbBg7/5UJW906jj0QtzJ9TBHp36jGd3+elQVYXkT6DUDgh/vXuwDhYSiZr88Xx8D4X7VtHUYz6UVFI5LhXwIOuWgCf43lHxQULqvEFV0btYBvqlXgPSu0vDLONr+NQ4cDdUggRcb2cvkxwfSs8UuvdyJ3TWmnL4nF8dVjvIqsCOUsTUYHUYPGw7rQ8kPeEHGQQ2tmss+1kM1AgRsAfXr6/q0SoZKVPVth5bzcX67kjvna+zvb0myBWKS+x1PGQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022115727099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Rk13QU5paUFnSG0xcmlPeTJKUVV1YkpseTYrUDBvd2YvVmNkZ1FjMTNnWmo5?=
 =?utf-8?B?WkFyeklsYW9Yemp5VDZzT1ltaUl2TlVHYUdKVXQweVVTeW4vZ1lEWkNWUE80?=
 =?utf-8?B?VzFvM0pMajM1MGM0bHY5RnNBUG1keVVpMlpwRzQ4U2hMSGs0NlJJdnBoUnJL?=
 =?utf-8?B?eS9rUFpjNDYzWE9vN09ENEdJWTQ4NHN4US9iVHFOdFFUOFVvL2JtTU13emZR?=
 =?utf-8?B?Q0dUWkRsZXhSSGdNWFhmN2dxVXd4S1pxNlFIQSsxbElSalZ4K0dYc3J4bVU3?=
 =?utf-8?B?QjZ6VEtYK1RVMXNleVlEM0h5eWFRR28wbkV6bU1RbW5HQW1JSlZRdXFuUXUz?=
 =?utf-8?B?OEVFN3RIbGZmenNxUjR3djdCK3U4aklmakh5RWl5cHgrTyt6dXgwUGdaY3FH?=
 =?utf-8?B?L2NBNm5tVy8rQUxNNnBQQVRFNW82UE15VnloWm1sZFFySENIYkhwNjdrZkdD?=
 =?utf-8?B?a0VOem1QWjZoZVJtb2V5UnVtWXpyNWlwbWtjdmhQUjNZeVhvSnpoZVN2eHIv?=
 =?utf-8?B?L3gzcVlJZVNYbW9GblRqeGgvM3diTUM0UlBKN1dZZmh4UjdUdm0zVnEzZ0tV?=
 =?utf-8?B?T1hoTjBHVHhYU29xcC9GY1d0ODIyMUVMeUgwTU1MeGNnL05sZXlkOWRyNm84?=
 =?utf-8?B?NEdXZTVldFR6YTF6Q29xeldwdVkwOStFdkp1WkcyTUlpN3h6aGF3dFR1VklQ?=
 =?utf-8?B?bHVRTTZlNXdYZ0NGemYzdHp6N3d1ais4eEdOdzJIb3greHE0SFoxa0hsTDU4?=
 =?utf-8?B?NGJ6VXpiOTBkQ1Qwc2gwV1BsTDI2WlJWSnZrNTJ3SEV4eXl6UklYR05zZ3V5?=
 =?utf-8?B?em83TlJ4aW9DSEhoM1VadEJmaC92SHRjMktUQnZZZ0RCMkVCVmc5cjhSd0NP?=
 =?utf-8?B?RHI2MXBhcDUzc1c0bm9IbTJUVGN4TmpKZWQyYVF5bm0rV3JxRkMvMWZYeE9r?=
 =?utf-8?B?Y29oQVBvSnl3VGZ3WE5NWTArMjVoc0VQWW0zaS90aExLelQwWUczOTVTTnls?=
 =?utf-8?B?NFJrandBaTFmMXZoSnVudlpGUmhrczErVzllYXRjQXdadEVoNWRLTzNaMkNF?=
 =?utf-8?B?dGg3WXA1djgyWjh5ZTZqOUFLaUg4d2w2UTRXUWIxZCtwOHNndXFlVWt4NXZm?=
 =?utf-8?B?UTdyMy9hRTdqNG5Ydm1Vb2VnUi8vSEZiTnYwUWtKRnh0WGxTL0VuMDZML3RM?=
 =?utf-8?B?S01uWVJHUm5WY283dC9UeW9EQ1kvaThaZC82Wm1sQS9sWnZlWkxydkxPTXAw?=
 =?utf-8?B?NUtjZkh2ejdTbHFSSlEyUW8zNm9CbFFOZW0wcjBJTWNDN3RhdVo3ampVSmk1?=
 =?utf-8?B?bEFSR1B5QUFQUXNkYVVYNXFmQ1FKajYxLytZVGpOY0k3L25UVG1WS1V3R3NM?=
 =?utf-8?B?eVVRdG5jd2xDWCtkM3p4R0lKc2dwbkhvaTIvOFhjT2hDUTNGYlQ5djkyOHZM?=
 =?utf-8?B?ZFBHbDV0KytjUFk5UW9ZVFNTUVgwMWw5QkpBYUU5c29FYXkwdk1yeE1XbitM?=
 =?utf-8?B?WVJObjRXaDB6clZkdVFwb1dzRmlsVmt6TUhQN1Z6Kzk2czJTWWdxVHphdE1z?=
 =?utf-8?B?dGpGQXEyUWtuOHZ4OGloaGE2dXFwUkVHaWg4OEpVZ2VydFNLc3FJWW9vdjRB?=
 =?utf-8?B?QWY1cjdPU1ZWQTRBcEh3T0NkRzN3cHF6ZEs0bDM2SVQ1NUgrVWNGWWR6VWFO?=
 =?utf-8?B?RVUvTVRuOEZkY2RTYXIzU1NQcU50d2FwSEI5bUVYdmNISW90U3JrNk9nOUcw?=
 =?utf-8?B?aTBEeFp3KzdkOFpHaE5iQkZISmh3TW5DVGJqOWlOVGdxTkRrcGtkYUR1SE5E?=
 =?utf-8?B?RDFKSlBqWnlTNk01NXA5d1JvWEwyYVFNL3dITUpKTkxLZTdtNWJOZ2VRQUQw?=
 =?utf-8?B?b0I4VW0zaG1SV3hrdGVlb0ZkTk4zTDhLRDZkUmZPVWJ4ejFQOGtJZVVaeUNp?=
 =?utf-8?B?RFVpU1pEaU1KaWtnRCt5ZTNRZmtVTVB4U3dUV3FBWUhJczNObTcwTmxuNTlC?=
 =?utf-8?B?V1BqSE1yL2IyZE80V09rZ2xsM2syT0paNzJ5RWJkVFQ2UGMwZW14K3FuQnRl?=
 =?utf-8?B?ODVUL1lVRzA1T1c5eWdoRUkxazczclAvcklXYndvNHlxdTNqaEhyMFYzQ3ls?=
 =?utf-8?B?TTRoTlgwOEFYSkxKbXRFY3J3T1pYZDc2UWgrdnZhUjF2VDRnOGZNazN5dmsy?=
 =?utf-8?B?STZKazJGcEl4OHBtaFFYZHZsQmY5YW9rNGJacFozK2RCbFR2b09sVmtNeTdt?=
 =?utf-8?B?NlNrZ01YSzdlSm9RYncvTWhVV3grdXJpT3JPSERmNWlTVUFMYTNrVUpKa2k1?=
 =?utf-8?B?Q1JlYWJKTUN5cFpqTTB5NGFaLyt3YzVxMGhtRWg4YVF6TE9XV01IQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ea48db2-a233-4c7a-7895-08df4ed47d0d
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:24:24.9040
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3nCSNRGCRtWdbGI8x2YO5rHdFi1/76ALCpr4ouf+Z6r1kLRyeqFTzoPPepImS81F2gO6arf5o4FK+cB6JKqgcQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8959

On 30.11.26 11:39, Tobias Schaffner wrote:
> We temporarily pinned the riscv qemu testing to the SIEMENS_ERL runners
> because of a insufficient qemu-risv64 version in SIEMENS_GCH.
> 
> This is resolved now and the pin is not needed anymore.
> 
> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
> ---
>  tests/jobs/xenomai-qemu-riscv64.yml | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/tests/jobs/xenomai-qemu-riscv64.yml b/tests/jobs/xenomai-qemu-riscv64.yml
> index d1f0217..4d10c1e 100644
> --- a/tests/jobs/xenomai-qemu-riscv64.yml
> +++ b/tests/jobs/xenomai-qemu-riscv64.yml
> @@ -10,8 +10,6 @@
>  #
>  device_type: qemu
>  job_name: QEMU pipeline, xenomai-images-qemu-riscv64
> -tags:
> -  - SIEMENS_ERL_QEMU
>  
>  timeouts:
>    job:

And qemu-system-riscv64 is now available on the ERL runner as well?

Thanks, applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
