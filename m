Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796992784;
	b=rwRU940cryvEO9cmI2DH0IRzRqh2BFlWREzPcYu4A46HxIMfbaH2Rj/lMLlHP5FuGrSF
	 s+/JoV0KJ1ACxHtFzzzHwlm1JQ5Tj6ziD75cm8m25tDyHl3sngSlCEHb8jz2VkWhKfpIs
	 TatFqanH/uG7HfPSThiBnpElhcKWZ+8xUEennUxePqJ/DQboVWyg7XnseUJm09EdgaS9K
	 ct07JGbGniqd18SJfBtWi/ROPpaQzeDFS7KgsP6bNl14+3uC8E5RG67dRyOOnEUabqvKl
	 PJDaQyzbIbHzyxKAuIlBa2hU5QT13efUBaf6hyZ28jr6RBgoW2gAGRZZrvZGzyMO3zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992784;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=k23kDnfLLtkkwHuWnhfCkf982xE6CziL34Jg0ItVv0A=;
	b=SPAi8vUVHLmDxCPUnZwDWu1pLsTv7M0s8PZXJrOiyu7dFBUwVR15fAscCgyfOyMtMImb
	 oNv7cIpIh5cV3kBedrpaGdwojWi0DtqyWYJOSnVVNlFrnXQ7rhZk9wCyzZl1z9Etwg66n
	 qlnYeX+x2QNiBPAqDJzZOKyq7N5Lp+0eU/t5tQGmhQq9Wy5bSryl+zqC/GG2fzbo+wtHQ
	 oIt2hW+3PIk2eLwq3M2yEplDtPgR1SHd6ietgeKhdmcJhA5BI27m9v8nZXW+W/O8St8E4
	 CEjh+X9ra/2m0oBik8UC2jBK+GrIWKk74cIUQvBqkQa5SlQJtdrPQhFpgnXpF3Jlk1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b="H/7VSeFK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.40
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010040.outbound.protection.outlook.com [52.101.84.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988E0606A68C
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 988E0606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=H/7VSeFK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g0hPYSSJ8ix43CKmxDUxLx+AqJuVE1D1FjFQbZOnR0+uBAI/8MSwiISBcRQSCR7moyHgenfQZrcxIyTaQiBCssETvTd0jO8esfJ0NTmEJs3U285X2es8IkwVk/S21wzNOa+C6UP5FxICN8RhHo/As2Jpa/AKU334FLk+joabwUjaDRy6eROqJVa2mHIiBUeAv8MHPeRi3QDi45+vkrez0BA+47gV2JGtLmRm5LhxiMtmD1NY6a4ERm33k/5WyVM8n0byR8MOwQbSS4Df4ko4ZVih0sDTr4hicPRZ08o1JXHIJBjnqP+z2HX3aRmOK3T3Pp+/Po3jtg4xrbSU2DuLuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k23kDnfLLtkkwHuWnhfCkf982xE6CziL34Jg0ItVv0A=;
 b=B+RXES91Vdpxe/OOP1kfDugsFGmCyZBg6GfaJ8uJdvNZwm+bzU6Q9AUqPpAOznvskk0S6DhptjvdQNG2H32cJZv8butfmTyCR7xX0HUp4VCXWh4hfOo+X61ZxB0qnHDPNwVxmpfqw2p5XDHTNbn6X4pCAbtssUqR/kWfP1mDAZLHOTuRAUSl2z4E/F/XGukIWtCnA6iA8NWYPkn7vUj10HPyNTGoqDOcJcqLlgWojQtIcjBDURUUlYNzSHns9FQrIbx7l4AkA2IXjRwXiF1wUVKUX4+iJPXCzopzIF3vumgCI1PnMTPaMia/LHXeNviNsq5ZvTYyD1FSCccX0HZHaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k23kDnfLLtkkwHuWnhfCkf982xE6CziL34Jg0ItVv0A=;
 b=H/7VSeFK2bvfelKjRvsQ5/rgm6AdCJjRMVFNKUt+qDHgV23UgiYJaSHTW1PN5hvLm5xz3HyPh81e/D6GRSrE+GC4eOh6ppkdQ/U271XxWsf3S+6UhVxlxb5iB47I+1Z6oG3+MnRvzLN9HT7huExHbl5ohwqn4OwmfBdOwMgVvO0xAQwX74YCD28nXCEI7zKwSIY9nYg/QQMe2jiVvPJwhvytVTkeRH10EHZrmXqGHj3jIvsj/np8wRskPZS7GStM6qxMcNoRjJ2j9H5BWM2F+k6lzfMZ9h72hQPe5aBX7iwyYMiVSsua8W2JPYZNh4VAEDTqL+U1VhYEIxhqsX+Eaw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by PAWPR10MB7247.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:39:32 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:39:32 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Quirin Gylstorff <quirin.gylstorff@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images 5/7] ci: read the sstate cache over https
