Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796279969;
	b=qBQYhe+a43KtsO4CPc5b+Zhv+gUgFt69yxWu9e8kWQFXusOags+1/ZxTta2xBomUWD/S
	 a3V2i6PWteoNPYdJr7FawlipGXAj+Hf5dI4lsSeoTLR6hUjoncc/hUYCONTveBeHf/lWz
	 inH4rSWT7Rgmm1/RrmfIqXT91pod4+qV72aa1oiANmAQDIwhBdbBGglT/0C3Q3sWrxhcR
	 0eH7MfCkqkP07odrCUDjor7tfOmYR6OOO30HZArV5+7Kxf8QhVYSQKm3inGmq1xBxIdKc
	 PYYYtwcCWsiSzgJSPn/Vdw6F6cASlTsM+6N0+UOErOkhWsxUtU6H+ybnri3DR2BmjRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279969;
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
	bh=wIWz7qpeTbvlt3N3LBGoWki2qiOOkyDx7yc4VzNl8rA=;
	b=H1GL4yhcXnPZlvSuiPZHfpeWwADRD7Fz9uPwFGPyXyEHrBW18EDKYZvX472fnlTc4HC8
	 GkKoyaJI3BaGAtCV9iWk6K5ArjfakHpaR1Gtc3mj3rI4jlC4W7jYrDcxc7JpF/D09Qvn7
	 xHrTWl3D/CifppSPezVs80BWcDSGFhD19Fxz5O+5SlYF/DU2f4Sb9h1LRIyf5rT0YU5PW
	 5tH3+dDIXLcOBoAlcueDiphLBhowUvmnh4EhMb1U3tgEuwXBXbuglMy/loXc/Jsmph47E
	 3dGjFBzEvHnhUTSwXqg7M95/EP2eB5c9raRUxK1R/XNm0DcNXAdkS720u9wGZvX8MHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=kTA3hMZi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.33
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011033.outbound.protection.outlook.com [52.101.70.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B15A606A333
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B15A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=kTA3hMZi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vi3MtfgT4RuvEe6pxUOp3HBq9z1GNWY7KmC/khNH513k4aFadvQ8TuC3QxT+Q2CCql6NERuVN4FDZHWJUPHUUQeAiPASEFjkxaQwNYBLLKI+ZyUj83znAPLLtpvzWs5qFDlNrKNzsKop5X+IY/bgAR/HTL/c7XELx6yxEoa/IFIX6EcKf7Z9buttPjCIKOGdygaUUCRnC4zSrIrBBlzY9slx8OVRcWJylTdhkM4GKJW51UrGg3R2fwcdpB7hDxprEuWt3vgoyFxW9UqlWCtQZz6UqoeiCyPAOh5G7fax14NrVtvG7ol6WSp7+ARV22NHqvhitPzSvZqoEzFqoZNenA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wIWz7qpeTbvlt3N3LBGoWki2qiOOkyDx7yc4VzNl8rA=;
 b=t9mT5jbrRbgc43RAgIvH7Q6F4rmAdQtKjiuizc/VmXioVieIzyWKkRER2uodKHABcIWnUDLHkTeKnpXn0OXPSlGbIhCM6P2lW2c8otNICT8Un2cG2T7hZLOdY1FfFBaVI7951YzRmr2+mnWSACH2wO9OuxuW//sqHC34PSwWFHuzZsFfWTlnCHTi+NH7h/QH77sx0Rbhr1l68/8LBKVpJoKyvS+i9NYLpx1uoCqI+b0zLFV0/Bwgxd3ZnywBcA3r2NPFZbE0yDevSFKUyCJHa0mDVEwCSIdvMG+IlmI5JH9DMYHcE0hPtTCQqiGpcZqcrtn6Pd1n4d73aefVHzJc4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wIWz7qpeTbvlt3N3LBGoWki2qiOOkyDx7yc4VzNl8rA=;
 b=kTA3hMZi4MKv5nP7aTiOmmdeuENKJeUkx6sn2TlNqO1jUPMThezTBCQ92s/zxobBbSxt3KTp1kxLtmX2LW4mnfmWKjMuGwlQ6/vm/E9YeTt70F5sETjcSnHXOpeJs9o+7fL0vuhvk+T/+pyvjpDcRIDDl6R8VAtqNtqc2ss9tasSwAnLg3YVFDBo1yaXSsV1o3MQmn1w+GFMcApt4v3CQM6ugAvTPWmTkOx6f+tpoHZlDi8KnqMZDBH0Cvooyd3GsTnBzarh4Qt79IiYmGc3dLCaOJZLtF5naJ8X78nhcN05GyVS4UyHc7iTjo/eiYjlYVgJnICj6jyR5XH9rnoJ8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS2PR10MB7840.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 3 Dec 2026 06:39:22 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 06:39:22 +0000
Message-ID: <85d8d642-219b-4bbd-a5e5-9a96f916d224@siemens.com>
Date: Thu, 3 Dec 2026 07:39:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC 2/3] scripts: add run-local-lava-tests.sh
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>, xenomai@lists.linux.dev
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
 <20261202123559.582019-3-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261202123559.582019-3-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0182.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9f::10) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS2PR10MB7840:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1e9cfb77-8547-4cff-a867-3e8b4e50ef73
