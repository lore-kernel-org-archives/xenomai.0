Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035144;
	b=ZwQIm8vOhikUFJBKNuNiy12lci60iDFrdDgPyQeQ8GOZ6E3SF+bDzePeGltyqPBtk751
	 /CvNaaRATYLdbpCVIaayiktUXSX0ntgpxj3XkuU4Xl3yzn9s0FBhb/tBcsCcDgF161e9c
	 MiYGSOo4YzCR1OyCRPHQxsolwUauBi0tlgQq4VfeOij2djw0Ya+wg1l86xWusAyzLuCG7
	 N3nnV/xhDHlttxPu79AinsFzaqbkJreERWseoqcBrpHbKpZHO6rnojR2TQrXKNWLOyQjd
	 fu+jmpHSFyYfn9VBowRZh3FJjhybXWGUvvdHgxOmZByPvAhM8sKX21L93af00HZcVCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035144;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=0ftdHX4DfTjFR7R/AwZuEIFCvHvluLGFT6aFzk6Guks=;
	b=n2JfDYeODE8PNAL1Wk6Ak8+aJ29eT2IVAVRjVcKx8NE64SS8QLtzEl0Smv0D8fuW9Zvf
	 ZTMoLkiKp4pO6fDinU3M1lf7lLteU69h+AwPAOd75SgHqZddY45xOqmQLyvkUlxkuxMPR
	 wa2uqC7ubL0bExEXdc7zQfmHYWf2LoZPyth+V0Q+weJLW264mROEZjY6KEXpgei6pIxvi
	 rCr/9w/ZhQCHmDki9TP2EKEOfSLOer0RpPzs990OJsr+Y67VMMht3HvYE1zr1rEoPwoE2
	 Lvs7tu50A/5I82kKtRnAP+OqmbE5S5dvR6cXl50UY6rxknF4mTZ+1z5mvFzvBBqmK9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=YFETDKmx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.70
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013070.outbound.protection.outlook.com [52.101.83.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A996C606A31C
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 10:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A996C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=YFETDKmx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KC2IbqvJA/IiwKRwjTGVSqRkwUfOSDbKflpCeqbndfGKuRCpRdD9JZXRe2ruil/apUlzVHADcUV8UYJiu5bPKM3T/O+lrM/g1LeAqhK8clxhQUhss9mIaIl5ELu3DNEU5HeLYXf56YKP9moJBQAN0wScEprwtEOjxt/ZIFnwTGTDh/fPXx4W5mb4EWV4196PX3hVKGKVJZUV1yN9LVr7/yv0cabpcRjDJNdNgBPdsVA/myhLrpLsYqVTx+Ym2PcmHEiVGYCGzAhst2R5rJQunL37UEyfWGsJPtVPBAsDNnkWd8SvuHD01JGVFXOaC4xQZdh6zEs/TyD4hlNP/59Gcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0ftdHX4DfTjFR7R/AwZuEIFCvHvluLGFT6aFzk6Guks=;
 b=vhWwEgbB+3kD5pGg2BCraiv5tcDWUDtGzYJsO6snRM+evnu1ECZPd3zc0LY+j0pHFLmFTMW0mAfB5k2SXz7AApGO8siOmGGSjccO/UsvUhTRZ/EiLLO2ZIo0vZcUwBxFjk7t/C9zqFb0Z5cqVHUpdPI6Dvc8/KcBtDdheAIiS3Gkyp6X1cGY9wwvp+sjHHwIPvPZzfmCLbLiNhUWxPwWve9Iieej6+jETmhLo4eu7/wD7Aifj8sCyg4RNw8DZa2b8bSFHpkPdGX+sdezbG1XnZMLCt7vop0pQ4XGjDSF0yHXArAms4F4uEWz5EhUTJ9IemdPzPYabg9U3ZHiQCxM2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0ftdHX4DfTjFR7R/AwZuEIFCvHvluLGFT6aFzk6Guks=;
 b=YFETDKmxCqyplsC/Upwp9GdTtMejNMVlp7WmckFIidxWd8aWB1M8SE/clZd/RVJeEsb3lqPNBJ3cddp5+QtNSVnaZDZnM4FitIix/QQvtCPjkR3lsncBhy7jturtqNhs956EKige4bLz+118Pg7F5qkMS97CqyfTxU2AzxENohCigrbFsPcn5ZrFsfFxtcTrTC0Dfxbec/ki7jieV6494cj/n1z912KxNi90F1pTMZ+hdbFAubNvRIr8xNPqkX1FIDWxH99XZRsDjirNCikDzVxwyIPfgwMmYx6a0sDh1uvgGJ2Qzl6bx6s7sEqf0BIGMBiZwk5nQ3NBMx+PegjUrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:204::20)
 by PR3PR10MB3963.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:45::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 30 Nov
 2026 10:38:57 +0000
