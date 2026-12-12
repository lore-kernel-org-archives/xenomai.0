Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797058423;
	b=2bqqYWyWE59rAERtwp4FgDVqHzUP9lr5JVH61vu9GBczRgW73PBPy2z26uXimafEy9hE
	 rbe1v6qNiZ3JC6w683dNN+2R+g4xATYgy/ioXgYrwjEFEOOZ/aFB+6eEcwba2/KYUmsze
	 pWsWqxkHdqEZKQ2w0rTlM6xBlaNUBmuZMeQCw9C585UdnLLlBRZC9Igl79SUr+kALkXjz
	 cSTmOE/v4xrEcfin45FAmLgu0BGVBzztt93D7SM1mRKViFamkwyu9+hXV6nfgogBDHNVg
	 fxxB/PP1GH41oXSi4+nhVa7ruPIj7A07KFjIDfFJuOOCI4YXkCDXkz2QtUreouqOJjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058423;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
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
	bh=xztnodftfBOZjmlI845nK4d6JDsTYzIq4KFBK7wHYN8=;
	b=cuxBd3ofyWnNsPz9DEiVNe7PVV2WIc5Z4UzpVTMMCF64lTTkEJW6Zc+kvnGxVBwpPkGg
	 K7/wu3sj+Cef0uS2glnNsHamE21Hyq8xsNFF5MzH1cvN8mqT+ANqHlcXR7xEpiz82nRv+
	 1GrAR7TOgoU3DhAAOx74JLKVKk57d3EpLvAJJ1eQp+J6gFvVpUKllwzM+MWNddjmP7ONx
	 /AxhuRjVaznr2M9012BCTevjtL87JbCqTtUSe2AsLoO4EmSSRW0SIvgwPLUp7t63DSYKM
	 lbSgn9qT5sDL0ApJOSjwhQ7lxwDLmGvjHQsqZdHMgyr+0eyJ4q9lE88c4UgrHoINnkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=a1Qn2JlU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.55
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010055.outbound.protection.outlook.com [52.101.84.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A5D606A31A
	for <xenomai@lists.linux.dev>; Sat, 12 Dec 2026 06:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=a1Qn2JlU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y/9CsII3qsNJ1mV/3f8AR8Ndw6cf6WbNDAKdnOLARqbt+L4e7rXwkmFdlJ7rWxF4HSBO6xBQh3etjffA8bIFyRxk5pmjMIZx1lHkX3t7vF+ES7qBoLzgZh9sYWTLIHb1NjIGdmr/vyNTLOYRXdtktZcoJ/CXS2/LWEzEUVPRBaIOcr0Dy6QN3VRISuRXtOrAB4AUUPX3A+dKBwMYrjjTPnbKsaeWqIhtJhzzPcYYzCa/ZXgic9AjTh6cndwnz4fFLQTamYVbZkrdBRk7JRy8pi+yT9kh/hYPFREMfJsQvpFGFOdzkkVlaLIUvsFQukOc21IergLv3MAliJqQpO80Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xztnodftfBOZjmlI845nK4d6JDsTYzIq4KFBK7wHYN8=;
 b=Ful0aXJ1gx4bY52Nu0ClSsxaI6TSwyN7dP35QnnZbcVwbgcKjHGDorqcv5ERHZtq2vX+yHjVBdUeEIiVoSwMDSdCeHPvXg2qLONLkPCOG73H4yViHqUN9yStp19xYpEwRGVkVOwIohd2wZcIvqg1d2eFrizMMRTJako5ZUN2/oU7D0/URFTTYb2tN2UVBTsDtgNgv1kjy1h+CXUstnFXp3olJpNEaODl/FYjJk/DveEWKffMHkkMzEx3pyU6fl02Ek0ZUX5L8GCyckOywp74OdiWFuCX/M9QdtCB0ad4+WMBV253ODi1y0KejuTeJhpKFkJdYn1ETYaEW9RG4uKNJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xztnodftfBOZjmlI845nK4d6JDsTYzIq4KFBK7wHYN8=;
 b=a1Qn2JlUhTh7gyDOxwYmRiQsYyTpEEyBWrZ2KtigtValf1EHqhGIn+SeN0oKTP2f6VO8XMPWQbRChplX5FtfxxgD6VSy1sT38lKQDBAfkIN7hU/jjh6XT84ps9V7N+Lu0wge9OMmgr3ZZg5jo7Ni4fOvIY1OB0na6uoeIAJAtJUpmrdJ1xqlwK5mG/p+9S7MZ4XiVkb1Ob3Z4RmvYw5tvTuKIrCSEZ4wbXJE38VUY1OqwDvG+cpsqcyMNlms7k+ald65omLrdDcrDeXENN92hUzN8lKziAD2Lifua7bvpqDgLYv5wcRX3Ie36Ex8YHTrnomeml9gUuQBiV4yrXd/nA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS4PR10MB5222.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Sat, 12 Dec 2026 06:53:39 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 06:53:39 +0000
Message-ID: <cccd5cb9-8fd9-4c2f-afe9-7fca99878759@siemens.com>
Date: Sat, 12 Dec 2026 07:53:38 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 7/7] ci: keep the ccache of each build job
 in the S3 cache