Date: Fri, 11 Dec 2026 13:39:30 +0100
Message-ID: <20261211123932.568075-6-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211123932.568075-1-tobias.schaffner@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0018.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:71::6)
 To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|PAWPR10MB7247:EE_
X-MS-PublicTrafficType: Email
client-request-id: 269b8442-603d-433d-a174-a60e5920dfc8
request-id: a7c69c83-18a8-4ada-ed69-08df5783ce62
X-MS-Office365-Filtering-Correlation-Id: a7c69c83-18a8-4ada-ed69-08df5783ce62
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|10070799003|23010399003|366016|10067099003|22082099003|18002099003|55112099003|261028144727099003|261022113327099003|261022115727099003|261026130827099003|261022105027099003|261022075727099003|261021130227099003|261021121427099003|261021123027099003|261021135927099003|261026140227099003|261026135527099003|261026121527099003|261102123227099003|261021133027099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	LpjuOVrk1s4xZrT21icjdW18FcxPtyxLbH3HpL6Rcc1Y7/SLOwV4zH+5A5l4IlLlauj6SD4RJWM/+iBp+Kjwhtemzh1XS5urdChezovlZD+pisaHOB7/kHOnh41AhBgm7PrVGVFRZQ200/fWM6iApg4IQ1I6Z7mkhlhiKheshtujMhHEGkTNN1iwbj1pmYulqllfit3fWtXbunUK5QH8+Il3l9NLHVwEk5MAUGu4fKlNLMWaE/N1DLzN816BtzRMhfWuAbuc29DNXTpaJs5sZjvhiXNAiSY6QVW5HWKFSHBztigFdWoDu1/WTjFqIsNZxLsq7FCPNC9nbZHvrfN4z4uVETcxVrI8/Q3oJvWQHCdxJBoBLqUgT7CEqwTuFHqIswpV9f54EWnYMGZ42eXbROB8FoJez/N1cQiR9q4KRaJV9E6hgHI456VcmJuBVGKH0E3lbE6b9F+EidlWXfFjnbF8LFRodMnakILORfXzjnj8keM0AASGLM99C4g/Mc/QU5n8O+HOR3sx56TcZIhvPKLzT6cNTsJKV8jfGjsqOCLWer5jBbfq95lVnFW7VVau2ZJC4yONeHnQOwsj+TFHXnn8L0MSZEjnzKa7pcfLuJo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(10070799003)(23010399003)(366016)(10067099003)(22082099003)(18002099003)(55112099003)(261028144727099003)(261022113327099003)(261022115727099003)(261026130827099003)(261022105027099003)(261022075727099003)(261021130227099003)(261021121427099003)(261021123027099003)(261021135927099003)(261026140227099003)(261026135527099003)(261026121527099003)(261102123227099003)(261021133027099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?N+eR2ej/O25yFVU1MNLWyf8Aa4j/viIeIsVshaA6YkiTyh4/YfUukFOSbSXT?=
 =?us-ascii?Q?NYupSpDCQg+qswlMnc+agDarpfWeJdRmt2C2rUe0rvqZ3uuOuOdeeAiQUOg6?=
 =?us-ascii?Q?eksSkcPUHDmSQFVzfcjUALa3cB484xbPXjDVhmbMWlH9EK1pQ9ljhciQ0r03?=
 =?us-ascii?Q?ipFrOwKAiWCr+wz4LnpW5zkW4EHKHKN7CVsNcLCng8V9Mwl/aUY5LqHT7+Z/?=
 =?us-ascii?Q?HSq4mskXkVqwsLXSoczf9PYy8yFcvk3fYJP+roUE2zcDozG94ewU9K5vLlEK?=
 =?us-ascii?Q?fR9E0GNQLDkjkuUm4peWVjRPUBWWFNaYkQSTwRVddQN/Y629d9y0EiLVkM8P?=
 =?us-ascii?Q?ItiSiIMLOhjVbtXw6NqnKA+CfoeV4Lvx1Byf2a66K5a/dOdQIDh3qtm+wx1q?=
 =?us-ascii?Q?MNJFFuKvxX3zqBfY/lzEqdtm4wnE2RrfFO5XO2Ab2J9XOpI5wex72ARGG1fn?=
 =?us-ascii?Q?OMGQAVdAXS2dP2d2mg/l5u8VA7NUfa00iOlaVm9BTNkEmdcemRMpdlnpz3H5?=
 =?us-ascii?Q?U6UVEgqTgffUKxkXVveKmOh4q9Da76hrpHdDx8DHIv4BiO4tiaGqAS+yP0eu?=
 =?us-ascii?Q?1a7owmgK/GGzKnUD73knuYOCq9MRQaGQGZ7v4im9mhmF2LKwbyxETYNnkJ53?=
 =?us-ascii?Q?X1fUgP3K4Z54RtorCLeWX84elh0EqXhom+XtDUjRLioMPTdM0a5MEbxjEzBD?=
 =?us-ascii?Q?wpLxwX+284TlPw/+p7JZHm2BgVE2iOwtEWRteEBO3HXyjLdLvNq7QoAhEXA1?=
 =?us-ascii?Q?vSsEOemzHq6MbAGcjXkJihvUxjkHc55vMCdNU4HEE5Pi5gnkjm35lspmYHiQ?=
 =?us-ascii?Q?XqJplbAjByDd6RRsFzTyvqFkSjvsgxiLyXj3bGRVtuLRvm6pJ64qd9w5FqLQ?=
 =?us-ascii?Q?m1cct8gGop701HtNvQdbYF9GVDRmMIGFESrCJal0NicokFQxwRQPCKa7VjqV?=
 =?us-ascii?Q?qMY75JmQAMBqd0fq6UV3EBNjDXM/UVf+pCA/hAg1HeY7u/0KRQMDMdt7gk3C?=
 =?us-ascii?Q?yGZRESxrC+PdPQgtk40KPBq9ZXUCBkqmL+gaDy9JJEHaV38rClIPgMEhoyjE?=
 =?us-ascii?Q?hz2NwRe5XOSch95+14z7aZuG/tWIW0aravsLzZpj10WkPC52WVm85KlsjoB1?=
 =?us-ascii?Q?qchvoNX8lvKgb/HC9hJdQF+/GdiZYcm8S12o4PXya+xqi0eJD8v0fzk3x3Ma?=
 =?us-ascii?Q?ezzSygXSBz8GsJv5fualnz+lBGBGyxxupQuZe8RFDnDcXV+eKW+KrCBIDxry?=
 =?us-ascii?Q?EQMki7/MkbjrVArjXzchW4NZ+E8p2Lo34ZwFey6h6pQmgbhuZEppByU4BTvh?=
 =?us-ascii?Q?GTK3HwpEaDXyk7W0MTmZmcPvPq+OsKdUv+Q7s9txlC5jcJSy3FvClZh+Aja5?=
 =?us-ascii?Q?BC0hqkhMP2+aFQy8YbbxRiQ80lnYJW9J6SqzbPxoIoL3avR1sZhMLOpfuFr1?=
 =?us-ascii?Q?IZ7hHlFKTee6GbVVot12P8uzhQxZMYus5hNCvadU760FoQ4yShmgiZaR7N5m?=
 =?us-ascii?Q?bLiX/zqjAabto5q1kodfw3SBZNScz6QlbmrPHgWJrPA79nnqocO9JJ0wTJmx?=
 =?us-ascii?Q?zG9beLLYWtlBnT7mJpJapcvL0myssNA7Uu2FYYMbF0VQa1YVWuLTQZQmr7yV?=
 =?us-ascii?Q?r6CPevPZvLElbwl5KxkJBFPARsGo7tmJdXuCYGX1uz8qW2wZUPRyRttA6ePs?=
 =?us-ascii?Q?Ipsup8eNBhQhzOObWwKAStdG/ti/BJrPYQGYZetiRqTEA3mDLEOghVOMt7tJ?=
 =?us-ascii?Q?gozKKe3300nfXQglBA7zzSmwKywcSRdWy5y8/qZox5O13q98e/g/4n3fRJle?=
X-MS-Exchange-AntiSpam-MessageData-1: JlM4zmiyue9sLQ+gCMKidvHRZDkQykCRL08=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7c69c83-18a8-4ada-ed69-08df5783ce62
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:39:32.6720
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zHOJsA/AQvBcrpDILwzIoEVAV+Jy5xEJZIBoZNy1zn2Ew3LppErOBkV3UwNysekQ3sCCAIsVlEDwzUk9Wh0I7imnc6k1+1BV0Agx7JEZitQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB7247

BitBake fetched every sstate object from S3 with separate aws processes,
which took 20 to 30 s per object. Read it through the CloudFront
distribution that already serves the build artifacts to LAVA, now set
once as S3_HTTPS_URL. BitBake then checks and downloads the objects
over https with reused connections. Uploading and cleaning still use
SSTATE_LOCATION on S3.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 ci/lib/gitlab-ci-base.yml | 3 ++-
 scripts/run-lava-tests.sh | 2 +-
 tests/README.md           | 1 +
 3 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index 54ee392..9b3232b 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -26,7 +26,8 @@ variables:
   TEST_MAXIMUM_LATENCY: 0
   TEST_COMMAND: "xeno-test -k -l 'dohell -m /tmp ${TEST_RUNTIME_SECONDS}' ${ADDITIONAL_XENO_TEST_ARGS}"
   SSTATE_LOCATION: "s3://xenomai-images-artifacts/sstate"
-  SSTATE_MIRRORS: "file://.* ${SSTATE_LOCATION}/PATH;downloadfilename=PATH"
+  S3_HTTPS_URL: "https://d1a54g2tyy2hl.cloudfront.net"
+  SSTATE_MIRRORS: "file://.* ${S3_HTTPS_URL}/sstate/PATH;downloadfilename=PATH"
   SSTATE_MAX_AGE: 14d
 
 default:
diff --git a/scripts/run-lava-tests.sh b/scripts/run-lava-tests.sh
index f8c070a..a969383 100755
--- a/scripts/run-lava-tests.sh
+++ b/scripts/run-lava-tests.sh
@@ -39,7 +39,7 @@ get_device_state()
 }
 
 # S3 artifacts
