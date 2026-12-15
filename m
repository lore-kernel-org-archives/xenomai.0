Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347350;
	b=CoP+29/HBl4QLZGjIqJkd0KX/qG1aY4ArV5vIp5+53JrbhTOYhSV3d/w0nG6KALkLbbz
	 yEm+pPcdu4L1R/gU8xQFuAk/VSk+l2dWVUtKOdYG6ORNugIJ3VPh3yi/fKsjrdD17YjHr
	 4fTDoO+oX1xdXLsILJYXIgn5nqcyX7PUHxjMOU0nhsQb6uMKfa4/oRf4Nc5AMn9oFeabX
	 w1qJmqGrY8HoOZ/8KhGeqCq+Hn4tcIkeqo3R8XY3qskTFNRPEx88YT/4LwpGgeF9qopZB
	 wLYs9zZCxoM1BpGAFAemIJNABZj7VozGkgJnaEuQymdov0anMP9IDi6UAvvYaffxVfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347350;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=XqXidjbRNeLciN+xf8ShGAdPfHoNB+HKntiRhboe9NA=;
	b=OQ4audHQRfjcHryuwf5clHzyIt98BU3vb93u78gG+LOL7pFyaN0ilAicgLZki0NzKaz/
	 44tJmxbCaYzfHvP2rvTW67kUd1vFvpvbqzORcvQi/y7KQaGUdYyOslx5Ng+Evq0/92RG3
	 0Li5Nqxvq0+Vwoiq8VP6hz00o52zF06dIfCgOligMOqqRB07mdE8ktPAw+9ACzdowiMwn
	 QG36c5cO/xBpyDX46sXHJrTbkdD+GI7TAZukn8Gfujuy5PLBqq999fKM0nR3pkwrhq6bj
	 aTrdcYk2WG0a62dNu0KKZQOYZrNYfGehWTRdsR7yZva1+XqjGLOwrandUZumfcoNLRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=diLXb3+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.45
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013045.outbound.protection.outlook.com [40.107.159.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B405A606A326
	for <xenomai@lists.linux.dev>; Tue, 15 Dec 2026 15:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B405A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=diLXb3+b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cUodG3y45765m6iqHTSPOdnwHJyE86p83O9y6NiUrVyeUNEVCbYAS/ea+arY6UKS9Y94WOLAGgfrud48f7t6+rnv3y2e2DLPSVyCRX4boMfJN44sglyvZGdcPWqPm7/ucC6dIpeR3SWOzre6gHWcpde98vSmIqwlfn3caDRl/zcfK20OkHwEzcFkttpxhwG+jvjHqyofRGN4bczcf4O/JsYX8piGQ/sDMpAHOCohRih/cvRreS1BL6E2D91+ciC467P6VSNA+rP0poCsjqdZGm2HQzKaQtq7ziWv9HW08YJpM1lXi6fV/fwTYLWm/RFnRKd4cp7DKRX7rVEOEbqJRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XqXidjbRNeLciN+xf8ShGAdPfHoNB+HKntiRhboe9NA=;
 b=iTcT9PQ/1qxcs/p2UGMF4ugFDYqYX/r+q7kvmzc2z6zrFMgT0cw5OhIeGmSz+/7m6R4aUP5VFgDLdpG0Y2tDcsCnEkdwLx1daGNw81S+K+6Qmb/16Ws7WCi5UDDxFzPuu1NApkEA4vc9qr8DvT4qPUhcAUKLGJo+avda2Nc3ut5Ef0m8cIZAlJrdkElpg8srhB8iD6UmyqN7z9NyPetHrciv7hCv3kQXg5J04H9/MFNWK0Xnu8hV2PSqj7FNWwpzu8keNuOgyvfoOf//lc6BcLK8y7FpQIOhS0JJfB4QJWRko4Vlok2YmgLGhSXxYnJfOJKm49agO9Q5MLEKSTOGrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XqXidjbRNeLciN+xf8ShGAdPfHoNB+HKntiRhboe9NA=;
 b=diLXb3+brUAIx2BT5kjUCLI8G+HvPgf6eY4/jiJQJRpY/vxN81jqe5nY3HQ7X6iglf164RBogYJSDgTdY9qaDLn5Y8eDuh43xgxwroUXUPan7ZsO6QRW8FWsysI+P7eoAqE0/MjkDzsD5P0vn6BKaYnxE0XX4vDsQ7YU1sNIKqnYQOXEMDBlsM2o+az8fcZpiOAM5JVP+tAKqes0ga8QXsIhEe2b4uQw3J+VDiMZP5Jk2J0v4w7uefvPl00IAQJUU0e10a4LwEmxPKN0rAzqWxOj21g/BWeWTCvjQyCOCC3UzLmPGuAhgdJNlwzeMH1G8+yHHnSkD7tLABgk6x8Zzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by DB4PR10MB6263.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec
 2026 15:09:06 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 15:09:03 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: rpm@xenomai.org,
	jan.kiszka@siemens.com,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH libevl v2] tests: skip clock-timer-periodic on virtual targets