request-id: 1e8fc4ee-1cec-4312-ec2c-08df51082a8e
X-MS-Office365-Filtering-Correlation-Id: 1e8fc4ee-1cec-4312-ec2c-08df51082a8e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|3023799007|55112099003|10067099003|56012099006|261102130727099003|261102123227099003|261026130827099003|261026140227099003|261026135527099003|261028144727099003|261026121527099003|261021121427099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	6mZ3CzNGHlyFoqC31/sXT+QesxmWkW8jhmR8S0PUlXK2NkaIEWthj6Ocgpi2/x7iCLszOsF7k2/V0HMKbl15Q0RCVODroIveCFqMeoV7V54tFTjKy1F0A1TOhvMERybdnXWi+6Os48hv94vPmpDb5zPqbM1A6Ayd9fTOhS9xrNHTqp9imUqiO6YzzvSCCHEO+0M+TZKulcGqvh6iAlkmn+pmz21Z74wWRsMq+n67+E90cEpGpsfehEmW88NB1QYKP/XK9d51BDhkXrnydIq0jomNbeoHZl3JAHJXADrCrGso4kZePLWSsFcDI7ZEzQaFODYxkL4zNmtbCQqkRzYHkAhLmNwcQNFgC0qBX239I/JaLE6N2BmuJ1J+dPOMeEqyWVn1ZxFLvVYmPvYuly/PWZxazynmgMjVVKUSpNsRVCeeXv8ofGq0TJWz+Shwv0qVcxHSRFKoD+SZpUhoaFLD1axDTa8zeRRyvWql1BeaYpCJJktBgPmj+9hdOvkF5CsbexCoKZIzpow70jVLDK0Bu1vdBnqLJ3stqATUN8UkuWqTc2rxLpnsOtWDob7Geelpw8eu62LCxmaS9F8p9eY3dg7cmHS5mMUMQkKVoV+DsUU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(55112099003)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261026130827099003)(261026140227099003)(261026135527099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eTN5MTZoQzFHeGp5REpadUFXQitBMWdNMEFmdkNjWG1TR01Xb1lmakc0ZXNy?=
 =?utf-8?B?N1N5cE1ldDhORWZnY3F0V2dxb2taSk1GZm01RU5HSzZOdzhKYnJRbDg3dnQy?=
 =?utf-8?B?Z3ZsZTdTN1ROc2pScENxbkpDdkd1ZFo1Q2E4WGhDc1E1MiszTmlmVUhzRmxB?=
 =?utf-8?B?ZGxjdGFCRWZkeEFJS2JXcC9tRU8xNGt4OXd2RTROeG9WZWN1MkU2emFCL0pF?=
 =?utf-8?B?L0dhVUJ4b1lmMDE0ektSNFhMbUM4ekNiMUZmcDlqVEFwcDhueXRsVTVSNTJh?=
 =?utf-8?B?bERYZHlhZ09GZ3pudE8xdGNzcURpVi9WcXhyZGxUUXJOM29tOHlWbzR4ZFZn?=
 =?utf-8?B?TVE0YjNMZWdNajl5QzlsM2dBdjBKdTZQNlhMUEVSVHlwVUlyTmtTWHJiUWta?=
 =?utf-8?B?OHNjM3NSZWcrRnZlcGlZdkJ5V3NCSlMvWk1VOHZWeEJxZU1ZdTRwbFltdEhp?=
 =?utf-8?B?ZlZNTDgxZG9XV003bm1Gb2xiU1NTYzlueDZaVm1lZHhKYzh4dDQrbDcwNDdU?=
 =?utf-8?B?aEVuR09hcDBBVmVBRE5uOWRoZFdkKzhrWnBCS1BQdHNhVStnTWxVd1BQVk9Y?=
 =?utf-8?B?YXR1dkIwRW4xQUpuSGdlU0hocjZSMm1tYTBzNjdTVEd0MVZwMnp4bU5zdGQr?=
 =?utf-8?B?ZStwTWVoK2xPTDJ3aVVKdGNvRHNJSXRMRzdrcHRpWEhWNUhuR09pUEpVVmFn?=
 =?utf-8?B?N2U0MjMrc094K0hNdnNTZExhOVh5SndNK1JvMjQ3QW93SmxTSVpwU2VzbXVV?=
 =?utf-8?B?SUpSUmtlWGRYbkQwL29zUVp4dmpNRkxaQVhNeHZFUlpYbzd0SWVDWXpqMmpD?=
 =?utf-8?B?ZXJnMWhjVG5WNWhTLytUSEltQllaM2gva29CQkx5RTg3eGhRQUcwOXY2TXhN?=
 =?utf-8?B?Y21YWXFZTDF6ZG5PTm94bWRMQjdDWkh2U2dDUlozSkIyY0tkandDSmJFSzUr?=
 =?utf-8?B?RVJtWXRFYnMvWU9ja1czY2YveUh2VzJBSE1YQjFEWFlWK0NPZXBsMSt5c3RW?=
 =?utf-8?B?V2lvWjR5dkI1RHpzcDlJY1VOclJJd0Vndm9lVWgzdTUydjJJcU5aYVoyR0c5?=
 =?utf-8?B?akxYQ3dCNEl2TlE0bnB5N0Nma2g0ME1OajIvRTZmakl3MitPVmorT1JhSkdP?=
 =?utf-8?B?aEh1aWZic2t5YmRZelRYL2NTNy90TXQvcDl1U3Z1OHl5bERKaFdIdllHd0NW?=
 =?utf-8?B?N2ZYWjVkSFc5cWRVRUhKYkNDdzVJNUJKOHljejRDMTRZdGxNc0YzOHhocTNa?=
 =?utf-8?B?WDkwNkJGVmJmR3R5eW1ZakQ2N2ttZEhTVWR6TjRjUWJzV3BzcGxkVStHQ3Jr?=
 =?utf-8?B?RWtTQkNsdko2T0djb0xZdDZZZU4xY21ldmd4Q2l5UU5QQWxhSk1Hc1BFc0Zr?=
 =?utf-8?B?bStPclVhR2FmNFpRamlRLzBSNUd2TFFTTVh0amladE9SSTAvTFFHMW9odExu?=
 =?utf-8?B?ZDZuNmhNVkZ0NmN6b2IzeGZGVU1zRGh3WUtuWFZpK3JRd1ZpMmdqVDljWTlU?=
 =?utf-8?B?eUcwMVNXNU95S1pBVkZvTWVjc295UTRhZEt1K1FKd0phQzNUa1FGQXQyVk9w?=
 =?utf-8?B?VExPbTIwbkhHdXpvOTQ2MDdDSUJFN2FXNm1CV0VkTGdpSVA2c3dkd2M1aWNo?=
 =?utf-8?B?TWREckNrZ2RGMlkvbmNFZWpzYndkanZUZG5nQ2xNOVNSME94TEZJZkM5eEdZ?=
 =?utf-8?B?Nm1IRVA2TU44dzlxR1grTXZMVndDSzk5bEZPeUxBdWZBWXc1UmNZei9mOTRx?=
 =?utf-8?B?ZjM3NHdpTnJ1d3MyRzVxamJUSWdxTWRrTzdFNGtrc1N6YkRCM3U3bVpyb2Z5?=
 =?utf-8?B?MVZrTjBkMVdXOGUzMGYyUXcvWmdIUERxcjA5TlY4ZFkrcVBNcFBmVjdpYzQ5?=
 =?utf-8?B?ZjZKU3g1Tk5xdURrbEN2cE1BclM3K2xjSUVqaHBNMUdpRjMzK09Wek1SbXJG?=
 =?utf-8?B?RkozRitSYVpYeHJFMm9PS3lWOE14bjNlankxYkRCSGovTUZWNVlrYVVxSmky?=
 =?utf-8?B?Mk9mdDFjaG12MDJwLzhZVVYycGY0UUdnTXZyQkxVZE16SERIQmFUVHZpRDdL?=
 =?utf-8?B?c2s4SzRNUzRKOXBDdHNqTnhwdlRoTkQvWXdqMHk3UURlTnFjQUplamJWKzlQ?=
 =?utf-8?B?aHRSRTBUT3U3Z0JubmVkaEo3WHg3a1I4aVo5MFIyQWo3dnhvQnNzdTRCTGw5?=
 =?utf-8?B?bjdRdzJDY0dDQ3ZGdWZwdDdSbmVldXVpcHRtT3YxamhlTXpmODBWL1BVMlJ2?=
 =?utf-8?B?S0pXYzRJYUlkVm03cEVhNmNHY2hmaEg4Z2lTbGlnUEM1bGNxckxkZ3RhbS9t?=
 =?utf-8?B?OU12Z25XN3h0SDUxWno0cFFGcSs5T0c4TEllMjF1OE1ZTFJJcTg5dz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e8fc4ee-1cec-4312-ec2c-08df51082a8e
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 06:39:22.6276
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AavU1IXkGG+9Jd2uz9YeDNsNlwtZumrxlctIyNS9dwoGnqTfX2NdLV4GGyy9A4fwVYxir7RADac+ARmU++X9qg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7840

On 02.12.26 13:35, Quirin Gylstorff wrote:
> Run a job definition from tests/jobs with lava-ci-run instead of
> submitting it to a LAVA server. The environment is the same as for
> run-lava-tests.sh. The job file is rendered with envsubst for the
> variables of the template only. Setting DEPLOY_URL_OVERRIDE tests the
> artifacts of an earlier pipeline.
> 

Does this work with non-QEMU jobs as well, e.g. if I would spawn it on
an RPi for our RPi artifacts? Just to ensure that we get the script
naming right...

Jan

> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  scripts/run-local-lava-tests.sh | 55 +++++++++++++++++++++++++++++++++
>  1 file changed, 55 insertions(+)
>  create mode 100755 scripts/run-local-lava-tests.sh
> 
> diff --git a/scripts/run-local-lava-tests.sh b/scripts/run-local-lava-tests.sh
> new file mode 100755
> index 0000000..5396c9d
> --- /dev/null
> +++ b/scripts/run-local-lava-tests.sh
> @@ -0,0 +1,55 @@
> +#!/bin/sh
> +#
> +# Xenomai Real-Time System
> +#
> +# Copyright (c) Siemens AG, 2026
> +#
> +# Authors:
> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
> +#
> +# SPDX-License-Identifier: MIT
> +#
> +# Run a LAVA qemu job definition from tests/jobs on this machine with
> +# lava-run (see ci/lava-ci) instead of submitting it to a LAVA server.
> +#
> +set -e
> +TARGET=$1
> +if [ -z "${TARGET}" ]; then
> +    echo "no target was given"
> +    exit 1
> +fi
> +
> +test_definition="tests/jobs/xenomai-${TARGET}.yml"
> +if [ ! -f "${test_definition}" ]; then
> +    echo "no test definition '${test_definition}' for target '${TARGET}'"
> +    exit 1
> +fi
> +
> +# S3 artifacts, same location as used by run-lava-tests.sh
> +artifact_url="${LAVA_ARTIFACTS_URL:-https://d1a54g2tyy2hl.cloudfront.net/artifacts}"
> +# DEPLOY_URL_OVERRIDE allows to test artifacts of an earlier pipeline
> +if [ -z "${DEPLOY_URL_OVERRIDE}" ]; then
> +    : "${CI_PIPELINE_ID:?CI_PIPELINE_ID or DEPLOY_URL_OVERRIDE is required}"
> +    : "${BUILD_IDENTIFIER:?BUILD_IDENTIFIER is required}"
> +fi
> +DEPLOY_URL="${DEPLOY_URL_OVERRIDE:-${artifact_url}/${CI_PIPELINE_ID}/${BUILD_IDENTIFIER}}"
> +export DEPLOY_URL
> +
> +: "${TEST_RUNTIME_SECONDS:?TEST_RUNTIME_SECONDS is required}"
> +: "${ADDITIONAL_TEST_TIMEOUT_MINUTES:?ADDITIONAL_TEST_TIMEOUT_MINUTES is required}"
> +TEST_TIMEOUT_MINUTES=$((TEST_RUNTIME_SECONDS / 60 + ADDITIONAL_TEST_TIMEOUT_MINUTES))
> +export TEST_TIMEOUT_MINUTES
> +export ISAR_IMAGE ISAR_DISTRIBUTION TARGET TEST_COMMAND
> +
> +echo "Deploy artifacts from '${DEPLOY_URL}'"
> +
> +tmp_dir=$(mktemp -d)
> +trap 'rm -rf "${tmp_dir}"' EXIT
> +job="${tmp_dir}/job_${TARGET}.yml"
> +# only substitute the variables of the template, the job contains shell code
> +envsubst '${DEPLOY_URL} ${TEST_TIMEOUT_MINUTES} ${ISAR_IMAGE} ${ISAR_DISTRIBUTION} ${TARGET} ${TEST_COMMAND}' \
> +    < "${test_definition}" > "${job}"
> +
> +out_dir="${CI_PROJECT_DIR:-$PWD}"
> +LAVA_OUT="${out_dir}/lava-out" JUNIT_REPORT="${out_dir}/report.xml" \
> +    lava-ci-run "${job}"


-- 
Siemens AG, Foundational Technologies
Linux Expert Center
