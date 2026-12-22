Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797978771;
	b=yuVX4HLZNN2hhFjh9j+H1xa5t/iUCVwlsdQA/O/7ThrSpG8k8Mubw70WU8Olx1E1GX48
	 qeUPJPHhhioAtMnszLFnjJvj2VZ2oT0D1ij7velWHEzdWJ9No1KXTCdYNb1hEqvzbpKIO
	 fCb76BWtsr6HQNd7JXkiI6UdoYi+XJys3ToXz43WwjCYH83vcvN50xG5faCQP6Bvr5LIC
	 FlialhRbWlpPT8+vPnpgXvGloVne9uN6fx3WSNnIFANybYlvdGvqK/XohSicUUqYqv11n
	 wNPsAkI9MsH4yaQ2+OZTAIJ/cODh92NChqM9kgPr9SmdRttSolfdgIcbu/ppnkBycuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978771;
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
	bh=Upa0e0WjzCrz+FiEtj5GG45/zV3oNI0ahqxOS4XbgrM=;
	b=oHPVGs13PTvq0nAXwbAe8irycqfWsgvq8mbGc7lwC3BRKXdo2X6utDyaUX0F0BSRD9JR
	 er1+U7SPQUiE9kyKc5t/dsPI+8cRg44bZbLy0+szrmAPVsy6zdhuxhu3GmbGliqwMKXps
	 XW22lPRaXOMjNmTZvcqk3lNk5lYdRhlNSzCL0hr0faeObTOmd8jE1Ff8z9dvipGJm4DmK
	 DEfNOtnWSdsqfizL7CdDX0pp769UJEN9WrIXd+SCAmWwkRJCyfCTpBaSrkn3pQadleImq
	 asd7jDvgqPRNH+oDeUiHrVApy6L9DoatuvdyZpIUM02CMVRfgHnW/5zgmr+wlwzSqhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=eJeebu1z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010012.outbound.protection.outlook.com [52.101.84.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00A7606A31A
	for <xenomai@lists.linux.dev>; Tue, 22 Dec 2026 22:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=eJeebu1z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=orj8VoAIIoI94kSmSbL4bSMZoHUmyU8ZS5QfGOhoyIIY9FrkVXHh0d/C7Jgvy660wTIvavpKOHoXS4a314OcVvwlhLP6NHE169bOhWH1YP8T0LbtlB1PM46H+Vzz3k2dzENIY4tI+kx4jLLpvfB3xVn+wbrO83+jC1hIJX6fA7WMg/YduHUrwXtfuen0VQTE71nwdyeEGV6zEzw2C9/c1rM6zutqnaID1xIlXDoZs7F5bkXLqBzOEcbnCGOM3lowmL981pQiI8KQqOYLAJgf9ztkJeOu1OLC5jrIQnRHk1599MFhP3/nRm5lLvxxigro7yLxKTk+Zy587be+9sFyCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Upa0e0WjzCrz+FiEtj5GG45/zV3oNI0ahqxOS4XbgrM=;
 b=dw74hg5C3fCaAqHOk7k3NikxhWIFpvMwAud1o5iKzWrRjXhxHB6uPo0zlta8c0i2N5lUgH0jZKu7J+oai6lqibgrIXAgl5xvPhH9KSHViZ2iMWYhXb+jM3dR7XK82yJZSOIfdTq51xufya4JBvpZJStx1D0S0dUI3Y9ktYB3fxAp6UCQ7oWuqxcG+bbziDXoiQejK6vRf5m2xjdndewpXt/VHKduGJjWrjnkp29CneyBfbj+g9VldHGipzFiB68lQPIjbBiQE3Uz84wtC9pdGW0SN6/j6Y+MXJ0XoEaRD5cmWOFKDz7ZEfl5KcaSXUNyJzz4q7k8yaADMOe9O/34IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Upa0e0WjzCrz+FiEtj5GG45/zV3oNI0ahqxOS4XbgrM=;
 b=eJeebu1zdGWe9AcDsg6fmDPrialw2dpv2H1iVs9yO8VkAdM9fZTjit0bNT1U96gSzLg4gU6edWDqeoiH/ZUvnejdNjsJPsnbApSgZMk2uO1UmhLEgxiIApxAbQiJtp2IGprVEsssvinizGzrRUhClcdI+AGWwiZT3vIsr/W8Z7OOj/S42mfZ9SzIezADBSm8x4D4qjDmELbtochYlz75Y+gTPw7AtZI67qWitPQVXWn1xN8KFVPQFQrx5Kks2bAhRCvUV088lbt5BP9gjL1K2b2AAS2xEqiHLYJeYxJGS3Ovi9cXyJRBLALzbY+C9bta5+9MIGPoKo8uPOjSRBTRoQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAXPR10MB5181.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 22 Dec 2026 22:32:48 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 22:32:48 +0000
Message-ID: <e69e0804-abad-4cbe-ab51-2a9ff7469457@siemens.com>
Date: Tue, 22 Dec 2026 23:32:47 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rtnet: Fix device reference leak in SIOCETHTOOL handling
To: Guangfeng Wang <guang_feng_wang@163.com>, rpm@xenomai.org
Cc: xenomai@lists.linux.dev
References: <20261222045636.11390-1-guang_feng_wang@163.com>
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
In-Reply-To: <20261222045636.11390-1-guang_feng_wang@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BE1P281CA0417.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:83::18) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAXPR10MB5181:EE_
X-MS-PublicTrafficType: Email
client-request-id: 62241fc4-6ab8-431f-a47b-29da95990798
request-id: 5e0020ab-cd6b-481b-b319-08df607b817c
X-MS-Office365-Filtering-Correlation-Id: 5e0020ab-cd6b-481b-b319-08df607b817c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|11063799006|56012099006|6133799003|55112099003|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003|261022113327099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zF/eipORm59Z/lHgesGt2m/F7rUgsh0nMMEUmrAuyX/QlhMyr8PYeByFoGslL2mhHnoM/BL1hIfClz7nMvYKvg+LcUn18XEcjNzt7Qy0q889ycC/JKYp9ZL7wc7B8DCSH3jfkldf8/P0XBgH34SQNkIRGGVvCUFWTGKesWTX3PH/OH0An/XNPiwByp4fPyTNPB5L/REIZH4b7IQ7b+L+ocq84huge1PF0AemufBLpIEbMLdk3GckDG89/vVbVg9BiRUMyRDdZZ+FyfKCRzWoOhfPc24qlacASrwgtwAjwLdX2muATnl4v/yxOPgo5qbBjqJ/1dMpQFsOy1cFtora8Dmbc/dwRg+XMQHtrt1z9SPx0wqUmJfVCWdxY2ThXB3Ef3d4BcJoS+vg2xyjuE/+5MpbdqpE+isV5qJZLUsxD0rrgDp9W0EqL7o+TbWJLaFXHbTpAZYPQ3r0sDV8zkuBcrtvD9EIxLWH8iFiXaibtym5RCNWo+m8YMYUtySDN0GXqqo6+QHpKg2YuwffjSyAACEgs1Rl22iFQeHRIVBIe03YhTRQbAZgyOFzl+AQ6ME9ghh+JYRWxQtEcix5qXcqHdHI1tAVyf/icV0mm9yy1cZCwCGnVWCStB0QyKHJUqu5+U8/9TP0ZykqJusHVIOz98cspry6FRGj+oQR0/LM9w4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(11063799006)(56012099006)(6133799003)(55112099003)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(261022113327099003)(261009223027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bHZJcytFNzFiZ0xYWmdkVTZad3NMMDBuM21vaDNobzJmSTE2eUdrZWFIdEto?=
 =?utf-8?B?OEw4RlFWN2xwcDMwVTB4NXBwb3c5VGtoUVdZdDZ5aWVpaVNjaVZOemM0Q2xY?=
 =?utf-8?B?R3liaGxKR1A3enhieE5xVXZrQjhZbzErVTVYQXl0SHVJMEpheVdKNmNGMCtX?=
 =?utf-8?B?ZHI5eEUybktQWmdvcXR6WjgyTHN3RW1tLzRoY00vQmhwbUo3QnJDQUV6K0h0?=
 =?utf-8?B?bjRVYXNUa2VNeVdzSUFJRXN0TEU4dHhBajhMTFcyWHE5M3I4REhiaExvMnh5?=
 =?utf-8?B?SUlPVExxYktNcTRncmU0M3loeE1OSXViM1NzT01RZWt3MVl0eWY3NXlLVnFm?=
 =?utf-8?B?c0g0VVRnNnZuYTIwb05NRUN6eHNhM1pxVzkzMnU3MWVhODlidllwZ3F0L2Fu?=
 =?utf-8?B?MjNMRFk1OXNLaHlWUjEyaW9SUDFGSE00TTRKTGtsbC9vQUMzNTRncVY4cVUw?=
 =?utf-8?B?dTBaZjRtTFpwQ1VDL2JXTWZCSUdDTlBzWUk3Y2xyaENNdkEyNWJHZUtQY2Zh?=
 =?utf-8?B?VHFveksydGptcmU0RHdtVHIzR2VrN0g4ZlRNWXRBNTNESEppdi9aTGM4U3NR?=
 =?utf-8?B?Q3dUZ2ZUS0hDNHNUL3RYeUszRXdaRDN6bWt5ZWl0enRDcS85bFJORGY0ZnFJ?=
 =?utf-8?B?SkRJbk05dTVxRW8waXJOSEpDTU5GM2ZmbzdsVmJtdXpNaU1IeXVtd2N3bHpI?=
 =?utf-8?B?ejlNSlNRWitrc0NzdVlLYS9jekVzM3QzV3kwOENKLzhRa2ZMcW1PbEJZL2Nk?=
 =?utf-8?B?VzcxVFNjWHNZMUpTa3BaKysvMlBiUFYwSnQ3UzZnRGRYd0FCdUQyUXlPbVJj?=
 =?utf-8?B?WU00bWs3U2NjTjQ4VlFoa2FEM3hWY2p0dGN6OTJwMU1RS21Ndk1DM0RybGlQ?=
 =?utf-8?B?TEpwYm1DUzFodjVJaDErZ3BTekwyZ01DT0Yyc2NTYnRVU1FWUVVidUxCUm4w?=
 =?utf-8?B?bGM3R21lanNybUlPTTdTWmZXQXY3Q3pwb1Jpem84T3N2WUdXTU5jZEo2bWpL?=
 =?utf-8?B?akFmM1l6L25scTc1cmliLzBzWXdoWVJEc2JoSnV0OHhEclR3RUhXT1pNV2p3?=
 =?utf-8?B?T0MxREIzMTZhdkdlUGdGcDdCMEQzMGdnNkM2TmtMUGdxY0lPTkUzNzFKSFc5?=
 =?utf-8?B?MkVnWEJORTlNWUFUNjJMTFdBUEphTmYvcUxMMi9scUlSRnk3SXlFUmI2Y05U?=
 =?utf-8?B?L2h5UWd4ZzkyWXJoMlpvQncvZkpUNzB6eTNIUHE3WmpmR1VvUnRtKzVLMEEy?=
 =?utf-8?B?YkhCSjIvbXozbVM4WWc5S00wQjhxTlFuRTlIN2NzS1hwbTVDNGl5Z2NzbWg5?=
 =?utf-8?B?K0QrS1VYKzdZWXBXdWhXU3FBRE1VZDNJMU5ZRkJoWndHMFlTcnE2TmE1SnNG?=
 =?utf-8?B?b0w1ZTFhYlFxdEZ6QnJUWDROR2ZOSWtqOWtwckxFYUIzZGRzRDVUUTFLTVJ2?=
 =?utf-8?B?WmQ3QUhqOWtNVisxeTRYaldsZmNwbjRpb2dIUWY0ZGVRQlp1eVp4NmxEckx3?=
 =?utf-8?B?YklxMXRRc3FES1E0TlY3ZW5uMzFaZDVNRkdwMy9XdHhaRllFWkpRZGtMQlNm?=
 =?utf-8?B?TEFaRnNLOGowMEU4Mms4TWM5U2lnWnV3N3l6R2MvTzJHdUI4ZTRPQ2owa05N?=
 =?utf-8?B?a01ybEtFdHFjUjRKUDByYUVFdGs0VElrU2JSL2FBY1haUzFhcFNrRXFNcWxr?=
 =?utf-8?B?OXdxYktIMVVTNTMzRFRSWko3ejNQNkJGSWFaRTJNWkVqamdvTjJuMDJ4UmxN?=
 =?utf-8?B?bFArRGxNYXVGYW9FRWJwaDdCWjEwM3BVQm04UHdNL1p4bXhxWjNpTU42RUUz?=
 =?utf-8?B?TUJEQXJKRmFyWG5xZERPblVSV2E3Y1FDQjdCc3Rjb3RON2thazNldEZTdmRL?=
 =?utf-8?B?ZFVJZzJ2bXdmdGkvUWRsdHlMSXl5MWwwejZPN043Z1k4Z0J4cHpXQzV3STZI?=
 =?utf-8?B?cFZnMUwrc0FYL292ZjNKN253SXJOVlNDNVFvenBFY2Vid3JiaHM0MTBDUmo2?=
 =?utf-8?B?TXFZK1NxeVpLaDM4Qjc1dXFnSS95OC91WXZOS252QzBlOHBKNUp6ZU5GUnc2?=
 =?utf-8?B?YkdNOStiZVZPSU5jTHJaOTBseW1UdmhTdGNGVlZaM3JYSXhva1dCZkJZb3pz?=
 =?utf-8?B?aGlnTHMweC9tZDdORW1nck5wK0ZrZkdpTjVMampsQlpPZFdTVEthUG9qN3dK?=
 =?utf-8?B?STcwM0xOWDZoWEtYcGJhRitHbHNmZ1FtNWJwL1hNaDJjMDZWaHZwMmtvN1Yx?=
 =?utf-8?B?Wm9zZThhUWg3aFM0MEcwT3pmOUU0aG0yVTZCV2FwKytRL1puR0xzS0dXUzNr?=
 =?utf-8?B?ejlDbC8zRmoyRFhaTEVHZFVObkRmQ25GNWptbjFLQ04wZ2ZsVzRSdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e0020ab-cd6b-481b-b319-08df607b817c
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 22:32:48.0109
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LOiGcUTqd09nl+T8s8bHUU0z0iwfGVTMgNNsbhIuboOhhvKTJQwgtY8RO8KO0F1AEzUj6P5dnuPCAVe3lQYYgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB5181

On 22.12.26 05:56, Guangfeng Wang wrote:
> In rt_socket_if_ioctl(), rtdev_get_by_name() looks up
> the target device and acquires a reference to it via
> rtdev_reference().
> 
> When handling SIOCETHTOOL from primary mode, returning
> -ENOSYS directly bypasses rtdev_dereference(), leaking
> the acquired device reference.
> 
> The issue was reproduced using a standalone userspace
> test program issuing a single SIOCETHTOOL request from
> primary mode.
> 
> For testing, rtnet_devices_show() in rtnet_module.c was
> instrumented to display the device reference count using
> atomic_read(&rtdev->refcount) in /proc/rtnet/devices.
> 
> The initial reference count of 256 consists of one
> reference acquired by rtdev_open() and 255 references
> held by the RX buffers of the rt_igb driver, with
> IGB_DEFAULT_RXD set to 256 and one descriptor left unused.
> 
> Before issuing the ioctl from userspace:
> Index	Name		Refcount	Flags
> 1	rteth0		256		UP BROADCAST
> 
> After issuing the ioctl from userspace:
> Without the fix:
> 1	rteth0		257		UP BROADCAST
> With the fix:
> 1	rteth0		256		UP BROADCAST
> 
> In both cases, -ENOSYS triggered a fallback to secondary
> mode, where igb_ioctl() returned -EOPNOTSUPP.
> 
> Fixes: 78eaafcd8a75 ("net/socket: enforce secondary mode for SIOCETHTOOL")
> Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
> ---
>  kernel/drivers/net/stack/socket.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/drivers/net/stack/socket.c b/kernel/drivers/net/stack/socket.c
> index 7deedc964..407e957e4 100644
> --- a/kernel/drivers/net/stack/socket.c
> +++ b/kernel/drivers/net/stack/socket.c
> @@ -325,8 +325,10 @@ int rt_socket_if_ioctl(struct rtdm_fd *fd, int request, void __user *arg)
>  
>  	case SIOCETHTOOL:
>  		if (rtdev->do_ioctl != NULL) {
> -			if (rtdm_in_rt_context())
> -				return -ENOSYS;
> +			if (rtdm_in_rt_context()) {
> +				ret = -ENOSYS;
> +				break;
> +			}
>  			ret = rtdev->do_ioctl(rtdev, ifr, request);
>  		} else
>  			ret = -EOPNOTSUPP;

Thanks, applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
