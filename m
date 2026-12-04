Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378143;
	b=ESrz0q3mvCWCVVWLWpB0/LpDA3gcduOikGTpItzFUTuniH59LwdFv3Xh9VDveycQVEXo
	 t7attBWD0OseKsQkllQV5du2d4q6uhWkJmp6337a0/a/Uv4UGKz4IFqC43fSfXPEniMvx
	 zy3PWLHMatjA72U+HbI9RvDdYEoSFYG+NmVvkPafR0ksfD3ejCdKdbVL0TCncXwnxnWUy
	 w+Q+S8hn+8Qn25qyUZNQDj4IvBc2BDnhQkUw5m2kOy8PH6GvTM72iCcekSzfScLZ3uE1r
	 vf3Ega+EZ4slDpGz7GDWMM/rOHsELf6HLQpIwjQh6EEayDeXEzlgqIr3GEjEDEcQmLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378143;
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
	bh=KbEIVw2x36j0Xdi40xXHopOwrtv3Ra7HWFButofjCrA=;
	b=kCU4SwpYE15D+TA8wUseBj4iBxVvtWt6e7pJZ9lXlDK2cYxSmK5pbQ9F6OAqhxkkTtl5
	 pr1JI5OMlwjaUVA2vswgTvvJvIPpMFIgowy1/sZRTQvDCGH0rkWGJyUg24F5o2o+mNTfY
	 8T3khoicHuMyxlZkLu1eNIxLG1xwoJR9NmJiWxKxcJq40TIaKa31fN9w8oYFFCqeC3nIG
	 TMhAtCPFZBU5x+4yYutdpxF7+MP+39vIsbWGfMewpd673OMnbM7uQxJTXvLKjiLSGC8et
	 wD5yxsOul8g9GxCAI8kDb/BQJnMz9Cv9PqxXesGvuG3x1MnQ6FBRh6l3dKD+sF71XVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=wCa7T8yj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.9
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011009.outbound.protection.outlook.com [52.101.70.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20356606A322
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 09:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20356606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=wCa7T8yj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VIDk2MoPMHCQmrlFlm3cFNxH0wXRwxgDPEJVK6ASTxefHvSixCnB1JFx3++tGkLM6zCieFYJtTCgyDAQKmUyBR6LnK/GeJMx8PMZBRvm+Jie290PY5o5l8Kjf/qm4QHwFUp30yzp0oltvv5Umkk2aC62jxNm2WRMumhMOehqXPr8U4e22IuK668+9gc8mWpNwqltVodfTMYFc6S46BFnn8phP3/DwrMP/LSUt+hxdxZi9e4XIICtNvRwbuMH50RswZILwrC2u5TVhNYFnyQRLDhy/vB6y+j4yne/cdT+RG3K865QREUhRJ9/Ks30LP+PqbG/E7aqJxJKZ585yDZpaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KbEIVw2x36j0Xdi40xXHopOwrtv3Ra7HWFButofjCrA=;
 b=JSB9fKFFXahcO6aDvttThf5f3g8r3nzTKtPgJ7hytNwOLq9P2e/itDhn4bJgaVDzbkum/UoLL8DvfUXduZgYz/tCLjKX9mw/tgn58VghIBuKE5oFrY6iLz7Z4BQW3p607rC8DINtBloWOfAqB4cPWbCiRDLD6TzU1uP/ErZ4kr5eoce5fehBqkh4EugnvniO5l6dzs3MeoeKhpVY68BWG7BLE15iDk3p5fNbs07cnqTeXDWpvQSO9zKbbKirgq5pLzXPALaStqD+LoUBALFQMAk3FEbizePPktbPn6Hrl9TOAMelKQzPAerJjhwuNyl775/YCJ6n09H5Hsa8eENX9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KbEIVw2x36j0Xdi40xXHopOwrtv3Ra7HWFButofjCrA=;
 b=wCa7T8yjQZ0fL8A/C2oULfBiHtSDmiDJj7nX8gvN9YVVD+5cGE4JtY2/RCcGP+4erLGCn2Yz3krzApZT6vojPMx+mPsen+BVXtx+3GVVm6LxaTXCjsqiyo9HQy0u/hCEuizsbOrCC3QV/T3mtkHOdQdNr2NTpOEbWT3/z/srHW5SjnFxB9Chz6R96nf2fnHh+AnJL2Jolp5Ko9OFM8JVwRE37LX3Hl2R21iIkFnK/C1KLsqGYqXgEAgln0sEmAe4DNeKMrRdDkOzXwYbFRkyj00FZoYkGy98Q4/mUDK3rQVQcVeDCeNvezWjV9i7i5jL3l9gSbEzJFaxSmIw/xSPlg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAVPR10MB6790.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:2ff::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 09:55:40 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 09:55:40 +0000
Message-ID: <e56768ff-2825-4cbf-8b65-ea5847bbfe0e@siemens.com>
Date: Fri, 4 Dec 2026 10:55:39 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Xenomai <xenomai@lists.linux.dev>
Subject: [xenomai-images][PATCH] ci: Add CLEAR_S3_CACHE to re-create the cache
 from scratch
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
X-MS-Office365-Filtering-Correlation-Id: f62318b7-864f-40d9-8d21-08df51ecc0de
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|55112099003|10067099003|261026140227099003|56012099006|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	24CVTTicYKrPNzHUIaDatXR8d8pDHBhN6GA+3rldbNkRfpJiJVwIEkVt+droXzAYjILeUNoDIVDjJ27eSdqvRjVEGNr9ivSHDZz1vf9+2gaXu3bVkJ0JA4HFvQKBxcmbIbQHri7UNW5bC3TAywVloBdJmkgrBso63MYMyNXGix6a7BnABfKr1RXlwPgZ24N4hoIKrnHjsChGwlEMvOD2avlsAOxw9wk78e+dsiTWyDQ4Wp2ddOBT4ObEeqrNxP5W4Q4KJP61tcoVG515+g6BwCUe/bfMbSpJoJMbaMdHFa4XIWz0HnoOCkWTu/t4PRImsceJhOEZbdKsPBOeLTYfTZ+Ltcvl6phbvpoN6yyQwIlVdKssdMUYpbHajEOJ2t0QMmAL1rukVbNyv8n9lxbMIfOU128uFhe4ehxUhmB6uw53zJJu6Qr0tdKTXeNRJzbgHEoNAVjYpXx87+NMR7ReeO21FLKrBRTGWZ04IMOPufGBN9TbOXbAVcxCEjrUFuT5z5ZA1ChlDoAPMwYpqYHo0NvGRz2RB4jpIu/jVFI71w1Q9oJDruF1tTYvCDXB/sudjESS71MunHRIwfKyLmKSuGTynr1ux1cf290Y06T4ndu322oqgM5DXB5qpyz95gpbrgyjf1rknSFTFykgNoYF7F4oNqyMGq3tygazd2JMsgs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(55112099003)(10067099003)(261026140227099003)(56012099006)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZndCNWZua1M5ajRLOXFhbFpwYXhWVGNCYjdWSnRBYzdkTmI5V2owWUROZ2lQ?=
 =?utf-8?B?RS9sM0N5UXQzR0x4Wlh1dHhvR2lmSmlQbkZnaWxueVQ3K1h2UmdMYTNUYnVY?=
 =?utf-8?B?aGhpbXN4MVZRRGJGTHFKUk9nUm9TcVlIbGdJNjFLRXNoM3R4ZHJ4ZXhCclN4?=
 =?utf-8?B?NVVaRFRuMGMyR0R1SFJsdmpoTWpaLzVaODVNYzQ3a00za2ZWdTdoK2RwUWxZ?=
 =?utf-8?B?bkluWG9saytNbmtXTWEyZ3pLdGtrTlc2U3B2ekNSR3g5UmhJQ2IzQWo3dE9B?=
 =?utf-8?B?TXBlZnllbURiMW1QY2l3bThSTHlMSEk1Y05wTWJMTkFuUURneVRTcDRXck8y?=
 =?utf-8?B?SFpuZGxwRnExdDQ2Y0RqUVNmbllMMUFBbHRONFZpV2R6OS92cmlMSXpCc2hB?=
 =?utf-8?B?a3duZnAvRkRmVWhFUkdtdHNpSzhiRFh0N1lwWnJtQnlYWjlJaURGNjBsWm5x?=
 =?utf-8?B?czBuN0dpYTQ1U2Q3WlptcEZnWGw5eG90STF1WVBEdktwc0prZnM4czZkZXFW?=
 =?utf-8?B?WWs2VFQ0OGd4UjhKTDFKSzRjYTlLd1hROE8vY2J0bHpZQUFTa1A2cTJvcU14?=
 =?utf-8?B?WGFPcVBqeFlBWlZkWGdEMjNYenFuOVZ3VlpqT2FMS05KblgzbDhrQkg1bDlQ?=
 =?utf-8?B?Ti80Qlc1czdBSGNxekVTcnJCSUEzYXYvdmVsUG9sSFpqaWkvRG5zcDBvM0Qy?=
 =?utf-8?B?V004Sys0SjBSK3BtcGtmMHB0WHptQmNldUtESk5FdDl2d1ZXVjFydUt0aFBm?=
 =?utf-8?B?Slh5QTZ5Y0thRy9OSjAxNFIrRjF1eGFmNnZaa0RIT2sxTm9GVk5oRmx5V1NS?=
 =?utf-8?B?akZYaXdJUHBOcHhybThZWk0yU2p3YUdYOVZyRlJRM05rOXRybit5M3A2cFZw?=
 =?utf-8?B?cFVXQ0FrL3N1Z1hjV1NPYTBFUkhKZUpqTXJtVlNSVmtjdGh2ZGVVejdDMnEr?=
 =?utf-8?B?bzdGeVpBYzEyQmx0ZFA3bjk4b01kKzhKN1pHTGJyZjduTmd4WWpUcWdPQmx1?=
 =?utf-8?B?WmUzQ0txVE40NzdmZUY4ZU55VkZKRzBab1dZWXJEUkQ5aGU5L0ZlUEJZT1Ay?=
 =?utf-8?B?dWZhaThTa2NBbVV6ZEFyN1VLRVhudng0UTdwb2c4WU9FcW9PaUJxLzlQU3h6?=
 =?utf-8?B?Z2NXZkdSSkVNK0ZqVW85aFl6YkNFVERTVFJaanNkUXNHWmVJeXVsWG4xOHdI?=
 =?utf-8?B?QWZCUkhiazJmZ1VlN0NLSklLYnFjbEZaaWJUaURMYzJMNThFNHg1RDNjdnRO?=
 =?utf-8?B?ekw2MzA2ejhwM2ttdUk0SkI4SnBJVnc2RUZYRER1cE9DVEVoZVI2Q1Zlcmtu?=
 =?utf-8?B?eUt6blNtc1p2L1MxZmV2U204T2NucTl1NUFueTl1Y3plSEJ2VTJncVlmdWRN?=
 =?utf-8?B?VmdKZUl2c3pKTlNkY0tCM2R6R295dE1zN3hMWmtjd3c0eHlFZkNMRzJ3U1U5?=
 =?utf-8?B?RlNYTGZOUHgzK0VWRUJyc0FFWUpnR2JkM3ltS2ZNdm5YOVJnTnorcXJSMncz?=
 =?utf-8?B?bGo4YTBLOUVWYmlCNXFpYWsrUy8rTGl6R1lsbW1ZdVdCZFJrYzR2T3kzTzUx?=
 =?utf-8?B?UlBXUDRDRGhoOFhaZFFkWG0yTkJ6K2MvMjNTS2JCWVJVUDB6NnhmN081VC9j?=
 =?utf-8?B?NnJVK2F4bHZCc1V1dUszN016VzRFdHRYUlhDZVFqVXB6QzBQT3VIRTFuSElF?=
 =?utf-8?B?NzFpR3VnL2g2N21wK1V3enpOS2dvbmxhSWphc3RjNkY1Njh2QnFJb1hPdnZ6?=
 =?utf-8?B?ZW0vMDczTzhsR0V0OHA3cHMwalp3dTJNamJCZDR6cDZrWmxERHBoOTNGb01u?=
 =?utf-8?B?VmkvMXpIRDArKzJ1OE9QbzJjZUd3cjVFQTRRT1BxS0I2RlVlM1ZwMW9YYUVG?=
 =?utf-8?B?VWFJVnRHUGJCWXhMQyszWUFFYTlNSjBDTFI3cGh2aG1ZWSsyMlpNRnJPSFFE?=
 =?utf-8?B?VFNUZGpBYXJMb2FHM3JGWXRYNW9SMHIxMUJ2T3NnUWRqMXZ0YWh0YU90QWpQ?=
 =?utf-8?B?RzdwREpvTXNyWnpzR1ZxNFdFdVc4c0x0QkxSQ3RYYkxYUGc3V2s3UVhBMVRU?=
 =?utf-8?B?TmROV2dKN0wvNXo3ZkFnR0YxSXJtVzlZVEhUQlNzQU9IRFMxNlQwZS8vSWhJ?=
 =?utf-8?B?ZnVKMUNKQjhScHIzazJORHI4RHVVdytNUE9TMHZzcmZiZlZ3K2FzY0ptamJi?=
 =?utf-8?B?d2Iwbi95V2w2Ukt4Z1VvcFdjRjR3VUMvYXBIVUFlV0FqbEZadmQvZWt1eXgy?=
 =?utf-8?B?eXBMNlZ1SDFDYWR2VmF6SFFUOTJJUlQ4RllVWUNxenJERXBFZitzSGY5dmJs?=
 =?utf-8?B?ZXVGQStJZk1tRHNVN2d1em1OdDFFaW1NMzExSzBsT2ljc0M0SU9hQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f62318b7-864f-40d9-8d21-08df51ecc0de
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:55:40.0445
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QsIpCDxcZSg9a5ziGK0M01TBgQlsvbVkqqfQjFsmnqekY6Z6tC+dV0V3wJ6/4ZK50tAn66WdsFCddtJ1e3w9sQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB6790

From: Jan Kiszka <jan.kiszka@siemens.com>

This can be set when triggering a build and will skip the fetch step,
uploading a fresh state after a successful build.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---

Was just needed to get out of endless fetch errors from linux-dovetail.

 scripts/s3-cache.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/scripts/s3-cache.sh b/scripts/s3-cache.sh
index ff66142..e4fd024 100755
--- a/scripts/s3-cache.sh
+++ b/scripts/s3-cache.sh
@@ -14,6 +14,7 @@
 # Defaults are built in; each can be overridden by a CI/CD variable:
 #   AWS_CACHE_BUCKET, AWS_REGION
 # Provided by the job: CACHE_ARCH, CACHE_KERNEL
+# Set on demand for clearing the cache: CLEAR_S3_CACHE
 # Any failure only warns: the cache must never fail a build.
 set -o pipefail
 
@@ -40,6 +41,10 @@ fingerprint() {
 
 case "${action}" in
 restore)
+    if [ -n "$CLEAR_S3_CACHE" ]; then
+        warn "s3-cache: fetching skipped"
+        exit 0
+    fi
     if ! aws s3api head-object --bucket "${AWS_CACHE_BUCKET}" --key "${key}" >/dev/null 2>&1; then
         warn "no cache object ${object} - cold start"
         exit 0
-- 
2.47.3
