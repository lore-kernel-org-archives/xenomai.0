Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589206;
	b=dXEmC4UMcIJkHCMQisY0ovi0JiBiRMviD0FRHCad13WsElue+AEiIzhy1g3lO2wsypiq
	 gHl0kaffeyxSjtcl00HiReT4Q2xErtgnOJMQIRN7E+G5BpUGO+bmBeWO7EZ5UOi3CwyrS
	 4ZP1NWnKdFHWjoZTt9Fo8PbNgo8mb8YrAfFMJ5CVN+S7IEvIXgDHo05iVOpr/aUbft0lu
	 +i2RMm6phlf5PaOUmVrzvA53MVTlOV01GIo8Tsu8+4sPPNmMvtRM+ar0aMpJbrEfleR9Q
	 bpvbOz4B6c9AzkthFd2e8oCaPI/wyxZbqBgskULwDe0PADUgvQ87r3q4VBbU3gkKPRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589206;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:From:Content-Language:Cc:Autocrypt:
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
	bh=MPbHXZxQMbJLDQ6rJCYeNasG/eCrr6E30F/i4I/sp9o=;
	b=t9SHN6A3QVtmfHpqGjk9euAJ81DCNt5IoskwVr8jG/DujHeukOJ1nuulNMeIEMIsPpnU
	 suPtLZ5WaOzQPie/SHCZ98tXHssRq25hLc70sqv18I4h5CmPmpxbkiizYhj3YSY2gM5Mh
	 YtUy/GFxK+3B1v73a3n14QNFjTacXaGURkCBw5zed7AeosAK1VK5e07nPTQSF3p4Ga/Du
	 hhT9PWIhWHIY+ZvHGtfn9X/yfN8+cSHU1D90Bqp1E+gxK2FVX6oQXjhKfEOMA/yC/xzwf
	 Bj5DJQWy7xZob0AhdLJ18Qe4LvDLRwsEMKYio/38Wo/LkLLm8/HsERxiabSlh5eGuQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=YouSCjDp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.18
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013018.outbound.protection.outlook.com [40.107.162.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8AC606A32D
	for <xenomai@lists.linux.dev>; Fri, 18 Dec 2026 10:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B8AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=YouSCjDp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NVpmFbWzqVt8I5iK5/Bfbi+jgZlRqkI0VDvcu+LrERwmKEu79pCwEjU21O0/j+0fp/55T5zAkKSXrrMOZucZHqNnBSJCkb4/cqlMB6XlycOJfUK9B+2UaH92eJlMVggcL6mMIZL4V5XV27UFXO/nyhTWv74O//VeId2i5ikwHJGwoTBx6uMIjifBKeaIi+IiSMSg2ztyD6co0Xopz5T0DcEtv94/fuhyo/G997Ay0raR0Dc8Nu5g8IvXXcHMOIYGWefh15uGHFhu7KuAiK4ffa25udmnLCUvE3gmaEfnqSKLLdS7udXkRYntbqoVStzQoZ1Qe33tgfTFqVPpHCpL/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MPbHXZxQMbJLDQ6rJCYeNasG/eCrr6E30F/i4I/sp9o=;
 b=fH82HHiGs8oLROgQWY2LtuJ9ZJWapuLFOVyZcEPdvR0lY04pm1UpYVnyLDQgK6kXC2dZp4xMJ5Wv+ZW2qLcla3ONiqiaITOggmUOdvM17miQf6nZ6vdp3HbS8EZPbf59wmIj+dfibnk64Xaoa7hxhLX/6nEZZollN4TWy1s4Kuaj4vZeDHXBrbZZvrlxbiPuNs4Y0TrvGlt73AFNchnIuEr9VbEEPpIjfk0BichR1B4O5iDtxs05cOSnphLz+MLYyfRIk5RtMUFdQo4e6qgFcHGfS8Jz+jdorA5uVKrsqtNSCbDzOu4oGD3NxGsibuG9SMuM8Nig/+o2A4Zt9gKHcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MPbHXZxQMbJLDQ6rJCYeNasG/eCrr6E30F/i4I/sp9o=;
 b=YouSCjDp08Fc1ULSBHsnJaHwSoGggJLoX7ELlZZSGzVtW103BDuIyyOtiP1UwP5zfs0eTdhZ9HRcxkGAtrd0bvPL/1UEWbuY2dHvbSX5mJM1fHDFFaiY5Yugms36oRI/Z3BPNujWdeDnCHwF4yF/3o4CVuzHPQmk6nzC+xoHEcCx648kffOrqTliIzTx+fBDyk0uXqSuP40ARdO267oV3HTcyBD9aKic9/EP59aQsbHvn1f6K51sPz2fp0rFZXH06LgIQdnxjc9uLlf6VdiLssLppeGVPowm+u8T0fM6gZJl/tqgH/31fGfxlRsghOyhQ6UNGHUkDotWMEc2AJntqA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GV1PR10MB8591.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 18 Dec 2026 10:19:59 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 10:19:59 +0000
Message-ID: <7bb5cedf-4ea4-4233-9b55-311e345bbd0b@siemens.com>
Date: Fri, 18 Dec 2026 11:19:58 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] entry: irq_pipeline: synchronize in-band irqs on user
 exit
