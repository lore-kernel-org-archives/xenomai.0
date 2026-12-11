Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993768;
	b=fc/NvkRw1fcqK6jVRhw/uYJzbOYK5WeUV+YNcJdieIbgKnCYYoKCQJPO2JS3MUzebEag
	 Q5lrB0HrqUgejrwkFAzv2xmNeTdApfg9je3Ca+biKr0hB7BnAbhV9D8ZHVB87DnpuWjyO
	 FZijnhMoWuE/L6iKwXO+NgIaGFzKqTieRAcx0aN9Prdgt4xDMZ7LZn2Wf4pg5fklwtcVy
	 BCr3E139PzRgoNKo9QQYuBmF/Ef0azBfgJx9eurIGbXrXYRl0vXPvEINlMaAWr1mJh6rP
	 4aWTdYnKrQbICC2BRWWBzOqmyaO0vzMXasYSxyCpm3qqDo0kz4CnmrSl6kinrMuMd5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993768;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=0MwOqT5yMOZiSEEI3Kwzzl+ajmuaBWpjXYZiRZR/pkQ=;
	b=yruSH85/1Hd5ViW2rQfbpd/Ddw4ZnNTEJyUJ3EGbHv91JmT9UZVJgh8j8HR8XV/LLV7o
	 D+ixxy+aXAdGJ4N9gaTPe9KvEdDPN/vr5/ddR5c0A6uWd+DfTGovps51OeKEFnGKc8wXF
	 E1JtPZWLd0rQWJDG5/X7Nxbd+0ylkt1khsrDrYOIyH35waT6rr/2YynQwe8FKYQ8hrQFL
	 FyRNYhIwM18cYL+fL0ZsmJUmn++g4vkXayEIS9W21z49HmH3pn/1diHnl19bdajXycwks
	 u9V6QzjFmiRXNUZOVb5MH9MZ23nveuxedwfUKHW8Rkgtwt+pIdref48CyBgrrLN/TQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=IRk56gbk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.61
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011061.outbound.protection.outlook.com [52.101.70.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FA1606A6AA
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FA1606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=IRk56gbk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dGvuDEbcJeqxyaD4mRuP/OOAlAEUKPSTsLuF8uMMZm9X6Uy8ybwA8jxZN25a3gQRmUwjwxYK9mT7sASX9zpADyQ6cBjnjrN1C1a9FDAOu40/UC8j0CffALnJTW5VewgJ15loJ20Kt03wwXY4bsazNG3pX0zsNr1EEJrjL3j353BT+RnnKMLMPLCfDeGSZVwqymBlto83vGr+38+W9TxjjSOqTEts2VFZh2WsiZRvyVtCBTOHR6b+KeDA44qnUvJNDpZoL4/migB77nKj868iese6ijAF2P5c2gJVcfe11i+ipBW3P7AuQOu+OzWr2FQ4S1PiBkoQWr9weULoB4wmtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0MwOqT5yMOZiSEEI3Kwzzl+ajmuaBWpjXYZiRZR/pkQ=;
 b=nFyoi3fyyjRjXFJ4qQZ+gaGjdUYS64Q6A5q4t0IIpPjGIPh+Q4qLQR1QyuyXJhzUW9s+rIpt4WnNGmo2pzTNH7XTmbjBHC2fazrOn4eJejl90YYhLblyMR0sCT3Eb9ZxKlKcvu+00g7i36GYRBbc3i6sP3AyPNuIo83U53fLDv5kIN739Y/W9dJh8KmWJOV6QThW1q1M9JhQ9AMKZdVICHfU/XMOw6pkHs/MjzenXfQHIhFDt/KHANLmfRBVY3d8mhs8EFvmh8vLTvPH5ZxjVwIy/Ja1W5ehjPaKjpA/dDYPnXb1Tr+YVWqoTS8lrTOAywZMGF/Tcdz9QTwm/QxtgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0MwOqT5yMOZiSEEI3Kwzzl+ajmuaBWpjXYZiRZR/pkQ=;
 b=IRk56gbkfeml878NITI3uLABo8n2fVXIt/qygJPZnpulXMHZPoB9BRhOtdwRoCnRvcozSyVlbIiCoxdkGyAzkpQ6ncx0GVff1zF8PucN0uXR/1uS47VfbZDDHYuhkHyPHatAPDd+KT+QUJpvzPikHYV1jguKqqHHTzbgCtMXVGbvg2jK2iqh9a003EJ5aWiY3aw5Duv+PHo07/bY4QcUo+SLg21PRGC/4Ma1BFCAQZGz8WvyGFUoXPEqdiq/wSoleUi87NgqqAxYbdqEct+xemS4IlhlpKyBe6A1v0afEeRn8unIxS8nmjy3N72tpPgCqL8faj9RJIIGmd7r0YErgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by PAWPR10MB8211.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:55:58 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:55:58 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images v2 0/4] add latency reports to the long-term runs