Date: Tue, 15 Dec 2026 16:09:27 +0100
Message-ID: <20261215150927.2523640-1-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS9PR06CA0245.eurprd06.prod.outlook.com
 (2603:10a6:20b:45f::13) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|DB4PR10MB6263:EE_
X-MS-PublicTrafficType: Email
client-request-id: 484c964a-3795-406a-b1e2-f8cac7e5734c
request-id: dfb08595-9723-4798-7673-08df5abd5b45
X-MS-Office365-Filtering-Correlation-Id: dfb08595-9723-4798-7673-08df5abd5b45
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|20046099003|6133799003|18002099003|55112099003|260925022911599003|261021123027099003|261022105027099003|260925021311599003|260925021911599003|261021135927099003|261102123227099003|261028144727099003|261009223027099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Sgsp4CT1SsCZMj89d9CjRyWGd2ue13wrapxTBwz/zgLLyK7mn20gpFfoeXRC/XZR3rXIO3K7S1ONcD/S9EMMakSt3wG8OYSAOD+6ljPf7qvJkXNN4Yqw+MMZbg+7uMK8khHJYmt+/1BR+9bFArGSENZaDjnsxSgIZKBJHObWH8+8Zg9CEpn2Ide72+xsXhLzZuqNnWLxEsxk5HfJC4LXYMHTODMbu1qVjxUC0QNGpzLdyFPrSlyRtT0vTxcHtGR3fA+rwp8btD2oppU7GrJb7Cz7JeHCFJ/jqeLXp4nys/CdTpm36SrXVKFSJqDm30Hi4Eu87Gmm14nXnfXV6tl1J81nk4CzTTOybDIC5N+084BaGqgVov+JmpiGrGo5ZoSItzOY6l25dGMReouiMy3tMeFofA2Tn1E3PaaHCeT9RQ8RiMWUnj6+0XXoBoxBOdbJ1LV+H0UZlrZdYRBKvcB7k4JZsphBxTwij3pL4x0wuTXwQ0T6AJrVn2X03uvPSzMI3UkDz9l8/XBVjlQYd2B9erjMdZ/CW98nfVbikzslP2qXzDSQ0IjfAWGBr+pHjbzRVryI9ZvTdJRuBzs3yvu9+VzgFyRsQfiD7+pZJ7NtdLAQyrJFcMSZ7ahpTtR/RRF5hdIiDRecKGYHFj9InYh+5TsKSe0N+i53uHkOHoCxgM0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(20046099003)(6133799003)(18002099003)(55112099003)(260925022911599003)(261021123027099003)(261022105027099003)(260925021311599003)(260925021911599003)(261021135927099003)(261102123227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AlvbdPtg8hemkcHeJ8ELCO1m9Mptz2ruspTzcoSB6aLXAKgjAAN8M5UGGPmc?=
 =?us-ascii?Q?gu94Ro8ueDoDfQ7nl1YctlDFcc4HFNPyUofKHdyjf6dcW1StGtO5XS3Dc56j?=
 =?us-ascii?Q?wiHQ7Pmahqw+19zKzn1bQUjE8ltNKqEen1pdRJ881Gtd7k3CizY6LFDmhypS?=
 =?us-ascii?Q?OfALLjPfdCkzlfPneV8FCkPXfAbQ/K338iqMsHJLLXsQ+k9EbM6Yg4xz/3BN?=
 =?us-ascii?Q?si1gagXPbiCS61dDcsuvZRgUC/COtnUj5Gp9slkyCxQVs8sN+SSdom4q9UDa?=
 =?us-ascii?Q?cqN79T80nSA3pQL+i7yakquhxeGit/hV1+qKN3ZxNmDuyuiErEexrx6mHVAC?=
 =?us-ascii?Q?OxxUJCfGE4qcWuB4elDEyqscVCZDkSrIa92UCeMIgJ+NkBVqD0qTU8M8+d4k?=
 =?us-ascii?Q?/wofFombUK1sFfznd3b9Adc6ySqH5iFHNdN9F0Z43Rvk6NtkhGOBXepfeyd5?=
 =?us-ascii?Q?nTXE9ppPuu4BsSuzM5p6yD6uIcpRgypA/Y2yYmrvu8YeQaJNuL/zJeT3fPsd?=
 =?us-ascii?Q?Nx333oj44ABqP2YTlH+RtBIE39Ump5cc9XkdhCA9Lfhf+ptZ0CRkzqlZpSpw?=
 =?us-ascii?Q?0aSuJC78GiUbf0uqrpE8IkA+E+kX0KDRH7qFR7HvU9ImeAaRIPhmaMAIQUYo?=
 =?us-ascii?Q?88YuiQj7jhnW+9/xAMIo5K4EPQxS+ojOSOH7xMHlYY4F5U0muFDITsW7L3fi?=
 =?us-ascii?Q?c2FBtwwmG3zzt0ntDZU9vg2zR4EXEk5YKKUaagykOa8mPxJpRdWrTPiVHs6q?=
 =?us-ascii?Q?rdSXFTKVXZtuoGy6ludrsSQywYpSE0+WvMwwPEoK/BYv1j5JC8sWSitaZBnG?=
 =?us-ascii?Q?+IDu3DEE70lBzGiqD1WbAyb7G66Ug7Hn3gmmfXOIAkRlC0WGQ+UZG+GpfXFd?=
 =?us-ascii?Q?qcxT0cJ/9lBMcHVgIoRHnM/cm5xB2dnOZmfViY9zPJ8qsF7a+CtSf3/BjeKG?=
 =?us-ascii?Q?2SeXLIIcaxm1+OOCV1gQGlCNQYGaNwcuq67dk0DBOJAX9a53ix3ODu+CaYuK?=
 =?us-ascii?Q?xKbQAQiLerWt/Jzbg/u9b3u0cFg7+xlOTzy2IJCHGAfcUKtKfWkZMZ/CPyzN?=
 =?us-ascii?Q?bWXXUGzTiNpsF0NgSvQHzoHwui25sNl1PMGkCmhh2cHaMtfKOa0l/9CZiCdL?=
 =?us-ascii?Q?zRiEwDsxFxMeLRcl/xnIbjLQi8XxlLNA0LNkHW8SlfrKjGyb2hMz9Awtn6Tv?=
 =?us-ascii?Q?lS+BSlAB8YFdPubxBuWZwmyyVnAhQqcgejSTq3QABzWwj+cww8g3V0k6hYiz?=
 =?us-ascii?Q?5izu1crfVR0ioR66nCehQgc9YydTv63z8Yji6qaoyOh3l/ypOCBIxXaglZUV?=
 =?us-ascii?Q?b+rSALL+H0nNRzY2404ivQPWpWEhfTFKzND4WH25a4TBgwbSfSwCYS3Pw6dO?=
 =?us-ascii?Q?kQ3Hf0nXjXCXyB3buKz4S+xLkMltecRcsNDGO22kUxTbOCHG/NbwyxVsh4DO?=
 =?us-ascii?Q?0QAGHFpLj2XIV3fiuE+NfD+pI9rEkkKd5OBal7Bb5zxLd0eLjgVWGksNPN7X?=
 =?us-ascii?Q?4cr6N786UiFI8IsyHz5BjcWMnAWjhRzPSEfSu9HZbhVlLo7LD2vbB2qUjnXS?=
 =?us-ascii?Q?0lEkzPkdsEbqcK4sK7zIJqnKQnDeauKC7Ib/tDKveoaYeqxcpFZEOV8noVMX?=
 =?us-ascii?Q?LI+Ig76WPefPDP/qYFPGtbIK8ignM0ThNRqNe6TCV+VDU0IpLZL0jcHXQ22a?=
 =?us-ascii?Q?roRDpB1HbCQxHin5ZYaMRB8ICXpfs/aGVusVsm04nRiEcKFHhLuJpve90u1R?=
 =?us-ascii?Q?qI+D9TvyF4mV0KOv+z0l8hyv5wRxIpQ=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dfb08595-9723-4798-7673-08df5abd5b45
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:09:03.8175
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1TWcC9UQJzeFSOZROGGUyAfLCKlKeRD8T3IwskBSGDigfPKZ+RmIoBnVML7BrFFeMQkCwjaFB4xzwoH9ny1GWGAvCfn2+XFPYP2mzgWw5ps=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR10MB6263

Even with the applied relaxation, the test still fails as soon as
stress is applied to the system. Skip the test on virtual targets
and tighten it again for all others.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
Changes in v2:
 * rebased onto r63, the test moved to evl/tests/

 evl/tests/clock-timer-periodic.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/evl/tests/clock-timer-periodic.c b/evl/tests/clock-timer-periodic.c
index 2871a19..4c480c1 100644
--- a/evl/tests/clock-timer-periodic.c
+++ b/evl/tests/clock-timer-periodic.c
@@ -22,6 +22,15 @@ int main(int argc, char *argv[])
 	int tmfd, ret, n;
 	__u64 ticks;
 
+	/*
+	 * Skip on virtualized environments since the test relies on
+	 * timing guarantees that are not reliable under virtualization.
+	 */
+	if (running_on_vm()) {
+		emit_info("unchecked (vm)");
+		return EXIT_NO_STATUS;
+	}
+
 	param.sched_priority = 1;
 	__Texpr_assert(pthread_setschedparam(pthread_self(),
 				SCHED_FIFO, &param) == 0);
@@ -35,7 +44,7 @@ int main(int argc, char *argv[])
 	__Tcall_assert(ret, evl_read_clock(EVL_CLOCK_MONOTONIC, &now));
 	timespec_add_ns(&value.it_value, &now, 1000000000ULL);
 	value.it_interval.tv_sec = 0;
-	value.it_interval.tv_nsec = 10000000;
+	value.it_interval.tv_nsec = 5000000;
 	__Tcall_assert(ret, evl_set_timer(tmfd, &value, &ovalue));
 
 	for (n = 0; n < 200; n++) {
-- 
2.53.0