-artifact_url="${LAVA_ARTIFACTS_URL:-https://d1a54g2tyy2hl.cloudfront.net/artifacts}"
+artifact_url="${LAVA_ARTIFACTS_URL:-${S3_HTTPS_URL}/artifacts}"
 # public master
 lava_master_uri="${LAVA_MASTER_URL:-https://lava.xenomai.org}"
 
diff --git a/tests/README.md b/tests/README.md
index e7a3c00..2a1c941 100644
--- a/tests/README.md
+++ b/tests/README.md
@@ -117,6 +117,7 @@ The following variables are used and set by the CI system:
   - `AWS_ACCESS_KEY_ID`: Key ID to use for uploading.
   - `AWS_SECRET_ACCESS_KEY`: Secret access key for uploading.
   - `S3_BUCKET_URL`: S3 URL where to place the artifacts (synchronize with `LAVA_ARTIFACTS_URL`).
+  - `S3_HTTPS_URL`: HTTPS URL of the artifacts bucket. LAVA downloads the artifacts from `<url>/artifacts` unless `LAVA_ARTIFACTS_URL` is set, and the builds read the sstate cache from `<url>/sstate`.
 
 - Build settings:
   - `BUILD_OPTIONS`: Optional parameter. Used for triggers. Overwrite to build the newest ipipe together with Xenomai or other combinations.
-- 
2.53.0

