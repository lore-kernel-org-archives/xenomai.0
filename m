Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796294272;
	b=yxyzlCYUtGKNUP2Ddt3YfF9ZCMeYhI4H9mkrTeAfv0bpnthcodenmBX64qozoMjPMe/P
	 JxINnG3I08/9NpAe1ODDx4ucGpsAi0mW9KThCJRS7M9hWH7sK0hjWWIIIWYH36e8WY35i
	 jNBQ+jtS0o07qU/l3KRXHHG+IdhM64uziIGRIhXtbOK42HX+8xSQcEERagYYuf/ok+w/7
	 pn/zzyic1mq6ii85k7yNg3xoXfHNNvLzoW0IaEtJE5ZeNvwEyambgjtYTidzmG4Y4FcHc
	 X1vF6nsTH+Uf2zUwlBgh8/hjDL8Wv12FJIu4VlUzQ6+RujB5HTUv2tIPSnDR+wc/8VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294272;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=wBh/WS2OxhlE90tBK3xILZExJ6aCohy04Z9XigyaOMs=;
	b=upcmb4NC7IoNcPdbxH0nNLOHPf9wyo8zcBz9CHkQlwjGQKom1taPJM2PXngPt+jN+xgy
	 59MwCE9Fsu1kb6ZOtPD5iNPiqGycuq/FDNDCJMBNtgSZph+9BEJS2GHLxvP7dyd2txnDj
	 QmIWQ5l+XWaRIeBppoeAoJ2HzaWYMBtvVLpHN69qHxGcljKPolra63l2J/4FxQ0kYr92t
	 y5TrxRaoa1PdWnM9ofSOPcL5KTFqPJYGKlk0RESBPDSG6wzuiE/WfdDJplsKdvEZoLBX4
	 iPb/rNk8kubNpANyba+Uisb+A6TzAmWw5ER8WSSBHLwOwKjBBNpoG5z9WsMEqYoIRjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Q4WpYISa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.2
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010002.outbound.protection.outlook.com [52.101.84.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1138606A33C
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 10:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1138606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Q4WpYISa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ppXoHWvsnYKE4eBXUv8PnEHPGohyuaAcAPz/5ILxRDSIM8/HolxCFMXPRBDtO5zDm+FB/FLAN3rH1+l+n+jAUxEeue1UGBpR/mbUWYfLc+DCR8myYgPHw/58oqAR16zXdHqJFeC54Mlbr9XpFYTrua53E1UKA8IiWmyLRFAPC2hRn55Sk/WhRDCN7kqySTrZXsemxD5uyXj7TP7HzFtgJ6KEztKvz/aDvh2AaYGCZpJWYVgn8xouBfBmNmItv+zznv4izP8NWp9buvfy+J7m7Ox4fBBEM1Nig73InFgCDDLvaDPCB1tFZNHJPz/Kb8klteunaOf9Jr07RwsxNC4PuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wBh/WS2OxhlE90tBK3xILZExJ6aCohy04Z9XigyaOMs=;
 b=S3Ok4SmwN2/wG+ey3Pc7GpgH5UHjoi0Ib5/HoF5uJMPKpDRpOrRY5zCV7Guj1lGwh7UrbcOOEmwjUPpxFBVVM8CgmY1O7+/cMiNkzLhfn/1f/tCPoedm/tXxfRHppQL4s4QoYSaHGVuqTvgwF3uhhIFGL48QLTQxkgTZp76VpnZ3m8KVQwnmX1T3SydpqND6LQE3CgbQm9tfyF6UM25muzC/d7PsiG5MgU6qfC2I3JKoxhFLc88CeZeWJsxXnuJK5SAQBNvfF+boJDNraDVUwGujFRH1GY8/3Qf3621qUNXVuwiLwvTlGEwn/voBGmKxSjdTv8uIJ1Xsy1LUAcqJzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wBh/WS2OxhlE90tBK3xILZExJ6aCohy04Z9XigyaOMs=;
 b=Q4WpYISaI+qVcw4zZJuTBKYr96LljYs9zZDA4yaU4VUkyx6z2aSHvY4mMTXSgBLZus9GmlJdqfqsjiXuVe6y0yQtAr5AoFbZXOho5JWbHRsCEQY4i4uXt/gLx6jv4cmtjWi/7G58N53Jm9UOQVX92f0worSv/TZu6XNgitfiZABgTXCPuvl4kefVHd5oZsTUovqhCvHMw1MPHwdHeeIHOBXVpcInELhiz6cswUbupOoRuRU0Jkax2XDWNlDRNieOVW2vrY5p/uSf76sDT0UGPxc643BmhOyYDSPOq9HT2HeL6aj9Wz0HE/OAkaqWa/4wvPH/PDuSC8xyKO0/PixWWQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by VI0PR10MB8485.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 3 Dec 2026 10:37:46 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 10:37:46 +0000
Message-ID: <333ee2e2-6eeb-47c5-a859-5b7a8e489d65@siemens.com>
Date: Thu, 3 Dec 2026 11:37:45 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 2/3] scripts: add a worst-case latency
 report with a regression check
