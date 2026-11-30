Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043121;
	b=L1k8JjzDJ3ZWE6w0Jkv8zHoXiqFBen3BwW6ZXszkaw5fexY69IFWVGeQxtCp/Yb0G0kq
	 5SwKcl3wxjVgqxJ5l2aw1G5IdsRVWYSjk+S0/2MUrKvZFO0eb7boQ7gVlVHnaonaA2ckV
	 Djvk8Vg+TdAMVfWSFc473C1S9C4hhNHYGufd3RTzdjxiLRyhKCHMzoHf7QiMqbUF3zoVT
	 yGjHXlegenW1uN02mbSI1wcrm6QXWM26aGpL4O3MaobXhpd7gYoVAUpZ7OwZCZkDyMpDJ
	 hIKV4lLsejsZPZ/1eHCPyine4VJGl9rv/OkMDXC6i6e5nWqOL4uEv/ADiemKJ5FFXcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043121;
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
	bh=9LWTezFSI0wOWMXE0LhytPfFTcGFyRZWqZFU4CrkQAE=;
	b=dcqenAI3N0D7WJT7isRFquZMXWnx6Uq4X8mbTp6oQY3chg8kkQQURwJm0vD3Nr4s08E0
	 2ThMFg90i/slE8xenqTvOTnOIMrhfmSV/aNwtf6Duwg2pWo6lrma5g53wSYB34Txsi76M
	 OmKSf1RcKaqtNE2hx5ovzH9n78i0mohzTgFfTEoO4Whv4qPio2n7R9b2eSPyiox1+1zVV
	 x+oeCxqorVS+Mt3dzelimoRVoqPkNzlcvz9Xvppv36Yt3w4223o0sWaKTfL89+v28OOQI
	 SOnshlW3abncyGvzsMJhNnS822zLnftGjcIun99ZosmuDB4uItWgUzKCz0OIRmRIiuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=AuuFFSEo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011008.outbound.protection.outlook.com [52.101.65.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDCF606A689
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 12:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDDCF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=AuuFFSEo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NmwAAtXKPbZzNdT60OU1wVTD0TnJdEUQiSzA7plcVzy929bRe3ziiYO63pGtjQOwEyOe2edAg+z7pY+uTelYutZAUhbSJov3v836C5r+cgq2moh85RaRYCo1mvl9LjUmjv9+4IRTIHxAgUqVmUKtEPhbDEKcrBjAfqeWFkAETuiLT8pZoNRNdcCvJ4GZSGKFz0w9dXfxI1nx/KYLQSB6prMZk5ki18BD1JGrDOlwEvLQtuwtQwfhimr+I7+vAxP9TAmSN/Ng6VduDXTch3sr2gfxVTMFoAPN22rVj/BnZ956n9+NtwHV+hcSRLa+OG/j/qDRN8sZgUbxF9ZGr8oGPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9LWTezFSI0wOWMXE0LhytPfFTcGFyRZWqZFU4CrkQAE=;
 b=LIOq0iTkzOp8gpFojdAy2DCkeQp/IecL2odyqOs4C03kilJBYrGNhZnWq/UAWvjT0H6poAFGHUAfT0bdoeLxwhHa+KYnwaDMuKTwzkk+1NtsFOsclAS5s0ZMtgRAPCDcT8dlK0vbHGEuSUnfY2NoDq5L7swvU1MNJ9Y9c6+85Xt8ukP7mklVxfDy2uU/kyst3zJUagL+Yr4x8aYk1iYa/He85O7oyCURg3FtAR7v8dW1C4BR8KLIDZeP7L8y5hB6IoQwnGRbE0I3PdBWne+7VqozP9h98nUuISGnHYbf+buyQc7DLw4kJaFj/77KIeP1aKTzP/kxOQ/azH5BpfWFgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9LWTezFSI0wOWMXE0LhytPfFTcGFyRZWqZFU4CrkQAE=;
 b=AuuFFSEoCH8lUowXqJwr2590DPqNs1mNeslU07k66VD+m14R3cTlj7kZswCZLK6KqkGr476wdBlt2CpjhV1NuAKCHdBtcaZKjHIvgHZmyeIl+D81FmjjxpklGRmitkaKmkZloN9mz9U+4UrpBZXRiD+U1nwteVBzldNlRaOCttjH6A8xs5f+7ABWTxGoKvcCYZK4NlW8QvAhLxTlB+Bd82ZkeaLjC2QiisP07A+/muEoWqZXz4bVYkGDcMH6HrEd0ISuXibdf2O1BwLCwRF4oQMPkeEYellsqZC+aSM2oJYntjW6I9DGlR4XrBFm8Mzo4gqocgykqPLI0iDt/Hm/zg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:204::20)
 by FRWPR10MB9321.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:d10:186::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 30 Nov
 2026 12:51:56 +0000