Date: Fri, 11 Dec 2026 13:56:17 +0100
Message-ID: <20261211125621.571369-1-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0087.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::9) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:3dd::5)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|PAWPR10MB8211:EE_
X-MS-PublicTrafficType: Email
client-request-id: c387fa21-5d46-4e94-afcb-e29dd2494c85
request-id: eb032fdb-9b75-4a6c-6298-08df578619c9
X-MS-Office365-Filtering-Correlation-Id: eb032fdb-9b75-4a6c-6298-08df578619c9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|10070799003|23010399003|366016|10067099003|18002099003|55112099003|261028144727099003|261022115727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|261009221227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Yr3scnXaTjDDXgK2S7HrXXto22Qx6py6q5Q1cFg7nP59hYE56N+emnn1DeNNwG1h0w/EfVt0HyXS1n1Wk4HjejoRHNR4zB/T/PF+xV4S1rPeuiZxNGbMpRkkvFNkXUrfDExjRtZedRq72WxAHsspQCYzilE7krbRAUnw4N1DSSR1Z44tdL/N82IF/TRkQ9AFe9nHF1QSTxnVHkDEkAaJeAWbFHsVwuHXfTvS+l2aCAKQvzhstNErAGVRtBh4Ut0cPzOuPiYWKrsGdlklrBnhZi/xcOlGTy/+OsJmiX1EzT/AmWJzZbjbeBpcbdobD6A7eQ9GUlEP6WfxYi/itGaT27zo6SCG4NjLdb53cSVenwClf6SGoMtyDECVQ8yyUdLCjQxqnnb0CH093u1bPaqA+d0LduwTOcsuy/vrJWIJpdxeU7wU+nQouSOJiB+Y5KQfJ/E+G8PqGbtm/SVoek1UmHxJhMwmOW3YMvRNfL1AQVg7/o8SZ1jw1cSru/beAdO2rUqK7tfSldFJkJKYXxSWKRf5KOPreIrKYUOOl/zOM4dF518ybxN3tydefxUqVqpNHHn4GytrnH+Ay1WI04NSnOw4xdcFI9l18hS6xvyMnLvxEqYKMyAJGsr5xNONXV0BpycB0twvJpsfqwYj0l/cDxPTT2+lVksgYmbakiT3IdI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(10070799003)(23010399003)(366016)(10067099003)(18002099003)(55112099003)(261028144727099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(261009221227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rblUOSWkIUaa9qWdwO4XiEq26UqV1Td3Qr4p+sUsHN7wIimX0RP2rdYI2mwJ?=
 =?us-ascii?Q?lP4YAX1eu2FrxM3Sm/wT62eJTZkdpfEGpFp4mjrmG+UhOvkXrDqFI19PlzCZ?=
 =?us-ascii?Q?csecNrmyZKwvCL8fVN5ZXTcqupJfu6z7q+INESmTbwmcXYXahcIVyMrPEc67?=
 =?us-ascii?Q?kp2+aXmcr7eQ0NZCvvxj+5E/crJmB6QTtL9agptyNXIwwl4/q6VuoE/2pZFY?=
 =?us-ascii?Q?rqLAL1H0EUI8MJV317zn5LpmyNmgtQktx1xnMGzI7+Nk3MW3f2R1ckGFSmx9?=
 =?us-ascii?Q?9Q1dpk8o5s0CPJr4WRlN8hQMwNb2t8wX0KGM9Wb0/KeBLTYIIwLOIqSmqWAc?=
 =?us-ascii?Q?5VQZQO2DKI2tmG/89v9F4RPNwNj5TnG161zZ56iMMNbRVV3HlTVCFi/F+D1f?=
 =?us-ascii?Q?6ElP0YgojDjPxIMNtIl8pa7Sn79k6k6aLQvxDO7BfsR5rA1a1R4vb3EpVwnM?=
 =?us-ascii?Q?s4lQoa3LNG0A844Jn7bR6bG4IYZVHlyPcYILeBb1PBGAXfLHMIZtTqKLtIci?=
 =?us-ascii?Q?qqhQGEhVsmWO8/CffYnNws6E+YcKQisHXVtHX6/ZfBNNnExbz2zawD7JsIzi?=
 =?us-ascii?Q?09XXSiAJI22bV7KCmvXDbxAAJ3+qu+MEq6151Pl8e5RzcJ+uKgMoX0O6m0YX?=
 =?us-ascii?Q?aGzfW0tbsrzMTuLAdIt3Ud4PzNz8EK/kKDEx+JYsDj0vxhLvPe75Qvb7koQH?=
 =?us-ascii?Q?4rFs0Uq2UMgIanVN2V9iosI25ZSRPaKhzKTmp00IrXIckLfQB6LwUr8wnBHk?=
 =?us-ascii?Q?zZgkNU9QHZmqU+DBoi7UnRyMGkYl716/Wgm0UMhxZo0vxok2Oie1gpjTt6WB?=
 =?us-ascii?Q?q+jFJxHRUeDr6Ed5J1bUbng6qnH4NmMCn4YLpMJwCgQnLSug2fB9zIoIt42H?=
 =?us-ascii?Q?zJW1RJGGEZ8rDh0cn///R3VdBabH9EssqS9WSTGJg7P5y5qyB5+KF0fkMsEd?=
 =?us-ascii?Q?ZJJv6McWpKO+jAEYmuyXIv/651uz+hOLmNGvjsDKPkOipZY1sDAUA7mO7rjS?=
 =?us-ascii?Q?QVbg2LcCZqn4uCKZ8F2n/X/aXnCLbkFPZ4klk33DThNT5hr4jUaKRnVGFid0?=
 =?us-ascii?Q?l3mBFtn6ojpzstETV4jHyXSelaFswE1mkQ/loM1dPORjdUw3xPOdXLpq04U5?=
 =?us-ascii?Q?kKuCW8yAILmT54xAmv0lmmF+8rngMKpMZG5Q9uFyuSe8Jn+hHptonC8OaryY?=
 =?us-ascii?Q?ZjkG74m9TYc2H6LoOYGVwPhfrNFwKy7ySrywVMLcxkNph1sCjGZNWaK51cw2?=
 =?us-ascii?Q?R68qa682bvWjtm9/q7/YI/wT1Jx23ueMOuaGSpVo9zpC7N/kBXXmzlBAAC1i?=
 =?us-ascii?Q?h94QBHMpwjB5iaYJQvSqZWVNYOupXTY9ogGjlsqpY8DDPjfu1uYHgsODBi5C?=
 =?us-ascii?Q?IwyTv9Tw4CSJE8sBbW9XlIt9w9n76eO4nHeemwL+a7kFvifYMK20nqB065f/?=
 =?us-ascii?Q?4OuTMPlyGNGS6kgVC05K26xCmpNvkZSirPnZxsAW/b6/hrWvxmyIboYvUjhl?=
 =?us-ascii?Q?F/R3ldUjPgFRLEqnXNiOkCiG6MQgh1h6RPsVyJL+SxQbiVZcD1mkqMKubrgi?=
 =?us-ascii?Q?bqK2dtGWQj4aQTv/m+8mnlRhZoPCg5wJ/D7F+W0xTKqpZefgTvmwED3GIrEa?=
 =?us-ascii?Q?+7k64nDffE3tEwseUQErJAPmfkergSJYHC1TgXZ5CyCKDJd/zFQVZNt0vgse?=
 =?us-ascii?Q?Ay082rGzwoOoEHjzmeIRDpS9ElUOtF/eNyo4j1BRfSDZzBonGMT5F56JXSzw?=
 =?us-ascii?Q?8Q9eOvWdZt5yENMgo8t8kbZ/nYq38Bumgew27TEYstFI3gD5H52SZ6BB+GnP?=
X-MS-Exchange-AntiSpam-MessageData-1: j7ZiI3HKek9VpDJKaRxqCwDDm+VI0XsL/fI=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb032fdb-9b75-4a6c-6298-08df578619c9
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:55:58.0936
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: otXAfRErBdDgnvHkgjQHEYtbqsGPXQ3zlCiKdUbcY12EIdjzfPDoO2CfSPxUMKJq64E5JCSH3Z10sC4+Sde+rQBjN4i9h4I1t9OlUxcgBq8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB8211

Hi all,

this adds a worst-case latency report to the long-term LAVA runs and
fails a run whose latency is way above what the same job measured before.

Today, a long-term run only fails if the latency exceeds the fixed
TEST_MAXIMUM_LATENCY. A slow regression that stays below that limit goes
unnoticed. With LATENCY_REPORT=true, run-lava-tests.sh now ends with the
new latency-report.sh, which

 * takes the worst-case latency from the RTS summary line of latency
   or latmus
 * keeps a history of the results per build and job as a CSV file in
   the S3 bucket, together with the kernel and Xenomai versions tested
 * fails the run if its result is more than LATENCY_MAX_INCREASE_PERCENT
   (default 20) above the median of all earlier results, once the
   history has more than 5 results
 * plots the history with the current run highlighted to latency.png

The lavacli container has to be rebuilt with the lavacli-container
schedule, as it now needs awscli and gnuplot.

Changes in v2:
 * new patch 1: the floating xenomai and libevl recipes append the
   built commit to their version, so the history says what was tested
 * the LAVA jobs print the kernel release, the kernel package version
   and the Xenomai/libevl package version; the history records them
   next to the xenomai-images commit
 * the worst-case latency is now the first column of the history
 * the plot draws the median as a red line
 * a failing download of the history (other than a missing file) now
   fails the report instead of starting a new history
 * the history moved to its own bucket, s3://xenomai-latency-plots
 * tests/README.md documents the variables, the S3 permissions and how
   to reset a history

Tobias Schaffner (4):
  xenomai, libevl: add the commit to the version of branch builds
  ci: add awscli and gnuplot to the lavacli container
  scripts: add a worst-case latency report with a regression check
  ci: enable the latency report for the xenomai-3 long-term runs

 ci/Dockerfile.lavacli                         |   2 +-
 ci/xenomai_3_next_long_term.yml               |  12 ++
 recipes-xenomai/libevl/libevl_master.bb       |   2 +-
 recipes-xenomai/xenomai/xenomai_master.bb     |   2 +-
 .../xenomai/xenomai_stable-3.3.x.bb           |   2 +-
 scripts/latency-report.sh                     | 114 ++++++++++++++++++
 scripts/run-lava-tests.sh                     |  11 +-
 tests/README.md                               |  37 ++++++
 tests/jobs/xenomai-beagle-bone-black.yml      |   2 +
 tests/jobs/xenomai-hikey.yml                  |   2 +
 tests/jobs/xenomai-qemu-amd64.yml             |   2 +
 tests/jobs/xenomai-qemu-arm64.yml             |   2 +
 tests/jobs/xenomai-qemu-armhf.yml             |   2 +
 tests/jobs/xenomai-qemu-riscv64.yml           |   2 +
 tests/jobs/xenomai-rpi4.yml                   |   2 +
 tests/jobs/xenomai-starfive-visionfive2.yml   |   2 +
 tests/jobs/xenomai-x86-64-efi.yml             |   2 +
 17 files changed, 194 insertions(+), 6 deletions(-)
 create mode 100755 scripts/latency-report.sh

-- 
2.53.0