Received: from PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::cb59:4914:5780:9cbe]) by PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::cb59:4914:5780:9cbe%5]) with mapi id 15.21.0688.006; Mon, 30 Nov 2026
 10:38:57 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images] lava: riscv: run qemu tests on all lava runners
Date: Mon, 30 Nov 2026 11:39:17 +0100
Message-ID: <20261130103917.1345829-1-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0104.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a1::20) To PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:204::20)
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
X-MS-TrafficTypeDiagnostic: PAXPR10MB4977:EE_|PR3PR10MB3963:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bd7c8cc-d241-46c5-5e3b-08df4ece236c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|10070799003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261022115727099003|261022105027099003|261022075727099003|261009223027099003|18002099003|55112099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	VHWU7TxA5J0tvYncn07WZV7GHTLeGrRBvYoZSTiiAzyiF6ESUjcSZzyuTK5rTWdzkF4Fzqs6dEPdvafHLlJ5ZHMtxRygEyIhSXHG7FN0yt0hioB1WzbFKq+Q9nem5PIzJ1Vwxix0dNouOVN7Z3VrUVBloOeCm/kO/pw+Sdxy4gMygqm15oygZrSm4M8LX2YZSfpu9dk/GQQDVpg7zB30lDvGkXMDbgRZkHsbUVuC1ZjnEreYANmZ24qh733p+uYU19jdwoUEafrBj7b9PUViL4TtebNX+/X5Zc9XhLPJg004Jskmwc57cOyP5M4LKfunooMjCk6g9B3+B/Nd2QCfy/E4kxck3zUha9hZ5/EisKojxDWmRFoJCZ3zLakwdMnvOgS0SvnMoRyGBvHfXWzUXU0iKlkYOOwNeEP88nJmMqiDy7LCXl02/2JAWQpn6AYrddDCpvQS7p5N20tpFpP3c2k4LzlRADxrAeo7T1CY7Swj5g6Yvt9J+02xU5wDwc5KOAHI18cpqi6q/93XmNtIxliM3XB6J2xcVipLrYUA5oVl2almS5NNpQhVX98D4onncaA5gnGvVnOzfasIeN/OyGKvM8Pl1eYMZsKs3SeY2YFhJGhrc5/urg0wHjEQfkpCgGxr3noFLYxSgGB54oDUC+LsJrwNs12PyPNJPyS2xt0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022115727099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(55112099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0SWntgcCafXHccsMKye7uAfuU9yABFODU6Q33QwyYR2z9dl6JmZJDnydXLb3?=
 =?us-ascii?Q?CGXGyb2GpNaqp6Rop0e+26uksOdou/iOCJ8gfENElvcPnxPziQhzylhtXFQv?=
 =?us-ascii?Q?hKFPWlFJrXM/CQK8nTxFInjvTfTDcPNHiNoKSAnjsw5zK7fIIy41VlJYVCcS?=
 =?us-ascii?Q?z/D96A2KtnWMdD5jQRmC6cYtbN1ag4uLCj8t03D3vDH8ZHGhS4RmwjX6iGFM?=
 =?us-ascii?Q?L6lrbHWP8j7CvefKlAmsTs5vWatINdCicR73kpxXyCYmD+cQLi5baAN6jQJP?=
 =?us-ascii?Q?0c2IdUkl4yRN7KPHyVGBLbdj3+X8kF+5v2yjgArME+TSzweCAAr7loRw062I?=
 =?us-ascii?Q?w/ReJemXBQt0SH0lxE14osvFr6xMyc3m9bO+jyH1sp3SvtFqbHo38SI4GH4d?=
 =?us-ascii?Q?l0KCcqjqPRxSnyMpTol/xHzG7Q245KENYiEBy7a08NzTa91KlY5+U2flnVx1?=
 =?us-ascii?Q?jBn9tFVFmuPdW5bI/m1d9/oYKyOix5Zsx9bKDJnrbGdlihSTqjNqzWoOiWYG?=
 =?us-ascii?Q?kWY/fFRdLQTkpiFt81/2CIfiVKiAeTec34qtGlHPiupdBzzgzQLMA9E6o4iR?=
 =?us-ascii?Q?r281nap62B/sjuhmTazzWwSuRa/DeIUfnG9Y0RVZDI/U/ZCvvIVPIScP5iC5?=
 =?us-ascii?Q?ishydI6iDe1Hb+mVTS2kKp5Pzf3Pb6u9gywzSTWPxg7xvOceaa85CEFUPTMm?=
 =?us-ascii?Q?taG4rCVcpj/fUG7lDRwlrce44WcCbbaDNr1L9BkEUecRXuxlAmNsWY023+Z1?=
 =?us-ascii?Q?TSa6Ww15yYC1ckuNzOyYYFrH1P/5yNRhXJVugd5Jsd3TF8VoN4BPI1H/jEi6?=
 =?us-ascii?Q?l23xcNfh6d9TSGzHh/Y02tzAKoVvIbyT+jlus1vdaIhVxJC0jEjE9RFnvuwK?=
 =?us-ascii?Q?jpaxG1GlBXnyz0NYmHUd+oPP62JQWsABYyS2nLPz68+yseqG5DktOeluIoq5?=
 =?us-ascii?Q?Jf0eIjJGdvzCO3TM10FjWwYJfjMi5fYKrGV0yWaj2qwspWs3w8y6M1Qo6jyc?=
 =?us-ascii?Q?HPqmQVdfBsahBsmlXQA6nPtmcXDAPpRdmIHbfXACskO6zLGB0gfDtj1/u2Gn?=
 =?us-ascii?Q?1JB42tCRXdJ4i1cgrzC84EBx+2LQ6njqZe9IKYSP80juaiax7Vv1NxHELN9C?=
 =?us-ascii?Q?LPjOPBZ3XFzKx2hVjrQgMU8LymuRAF0UDRXj1qAdwx/fLkewKXiBbepQwOcx?=
 =?us-ascii?Q?jHflV5sjxzqlmgHUd+szauOk6D4vpIP3j9yOr7dIZWDLbtRV+65Th0pOLTVM?=
 =?us-ascii?Q?ISonJZE/xgYowBuJfqQFf1TQj8YTLr1jygTZp7frD72xxcPf6v1OD3vl6vaz?=
 =?us-ascii?Q?ofoUy2wlF3acRnkD8pRQs2RfBr9oUt2QTAP+Mw4VqfTmFUpNxPlnOW0xdU9i?=
 =?us-ascii?Q?gYQZga44PTfRChxusOUJQjZHW9CM6BhBne9g9aagmgfWvkuncW6iukZN6N3e?=
 =?us-ascii?Q?bhOFJ7+S+D5kFYdq967u5VYo1nI1vLCLpJyw8bWkus0oeprFWqXywfWsw5/x?=
 =?us-ascii?Q?2jhzhwy7kIR/k/2xlhPGe4vG1KqYrJgT6Q5OjbpotLTmKHgjcUjqRDn5bVZB?=
 =?us-ascii?Q?oK+WLxi/7b5MhhF3URuRyJluPt1Aw1eSYF0k0NDens5gA4uyeEx+ASjUg+uk?=
 =?us-ascii?Q?zrwdEn3aapw2BB9J54k1J5G4dZbmO7GbQWCNj2eN082RT1QiR1xGfxHMTeTt?=
 =?us-ascii?Q?mQNY8FiM2ePEN1fLMWdfrnLBp7trDD2eOrXd8s6fOxAv5+HfPV60VKHevpxu?=
 =?us-ascii?Q?RAwz4Lj2Cd0z2mUTWHDehuNBqz9LNQDQerD3sdXhEfGGwr5J3EwpvjoI9T4P?=
X-MS-Exchange-AntiSpam-MessageData-1: NmkmCMEKzcmQ1j6yqF04yrHa/x/Rt2bK9yM=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bd7c8cc-d241-46c5-5e3b-08df4ece236c
X-MS-Exchange-CrossTenant-AuthSource: PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:38:57.6940
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HeIvtkhtxUwDxdkXyVKMXcDu/1ClwaYQ1la7xYDcgf4PuhPsAzmKPRb7pLQBE0k825bAVKZLRb7S5eHSHNGoC2vplFo9M6NgseIcQyhdR48=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR10MB3963

We temporarily pinned the riscv qemu testing to the SIEMENS_ERL runners
because of a insufficient qemu-risv64 version in SIEMENS_GCH.

This is resolved now and the pin is not needed anymore.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 tests/jobs/xenomai-qemu-riscv64.yml | 2 --
 1 file changed, 2 deletions(-)

diff --git a/tests/jobs/xenomai-qemu-riscv64.yml b/tests/jobs/xenomai-qemu-riscv64.yml
index d1f0217..4d10c1e 100644
--- a/tests/jobs/xenomai-qemu-riscv64.yml
+++ b/tests/jobs/xenomai-qemu-riscv64.yml
@@ -10,8 +10,6 @@
 #
 device_type: qemu
 job_name: QEMU pipeline, xenomai-images-qemu-riscv64
-tags:
-  - SIEMENS_ERL_QEMU
 
 timeouts:
   job:
-- 
2.53.0