To: Tobias Schaffner <tobias.schaffner@siemens.com>, xenomai@lists.linux.dev
References: <20261130125217.1391611-1-tobias.schaffner@siemens.com>
 <20261130125217.1391611-3-tobias.schaffner@siemens.com>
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
In-Reply-To: <20261130125217.1391611-3-tobias.schaffner@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0424.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::17) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|VI0PR10MB8485:EE_
X-MS-PublicTrafficType: Email
client-request-id: 38753150-04ff-491b-8101-e6e86df99fad
request-id: 89b8f96d-095f-4f7d-6ef9-08df5129785b
X-MS-Office365-Filtering-Correlation-Id: 89b8f96d-095f-4f7d-6ef9-08df5129785b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|55112099003|10067099003|56012099006|261022115727099003|261028144727099003|261102123227099003|261021133027099003|261021123027099003|261021135927099003|261021121427099003|261021130227099003|261026121527099003|261026140227099003|261026135527099003|261022113327099003|261022105027099003|261022075727099003|261026130827099003|261009223027099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	P4YdKSHi7AuO8HPuKeX8xd0hdUpk51SZnsUYR7nRrl9Dw5e+1z8+a9YZh+S84y4R3DtO5bNW7RcUNkhmAUzQpG1INRz2AOMHFMhDSnViZUmyt9TaZlKtHqIlKye3v+T6GkTarI0blZmOEcAoq+swfdYCwaEs++trrT5twiP82sK3lI9SGO6nsHWC3mSlEbz1x5Y2VzEuDtbmVCjbx6lg3T9WmJokzjb2l6JtJRN0hjTiL3Ux2SVbh6TZ6/gIH6enonZWFTK2xDRUHUv7dHEJtNi/WS2YIOLgOpYQWVRbtJvR9h5v2x1btwgw+9qXggLEHOxJTaOE7UJL5m8A3Ur9W0B9S3KzMbTstml7r+eaWKDtYWoH1QCIbWFNsuoSGqQUUPk6Lkdrt9v52g7W9RxLEJPxcTt3PzLv2KZraiyV3EREqim6yf+XbQftzZia4SEoy/bPozYEBHeRLsbyzwg1ujdBS8OrU68c5/Pmjkv9R2CnmPKvKN3T5O41T+WK0E9qQ7paHVDdOtFtYjx9BQuLfx4n9WEkct921NZD/Oj26MueAE79uRZ7+eZQlUcdcNi1mB8+S9Al9yiVb+Yg13JqqO2q0dU2HguqWJPZ0Tx72HinqB1VimNhD463F6wqTKUee3pn+Bt2cnXhMYNJZnAx33hDCTJgGQrIGFgrpkHB/34=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(56012099006)(261022115727099003)(261028144727099003)(261102123227099003)(261021133027099003)(261021123027099003)(261021135927099003)(261021121427099003)(261021130227099003)(261026121527099003)(261026140227099003)(261026135527099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026130827099003)(261009223027099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RmhVakhza281bHVXSXZWc3ZocHNGWW9xdWpRMTNZdUxBcUpiQkM3VmlPM1V0?=
 =?utf-8?B?YmNsLzJWVCtBOWRFazFmU09DeXN4aWR5cldwbVk0ODVmdFhUL0RCUXZHek1F?=
 =?utf-8?B?TFlRbEtCd1IyOTRiZnZvMXBjRDJWeFpYNTJJSWhwMGZWdm5oRWh6eVN1MnZ6?=
 =?utf-8?B?YjdEZkxNV25Udi8zMy9OdzBkYXBvNCt1YXFUTFNzcG4rVTk0WUVFR3ZYeUI4?=
 =?utf-8?B?RXgvSVJPZG14bnp1dW9YMXRtQi9JR0RmQ2NqSTlsMnRzNDhnYStSQlBTdkl2?=
 =?utf-8?B?Y3gzMXJOMWZ2MHdQUUVXTllOS04xQllNTm1uSzk4WHRmamJyTTVMMjlIUS9V?=
 =?utf-8?B?emhpQmRVeEJmOHl3OFJFZ3BvMkRUMmlDa2lCK0lXeW1IMXZCUGJYbEFzQ2Qx?=
 =?utf-8?B?dUlyZVJtSG50b256QVY1U3BkeW56MDdzQUg5K2prc2c1OFV3dWkwTVBwdElE?=
 =?utf-8?B?MS8yQlNSYS9oY0JZTDE1K0JmdFVPMjRGUGladG1VOHIxYTVHZXJsVmcxY2sy?=
 =?utf-8?B?bUgvV1BGci9IT280RUdzSXF4SzZuZlY3eXpXRURtRjgwSHJtVmtNMlY3d1JJ?=
 =?utf-8?B?WGc0TUhLSFVYMThBZ291RDc2VWhDUkJ6bm5yNFFUS3pyQ3diUDRBZFp2bzl4?=
 =?utf-8?B?aC9MVmM3RVNZSUhpWXBqN1l4bllhTWxXRWdzZWh2dUdaQ0FCVGxmZmNxTzJO?=
 =?utf-8?B?Si9aU2MrU2ZvMTZPbHVYWElPRGVOVXJrdnYvUGhQb0dia0E4dHlITDdNRVhK?=
 =?utf-8?B?YVowQUgwd0NhbE9TNHJ1VDUva0ZkbDBrRmY5R0NoT2hadGFta3VJWkY3dUpz?=
 =?utf-8?B?QlNNWE8wbHRmSlhNLzlXSUp2WHNTbXhQS3h4N1Uxd29IRnVQM1ZsQTI4dEVH?=
 =?utf-8?B?d0tva2dIR09IUk1CSXFqWE1QRUt5K0ZmOCtSQU5EcWlaOHpVM2x0WUlXT0Vn?=
 =?utf-8?B?MEJtb0wyNk5JdUYyMU1WSTdNUjZxd3VoZTJwbWdSaENmVFg2K1l5SEJuSGIy?=
 =?utf-8?B?bjBzRVVQUy9sZGp4QmpJcGNTMTh5TlJoVHl5cWo5TkdBNGpZZ2xmcktpSXpY?=
 =?utf-8?B?bEcva2dZT2NrbXJza1NCeURlL1NXN0xwcDFJR3lXb1ZIdGJpamF6S2pxTUhM?=
 =?utf-8?B?bFNrSDNhSkRRR0xQejZqSDdPbjhGOENISllrajYxamJKVFNsN09VV0pCVEdI?=
 =?utf-8?B?SmN5MXh3TWtUMkdyYTJUWmlZczV3dDJXRXlpNFBJR25sYnk2YTdzcDVFVmZy?=
 =?utf-8?B?Wm5McTRtVFBsTWdzbjdRMjBjclROZXJwYVovWFM5UUlVaDRFRWw2ZFFVNFE0?=
 =?utf-8?B?bERjbmZ5MEhteXRLbExQVmJhVGxYYmtjQlRENVNQYkxWY0xYeHQ4N1JtTWpG?=
 =?utf-8?B?S2tFYnlib3JvWFp4aklYNlpoMEl2c0VwalczWFhpcDZEU3RFei90ZmdZclUz?=
 =?utf-8?B?VFF5K3lQWHlxWTV3dVY4ZFBmanN1N25RVHdtTDZXSUlTdE9QaDZaRktYQ01Q?=
 =?utf-8?B?ZVhJM3c0ZXFzYUlnblowOXpyL2lydXpKVzdMeFRFcWxRK3JlanI0c28vcExm?=
 =?utf-8?B?WEJjdFBYVjZUbE1DcmhhTnN1MHl1bkt1czM2cExHNlViV1RHY3VZQnNTTHBP?=
 =?utf-8?B?SktEemc2eC9yMkRlcEtmdDh2K3BpMlZGbDdtZnRZNW51RlIwTFVUWW9oNEZX?=
 =?utf-8?B?OStCVStYb0EwTmxQSDJiY1BTY0Q0K2VZRVBGcUt4RmtCeUx0M1l0eWlYQlRV?=
 =?utf-8?B?LzJ5aExreklWSUcyTFVHbGdTTGVYZXlrNEZGdXdRVmRuNWtSQ1B4eWh3TmNH?=
 =?utf-8?B?Z21pbnZ1Z3NBSC9uZ2J4d0NWbDB6aDREenFNbDN5L3Z6ek5kMkJqN3FrQTFu?=
 =?utf-8?B?cXNwNzQyeDgxUW1BbkR6dzlIK3p3bTRsb3RmeHFscGdveDFsNmxENTFHVk1s?=
 =?utf-8?B?MzhUU0JQSlF3ZTg1UUc5UkFCdm9Dcy9vVU1SVWRVeFdFbUplaDJvN20xcEY5?=
 =?utf-8?B?NkcxQ0JyOTZudkNjRk5pRXpCcTFiYWhvd3RuUDZOYnhKa2NNSzN6eVhkMExv?=
 =?utf-8?B?OHc4RDNJMlBSRVdVUGRpeVRIT0lFNCtpOGFjcTBnZ294dnpONzVHK0g0RjE1?=
 =?utf-8?B?aTFzazNaYmFSY0cxRTNGWUFHRlhNa1c3ZzEzYVBOQ1pPaEtTS2NYSDh4WFZr?=
 =?utf-8?B?cEw5akdvRHhvZHlxTVJCRzAyUU1RMzloZEZIbmVxcDFGT0dDbGV5WGZ0Ti92?=
 =?utf-8?B?SGZUWmZITk9CS2NZZmZjZFVlRHVNeVVQUXFCNUV0ZVJtSW9lUWJ2MThZbXZ1?=
 =?utf-8?B?NzNVN3lRV3dFUnlCcjhNdXZuaHY4ZmQ2aGdOSjhWSjVRKzRMWjRydz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89b8f96d-095f-4f7d-6ef9-08df5129785b
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:37:46.5791
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zyMJiT1oojSY3Ph+ywRmiDa3Fq8KWDUdhCe4FZ8RZqs8hD2s6kHHikRH105vGDujhoqJXEtYHBKJpGuIrV1YKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8485

On 30.11.26 13:52, Tobias Schaffner wrote:
> With LATENCY_REPORT=true, run-lava-tests.sh ends with latency-report.sh.
> It reports the worst-case latency of latency or latmus as JUnit test
> long-term-latency, keeps a history per build and job in S3, plots it
> and fails a run more than LATENCY_MAX_INCREASE_PERCENT (20) above the
> median of more than 5 results. Failed runs are not uploaded; to accept
> an increase, move the history file away. Runs without a result fail.
> 
> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
> ---
>  scripts/latency-report.sh | 101 ++++++++++++++++++++++++++++++++++++++
>  scripts/run-lava-tests.sh |  11 ++++-
>  2 files changed, 110 insertions(+), 2 deletions(-)
>  create mode 100755 scripts/latency-report.sh
> 
> diff --git a/scripts/latency-report.sh b/scripts/latency-report.sh
> new file mode 100755
> index 0000000..959fab6
> --- /dev/null
> +++ b/scripts/latency-report.sh
> @@ -0,0 +1,101 @@
> +#!/bin/sh
> +#
> +# Xenomai Real-Time System
> +#
> +# Copyright (c) Siemens AG, 2026
> +#
> +# Authors:
> +#  Tobias Schaffner <tobias.schaffner@siemens.com>
> +#
> +# SPDX-License-Identifier: MIT
> +#
> +# Usage: latency-report.sh <target> <exit status of the LAVA job> <LAVA log file>
> +#
> +# Reports the worst-case latency of a run in latency.xml, keeps its history
> +# in S3 and fails on regressions. The result of a failed job is not uploaded.
> +#
> +set -e
> +TARGET=$1
> +MIN_RESULTS=5
> +
> +# "lat max" of the RTS summary line printed by latency and latmus
> +get_worst_case_latency()
> +{
> +	grep -ao 'RTS|[^|]*|[^|]*|[^|]*' "$1" | tail -n 1 | cut -d'|' -f4 |
> +		tr -d ' ' | grep -E '^-?[0-9]+\.[0-9]+$'
> +}
> +
> +get_latency_history()
> +{
> +	aws s3 cp "${latency_url}" latency.csv 2> aws.err && return 0
> +	cat aws.err
> +	# a missing file means a new job; without s3:ListBucket, S3 reports it as 403
> +	grep -q "(404)" aws.err
> +	echo "date,pipeline_id,job_id,build,commit,worst_case_latency_us" > latency.csv
> +}
> +
> +get_median_latency()
> +{
> +	tail -n +2 latency.csv | cut -d, -f6 | sort -n |
> +		awk '{ v[NR] = $1 }
> +		     END { if (NR) print NR % 2 ? v[(NR + 1) / 2] : (v[NR / 2] + v[NR / 2 + 1]) / 2 }'
> +}
> +
> +# more than max_increase percent above the median of all results
> +is_latency_regression()
> +{
> +	results=$(tail -n +2 latency.csv | wc -l)
> +	if [ "$results" -le "$MIN_RESULTS" ]; then
> +		echo "only ${results} results in the history - latency not checked"
> +		return 1
> +	fi
> +	median=$(get_median_latency)
> +	awk -v w="$wcl" -v m="$median" -v p="$max_increase" 'BEGIN { exit !(w > m * (1 + p / 100)) }'
> +}
> +
> +# the history, with the result of this run highlighted
> +plot_latency_history()
> +{
> +	gnuplot <<-EOF
> +	set terminal png size 1000,400; set output 'latency.png'
> +	set title '${BUILD_IDENTIFIER} ${CI_JOB_NAME}'; set key outside
> +	set datafile separator ','
> +	stats 'latency.csv' skip 1 using 6 nooutput
> +	set ylabel 'worst-case latency (us)'; set yrange [STATS_min - 10:STATS_max + 10]
> +	set xdata time; set timefmt '%Y-%m-%dT%H:%M:%SZ'
> +	set format x "%m-%d\\n%H:%M"
> +	plot 'latency.csv' skip 1 using 1:6 with linespoints title 'history', \
> +	     '< tail -n 1 latency.csv' using 1:6 with points pt 7 ps 2 title 'this run'
> +	EOF
> +}
> +
> +write_latency_report()
> +{
> +	job_status=$2
> +	latency_url="${LATENCY_RESULTS_URL:-s3://xenomai-images-artifacts/latency}/${BUILD_IDENTIFIER}_${CI_JOB_NAME_SLUG}.csv"
> +	max_increase="${LATENCY_MAX_INCREASE_PERCENT:-20}"
> +	wcl=$(get_worst_case_latency "$3") || { echo "no latency result found in $3"; exit 1; }
> +	get_latency_history
> +
> +	failure=""
> +	if is_latency_regression; then
> +		failure="${wcl} us is more than ${max_increase}% above the median of ${median} us"
> +		echo "FAILED: ${failure}"
> +	fi
> +
> +	# the job artifacts show the result of this run also when it is not uploaded
> +	echo "$(date -u +%FT%TZ),${CI_PIPELINE_ID},${CI_JOB_ID},${BUILD_IDENTIFIER},${CI_COMMIT_SHA},${wcl}" >> latency.csv

So this is recording every run, never cutting off historic ones, right?
Not an issue in the foreseeable future, just to clarify the logic. Might
be worth a note in the commit message or documentation (see below).

> +	plot_latency_history || echo "cannot plot the latency history"
> +	echo "${TARGET} worst-case latency: ${wcl} us"
> +	printf '<?xml version="1.0" encoding="UTF-8"?>\n<testsuites><testsuite name="latency"><testcase classname="long-term-latency" name="long-term-latency">%s<system-out>worst-case latency: %s us</system-out></testcase></testsuite></testsuites>\n' \
> +		"${failure:+<failure message=\"${failure}\"/>}" "${wcl}" > latency.xml
> +
> +	[ -z "$failure" ]
> +	if [ "$job_status" -ne 0 ]; then
> +		echo "job failed - latency not added to ${latency_url}"
> +		return
> +	fi
> +	aws s3 cp latency.csv "${latency_url}"
> +}
> +
> +write_latency_report "$@"
> diff --git a/scripts/run-lava-tests.sh b/scripts/run-lava-tests.sh
> index f8c070a..5a9b5c0 100755
> --- a/scripts/run-lava-tests.sh
> +++ b/scripts/run-lava-tests.sh
> @@ -82,7 +82,8 @@ echo "Submit lava job"
>  test_id=$(lavacli jobs submit "${template}")
>  echo "URL: ${lava_master_uri}/scheduler/job/${test_id}"
>  
> -lavacli jobs logs "${test_id}"
> +{ lavacli jobs logs "${test_id}" || touch lava.failed; } | tee lava.log
> +[ ! -f lava.failed ]
>  lavacli results "${test_id}"
>  
>  # add test report download
> @@ -93,6 +94,12 @@ url="${api}/${auth}"
>  curl --silent --retry 3 "${url}" -o report.xml
>  
>  # change return code to generate a error in gitlab-ci if a test is failed
> +job_status=0
>  if xmlstarlet sel -t  -v "/testsuites/testsuite/testcase[@name='job']/failure/@type" report.xml; then
> -	exit 1
> +	job_status=1
>  fi
> +
> +if [ "${LATENCY_REPORT}" = "true" ]; then
> +	"$(dirname "$0")"/latency-report.sh "${TARGET}" "${job_status}" lava.log || job_status=$?
> +fi
> +exit "${job_status}"

I chatted with the LLM about it, and that raised some
questions/concerns/suggestions:

- " A 403 on the first run blocks the job forever. get_latency_history()
  only treats (404) as "new job". The script's own comment notes that
  without s3:ListBucket, a missing object comes back as 403. In that
  case the first run fails, no history is ever created, and every later
  run fails the same way. Either state s3:ListBucket on the latency/
  prefix as a required permission, or handle the 403 case deliberately."
  - please check

- " Missing documentation. tests/README.md has a "CI Variables" section,
  which should list LATENCY_REPORT, LATENCY_RESULTS_URL and
  LATENCY_MAX_INCREASE_PERCENT. It should also describe the required S3
  permissions and the reset procedure ("move the history file away"),
  which is currently only in the commit message. It is also worth asking
  whether any bucket lifecycle rule could expire the latency/ prefix,
  which would silently reset the history." - ack

- "History can't say what was tested:  The commit column records the
  xenomai-images commit, which barely changes between scheduled runs.
  The kernel and Xenomai revisions actually tested are not recorded. The
  pipeline and job IDs only allow tracing back as long as those logs are
  kept." - this is indeed a very important aspect to reconsider. Results
  should be keyed by Xenomai (cobalt, libevl?) + kernel major version.
  And we may provide some tooling to generate an overview over all
  versions after doing major updates.

Then the LLM was concerned about the 20% - or whatever we will select
globally(!) - threshold. It could be too small for some boards, to high
for others. And I would add to that that I'm also concerned about the
measurement itself. We do the median over all measurements. If we once
improve some configuration, it will take a very long time to define the
new numbers as the new reference - old ones will initially dominate results.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
