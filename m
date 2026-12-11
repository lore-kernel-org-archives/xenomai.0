Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001267;
	b=mxfQswaTSahmR2gtFm/An/qFMRYjGakVRqL+RDnHR+qntlynGR/O4rcEQhSocKP5XLdu
	 5SOu+gufBKsu/OognGPCbaYvQXU8VU0e8FFFmz7rzkmbfY4LltDOrQinUYVk/K8jiqZdw
	 9d9uYdKcbgECVEh3ARpVRON3+t1HKff0jSKWI4S5FpvbSftFDv/59zZteKdf/ikL/bODA
	 bFkP/8eHYHZ0MZ1EeGY+Lo2kTWwmFdLnYU6K7xIQi2A7OfOxTiyb1E9wPHlqA4DkwdC11
	 2d1Z6K1o1C6YTIEBvr7TdDsOF7a563bgM9qQUOXCLs6wB9L8VyRmLOBJISv2YAjSyBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001267;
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
	bh=d6P/AYj8t3H8oFKLfVw8MqrAoe0eMYom4pmxD4QZ0v8=;
	b=mHsAev+Rl5W28M8YLCCt4pZlC1DoFUO0e+i3yx2HwMxgKoShMqnx3Xs5p+sqvHPAccmW
	 MAZFsYuhRjWhL3vRP1rylECbGiInaBjB+Ur2jqAXcViNMV5e9O7Nni+pnu47Rz4Z/w13w
	 hOwJ7tI4asJAJGUShZ1uGSN6u1ZQGtPA+Jczv78nVBtde2q8YmzsrsqNR2V6NJ4E8wq8Z
	 6Wyj64HotEjv8+C5AxI8jNr68c/ZuawlfESetJ8Z/unrIeztl58me70SreafFoWZ4sY0W
	 WCHMyhBLex91YCte34RH480huFNh/XmURC9cu/zMRo3q8Aw3qdD/TB6RO/ESSo2xTAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=G25dGd5h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.12
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013012.outbound.protection.outlook.com [52.101.83.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7DF606A330
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 15:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7DF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=G25dGd5h
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pqRL5EQ2dC33Tl9Fh9pfgRrh811c+ERoBsj9HRpP8loonRp/1rBFYbNbKiMMr8L1V7Gsg30w3sB2TL8s3txLPxUzRCA1wbgT6/urqSJCBKCmdyI/04WvrsKmEnvweT/JJTCPcsHH7ZDQq1R55NXDC/n41MnePoQThiPJoR4qC78hMEgFg1OXWSaB+cwTl18lIn2PVX7WnBy2DZNFWkAHZtmX3SLOxVnHMCMhy9oqZyLuxvN0ZPnNyLn/n9AtJFYVk4kBMMKu3DGL/RsJQ8YtVTNemnjwm3ij9ECC8dmkJ+1yaLTqpiUX0HDR3AqA6li+HJ1rtdiKrmoVCrD8JOl0KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d6P/AYj8t3H8oFKLfVw8MqrAoe0eMYom4pmxD4QZ0v8=;
 b=XMA0XnPGYVKN3XcIPKClB7ejuVB9on6Gf3bbSSPF+JuD79ajA+zWVwN8jMuZb7N/iqbc8x8QGyoGit0X4FdOvnMocN9jGFB9JxyfrKRtO1XVR9MLVOIymzLOTqJhmJup0e+KyyvEzBJVCBbYbVCEc1guigA1hLZMKRomz0kha54tk23/N/32UPjb9TCIK+FZxpoAWk8xggOx6+Tfxe52UyQ8XMut3PNEUdyFhgqQuFtKDNcG3difno6Yf/aK4YiGPm9PSGI88mxalTklRmyjoIfDA+VQxihkWgcG3P9Z6QV42MfZP+8Zor4vf9Zwvy/WlPm6tsIk8efaYVvO7l2FJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d6P/AYj8t3H8oFKLfVw8MqrAoe0eMYom4pmxD4QZ0v8=;
 b=G25dGd5hDap+BDABhA0l7UGjRbQJKiYOTd3azl9VAfZzTguVzQjrI6CaealeyVmSnzYL6O/RQ+HU9p46BIo1kwrrTbyB46P/+NN6LpRG1O1d2y4zHPwDv1bpk+iwOVetd8npu1azgPQCnakOUYTOCjDuDjcFSYElhiiMIyw8jKUarlOedrDsB4RFRQ8H2nwDcSDm7ZPCl+Z+b6QHcbi7af/rcgWPvzsWTCk/q8Nyvz02lmF5GtN9fWbaCad0TDCoJR0qKf7iJQ+fFWWAkw23tPHmFO2fE7WhR6++UMdberRBlqVEDJ+prTSHps98p/RDQASIyjI80DNJd+xQnkeCQw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by DU0PR10MB6631.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 15:00:59 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 15:00:58 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Tobias Schaffner <tobias.schaffner@siemens.com>,
	jan.kiszka@siemens.com,
	rpm@xenomai.org
Subject: [RFC PATCH dovetail v3 7/7] rv: add oob_signal monitor
Date: Fri, 11 Dec 2026 16:01:06 +0100
Message-ID: <98f8a7d58f60f8e5d4ef987887b8e6e71dcb0a2e.1796046828.git.tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796046828.git.tobias.schaffner@siemens.com>
References: <cover.1796046828.git.tobias.schaffner@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0067.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:4b::14) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|DU0PR10MB6631:EE_
X-MS-PublicTrafficType: Email
client-request-id: f28d840c-a07a-49c4-9e52-d347d0bae720
request-id: b0c67955-d9b2-4235-3e47-08df57978b84
X-MS-Office365-Filtering-Correlation-Id: b0c67955-d9b2-4235-3e47-08df57978b84
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|10070799003|366016|376014|18002099003|55112099003|22082099003|10067099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|56012099006|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	qVVMV78ovzwC/IYoCosvdCb7ZXDPgJaoC3/ouMzFM8km90JbobZt8+l2NKm9NWHj8pfPzYlY+db7hxoEzSCf/HvUEGnEwcdJ4Iq3930dh/4qVzY9leZ9mNxwOO1RYPdcjvvc6vbpHlFyXU+2DxGxZXQQt+lVUxAvpZUWC5WxzXfmTYReDrp4kHPWx1K4EQBxNlduJPp0ePF0H1BI9mJqwEyEg7lMSIO1g66UfQxHeyW49i6f8YyIdH3i0bgrx1E0v/H/asUj6ujinViKINY4681h5yaLCkxBSq8P9REEtg+qDdbaEaB0cDl3OO/5wDIDyOiHyBb6UR/Ibtj3Rdfm0qNHzycb3U+6diJC4rropDVlVOtoTvPyxqf3Q5OnlB4LRmHaKnzJQtGi49bWfeMc+txYIf6nqgcscitzOVDgllJS3eAD/zFbmlkNtJmp2ehFiDDUcLQEkRD8n0NhgBGArVhKnop6aIzqI8h9earX0j7jlsrEOBHtXJ6idNnwzw3R4IQRTwp225nkaiCElNQNUrGFGZSxX+WJkKkubjsKZlSbPPGVPGryCqWAQqp7hFks892MOIFCR8YeOCKt0Qk4eSGKANrwU0ew8p3eC6AQakM/SXWvJUjqf5XOxOSicSdduChBmVZF4kfTyOQi6LgjlTCSf7iq1CFIVp46rvN9rqc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(10070799003)(366016)(376014)(18002099003)(55112099003)(22082099003)(10067099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(56012099006)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6bgjs+X8OVZQKOrlb3+L1t8oGJPusO1EC9pnwrwkioDWlYB4+mHRvbxOkY/3?=
 =?us-ascii?Q?s7B3BMk9vaeJGKbqwIdcWbZBHUyiEHp3zX/iN0LTCKuS5IrA/RnEZSRqpEju?=
 =?us-ascii?Q?GIbFyqo3Sp3jwxKLHVleZ8DBVHKZr5Thfmo7gPOQ/Gqe6gs4odr7D6zR4tgV?=
 =?us-ascii?Q?XMq8UHze7Pi1Y2+WD+8Q1S2T9szLCZ8P+IS2J0sc1xi8Zfrjsr9X7rrIDdkT?=
 =?us-ascii?Q?hBrJIL8YlnrHvSfc/0FwNxL9eAinhAHzMT3WPJrFnQXgfM9Q5yZwhe+7Oh3I?=
 =?us-ascii?Q?W0RoAOjzFwSAFZRS7/xETYQO/y1QDyxEZu8jexiuRBjrrBTtApLDH0zDk7Jl?=
 =?us-ascii?Q?wmUgESrWB3uLXJvGYSffkPzRcEsGobxA/ONuIxyHQe8uxn9RBtjE1QMBGdlQ?=
 =?us-ascii?Q?AilFtURjCJOiZvnjdLAiqr6beP3RBWwwuDUqdeTmf6cK/MC1wOpg4nWfDzCA?=
 =?us-ascii?Q?z4Y62NqQoXjRjtkf7tqrfGO/GPEQSr2kNckX5VmjvQ0XaKzOB+8ye/N0QXkP?=
 =?us-ascii?Q?3IsYJPtDHU5X7iwTuKY2dwzOPXamIw8shTSY/eRowU51AUh9uA7sGsgX4Y1a?=
 =?us-ascii?Q?V4K/lU1I81sBYcj2/UpinxtOCwqe5sEL13E8kD6GMAe6MW8uvtxB/1qw77CX?=
 =?us-ascii?Q?c9ElS2E0jY22UlCB3qBEsA5Rmp9Gzqwojl3ilATCFvOSP6GGa4gkBAlGdQV7?=
 =?us-ascii?Q?ZLDrTR2IPSdsyKY90smKE58+KFmXlyPQsIrxkw4xuunj9BZzfIACHdmVfm7B?=
 =?us-ascii?Q?cG7JZQV6lEuIyAz9pM5W6G4d6fqWhIdtrDsaaHEWYkhpFLT820f7+iQtl/5U?=
 =?us-ascii?Q?LccjqkHbKFTzKlxoNDOJfrtVOyzxPH37oGwuw9H0qIeKCe6Y7a28/RZKrJRe?=
 =?us-ascii?Q?SnnikkkcMs5ePuC9vafGiFKMSehy7Nrl3csgLz1Xuf7wOMK7TUuFLJ2AYQHq?=
 =?us-ascii?Q?IrUfWE4trzJ2atuxgEdGfMinhqx08D5OQ8dTbzSB9YgarhaVNWstfCcltXjw?=
 =?us-ascii?Q?uQAchWgQUN6ZU6RR33rKO8eRfBJer6UqNCQxweWq3OlnZ7Abaj8uUNl9Bdyy?=
 =?us-ascii?Q?tBvU8BcrrUEE5tfGoEfk/lDkne1qVzyxrLjxbXmEI9BGsBCBUEQ0kz4btAdT?=
 =?us-ascii?Q?Ql3Z8TorWeRwYORMKKpuV+voHunWLYVUIlxGkYFA0X7LBCo3W5waHi/BUiig?=
 =?us-ascii?Q?6F6scKWiGdN1UPaQMIuyK8Tz6RbRD+mvd2u9mkdOTpCQP4nbmPrGbohGS1PE?=
 =?us-ascii?Q?tZ2zdpdDg5DnllUVYAimOiE3Cr847E/VhVit3THYFYIaXQF/oYo7J6xP36Ae?=
 =?us-ascii?Q?bO2MGXzOzo61lx29qOqFBTTpFjndVG8q79V7i8nt7N6p2aZJJaxaYCngvT6l?=
 =?us-ascii?Q?tu0ABxuuz0QtHirxvihbuyumIOOn4tOVXHgli9KpYCDiX1nmAd2mzje4LmrY?=
 =?us-ascii?Q?+javjwSI3ORnO4DqG3Q8vFk7r+fNUGzpbIyXj2/4fXAtLYkgl5K5VLPN7VSU?=
 =?us-ascii?Q?mGmhatSeiI+xXl3i4FJc9TUajG+/2olGmqRO5JcVX1BwwZtGD5RVXpAvNPMK?=
 =?us-ascii?Q?dsgPIfW86ERTwHuW68Z+NNLRk0slLUfqctEmSow0XJ+foXP56B35fmmkMB/s?=
 =?us-ascii?Q?JjkszGA1QESnt7UUD7+bMYEenv8vCp4OLohleiq8iDaXTY6QdWF7pqDdUbro?=
 =?us-ascii?Q?c/Xuf19TJhSywlOMSh93B2husUDGO9SUz5/T1y+IpIJ4+bYysaP0eK5SFlG8?=
 =?us-ascii?Q?pkmgQ69PFoLAnojCuc05kiXQgxU7fbO6iF3ZuRf99hobOtk7kOlq4HjhwQz8?=
X-MS-Exchange-AntiSpam-MessageData-1: CmTRXXDV2DOlqb2J93J4ecE2wNJ/KnTdUPI=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b0c67955-d9b2-4235-3e47-08df57978b84
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:00:50.3985
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UhG2woJmaZYfQQT1Rq4cI3YI9XH8EGVe8ryTXS2Hs/3uOvSAUNwtxSlauQDvf839rId5B2hKlnmO9hv75r3VS6TNWQ8Sb5HP2r5d3x6l80c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6631

Signals are delivered in-band only, so the companion core has to kick a
task receiving a signal out-of-band, usually with a mayday.

Add a monitor checking that such a task does not return to user mode
out-of-band without a mayday pending.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 Documentation/trace/rv/monitor_dovetail.rst   |  34 ++++++
 kernel/trace/rv/Kconfig                       |   1 +
 kernel/trace/rv/Makefile                      |   1 +
 kernel/trace/rv/monitors/oob_signal/Kconfig   |  16 +++
 .../trace/rv/monitors/oob_signal/oob_signal.c | 114 ++++++++++++++++++
 .../trace/rv/monitors/oob_signal/oob_signal.h |  74 ++++++++++++
 .../rv/monitors/oob_signal/oob_signal_trace.h |  15 +++
 kernel/trace/rv/rv_trace.h                    |   1 +
 tools/verification/models/oob_signal.dot      |  23 ++++
 9 files changed, 279 insertions(+)
 create mode 100644 kernel/trace/rv/monitors/oob_signal/Kconfig
 create mode 100644 kernel/trace/rv/monitors/oob_signal/oob_signal.c
 create mode 100644 kernel/trace/rv/monitors/oob_signal/oob_signal.h
 create mode 100644 kernel/trace/rv/monitors/oob_signal/oob_signal_trace.h
 create mode 100644 tools/verification/models/oob_signal.dot

diff --git a/Documentation/trace/rv/monitor_dovetail.rst b/Documentation/trace/rv/monitor_dovetail.rst
index e660b5c9a1ea..de9f6f05db24 100644
--- a/Documentation/trace/rv/monitor_dovetail.rst
+++ b/Documentation/trace/rv/monitor_dovetail.rst
@@ -17,6 +17,10 @@ are per-task monitors fed by Dovetail and generic tracepoints only, meant for
 validation: while enabled, they add work to out-of-band hot paths.
 ``CONFIG_RV_DOVETAIL`` enables them with RV and the printk reactor.
 
+Each monitor takes one of ``CONFIG_RV_PER_TASK_MONITORS`` slots while
+enabled, so the container needs at least three, the default with
+``CONFIG_RV_DOVETAIL``.
+
 The Dovetail tracepoints fire in the context given here, so their probes must
 be safe there:
 
@@ -29,6 +33,11 @@ dovetail_leave_inband_tp    oob     after a successful switch; oob stage
 dovetail_leave_oob_tp       oob     before the switch to in-band, in the core
 dovetail_trap_notify_tp     oob     hard IRQs off, before the core is notified
 dovetail_trap_unwind_tp     either  hard IRQs off, before the core is notified
+dovetail_oob_return_tp      oob     on return to user mode from an interrupt
+                                    or an oob syscall; hard IRQs on at the oob
+                                    syscall return
+dovetail_signal_notify_tp   inband  after the core handled the notification,
+                                    siglock held
 ==========================  ======  ============================================
 
 Monitor offstage
@@ -73,6 +82,30 @@ out-of-band again. Traps taken in NMI context are ignored. The model uses no
 clock, so the hybrid automaton core arms no timer and is safe on the
 out-of-band stage.
 
+Monitor oob_signal
+++++++++++++++++++
+
+Signals are delivered in-band, so the companion core has to kick a task
+signaled out-of-band, with a mayday if the task may return to user mode
+there. Once the core handled the notification, the task must not return to
+user mode out-of-band without a mayday pending. A task reaching the
+out-of-band stage with a signal pending is held to the same rule::
+
+    state     leave_   leave_  oob_    oob_return_  signal
+              inband   oob     return  mayday
+    inband    oob      -       -       -            inband
+    oob       -        inband  oob     oob          signaled
+    signaled  -        inband  -       signaled     signaled
+
+The monitor takes no lock. The core sets ``TIF_MAYDAY`` in its
+``INBAND_TASK_SIGNAL`` handler, before the notification moves the task to
+signaled, and a return reads ``TIF_MAYDAY`` only once it sees signaled. As the
+notifier holds ``siglock``, the task cannot consume the signal and come back
+out-of-band before the notification is seen. A return from a trap the core
+does not demote, or after a RETUSER switch, is not seen. The monitor is not
+available on 32-bit arm, whose out-of-band syscall fast path is not
+instrumented.
+
 Usage
 -----
 
@@ -85,6 +118,7 @@ Usage
   dovetail
   dovetail:offstage
   dovetail:oob_trap
+  dovetail:oob_signal
 
 Violations are reported by the selected reactor and as ``error_*`` events in
 ``events/rv``. The models are in ``tools/verification/models/``.
diff --git a/kernel/trace/rv/Kconfig b/kernel/trace/rv/Kconfig
index d7207d7e9892..cf1c81e3df3f 100644
--- a/kernel/trace/rv/Kconfig
+++ b/kernel/trace/rv/Kconfig
@@ -87,6 +87,7 @@ source "kernel/trace/rv/monitors/nomiss/Kconfig"
 source "kernel/trace/rv/monitors/dovetail/Kconfig"
 source "kernel/trace/rv/monitors/offstage/Kconfig"
 source "kernel/trace/rv/monitors/oob_trap/Kconfig"
+source "kernel/trace/rv/monitors/oob_signal/Kconfig"
 # Add new monitors here
 
 config RV_REACTORS
diff --git a/kernel/trace/rv/Makefile b/kernel/trace/rv/Makefile
index c5848be60f5b..46bc8bf33e33 100644
--- a/kernel/trace/rv/Makefile
+++ b/kernel/trace/rv/Makefile
@@ -23,6 +23,7 @@ obj-$(CONFIG_RV_MON_NOMISS) += monitors/nomiss/nomiss.o
 obj-$(CONFIG_RV_MON_DOVETAIL) += monitors/dovetail/dovetail.o
 obj-$(CONFIG_RV_MON_OFFSTAGE) += monitors/offstage/offstage.o
 obj-$(CONFIG_RV_MON_OOB_TRAP) += monitors/oob_trap/oob_trap.o
+obj-$(CONFIG_RV_MON_OOB_SIGNAL) += monitors/oob_signal/oob_signal.o
 # Add new monitors here
 obj-$(CONFIG_RV_REACTORS) += rv_reactors.o
 obj-$(CONFIG_RV_REACT_PRINTK) += reactor_printk.o
diff --git a/kernel/trace/rv/monitors/oob_signal/Kconfig b/kernel/trace/rv/monitors/oob_signal/Kconfig
new file mode 100644
index 000000000000..82d3ca1dbed7
--- /dev/null
+++ b/kernel/trace/rv/monitors/oob_signal/Kconfig
@@ -0,0 +1,16 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+config RV_MON_OOB_SIGNAL
+	depends on RV
+	depends on RV_MON_DOVETAIL
+	depends on !ARM
+	default y
+	select DA_MON_EVENTS_ID
+	bool "oob_signal monitor"
+	help
+	  Per-task monitor checking that a dovetailed task which receives a
+	  signal while out-of-band does not return to user mode out-of-band
+	  without a mayday pending, since signals are delivered in-band only.
+
+	  For further information, see:
+	    Documentation/trace/rv/monitor_dovetail.rst
diff --git a/kernel/trace/rv/monitors/oob_signal/oob_signal.c b/kernel/trace/rv/monitors/oob_signal/oob_signal.c
new file mode 100644
index 000000000000..44c3d53d9366
--- /dev/null
+++ b/kernel/trace/rv/monitors/oob_signal/oob_signal.c
@@ -0,0 +1,114 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * oob_signal: a signaled task does not return to user mode out-of-band.
+ *
+ * Copyright (C) 2026 Siemens AG
+ * Author: Tobias Schaffner <tobias.schaffner@siemens.com>
+ */
+#include <linux/ftrace.h>
+#include <linux/tracepoint.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/init.h>
+#include <linux/rv.h>
+#include <linux/dovetail.h>
+#include <rv/instrumentation.h>
+
+#define MODULE_NAME "oob_signal"
+
+#include <trace/events/dovetail.h>
+#include <rv_trace.h>
+#include <monitors/dovetail/dovetail.h>
+
+#define RV_MON_TYPE RV_MON_PER_TASK
+#include "oob_signal.h"
+#include <rv/da_monitor.h>
+
+/*
+ * No locking: the core sets TIF_MAYDAY before the notification moves the task
+ * to signaled, and a return reads TIF_MAYDAY only after seeing signaled.
+ */
+static void handle_leave_inband(void *data, struct task_struct *p)
+{
+	da_handle_start_run_event(p, leave_inband_oob_signal);
+	/* A signal notified before the switch is seen here, a later one finds oob. */
+	if (task_sigpending(p))
+		da_handle_event(p, signal_oob_signal);
+}
+
+static void handle_leave_oob(void *data, struct task_struct *p)
+{
+	da_handle_event(p, leave_oob_oob_signal);
+}
+
+static void handle_oob_return(void *data, struct task_struct *p)
+{
+	struct da_monitor *da_mon = da_get_monitor(p);
+
+	if (!da_monitoring(da_mon))
+		return;
+	/* Pairs with the cmpxchg of the notification moving to signaled. */
+	if (smp_load_acquire(&da_mon->curr_state) != signaled_oob_signal)
+		return;
+	da_handle_event(p, test_ti_thread_flag(task_thread_info(p), TIF_MAYDAY) ?
+			oob_return_mayday_oob_signal : oob_return_oob_signal);
+}
+
+static void handle_signal_notify(void *data, struct task_struct *p)
+{
+	da_handle_event(p, signal_oob_signal);
+}
+
+static int enable_oob_signal(void)
+{
+	int retval;
+
+	retval = da_monitor_init();
+	if (retval)
+		return retval;
+
+	rv_attach_trace_probe("oob_signal", dovetail_leave_inband_tp, handle_leave_inband);
+	rv_attach_trace_probe("oob_signal", dovetail_leave_oob_tp, handle_leave_oob);
+	rv_attach_trace_probe("oob_signal", dovetail_oob_return_tp, handle_oob_return);
+	rv_attach_trace_probe("oob_signal", dovetail_signal_notify_tp, handle_signal_notify);
+
+	return 0;
+}
+
+static void disable_oob_signal(void)
+{
+	rv_this.enabled = 0;
+
+	rv_detach_trace_probe("oob_signal", dovetail_leave_inband_tp, handle_leave_inband);
+	rv_detach_trace_probe("oob_signal", dovetail_leave_oob_tp, handle_leave_oob);
+	rv_detach_trace_probe("oob_signal", dovetail_oob_return_tp, handle_oob_return);
+	rv_detach_trace_probe("oob_signal", dovetail_signal_notify_tp, handle_signal_notify);
+
+	da_monitor_destroy();
+}
+
+static struct rv_monitor rv_this = {
+	.name = "oob_signal",
+	.description = "a signaled task does not return to user mode out-of-band",
+	.enable = enable_oob_signal,
+	.disable = disable_oob_signal,
+	.reset = da_monitor_reset_all,
+	.enabled = 0,
+};
+
+static int __init register_oob_signal(void)
+{
+	return rv_register_monitor(&rv_this, &rv_dovetail);
+}
+
+static void __exit unregister_oob_signal(void)
+{
+	rv_unregister_monitor(&rv_this);
+}
+
+module_init(register_oob_signal);
+module_exit(unregister_oob_signal);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Tobias Schaffner <tobias.schaffner@siemens.com>");
+MODULE_DESCRIPTION("oob_signal: a signaled task does not return to user mode out-of-band");
diff --git a/kernel/trace/rv/monitors/oob_signal/oob_signal.h b/kernel/trace/rv/monitors/oob_signal/oob_signal.h
new file mode 100644
index 000000000000..655636a0cdef
--- /dev/null
+++ b/kernel/trace/rv/monitors/oob_signal/oob_signal.h
@@ -0,0 +1,74 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Automatically generated C representation of oob_signal automaton
+ * For further information about this format, see kernel documentation:
+ *   Documentation/trace/rv/deterministic_automata.rst
+ */
+
+#define MONITOR_NAME oob_signal
+
+enum states_oob_signal {
+	inband_oob_signal,
+	oob_oob_signal,
+	signaled_oob_signal,
+	state_max_oob_signal,
+};
+
+#define INVALID_STATE state_max_oob_signal
+
+enum events_oob_signal {
+	leave_inband_oob_signal,
+	leave_oob_oob_signal,
+	oob_return_oob_signal,
+	oob_return_mayday_oob_signal,
+	signal_oob_signal,
+	event_max_oob_signal,
+};
+
+struct automaton_oob_signal {
+	char *state_names[state_max_oob_signal];
+	char *event_names[event_max_oob_signal];
+	unsigned char function[state_max_oob_signal][event_max_oob_signal];
+	unsigned char initial_state;
+	bool final_states[state_max_oob_signal];
+};
+
+static const struct automaton_oob_signal automaton_oob_signal = {
+	.state_names = {
+		"inband",
+		"oob",
+		"signaled",
+	},
+	.event_names = {
+		"leave_inband",
+		"leave_oob",
+		"oob_return",
+		"oob_return_mayday",
+		"signal",
+	},
+	.function = {
+		{
+			oob_oob_signal,
+			INVALID_STATE,
+			INVALID_STATE,
+			INVALID_STATE,
+			inband_oob_signal,
+		},
+		{
+			INVALID_STATE,
+			inband_oob_signal,
+			oob_oob_signal,
+			oob_oob_signal,
+			signaled_oob_signal,
+		},
+		{
+			INVALID_STATE,
+			inband_oob_signal,
+			INVALID_STATE,
+			signaled_oob_signal,
+			signaled_oob_signal,
+		},
+	},
+	.initial_state = inband_oob_signal,
+	.final_states = { 1, 0, 0 },
+};
diff --git a/kernel/trace/rv/monitors/oob_signal/oob_signal_trace.h b/kernel/trace/rv/monitors/oob_signal/oob_signal_trace.h
new file mode 100644
index 000000000000..63842f32effb
--- /dev/null
+++ b/kernel/trace/rv/monitors/oob_signal/oob_signal_trace.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+
+/*
+ * Snippet to be included in rv_trace.h
+ */
+
+#ifdef CONFIG_RV_MON_OOB_SIGNAL
+DEFINE_EVENT(event_da_monitor_id, event_oob_signal,
+	     TP_PROTO(int id, char *state, char *event, char *next_state, bool final_state),
+	     TP_ARGS(id, state, event, next_state, final_state));
+
+DEFINE_EVENT(error_da_monitor_id, error_oob_signal,
+	     TP_PROTO(int id, char *state, char *event),
+	     TP_ARGS(id, state, event));
+#endif /* CONFIG_RV_MON_OOB_SIGNAL */
diff --git a/kernel/trace/rv/rv_trace.h b/kernel/trace/rv/rv_trace.h
index bcd7ee424e89..e590b753beab 100644
--- a/kernel/trace/rv/rv_trace.h
+++ b/kernel/trace/rv/rv_trace.h
@@ -157,6 +157,7 @@ DECLARE_EVENT_CLASS(error_da_monitor_id,
 #include <monitors/nrp/nrp_trace.h>
 #include <monitors/sssw/sssw_trace.h>
 #include <monitors/offstage/offstage_trace.h>
+#include <monitors/oob_signal/oob_signal_trace.h>
 // Add new monitors based on CONFIG_DA_MON_EVENTS_ID here
 
 #ifdef CONFIG_HA_MON_EVENTS_ID
diff --git a/tools/verification/models/oob_signal.dot b/tools/verification/models/oob_signal.dot
new file mode 100644
index 000000000000..1a9e9b5c9e17
--- /dev/null
+++ b/tools/verification/models/oob_signal.dot
@@ -0,0 +1,23 @@
+digraph state_automaton {
+	center = true;
+	size = "7,11";
+	{node [shape = plaintext, style=invis, label=""] "__init_inband"};
+	{node [shape = doublecircle] "inband"};
+	{node [shape = circle] "oob"};
+	{node [shape = circle] "signaled"};
+	"__init_inband" -> "inband";
+	"inband" [label = "inband", color = green3];
+	"oob" [label = "oob"];
+	"signaled" [label = "signaled"];
+	"inband" -> "inband" [ label = "signal" ];
+	"inband" -> "oob" [ label = "leave_inband" ];
+	"oob" -> "inband" [ label = "leave_oob" ];
+	"oob" -> "oob" [ label = "oob_return\noob_return_mayday" ];
+	"oob" -> "signaled" [ label = "signal" ];
+	"signaled" -> "inband" [ label = "leave_oob" ];
+	"signaled" -> "signaled" [ label = "signal\noob_return_mayday" ];
+	{ rank = min ;
+		"__init_inband";
+		"inband";
+	}
+}
-- 
2.53.0