Received: from PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::cb59:4914:5780:9cbe]) by PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::cb59:4914:5780:9cbe%5]) with mapi id 15.21.0688.006; Mon, 30 Nov 2026
 12:51:56 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images 0/3] add latency reports to the long-term runs
Date: Mon, 30 Nov 2026 13:52:14 +0100
Message-ID: <20261130125217.1391611-1-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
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
X-MS-Office365-Filtering-Correlation-Id: 777ecd0f-4eb6-4508-c266-08df4ee0b749
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|18002099003|55112099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	KDnXpo6QzOMAHsyh0keowzzK1cMpEQtuYhnSHYKgs9nbiH+CsF7ZpoK+qzRYgo34qrxp48fpdRFJ2wtPnCU5RvAXttqO3IKy0JTIqa56j2+IXgjMj9DEJc7GJG04sLukZApxMIyCeeB8JNYIzNPYt8+mnNJjQ0yE/VlnTGYl1baWbsltDdpMbjHdGo1IS+w7vo68+XktE8D/0hr8tWCzna0FYeW6SSiNIOjtevLh+q0OLObwZ1wEGZ0uHQZKygqaKGFz/lKTv5mPa3Ed2SC0YLEb0ZyI/rqMjCG5nmj93FuOX252MpsOcxlhwvx0jQbTIo6j5OWZ1V7bUibuE6NC7mEyyQuIvB1lm9F1WCuk1R1JsC0WWLtiGvmFL8yiQwPZDEAmk/ojcq90Y9zl76hhfyJuB8YqLYPZH03uZoqsBu+kh/9m7+4Tu+Vs9dsxdr3tdnvrcJ08YSJ9aoJJU//ryI85iiRfNQsPEvGNfALkBbIRfpgkuaPUqZnYXoc64E5qhNXyOUqXuIYKc93aI0a3sTZtFBbx9CV8kI0vnT4jVlKlZeWgJu/9Lvhk3ZTlYgrVRqePq+afKO89ctKEZEMSaMWQH/m8BUDm1uYdj9Je38fUbQQrHLbe4hZJi0uVoOV/FYQLZ0fDVYc0Ur5LCzDuTUKlJCXCP6CB8EKTTmyUYak=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(55112099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FOmANHKMzp6LCvYr93MQTFXAKiCxinBER8B+hjc0mV++FXytKS7NDgIMYLRk?=
 =?us-ascii?Q?qKH+44ATB8Hn+P7vq3D8I8lMHgmidQ4FW+vr2Glc61Ositb+fE832Fxgv7aK?=
 =?us-ascii?Q?aIHcXKCOtOE0pA65uwn7z9hLnl3Q76ofrmuZGZ60kOy8WUQfuQqZZdfnOD4X?=
 =?us-ascii?Q?HcUzS7hnLNvB6qu2LCzDS9vzKWsG4ROb4vONCodE/m7Uue/Dg6Xirz8Z68GV?=
 =?us-ascii?Q?to0T5Yq2edpcdDzp9LFKgzv6cvfmc1voetHxhULxQWo3XicdXfI2K5C1a7AV?=
 =?us-ascii?Q?Ha514YHo394Onfju2tHTlG5ZtJ1vqGoyQPnvI7HYZ7HHTuPHTZh0HK0yiaGe?=
 =?us-ascii?Q?cyYZnS/Fh63pFmzYw4KeHcdTdNB5ZuEE4JKoHdjPbqtNExdqa8Oci+78WCon?=
 =?us-ascii?Q?PbwrC8En2gp6AZWlrDzHOsBHgTanWWJwsPjKPormSuu9Jsph2fF5kM7Yqc1D?=
 =?us-ascii?Q?bFCdvn27ZcxnSdqPFPwcfKvEqU92s25n96G2HzW460SXLcpL1B0HA+Jm/0ol?=
 =?us-ascii?Q?r+WFuKXO4wBgmyUmfeDdy8z5TvSralTdcsAUx2h7UQPjaegrt+HG5jY+jbAT?=
 =?us-ascii?Q?A/RuM1kbWI56CONRS42fyv8BJGOVmyghwbHBXelDGfc9cDCC3kPDCphOi6R+?=
 =?us-ascii?Q?vvvJrCH4LpCAOPy+Dnu57CTWQLrOcvPVdNxL/daLWgSt9TYol1QS4kx6J5i9?=
 =?us-ascii?Q?yOarWaGGrqlP9Nk2X4PnFcveeDtFJT1MQEPW+NkLNUMYz2rx8Kjwqvwfdj1F?=
 =?us-ascii?Q?46yzR+3GJFTJGlztjr0jO2kcMOUFMMdoBxuxYHwZciurH+FLAfHsd81aiM/y?=
 =?us-ascii?Q?YPDHFvz88Lck2FiCRTnlkPuW+Z2RQeptpTd1c6gNxfmI8JVax8Q7J0HyS5Js?=
 =?us-ascii?Q?giInU2XFmMnDOVmAmPYtxMI5A03PHIaDpvsPpH9cOsxeaT7Ng51jrYgUZKDA?=
 =?us-ascii?Q?excyOuAdvdccTKwmOEyu0s0DVVECFXaMTTe+IBUmVbNZoNinyhXrmiK9DI8B?=
 =?us-ascii?Q?RD3TOb06jyt3RCUOQEi4VkY2zquyk7wnCcJVEFP/st1Yy/UT5IWSs+IuHmnR?=
 =?us-ascii?Q?yK8YaIQzsh5mYbICS1/zykFpUd3S/9KC9w1ki60J2MLImMo4wYoUninuoEx8?=
 =?us-ascii?Q?rTBNcYvUf51lqhn7f7f4ZfnK2Yt93t8y8KZ52pI1KQcCZ2S0ZmFr3yI1L1q+?=
 =?us-ascii?Q?rXhLMA+rw9ErxA69JM8DlrY9dL3ONvXH8UjMshvF/pOgqn0zsbpUL6xMeb/p?=
 =?us-ascii?Q?9ZMbxgqQZbdAQDtgKMU+IorlmUPqa7hd8mkzjV8hQiIezLDk1IRB2doXB5wi?=
 =?us-ascii?Q?jhUca+Labn+3S3OMBEo++mB+L4eI7o/eTeV+xf1OMLankqBUlNIqBYOIPRiB?=
 =?us-ascii?Q?teRMQJcYD8Zg6SKeGp1YpszU8NHYLwuB4V8lLP02Y0uhO+cMbuNCL9yv4sEX?=
 =?us-ascii?Q?nGhG9uM7bl9trYTszo3Xk/k/udbqFZeg4XPJDVqaGjIH563A7f9mEUzVtLzn?=
 =?us-ascii?Q?5JVk0mzdVV5wP/ZP1I0HYmI/p0BK8RuIm4Es8S/2OuJECCijZDi59xUVvi2g?=
 =?us-ascii?Q?HkaBe1CrCZa3ARSUFd23Q2uOwr7JxymoB/bC8bQ7s6Xkwcq1aoFpmFdDlDG+?=
 =?us-ascii?Q?bi571zAjP8LlcR818RKdG+5xVPhH/J7ZfaiJTsY0ntzGH835r2mJ1RiRgdrW?=
 =?us-ascii?Q?p2bfHalCdxBpxwLm6u7Ot1f/1MXvM76d+JNK6/UAGctGx7b1mP6iJkn7B81/?=
 =?us-ascii?Q?Sv28MBIDfChGP2Zh/8tJDdc1FFNyD9ba0WTmk6DDNqTI0ugZa1ffDHSSb0xl?=
