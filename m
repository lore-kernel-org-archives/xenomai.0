Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043122;
	b=CeN6nRLzMm3mqUvfurw/usnOh/d8sxBbxHqnaMpyHvdSeW3FIjDoeRXe/U5jTnBUBj0K
	 jBbl8daYoNao5d4IY41fkNCpF8Z4ahOdot3LEJcxpEwbRqZVK6x9vFwz9tWBWFDXI82C/
	 ir2g9rd/C9ZC9Y7G3UF769VJvA1GZ/hDkWkblUEazxwjp58Ll6r9lFcXQNBJUbj5bu3Uj
	 PkVfzzQBGYP3EJFw/HCJ5FtZmoV0zuZmOLMWIi71c8nCDbnIV1TiZZeYOdj6PF4TW8LUZ
	 6o8+hceHs5X+X24AXEOtdAz3MPIaw+B5ILXUmP44R3eJdrTVg0nKhZ6EoUqUL/xYlUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043122;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=z00fp3gj+8oflnCbhU/uhPVmc01HqSV8hyGLnTNekOU=;
	b=j/33eS9KMH8NwwWtfi52cmKBEd7WnFscrZqzAAiAwXjH7+2XgLC0GbKKdFw2CVG+SxOW
	 1qrrQFYQcg17gVXUdXa3X8XWnQlAptoragOgBrYhiniJpEcHYr6UGUgfgJ2tSuZKdSkvv
	 gQlzvCX+pMqL//wur1xf5didV3/ieCMp+iG71Otv8vEp3Z6zVbP2rQ/KeelWc6NHfUeq0
	 Ui0I7hJI+WYnpYiqSwrSnuaBb74e7yIgINqKa3pCtxLptsz1Ug2NLgXuK0K5MkzKnvrk3
	 lVdQHXS9xQJ495Mf0i16qlP3ImYNaEVQAB23WaGTiVwLLpuQh4yMHZfZodKuKROjaig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Uk9kwXWs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011008.outbound.protection.outlook.com [52.101.65.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A35606A32F
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 12:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A35606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Uk9kwXWs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u4Oo7IWk3vLPUYN8XdzcoAtVIrDb4kyk6uNLSrEAcQ2zBbyyNcTEsGjrZ6gCJj7dG3+0KsBRZHNJzhQDv7r7tgzmcK2w3GTbImWc1AAjEpJsCLmnE1u8MvYjTTuzJNgBkqIUrfxy0E+Yf2g3Oe9BvtCwzC8IUhjhM9ulKXz3CjRsTyVB5Og9HS/2BA5aYvPRRG3R2+7ndN6BCZBjzDAUzRpnprR6032yw3eH/vGsnRTIUDV8MGAZMuoDrIj0pAoo6ZK7qtmbHB6luUTebf4nO1462U5cQBpQs1ceAOPWZTlwHDWQ2x17Pk8i38HV9LEbACco6KtZl16HvYm/j24vLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z00fp3gj+8oflnCbhU/uhPVmc01HqSV8hyGLnTNekOU=;
 b=EUCARdsyNncEtDFZkYHAXIqkigIapmaAgVVfyZ34F0o7j8jAYeyn+TQwYGfk8Y/nnPRAWxGz2Y4S2LhIJX5aeJXmH/GYAQbcCm7ZOqWTZskjrscyWXjQG8dhcrYTtGruadXz9YwVdz+/Sfh7y0lM6rs53MoTXTnIBqqVAf+tdlJpma4ZQpYiTfPybsc9A76bnZBXcuslr1BYQCfx+G38Z7O6KjNdOnd7o5IKuViy9NT4SPDFx23Oby6AJlWiH4y8Uryj/Nf09ngNEMwVrxY5wBN49/S3M1jQDyxb14SeHsg61WgoONsS6npZnyOvB4Rpr42kNLMzXtdeHUl2MjG84w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z00fp3gj+8oflnCbhU/uhPVmc01HqSV8hyGLnTNekOU=;
 b=Uk9kwXWsOeuSpJqrlkZuG+rJaKtjq/5pQZkL6ojHPGhzE8M0YHUAHj9rO4vv+tSJ73WuR96MfZcyFC3zSEXe1+0GnQAMvpIeLLjMamKY0E4J1ZSqbHJlpUX/4RnS6zD5VXLrDUCdrDklAe88eQOI+GzJf3DE/9vn0POgJcZT152gCGBrHzyRnUeQij/eRH0LJjvGQrmdBKV7yiOLi7bgiMABCY427HZ+zDZKPu18Po1ezf2OQigh6nxgcSeqrTXOssQjuZJK4f6GtcM6lOcwBGAEv6E71hnbNnS99WXEbh1pH7cVnXoGWhifEz+M50MNVNG9eVV/W35uIf6l+wj5Jg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:204::20)
 by FRWPR10MB9321.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:d10:186::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 30 Nov
 2026 12:51:58 +0000
