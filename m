Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797866702;
	b=NlK8kRfykWg9LayJ/ewoeV/uBEH1QIF+HgO+o/+q8ynHK0ug7I7D0DovktBnxTbRyNWo
	 U6rcTHkXFEeqfADL08YhRHipZrLj5EAVUP+jFNipsorz7nIZE8YUvFOz3POdjiWbIayN+
	 E00y09pIb2wmAdfo+zxU0hoZQ3wqxAovrOY+lal/cdIPS4Lb37oJe4bnZMwcsGo3g2Lnr
	 7gIZB2BCgD/sYm5kfK8ka94eO/LJUfbaUETzEcvFjErxacc7t9GHAY8TKlTWG3s+0xilB
	 Rku56UNJ4sH3OGYnbBi8gG9WlJk/pOmGYMDa/cAO11y1JO3R7rUeYc/YLYscvtpnzZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866702;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=TKH6fzR80fbH5DG76IwLbJW3CASQ2/yM2+Xu866l62Q=;
	b=32azZ0u/dlNh1zi/T+L096WPq/ekP5vC98lwqEysF5qHrMo1m3sceSaghSxXbccjfbwg
	 cyfOoRRP4snkj7iMGfNmesdIEd0fOfE/brsk4kAxGLz1CkYZFMqVxKqHgzZOh+Z9sQCgX
	 oZDzbaVz6T65EHqT2CGyBdKiME20zb7s3ULazlJViHsC/nJ5/zOya3xPPB4UqKYelreOY
	 xfCSboAJ/s1VUl8TYOqtMMVwXK8ljOZt6JenSrFEna8RoTAxJ4bC8yc15Vz7BIesQufjm
	 N0WAMd+kApjxBTZvMRxkrBPjYnBiohJiREVfoKgBze/NB7tfc/pwWfB3IOWr/qSPsyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=iffv0Xr7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.23
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013023.outbound.protection.outlook.com [52.101.72.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEDA606A337
	for <xenomai@lists.linux.dev>; Mon, 21 Dec 2026 15:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BEDA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=iffv0Xr7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vmLKqP8a2yGGf21m6TqzyftCR/afQt71yFgxi7TKFK9IgALkM70Pr7+TWt2mhQToPmgvsE9vSCQVtP3DoFyR3jzji7yDRMsvoXOU7RHsP2QAJdKqhye73L3cGFZ/tElIk7qwYlDOkSOArIkOSq2ZT/u9CHbFUN8CHRb5yfxSmqbz3JEAmGUXSzXz3OxQ9ck5bi1ppJKwD52QPKpWUhRVNXEfZ3Ye3PaxTmWOCXvysMq4ccOe5p9NmuuI4ft2ITi4vtcVI1mAtjtxTMVq2fmOUn2chNq4JLFtFSmLIYpJEkvMkSwYci2/2oJZ7eZ6Iy7Z4AuqG8o1py4ALfWLn3Ap+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TKH6fzR80fbH5DG76IwLbJW3CASQ2/yM2+Xu866l62Q=;
 b=aXZN5nldZv313g5gck//nC8aqrB6dB/NC8TP7FlY5yN2cUyhXOCtCdR3VvapHIM5ipOdkKITf8FWDcCDhRzLJji4mCb8EA3asy4cII0FWQjiqoX1xhxLv7VaUkhJrrVcG82I/xRsh4v38SpgBm1lp8UtfXk0XaC8goFuqNkYc0oxRvpPRNaNnB1P7HJek0aBsm2eBpQ955jD933aHhsiILDT22K9Rh+7/66M2GeruUp+qV19PgDdYICR3zjGWjiZ8hlya6QnmHGkt07CBgvONwjaQwZc+XvXZdhUfH9acmW0G9k/q7OOmrAYyclzRmw634hkUR1jL8Dn0Ej8Us5YUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TKH6fzR80fbH5DG76IwLbJW3CASQ2/yM2+Xu866l62Q=;
 b=iffv0Xr73magwFMJNXuW+0DEQ85PpELOuruL+y0q0SkL8oWks6DMtLew1GBT2UCwIh+V+aWirRoFqSH1ozPlXemgk1THSzBwp40IBBDPnIa632Qj0X8/cJa47xIR/bk69X/mQmq/h9yTRDAJAN5WOsOnMWaV8XFrL8CXQtlqTV8FM0thaCaLQ+eiVFMFwV7n6Zb7bTJ2CrndCSKTtLgJRIJUQEWk4o+XhLgsMFI/ER9G8q5p7UM7Y7c0dyFv1aHXcQO4ftOINOu4KLrHsN3kQtX9JCL7GLhn6v4R/uzhjTIM55dqg2pYjGnWz5NTugh9Eml4YULqa2EVXhH/h7r5Zg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by GV1PR10MB6442.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:24:59 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:24:59 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [PATCH v4 4/4] ci: use correct sstate location
Date: Mon, 21 Dec 2026 16:24:51 +0100
Message-ID: <20261221152451.899315-5-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221152451.899315-1-quirin.gylstorff@siemens.com>
References: <20261221152451.899315-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0085.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::10) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|GV1PR10MB6442:EE_
X-MS-PublicTrafficType: Email
client-request-id: a17edb19-9c33-48b6-8dd4-aa1eab0fc434
request-id: d38ebaf8-32e3-48da-4709-08df5f76935c
X-MS-Office365-Filtering-Correlation-Id: d38ebaf8-32e3-48da-4709-08df5f76935c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|55112099003|10067099003|261022105027099003|261022113327099003|261022115727099003|261028144727099003|261021123027099003|261022075727099003|261026140227099003|261026135527099003|261026130827099003|261021121427099003|261021133027099003|261021130227099003|261026121527099003|261102123227099003|261021135927099003|261009223327099003|261009220027099003|261009221727099003|261009223027099003|261009221227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	XYOzJ8kS8548TO8LqINL0POOOhWqX4OfyK8BLfE2G4G+m5mlQ4H0n/LLPeDlR3o9+ZULxHk6W3GiSTmp9tQWX/CvMaLtnrAiMyXlkyR+005CDkJz+nmexp+/lYPplZotmnYKspZlU66RJz+S9v2SGDy8PqZONQp4HaBmscFICjbO9PMfci9f/8KQaGE6ZsjOAqf1oH9Z5Pmn9J+9eIEYp1cO9Iy1ZJl02r4p8DCkp7P6l6kIAsTh3/yrv/ZaQAzD4OeXvt7ojqhD74/4v4YK23qys38QQsBiNBfeKyni5jYIEu7BABGXfMyqzHASKkuYb+yl7hldrsEK7afFFvhQZXxaWu9p8xNyDWWEvdK2xCtOfVgtMBFvkawpmQOFGbVCJfbTFQh0FFDuOrrymsL6B9aFpq/uIq+jtK5iAUD2uDwE3DjyGIFxc+DdIZ39xF3dDBkDcGDmvzxVwRDn4231LC/2MubqIniw6jTjjkA6fzxwnPLLofUm4wylftBazIHH7rC20A3jYkCbXqeB1OmwlP7yR9CuqKRt0plHhlTuA+0BlF4b6UvaH4KsPESYZCFJytM3FgcQxNAbgEBv3vq53HMCk/KE6CrO5vOCja5AG2Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(261022105027099003)(261022113327099003)(261022115727099003)(261028144727099003)(261021123027099003)(261022075727099003)(261026140227099003)(261026135527099003)(261026130827099003)(261021121427099003)(261021133027099003)(261021130227099003)(261026121527099003)(261102123227099003)(261021135927099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009223027099003)(261009221227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kzCxQIHCIyIHGElGfbccm/ycfxAajJCG+Cf/w3XMPoNAiEgm6zv6a7pRX+OS?=
 =?us-ascii?Q?jUDol16FM2/LEglTzqCBqgCCm/A5adfbrRlr9OQ7nEtD7LFUkTI5813nMpCY?=
 =?us-ascii?Q?PpVdDCdKDWtqTTNzHjaB67QDaKaVcpkDPhKJXTnuC6JG6b8RraWHmcVGsPD4?=
 =?us-ascii?Q?jq4sm+jTSBvVT6v8F27Jj8lyvutKKA0Jy4wyQI/YxVjQWck7a25OmAmnUUqo?=
 =?us-ascii?Q?W+erIBwBaiBKhfqswqLweOwENrjtd0e02YSHZwwhtttr6A55w2GEm2H4O4t5?=
 =?us-ascii?Q?5mBOpZxTCkbTOzuw8NsGmfztKLXN/5BwzB+WpIjFH0qCbztUNy72UqCHnGti?=
 =?us-ascii?Q?+SAD4dS80XxYsCtatlVQ+NP4Ne5VAdncF7UvCd5IGxnQvutHikeqf9OpXEhE?=
 =?us-ascii?Q?D7FQCfbTqASYeJxGVnFOLugYndSnw65s0dxPUz1i05GafnKwmRUdiYoverWm?=
 =?us-ascii?Q?DIA8+tCAuxYqYWdBNmw2bF4uvmtoJ1HHBKQ/T0culdzOX79OkyQFai+otNF4?=
 =?us-ascii?Q?WKKn9vD6krI0ZyW21okyG9quakasG6iXQIhZVYrMkHA/ctiPp+CJqcf5zJuJ?=
 =?us-ascii?Q?KdXIkPixArbuFwhG44vDHgJA6X+RmXj2HqdbY1a8kHHRt21yNy2JrEQ7e3tY?=
 =?us-ascii?Q?6BK1AHnNPYNHSqGfP+wDkMLuGdl0sPdTjis3po3CCwPKFUAOoEL58RMkYya2?=
 =?us-ascii?Q?9v22nZVdExFo49c0fM5ApM9gdrcaVZs4IcAhz9D6uMomw/wb+YanSRp+Y3wR?=
 =?us-ascii?Q?LctHmV8ZCV1JAHHhSPCgt8UAgyLcbp1MHARlI8BtjZy5t9du0yGOmZ0UB0iG?=
 =?us-ascii?Q?Lp1Q9qXChLhzzTYh9oSD301PG+fpj06YyWQ1CIzKrcRvXHqkSr2pPyp3OJHv?=
 =?us-ascii?Q?0Lr6YHuo6ToChFG4DMclIiIDDy/pleVTAHE1+VlsLbGiyLF3x1fdmisw3J7X?=
 =?us-ascii?Q?40qawJWwpeq3h7MKoXtDOnPq1unXggnaSeg21/VylOW+w2EH99eyCZcwYjC/?=
 =?us-ascii?Q?jwFy+yLMiJS0Gfw+E6Fn8xX0FVSLlj9muAdfjRy0cfhr7VbF4jr/TdW3IdgH?=
 =?us-ascii?Q?rSzpk+KRhhGi9dy7jNR8Oj0jr0fF9W/pJWBnUIjpFwYJObjC/RJFcvSX2/6l?=
 =?us-ascii?Q?vPzNkCi0zLOeuiQ6SNmuawZlaDyyYG8/7Tcz12H1BGFNTe3k2IkF15rkNtBm?=
 =?us-ascii?Q?dn2hDjilqhE4ZUH63qP0yObErjVzjbzejH1ipJwA3m0eb70Id5f1Q/IDVKnY?=
 =?us-ascii?Q?DHJM2BDxKZvtUvZlgf1H/PlEGToImyoEIkxioT8arXm2jYhkbzqwDdFnWMvy?=
 =?us-ascii?Q?B9165d7HqTBFVqW9oXUbW5u4URL7cVa2qZEjtRRfCFu2EFmt3HY9e/jbe72h?=
 =?us-ascii?Q?Sie4XaMpmzkESnv7uYunsKKsJmZkvWXT+RLtr9a1l/GPorgxkGE7I5RLNbVd?=
 =?us-ascii?Q?mPU87XeCzlFLsv+1yFQk3uv+HA8zgaEbnGLFuWjY4fXy9tCbpSwS5fAwug0Z?=
 =?us-ascii?Q?2vjvEJGZb8F7YMDGdcRkaaA0H1gnsmZSRXa9il5/Tu5JcyvNpOYD4/HfO9wP?=
 =?us-ascii?Q?4YzCnc85TE7VIlFMm0tz/JQn1MjpKeH9IwQHiR51K4j3fHi4uT2n1VnDwZhi?=
 =?us-ascii?Q?iPws2QagZNmpJ8gGsacB0sT2d32bSs7ZXf53+N441a6BtFoXlBid1iOpqWDs?=
 =?us-ascii?Q?hib4zR3BL+lmIjp5MjLEKKVnuyuMiV3T4fbAgcKlfuDe+pQ6iesDvY6OzUOn?=
 =?us-ascii?Q?soH2b119xau0kpZeAeuEBqmxI9EjtHw=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d38ebaf8-32e3-48da-4709-08df5f76935c
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:24:59.4551
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k/+2Bc9poNh/vIbHwyt5p2Rpwh+8xqRL5UCmoexj8myfRIgMZsg66zfNLdJ4jyps/qOKarK0Aohii5U1RquXzzKWGXLyThNcny+hE4tvklw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB6442

The sstate location of xenomai-images-artifacts is not intended to be use
for sstate. The bucket was intended to provide build artifacts to lava and has
a retention of 5 days and will delete everything.

The new location has a retention of 90days which should better for
sstate and also with this change all cache artifacts are in the same
bucket.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 ci/lib/gitlab-ci-base.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index 89114a2..42d855c 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -25,7 +25,7 @@ variables:
   ADDITIONAL_TEST_TIMEOUT_MINUTES: 10
   TEST_MAXIMUM_LATENCY: 0
   TEST_COMMAND: "xeno-test -k -l 'dohell -m /tmp ${TEST_RUNTIME_SECONDS}' ${ADDITIONAL_XENO_TEST_ARGS}"
-  SSTATE_LOCATION: "s3://xenomai-images-artifacts/sstate"
+  SSTATE_LOCATION: "s3://siemens-xenomai-gitlab-cache/sstate"
   S3_HTTPS_URL: "https://d1a54g2tyy2hl.cloudfront.net"
   SSTATE_MIRRORS: "file://.* ${S3_HTTPS_URL}/sstate/PATH;downloadfilename=PATH"
   SSTATE_MAX_AGE: 14d
-- 
2.56.1