X-MS-Exchange-AntiSpam-MessageData-1: Zqu7b2ouAl3QEGlh85JqW642DQasFp5tCgM=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 777ecd0f-4eb6-4508-c266-08df4ee0b749
X-MS-Exchange-CrossTenant-AuthSource: PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:51:56.6418
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cFkeWzUKCrw2ItMdVEAnS0Tic/ijmRVWM21yTFVBMwlC14vna2NbrvScxUu5uf3+coYjjareJ8xj8oIFBStekhpGBrVJ/do15L9C6dqrtLQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR10MB9321

Hi all,

this adds a worst-case latency report to the long-term LAVA runs and
fails a run whose latency is way above what the same job measured before.

Today, a long-term run only fails if the latency exceeds the fixed
TEST_MAXIMUM_LATENCY. A slow regression that stays below that limit goes
unnoticed. With LATENCY_REPORT=true, run-lava-tests.sh now ends with the
new latency-report.sh, which

 * takes the worst-case latency from the RTS summary line of latency
 * keeps a history of the results per build and job as a CSV file in
   the S3 bucket
 * fails the run if its result is more than LATENCY_MAX_INCREASE_PERCENT
   (default 20) above the median of all earlier results, once the
   history has more than 5 results,
 * plots the history with the current run highlighted to latency.png

Only a passing run is added to the history in S3. The history file and
the plot are kept as job artifacts in any case, including the result of
the current run.

The last patch enables this for the xenomai-3 long-term runs.

The lavacli container has to be rebuilt with the lavacli-container schedule,
as it now needs awscli and gnuplot,

Tobias Schaffner (3):
  ci: add awscli and gnuplot to the lavacli container
  scripts: add a worst-case latency report with a regression check
  ci: enable the latency report for the xenomai-3 long-term runs

 ci/Dockerfile.lavacli           |   2 +-
 ci/xenomai_3_next_long_term.yml |  12 ++++
 scripts/latency-report.sh       | 101 ++++++++++++++++++++++++++++++++
 scripts/run-lava-tests.sh       |  11 +++-
 4 files changed, 123 insertions(+), 3 deletions(-)
 create mode 100755 scripts/latency-report.sh

-- 
2.53.0