To: Philippe Gerum <rpm@xenomai.org>, Xenomai <xenomai@lists.linux.dev>
References: <87a4m3yg7a.fsf@xenomai.org>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Cc: Florian Bezdeka <florian.bezdeka@siemens.com>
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
In-Reply-To: <87a4m3yg7a.fsf@xenomai.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0323.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:eb::6) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GV1PR10MB8591:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7a2f5c66-bec3-45c1-9b64-1c42f3f2b7d6
request-id: 71ed03a8-025b-468e-782e-08df5cf07876
X-MS-Office365-Filtering-Correlation-Id: 71ed03a8-025b-468e-782e-08df5cf07876
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|55112099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|261022105027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	IakA/Kl4BE9sSBrt+PkpORTFxsfby5R0ndesAf2a4beLgUYX7Un7+F7xfMWwt5vkNFsoXGDVbjmBfMolkYNA02C52aJXpXhAQIHLdyMcYaf7kjkVmmQtzx476pq97paxBZOCq9kJpF0wBebmD0PPMmzfqPLJvJrkwElLmM9oIwbUY1sbH/kNEWtnXt4oqtuUyzEUwlot1HyCsSfZWfXGd2dloFGPjQRiCoOMAX+hDWOt3KkvzfZC4Ecb+BucufO8iieTtZlQjd4X6HJ7k6cIyOTLpm/nFR4kTWbBCsaezqImQ8/94DWYBKpuMLJnYR9G/FRwd/+9JPkWZjtP+/+fSrzVZcDd7AvU2iJxLn35Zl0eoXoKSOprO56zD7du9dhh1auvFf9i8IxFoX6+QQLytxnFfyWmvdKHjqejoqodvN0AQqd7zCTey+wg8C/RRTdMPT9i8SobR/PgkTQy9JBiUoHIuNTWS9wOfwWBIf5ZKh2j5CV9HBF7K/COSwwaQU/fcevKAXsBOvRdZqYtwYevXxicYvv/DHHbwAb1VcoMLX/Pxh/Vcwts954XoHAYXyFE7TY5IG4FgK0OYtpBKgNwqLlvQw9SkTXWIv/VFLh4ISVv+Kya3tlOoZWBDHJ+nVTm
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(55112099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(261022105027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VUJFT1k0WHpYalRrNWE5MUJLRGJrdmdHK0IwVU9Zd2psdzBaYWJNSmhHbzJC?=
 =?utf-8?B?aVBrS29YWDNBNmJCN0kxVURFeEpDalRXL2VMQTluNzcySnRkWGV1RUFaRzQw?=
 =?utf-8?B?UTlRY3JmRitTTUtHbXJmZHZjU0JQUmFyd3JuekhseXdPVTk0cWZLeUlNZGVN?=
 =?utf-8?B?TkRvZGhjVkVYcVA3bzdVdDVPWkNzVHdyQ1p4YmdUV1hlQ3FUZHBRdDIwRHV6?=
 =?utf-8?B?cHJsVUI1Vmp2Zy9sbFlDdEtpeFB4ZHdXNUVBQ2F3c3FIMFJ2eHBMdVJvMVNT?=
 =?utf-8?B?cWRJRitrbURTYXNHRTJNT2hQUjJSSnBkd20xYmpZV2toNUZ2RzM1THpGNnlG?=
 =?utf-8?B?dEFjVHU0c3lwRzR5cm1oUE56NFRmRjV4YUhRQjJua2Jqc0lHRXhuMUpVZEFJ?=
 =?utf-8?B?b25YemJPNkFISnh2TUNPWHdtTUJ1ZkVKVEQ5UCs1SFJJM1lpSEFFTXdXanhD?=
 =?utf-8?B?NjJuVitCdjZ5Y1BkZm5vMmFrRHBJcGVzS1dZNFQ0VHNRMURuUnFPY2VHaDZF?=
 =?utf-8?B?eklrZU9BQW9PTXBYREdEYmdjTlRyVHVPMGsvOU5lMDBURXRjUE0yOHlkOU5s?=
 =?utf-8?B?TzFoNFFwWHRoaXJaTDloZllRUWdFR3BRZkZRVnZPM3pEWW1ic1R1UVg2WE8r?=
 =?utf-8?B?RE11dkJCeG1ockRzcHFwdzgyU1NZUWZaQnhiZDI0Qy82ZzBoc1hIQWQ1eFlp?=
 =?utf-8?B?Y3Q2NldFTGFQd2JDc2o2U0pJWXZhRjI3eFpjUFpFWTFtTXlkUGRJME0xRk1l?=
 =?utf-8?B?cTVuOHZQeUFxdkc2QlhPYzBoam1tK3VQMzE5OWE5Tk5WS0hnQ1BWZHpyWUd1?=
 =?utf-8?B?Y3dLNEp4QWJnNlRIYWlycitPSzB3Q3JqcWJSUTR5a1d0cEliQ2g2V0l4N0tC?=
 =?utf-8?B?Q25UQzNURnFpRnJFRFRVVDNOVDQxZUsrZ25zdmRLVm8zS01paGNiWGlzeEhX?=
 =?utf-8?B?aTduYWd3SFdHdzVoWlNZNlU1ZlhpckkvMXRkM0FzLzdaWWIwWWl6UVJQZlYx?=
 =?utf-8?B?TVVHYXpidFArK3JIUkwzQlU1MkdtL3V1VmZBMmhmNXJJT2IzUVpnMklDY2JD?=
 =?utf-8?B?VmY4VzFsUVd0SjJvZVVOeVlodXl0dU9ScVVBSDJiWmIvdzdETzhzWC9NU0k3?=
 =?utf-8?B?b0ZaYkpBWEFGWHJnbTFnQ2JucndKb3I0cHllcno1Qk1SOTBidVcxeWNtaDRH?=
 =?utf-8?B?eUd1eWROSzg1dHRoUkhIZ2JJOVdqWFE5bVNmKzJ1ZzAwRzJUN3N1VHlYalUz?=
 =?utf-8?B?cXVQRi9uL056Q2FKTkNtaWRqQ1cveER1bFBVdmVET0doNWRqbjAzcUxJUjly?=
 =?utf-8?B?aFByN3JIbmpGN1puZUM4NURPSzN5MU91VENpRlQydGgwWDVsUVpiRkhVTTNy?=
 =?utf-8?B?M09yMERIRjZZa2dxL1VWOFZnVUdjcHVyWmQ3TGVROGhOeUxqQ1l5TTVKZm5l?=
 =?utf-8?B?UTE3ZGZuamc0bFZUSm9lTEp4NHhGanNzR0svdGlSdHUzM0tFcjAvU2hFaERB?=
 =?utf-8?B?OVlwQmQ4TEYrTUsrcUpKRkxkazNnRnpiUGEzcXVFbHF2WjBMRkVzalNnR3JT?=
 =?utf-8?B?YVR2ZXdoSGtFUDlTaTlLbmtKbUFOZXVUeTUrNWhBSU8wUVQvUDI4aVlXSy9T?=
 =?utf-8?B?Vk5rY3VZczlFVmtZOHB4blFESEFTSGJIT2lQTUFhMjF4RXdsWkpJQ0Zib2hV?=
 =?utf-8?B?SHZqSzlhcWVqR2RhWFBkVlp3dXF1ZjhLc2RWM2NGT05qd3pyS2w1eEZhU2dP?=
 =?utf-8?B?VHJpZmsrM3dHU1hwMituVGtmUGYrbW9lWlc3R2wrMUxQSXF0Mk9udGZFcFEy?=
 =?utf-8?B?c1B4NGR1MnNXZjNlcjFCOGoxVzZrVFNVNmtLY3NHdy9RZ1pZWmVDNldFMXB3?=
 =?utf-8?B?YjlRclpZSFRrVUtacnZLNmlzTGEwZjZZbEQrV01HWTFkM1Rpa2VyVXhKamh2?=
 =?utf-8?B?SlJFbUpscHdsTVJWNERtNjhncG11a2hUMUs2Z29YREFMTU9aQlZIK2F4UWZ3?=
 =?utf-8?B?MEJLQWxVZHNFUlRVL2g1WklEaVVHVXprTGY4WHNOb0lLakk2ME5nUS96M2Jh?=
 =?utf-8?B?NnNVRGJCZUwvMWt3ZHo5cGVkZFRrWGluT2JZNzdwSnFHUzQwd09vMEVGUkdO?=
 =?utf-8?B?Nmx1dHJzK1Mzclg2bzgzckgycWpKb2lJQTdoNTZELzNvTjJSUzRyQm5HU3V2?=
 =?utf-8?B?UXZ5WTl1cXR1L0pIc01FUmRIOXVBNTUwV293RE40KytJc0dPUUd0K2FvcXJI?=
 =?utf-8?B?N0loK2N3SkF5V3ZYZnV1VGxwampIVUdkaVNsL2hiR1pWQkJmZjgwWjRpS1lW?=
 =?utf-8?B?T0pXc1V0RkhWaGNxVDJLdWxCVzJTVy9BWExwSTFwOWpWUTllc1ZIQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71ed03a8-025b-468e-782e-08df5cf07876
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:19:59.4287
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5Kn1srKVbEV7cCoX9F9ziwSYR5uzHjC7ZB+ZvCPTrOxPJ4TslLn9uaR8pr+H7VcRPJ/j8vY47vMJc3KcXMZQrQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8591

On 17.12.26 16:01, Philippe Gerum wrote:
> In-band interrupts may be logged while the in-band stage is stalled
> with hard irqs on before returning to user mode. For instance, the
> core may turn hard irqs on from its RETUSER handler, with the in-band
> stage stalled.
> 
> Synchronize the log on the exit path to user mode, the way we already
> do on return to kernel mode.
> 

So, this is addressing [1], right? Can we leave a comment on which archs
might have had which issues so far (impact of bug)?

Jan

[1]
https://lore.kernel.org/xenomai/87wlp7yhbw.fsf@xenomai.org/T/#m5da703f04825ca3b7cea9d8ec2e892972012bb7f


> Signed-off-by: Philippe Gerum <rpm@xenomai.org>
> ---
>  include/linux/irq-entry-common.h | 24 +++++++++++++++++++++++-
>  1 file changed, 23 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/irq-entry-common.h b/include/linux/irq-entry-common.h
> index 5e91fbc60d502..1cc43d1cde3f1 100644
> --- a/include/linux/irq-entry-common.h
> +++ b/include/linux/irq-entry-common.h
> @@ -179,6 +179,22 @@ void arch_do_signal_or_restart(struct pt_regs *regs);
>  /* Handle pending TIF work */
>  unsigned long exit_to_user_mode_loop(struct pt_regs *regs, unsigned long ti_work);
>  
> +/*
> + * In-band interrupts may have been logged while the in-band stage was
> + * stalled with hard irqs on, play them back before leaving to user
> + * mode.
> + */
> +static __always_inline void sync_inband_log(void) /* inband, hard irqs off */
> +{
> +#ifdef CONFIG_IRQ_PIPELINE
> +	if (unlikely(stage_irqs_pending(this_inband_staged()))) {
> +		hard_local_irq_enable();
> +		local_irq_enable();
> +		local_irq_disable_full();
> +	}
> +#endif
> +}
> +
>  static __always_inline bool do_retuser(unsigned long ti_work)
>  {
>  #ifdef CONFIG_DOVETAIL
> @@ -216,10 +232,16 @@ static __always_inline void __exit_to_user_mode_prepare(struct pt_regs *regs,
>  
>  	lockdep_assert_irqs_disabled();
>  
> +again:
> +	/*
> +	 * Synchronize the interrupt log before the work flags are
> +	 * read, since an interrupt handler may ask for rescheduling.
> +	 */
> +	sync_inband_log();
> +
>  	/* Flush pending rcuog wakeup before the last need_resched() check */
>  	tick_nohz_user_enter_prepare();
>  
> -again:
>  	ti_work = read_thread_flags();
>  	if (unlikely(ti_work & work_mask)) {
>  		if (!hrtimer_rearm_deferred_user_irq(&ti_work, work_mask))
> 

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