Received: from PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::cb59:4914:5780:9cbe]) by PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::cb59:4914:5780:9cbe%5]) with mapi id 15.21.0688.006; Mon, 30 Nov 2026
 12:51:57 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images 1/3] ci: add awscli and gnuplot to the lavacli container
Date: Mon, 30 Nov 2026 13:52:15 +0100
Message-ID: <20261130125217.1391611-2-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130125217.1391611-1-tobias.schaffner@siemens.com>
References: <20261130125217.1391611-1-tobias.schaffner@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA3P292CA0070.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::7) To PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: PAXPR10MB4977:EE_|FRWPR10MB9321:EE_
X-MS-Office365-Filtering-Correlation-Id: 19f4f275-06ce-4781-b25f-08df4ee0b7b9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261021135927099003|261021130227099003|261021133027099003|261102123227099003|18002099003|55112099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	m2lsxIpv69fSC1C3Kzis/CFkUBGzxXMdY3821C1S07s2leIV03m1/YSHRZPiAoF+Ahgewu86m+MpYqtc4KBMksYX9HwerULtz5HjSF92HzVyl1Qu0vVSslWJbUg2psK/j9edoI3DdMyEXwP8cMydxBy1h0hz07zJ04rMIJq/2zvedyIylz5dUs6HjmPMijnNpM2RYh15NKhYVaMxbYfWHxn+xvDlReG8+mrZyeFY76rzXMQqUeo13MumPWfUQZ+8p7rJhAKXa8Ga3JKaqUYBhT+6guFMuKQU8T7U28scJ1UDnQoJDkTSYLiBYJocNI7aavAWznS/o+oYFgk5TpRJbukJ/2RoeIyap2EEMWbjKoirr1dZf5SfltIdyGLp5JBzZeueBBf8DCQzaVZFoxUm1X1g1r+HibPtfAgymRLkh9DpBXU+O7ecEZw/QuTqcif05xJUdC1eRz7gi3n869jXHUezrKEr14JxVol2LE9AGjZLhehqamETnSKGRSqvfz744cwZeBlKbfNwhd83OVw4w2uluMDOeLa1svYI204mNn85T/LFDAvX9gOrmNZhdTrFjWneDlXZDCBSkR+lmnP17JzuM0RQUuJOcR8Vv8pWgfctPSELNCIQvsIgzXllxkvwBdsKAtTrnby7EXwTRp4sHJ1pLQO7LAuOCMZIKVtehUo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261021130227099003)(261021133027099003)(261102123227099003)(18002099003)(55112099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fOSdKWTURp46ry8aWnT2nH8nFr4mGkCVfD984Zed2zFMJZ3vbCWVlELhLE0V?=
 =?us-ascii?Q?AGBE0C0hMrEJ8thyLJw1LOUsEiSJVN7adkxNq3yvn6tDDw55fW9b1CNUVNO+?=
 =?us-ascii?Q?MyDunLMwA1cLD8fTnVB7rUBJQALH90+HdtsHvt0T/eQjfPmwaNqz9WhlpKkM?=
 =?us-ascii?Q?yTfZR58dD6wGIOmNeDCyEwxz33EtFZqGP+N9X1o3PkrohgpYdYdcAgP8G/yt?=
 =?us-ascii?Q?JWIhSugJd1gmmfhu6j8eYwu/aWa0/cX4qA+lTelf4gzVnhICXAohxMi6muSO?=
 =?us-ascii?Q?Q2/HS2FMo6X/+pInYTHwyXlNGkw6GCwGiqEFEea34/ea4cuwFk70Gto1HdzG?=
 =?us-ascii?Q?7GVFr1SxKOQgaKj3BdeEgdFrndDy5tbq3gH3V9W+Ji6ZghK5p0W8LC4bCt1/?=
 =?us-ascii?Q?+i/9oZQ0A322hsK/Smc9X+ZtWgbnDS1K68Etw3UJGLZfIOdSqEZ2vNhziELb?=
 =?us-ascii?Q?D3PBJPIEHsbszGdKpkRol+EBlwJEvOwYKoiduipGy3prop1fXxxVQt+SUsz3?=
 =?us-ascii?Q?nMe05fSDDRzut5qt/itAKquwYcOLtiSLISzoGnywj9F19JmTSPD/8ZXQemva?=
 =?us-ascii?Q?TD3HZA+HCWwSDj5kEsuypl5JzvFjgy+JZOKYB4BQ5BU+1YoBWzallt6CDeDY?=
 =?us-ascii?Q?SDdharCvcemLDX3IaxzkGNERBGaohERx7SS0/nIfgGWSaGYdz3TDtyzBv8K0?=
 =?us-ascii?Q?sQ6frPnqP8Vb6tAEx1jwqJ3xl7fUkpmuEFeETRQYPqiBxcpIchjUkCq1gUBN?=
 =?us-ascii?Q?Anj8Zd8aIqYDAPgBA0OdFMjxJ+kuIgcdj3WOK8NMZJTlDe99K4fG7eIp+RLi?=
 =?us-ascii?Q?0JWd11kaBozVZXNCvM2RZ1KXvjuhwFUYBIFy3iBxcByC+RBhBoWJls324jF4?=
 =?us-ascii?Q?Ka9KY5rRvyUSQ0q7ETFtRCL5YTcTjY1AoeeLMrP7GO0r1dCFCCz1hjwlmHHO?=
 =?us-ascii?Q?Z5YUftcBXgzbinkrn339C6pIrHfch7p8KHAYEoVZpbQG3/iO5HBOOAAKlAk9?=
 =?us-ascii?Q?DPIwFaL5P+O1WzNjn+5gWtBN2FOt7jy/hanKBlWhBXEe/mj7zwsjHXxegU+7?=
 =?us-ascii?Q?AikN1Cf6bchph8ttuXUMYRYzqM0dymZlsenLCrJkX0knZ/hUl7iH2v2ZOlQF?=
 =?us-ascii?Q?vkUOtxTKj2gUFsEQKVjQX14qF3TCb1CDc31q5yjWADJkOmz84HFEh3NqNLh0?=
 =?us-ascii?Q?UTLmSrv7XX9CdABoQ5RmvPix+SkLZdCg8mrtoiLGFsyn4vB0kgpa1FuQ1n9c?=
 =?us-ascii?Q?W/SlkJHs9ng9UBSAbCLZx7Xt4y/zp9PBQDFEOCS7WTCqXUKJYzonbjSd9zaD?=
 =?us-ascii?Q?3k/gb8Ja9FWGQ35v+eICnR3Xdix3kbg/DcelWTGmFW2QINU8tKKShMML8wNI?=
 =?us-ascii?Q?4pZuigWbg+gH6hYZwv+JnEK5qxzqhEgNtbE3UTKGMKEPSBkjrkpVjU5/dpwd?=
 =?us-ascii?Q?4vCce0U6FgciFo52gOQgRXryGXNiqqmo4m//UOF6irJnX3EJT5BjlRAyPUMR?=
 =?us-ascii?Q?GxCcHq6c1lY9Jvv4qkxnkhuKoFdCTn2nM8RoWsPyyk2y7A7C4QOJaJoAqXAX?=
 =?us-ascii?Q?j4x92y47Y8JS0xVAbhaB/MsZ8klFFHQQoayudqykXwI+wBysWaOKZuId4LCG?=
 =?us-ascii?Q?14KgGxOv13qZpBSS1LVsZp6HfBscrExvDPG7/ytpHnjE2YVNHfpc2QGuHoNC?=
 =?us-ascii?Q?EGHxu+KNhNSx/s0yxFnt4/IYqrvScHqCtajoDcfA70LVPDXKiYuLm09+BO/m?=
 =?us-ascii?Q?Fw/70z4eOv2Z742YDcctXhBRptwJ7og+fjF6OQsIpo/p6d9WGzS66l2VFGrG?=
X-MS-Exchange-AntiSpam-MessageData-1: y6aJxHJQkb8uBan6bwc3zU0Y47BEWcQuEyI=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19f4f275-06ce-4781-b25f-08df4ee0b7b9
X-MS-Exchange-CrossTenant-AuthSource: PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:51:57.3869
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2TTHSK3xelaBBa6UL59TmVzV85c24dwXKb+GkxuRiUI9rLMuEdnSgCRWf+qmlTxNHXGfaRqwK6yxjhJ9nLQXlUtaqEe5VgOMvdYs+qDchqQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR10MB9321

The test jobs need them to keep the latency history of the long-term
runs in the S3 bucket and to plot it.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 ci/Dockerfile.lavacli | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/Dockerfile.lavacli b/ci/Dockerfile.lavacli
index 58f3cc2..d67539e 100644
--- a/ci/Dockerfile.lavacli
+++ b/ci/Dockerfile.lavacli
@@ -14,4 +14,4 @@ FROM debian:stable
 ARG DEBIAN_FRONTEND=noninteractive
 
 RUN apt-get update && \
-    apt-get install -y --no-install-recommends sudo gettext-base curl jq xmlstarlet lavacli
+    apt-get install -y --no-install-recommends sudo gettext-base curl jq xmlstarlet lavacli awscli gnuplot-nox
-- 
2.53.0