To: Tobias Schaffner <tobias.schaffner@siemens.com>, xenomai@lists.linux.dev
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
 <20261211123932.568075-8-tobias.schaffner@siemens.com>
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
In-Reply-To: <20261211123932.568075-8-tobias.schaffner@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0332.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::18) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS4PR10MB5222:EE_
X-MS-PublicTrafficType: Email
client-request-id: 66cc556f-1388-4198-a36b-97d7fffd60b9
request-id: bc3409d0-4348-4dba-f0ad-08df581ca6da
X-MS-Office365-Filtering-Correlation-Id: bc3409d0-4348-4dba-f0ad-08df581ca6da
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|261022075727099003|55112099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|261022115727099003|261028144727099003|10067099003|56012099006|18002099003|4143699003|261026121527099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	or3+rmM9uP2WIUp+QkmIq2fpT7YBVYAATMXj8hvXcRlTneZyP8WTH7lHn/xrBhGwcsyZlPR/cgvMzOLdTED0wVuB6wF/fFfcJDj6g6F+Al2LqOeMagDCJnTtIXda22OfJjGYho2kGy9qFmr/R00nDHvSNzrCX+PyNlaFaJmJYTq6J1AucR8QK+y6YQ4pULmfyZ087n5kzgku1btN35FktGRb+udgKaCpqyACzlfFTJ/271WJJU79MOszw7GO3NXgWjJoX8BRa3+l9L19uN/Pcl3nLsDPBFpgWVwvPSM+0jdvW6zA88crXs3XmshYE293QMcHZjKcjWbclawHnVR+xeiFI1JTWSyrSFWIZDkExQ8VHwWJPqsbhaOlh48bIMKOffKnZqVc71kqGzZl6+vRGk11u04aWRKdcWckgB0pshJZVmwTuX8maFg65OMXqQ+pfyc+Yikue/5l/BjwhyKtuK5KpeJotxlVeuDTDY+/65eNTLrZR58j+natUuj9xuWctqRnJvcuboeG7rBpSFp8qV+iZfsgS8pVFDaKhLFkFOWOzFLPoqwQ4c1eY4Ztwu3xNdR6DMoEFg701QiodbqMmzBPFn1ibTKErdl12sqGZoI5zKCNe3D9n4qYr5a/Ys0sGooSXPCWjemD5NzleS7DNPE2eQT4J5gKhkaV8K3MKco=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(261022075727099003)(55112099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(261022115727099003)(261028144727099003)(10067099003)(56012099006)(18002099003)(4143699003)(261026121527099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RVJwQmQyUUM3a3dSK0hLSXRYUEZQVmlHZnBCL3dRS0Fhd2wzWGdWNURoU0Rl?=
 =?utf-8?B?NkRLdlNmYTZDLzIyQ2t0dndlMEJGblpnTDJWSEFDV1B3N2xsNVNLYjRyS3lh?=
 =?utf-8?B?TUx0ZWo3LzhEMWgydnBybXBsaU50OHBSN1B5UXQ4VFBiUG43YnA3VXdndDIy?=
 =?utf-8?B?MHVPUUlRRTNvcDJLd2dmMjUrTUMranFmdEtaSklPZUk4dXFUa0RNRnp0cjZp?=
 =?utf-8?B?Z0VLczkxVU5FMm1Hbm5Ld3VtdG15bDZNSk1FVW5FL2dkUjFBd3hsUkpYS0w4?=
 =?utf-8?B?MVp4RElkVVRTN1pUQkh1NFZVZjhhZUdtRXFJcUY3OW1GZjhDZWg5bVEya2Mw?=
 =?utf-8?B?UTlLYStnZnhURUVkUzhlcGlHVjZLY2YzcENwb280K3U1V2tTdUx0MTFxNFlZ?=
 =?utf-8?B?OVRHNjVaWTBpOTIxU0ZGa3pnc0J2aW12Q1VHK3NKRDQ5SUp3dUcwRkJ4aDJI?=
 =?utf-8?B?aGJWRTQ5cXg5cXpNNlpRMG9Ta1d2QVZZaTlNMHdQUWZ6SzBwQS9nTWhrRjNW?=
 =?utf-8?B?VDd4aG5zVTVkbFBKcnJNZ1E3UC9hZWMxTStqOElBeG5xcm5reUxZa0RjRnlY?=
 =?utf-8?B?OUhzdGFaeDYxdjAweG41VGpySk5nVWhvU3Fhbzhhd1hrbGxYeHkzWFZLTDBB?=
 =?utf-8?B?RFBQcEw1endRcGZiSGlwOGFFb2VieW56ZXAxYUhFWnFTOVhIeUtUMFhseUY3?=
 =?utf-8?B?cDVlb2NnZFBBcHNlcG5qUlY1TG1yK1c4VWo1MmlBaTZFSHJnTkN6UFh2cXNZ?=
 =?utf-8?B?UVdWczVBOTQrRXExV1lJSDkwclY0aWRWaUs5YmFST0ZHMnUrWEtLb050ZDZz?=
 =?utf-8?B?WkhIVnRwOGJiVFgxTGFMWllWS1FZNkx4MHFLc3NQY2VWRTBKVzVPS0Ntd1Y1?=
 =?utf-8?B?VU8vQzVMa1kyUklSNExtbTNPTWd0ejZ4SGp3Nm90UjlpcStyR1EwSjRteno3?=
 =?utf-8?B?Z3FVLy9WVWRPZmxORFIvYVV6N21TSW9Oa1VCRzJOcE0zOHVoNnBFVWloSWpk?=
 =?utf-8?B?V2I4aVo3M0ppd0YybDV6OW8rdnFKbENYS3NDc0l3d1RGOGFRaWUwZ0crUis0?=
 =?utf-8?B?SzlpWU1BMGF0QW15RFREWjRYbXBqVXpGM0xKUEVjd1pqSFRJbWRoR3VLK2RB?=
 =?utf-8?B?d3FKQ3dESDRxTXJ2Zlp3bXB0K2hNcnM4dXZneC8wa0RPSjZaS05pMHpoVUlm?=
 =?utf-8?B?S3JXQ0xWaVdOL0h0d0hpTVZxd0FGVkhQV3hPQlNqaFlHTE5xRTNEZTRXa2x0?=
 =?utf-8?B?SGVsdG1tTG96RnRjR0lzUUZXbklaSFAvT3c1aWZHSUE0SUN4U3hseEdWRFNw?=
 =?utf-8?B?NmRTOTRSVUkxY0ZLN2VUMWo4UlYxQnhPVldXU3lyVFR2RllFSTVudFo0aWE2?=
 =?utf-8?B?NllCSjU2UGJXZkZWVStNUXRtODFxVzV3NlZ5SU8zZFZyTGpBN1A3MS9XZ2Fs?=
 =?utf-8?B?YmEyMDIwbUlpNmhrMmVnQWVDL3Y4eGhoZHpNT0ZManR5QXpma3ZoL2RHWWtJ?=
 =?utf-8?B?VDE3YWxNSEYrc29LM09sVm04bEQ1WnpWNTZRRG9GbjF1bFkwUnFsQXM5NDFL?=
 =?utf-8?B?S2ZkNDV6R1IvYmxTQmxhZ0xPSjFTREJ1aC9VSWxxT05mZ011bk5TL0pRM3RV?=
 =?utf-8?B?eEg2c1Q2QUl4cFVQQmRXcm56L09HOHl3emNwSGVpQk1lZVgwK0U4N1ErUzNr?=
 =?utf-8?B?ZXptOHBWNCs4UnVlUWtnY1B6VmltM0FDUmxhckYyeGprREljenhwUmMvVGpn?=
 =?utf-8?B?NkF0a1VJQnpDTTdaUXQxeGNqNUkycnczbDNyM3dtT3BJNGNFWlB1VHVxWElx?=
 =?utf-8?B?cmFyRzE0VkhvYzZuT05jU2Fpam12dExCbDVjekRKOS95dCtKazkwSGJsbmMr?=
 =?utf-8?B?eVZoM2Z5VjlPeFdRUmpyaUpGaXZDa3dsOUkrRko5UTFRd2pKaTNUSFVkSzZq?=
 =?utf-8?B?Nm5BNUhLWHhkc1V1eEUvcWhVS2hjSkk3aVRLMERUS1ltZzJ0S3NCcmxBU0cr?=
 =?utf-8?B?TE9WNlVhdFAyL2owaCtEaGUvZ2NtR1Jkb0JiRi9IVW5JVWllWURXRmNzUVpn?=
 =?utf-8?B?Q0FZK3FhV3JUZHRYYnR1c05od0xPcVM4cStKWGNDRHpGWjdBUHVJRjlaeEpJ?=
 =?utf-8?B?RHlsMVA4WlFSZHdabm8vWjVERFlzcGhCdCtST05Pc2dIakxQVk84UFpxY2E5?=
 =?utf-8?B?ckUweGY5NDN0d3FrbjVXR2N2eVpGdEVqcnQxK2lRbjFlVURLSUJaNS9BVUw1?=
 =?utf-8?B?eWZWWnZRazVHRXhSL3J1VHNlcXNXOS9zdU0yeHBNZkVISlAxd0tQUEFlWnRs?=
 =?utf-8?B?Sy8xWjVoemlhbDUwS29BdHNBK3J2TTVvRVYrZWozQS9GdEZtdkcydz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc3409d0-4348-4dba-f0ad-08df581ca6da
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 06:53:39.2514
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dThGholcuXgQLkPITVBWvt+YUFV/HIIbmdcs3+DCMkDr1JRObG3cVofDpMqg8Y85TUjjJAvd0byO32aV1mTL4A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5222

On 11.12.26 13:39, Tobias Schaffner wrote:
> The ccache was below build/tmp and lost after every job. Move it to
> build/ccache and keep it per kernel source and build job, as each has
> its own objects. sbuild compiles as other users in random build
> directories, so let ccache create writable files, restore their modes,
> and ignore the build directory in the hash.
> 
> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
> ---
>  ci/lib/gitlab-ci-base.yml | 4 ++++
>  kas/opt/ci.yaml           | 2 ++
>  scripts/s3-cache.sh       | 2 +-
>  3 files changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
> index 3736110..af885ba 100644
> --- a/ci/lib/gitlab-ci-base.yml
> +++ b/ci/lib/gitlab-ci-base.yml
> @@ -56,10 +56,14 @@ default:
>  .s3-cache-restore:
>    script:
>      - scripts/s3-cache.sh restore "downloads-${CACHE_ARCH}-${CACHE_KERNEL}" build/downloads
> +    - scripts/s3-cache.sh restore "ccache-${CACHE_KERNEL}-${CI_JOB_NAME_SLUG}" build/ccache
> +    # sbuild compiles as other users in random directories below /build

It's not random, it's a namespace. The AI missed the

    unshare --map-auto --map-root-user --keep-caps ...

"trick" that we are also using for cleaning in Isar and kas.

> +    - mkdir -p build/ccache && printf 'umask = 000\nhash_dir = false\nbase_dir = /build\nmax_size = 2G\n' > build/ccache/ccache.conf
>  

Why 2G? Let's keep the 5G default for now and watch the cache size as
well as our bills. Can still be adjusted, though ideally via the env var
then.

>  .s3-cache-save:
>    script:
>      - scripts/s3-cache.sh save "downloads-${CACHE_ARCH}-${CACHE_KERNEL}" build/downloads
> +    - scripts/s3-cache.sh save "ccache-${CACHE_KERNEL}-${CI_JOB_NAME_SLUG}" build/ccache
>  
>  .common-config:
>    script:
> diff --git a/kas/opt/ci.yaml b/kas/opt/ci.yaml
> index e5e1909..d945c18 100644
> --- a/kas/opt/ci.yaml
> +++ b/kas/opt/ci.yaml
> @@ -27,6 +27,8 @@ local_conf_header:
>      # CI rootfs are packed and thrown away: skip fsync in dpkg and the man-db trigger
>      ROOTFS_APT_ARGS:append = " -o Dpkg::Options::=--force-unsafe-io"
>      IMAGE_PREINSTALL:remove = "man"
> +    # outside of tmp, so that the CI can keep it between builds
> +    CCACHE_DIR = "${TOPDIR}/ccache"

Err... no. CI only does one build at a time, and we do not purge the
build folder before starting this. Dropped.

>  
>  env:
>    AWS_ACCESS_KEY_ID: ${AWS_ACCESS_KEY_ID}
> diff --git a/scripts/s3-cache.sh b/scripts/s3-cache.sh
> index 8d29649..f030958 100755
> --- a/scripts/s3-cache.sh
> +++ b/scripts/s3-cache.sh
> @@ -55,7 +55,7 @@ restore)
>      mkdir -p "${dir}" "${state_dir}"
>      echo "s3-cache: restoring ${object}"
>      if aws s3 cp "${object}" - --only-show-errors |
> -            zstd -d -T0 | tar -x -C "$(dirname "${dir}")"; then
> +            zstd -d -T0 | tar -x -p -C "$(dirname "${dir}")"; then
>          fingerprint > "${state_dir}/${name}.fingerprint" 2>/dev/null
>      else
>          warn "restore failed - continuing with a possibly partial ${dir}"

I've rewritten this patch to make it simpler.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
