Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796992778;
	b=P4dPaUjddN6SF5+iBiaO8FszmkC9kpsTaNsCnnwHhosgo6HM2Fyi52bahY9p7tsT/FZk
	 Agtnq99f/xZ3VLOW8DRo+JCvL5B4m1OJPDDN1bW8eBKEvVEb6TQ9CvX2EfM9bWHwcy9zq
	 ppajvx4413XKnqO9gq1Ras/pQL8NBbC0uYtvfIMEnb9T4tJsFrMcOmnAa5PZZzbi/uk2d
	 D5yMRBz+llpABUX2FNnmgwnqyzsh35fNzyyjqQ1G+vg+9PFZ41TWVE5sPXDUJ2iUTAxE4
	 hcU3XojQiQ+X4sASpPpH7LG7ltog6UjVGyxr/5pv70g4NDXNScp6XaP77x/Gl7Ns57w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992778;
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
	bh=Pz3TJjlLdWvE+HCfC0D3nJ6SpRCqEq9eRVBgs/7rbyo=;
	b=YE1TkTn0VsI1h4z8Cv4/AhSj515CTgWpMlxMfFxXBiE1XfViTH/s2uIM1VimFECA9UTP
	 qtuxZnK5er87H3Wo6FLEFl0sJbH5VOEnO81SQnkziEA0CHGsJzRTwWeyj+1RfM24EqxMb
	 by5baoAHSDXvNFB+cq5cluLc9ngfcm1ndACgtVzZs5CwRNCosLUkUmjadlViRc4UHlixG
	 Y5Pe3PazdmfVcynXCnJk4jEqHWYq/dRv1NV/3PYq2BaRk16t3ArBPAH8leNqBLqGgD4y5
	 5LkFUb5EELf/nAq3bCtvEJbzTPFE5hQP4/2aRASE01Zkyj//iOwMmbINebG/3z3sKzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=gBOlL0eK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.62
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013062.outbound.protection.outlook.com [52.101.83.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F6F606A32F
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F6F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=gBOlL0eK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vai+FsYhx4Ep8+uFf4sTe0dRFBC3dTJuFb46NEKvsGNcCitfXU0TDLuzUbd48j6/DdJOUtbtr2kuEcQ3//IN2FvHBVrdJ0QueYg3CSiHdxwni2CYfnL/UB/fmxM5FQrV9mRC9SK0QKaxDW1T1Gs1mXd0z34j5ZhsDVBUVFjIyIl6EKnyMnlLgR+yHbbun2/vEnAfGIeWs/C88FbVq0Rr0mDYOZhVAU41QU1TrLu+C1D0Zec0wQybaBfG5i2BJP7gPL6BDl3kyv65XKsgypD/ketjSd6kSTZCvqv4EihV0Vp0DIuFsfri/jDannu6ZMopyX6paiAOIWdle/fRF7trjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Pz3TJjlLdWvE+HCfC0D3nJ6SpRCqEq9eRVBgs/7rbyo=;
 b=GA2ab980hTnh5h71tIwgvnaJJFaGTk8YRBV+t4wlytFLhcqdDecBONdeqGtAzR6hpy/KzQAzs/Yy/hoUGZOCqGhsPD/o3HfGU49hW+d3WMm5FBpOAUZt86cWWm7QtXGyswPuwfb9irdPKCPWc4vPuCIqswtYOrtfinHdsw6mpPGswFvMes+YD9y/m3pC0rpL4udg6ts5QFKQPiSxixT31m428bKxvCg64b91beJ+9ra1P3uHo4Eozok19ePBJ150y66tpBmwNDVY0oDn7SRJ9aYF0joP7Mt4FwjdR12x5qcqY2P5WXmAzxqmsE7Ap1XvMKIWpY6PAkZmfjSeeZRQQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Pz3TJjlLdWvE+HCfC0D3nJ6SpRCqEq9eRVBgs/7rbyo=;
 b=gBOlL0eKzaaKISybddJqo7GdEbt/t0Z5F0Tb/sCFJeMkq06iNNWqwA6xQOKsxxK/4g1RgL9lX2nP1USv14PzVuJOEJM2xhBdAe1dU4gVlhCNnbfc20CDcof5gFjVuTPhKrPVNsN1hOiJlgp9ywk/otD7NY+uv1ibLT2VOhcsfSXj0Y9VJW1LDkaYuucaRj3T7RfNQq2u0FO7EVEbRZMnGeZwOK6D05bl94s3ofLLhMkrMtcttFTzYWzqB5rQYIvZTdqeotbVkhFhDSLYhrSdodCdOW5lAhUuF9QzTwdPSIhiA4otKiysD4VTdUTfu+iYWIl8DkgMM8472DWFFSAATA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by DB9PR10MB7268.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:39:29 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:39:29 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Quirin Gylstorff <quirin.gylstorff@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images 4/7] ci: speed up the rootfs installation of the CI images
Date: Fri, 11 Dec 2026 13:39:29 +0100
Message-ID: <20261211123932.568075-5-tobias.schaffner@siemens.com>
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|DB9PR10MB7268:EE_
X-MS-PublicTrafficType: Email
client-request-id: cd105f9e-77e9-4950-a9d2-aa0c9bcdc0d3
request-id: 9eb8e620-749d-465a-344a-08df5783cc6e
X-MS-Office365-Filtering-Correlation-Id: 9eb8e620-749d-465a-344a-08df5783cc6e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|10070799003|366016|11063799006|56012099006|6133799003|22082099003|55112099003|18002099003|10067099003|261021121427099003|261102123227099003|261022115727099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	QIkCt0DoMqunM06AtyXchED6/Kcm4yAjQpKTniNsZrWXXIMUClIPYKjrWk5wwvldRhzYbKvHlPAF9ZvbkN1KP/yyc2Ub69BW1uj2v5JZcvZBkeYBbwb1rd3wOTVhjS8HjeRxEOhUOSEolROupbaJ5ibzh3WR8feDEckRI69ZOr2d8U/R10D460+Ch0rrcUEplxKBd10217l4GNPIzJwwVPRiHM3AmDN4XaFnw6Gi2zDHcLl1+U7NWRFev4WUeDPkf4WUKLwX19P0VgrrmZxPCJKmrX2vZYBLE69rIUxRUsHmwe40oq8zIeUJ2UKj4UKE3baGVdfoBZR5hFyoKMLIEwbF5oxkJDynWRknPdYFmtpubZTKo/StGKHHeAKpQ/X+oer3XI5FHBz/WH86n7CSUIH6doyE0A3XbP3aw+ZThuqpuZmeY5x+Jorxi7YCDbqtyBWlFKhRHJ/LfLonzfvQlc/v+1FSuVCsUebHCXqrZdBYBrkQz0tGUOhWyk1I0u+tyGcrKdn1vwIcux06BHiUxUPnsJ/iU3iwCf7a19/3MfzJ7UWn+1psSVGIiFazhGtMD94EXqcaG9qDHKwY0UwuBX6WQDbrh+RIzpBllHK4ZwNo188EZvHfy7krBV3lNSOccEhM3IOUG4jaDgwLuOJ3csFoFXt4ZJIsNnhzzZ5qENU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(10070799003)(366016)(11063799006)(56012099006)(6133799003)(22082099003)(55112099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261022115727099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6OZ3M/4pxBpF8NSiCBggPT96vn/AWbd5n2MqBf//YsH1yCJWdFs+lUGFH7Un?=
 =?us-ascii?Q?8VnUB0RImJeiam9xZwWT9eiUUwlJBMareFmOazza3TRZcKUpDNeITU5vXcrI?=
 =?us-ascii?Q?Y++zFM5ANJiwYnJVDdklWTqzBpWZm8mOxZcnTSSD++gYYNU9/emVMZ64U88s?=
 =?us-ascii?Q?sTTl4YfTvTnETBF5k1xMmik4UEL6r+TGpuB7pT12q43GrS1MMZ8YkXjHNTgw?=
 =?us-ascii?Q?+eKIcbMDxrxmXe+0lGa+KLEdyfffedi3nPV85wMCwFkpbJKNcIyy7gamb7dU?=
 =?us-ascii?Q?CQ3UTS3exna8ffEI7hy25Xk+49l0GTfqDUH6nxpmmdTDgO2Oa8ppIZ2Y0J5Q?=
 =?us-ascii?Q?6M6hHeqjasuJkoRcHQJf3a6QTiLE+0bMrTpTMf9K0MI1BR7zSrIzivXCwoRD?=
 =?us-ascii?Q?j0YVEcidIcfVr0p7Cvvn1ugzKTSGmtE7Ve/L5mKfmuM94vuXSni5X3eCyrZ1?=
 =?us-ascii?Q?q02/A4jhpKmtgYRL6pgCvC5fQ9HgxDJTPBCpQDD3ulTa93rh1e3EUTrI44zU?=
 =?us-ascii?Q?tkZCd/WaEOp9aT642xuisA0hObhntfW3lyTOMdx7fIpHNz6wLDwd0zv9wdUm?=
 =?us-ascii?Q?wOEWOMSMkymB6cc6eOUS3U4res55BwBxR8tLhCu5miLtnW1RsXRpmxxYB012?=
 =?us-ascii?Q?CA0vf4vOgPOCf6Is1oWCMEfCquSDf46lcvLljREOy42AZDv9oKw94yjfnxpN?=
 =?us-ascii?Q?t7frBciVmcyDhLQ8WIFlaiJAQDa1XFev7mVIgB/FMFq3xUJFVlbAIGlnk8gK?=
 =?us-ascii?Q?mSZ+qzqClV7xzLGM97RBjpZGI5cyKOH5U1IoBFBQ4CIVB3JIxb0kBLXRaMma?=
 =?us-ascii?Q?V+uzMc4h/c1JQCb7PMTbFnZRAQuaxmis72Fr35YHaBUBNYA3KBfnFZQWJsof?=
 =?us-ascii?Q?qQPFySiIagxERmvW4iQw7psFdm1jUSX2LxE3NxzmDUmwhgFtlK21MH1v9cRc?=
 =?us-ascii?Q?1TeeKS6hH+G6DDNN8RCv3JxH0xqvQ496U8bws4+YrngCL+fOzmiHnYnlJN0K?=
 =?us-ascii?Q?l1lI/52UWEMFYClVbRSL+Y6ov6SGaDcqoraYDJLmKbqVzID4LlAvhh90SkZl?=
 =?us-ascii?Q?p1RZ8lLRwzo9byMPLP+ngTA2mcb6buwItmZ7ftKRb6CFQtijNzSAlUqW6M1S?=
 =?us-ascii?Q?90xIDinT6Q9BD4ReagVzSiZF+LxZzcg7xG5hBM/ygKGfcN7sTfW5/hJKYbDa?=
 =?us-ascii?Q?baYweKR6vzj49g2QXfVyKJTR6NoFNtV3HFnRxwj9WFKDsrK1lTAR6lmhhvgA?=
 =?us-ascii?Q?kTZ00Sb3REoUTNohP1mxW5AgWCWL9psf4TqQjLnMylM13zyV86fI+Qnu44wK?=
 =?us-ascii?Q?RPgtMqMeGMuxiO8izlhJvstsNFicd92XLDO6J9VtFHPvlXsp15J/9ZdZ3iPW?=
 =?us-ascii?Q?KZ/Y07FlT4XPi78c5/EDOvGedFTD/hbj2RF8xrwmxAlzVEfgMmKgc1aOdUL8?=
 =?us-ascii?Q?jTEgBI3iiSvSr8tdBSKAl8CkP6K+5Ql6XdK8NwARho9nfeInbspHB8nQYyuE?=
 =?us-ascii?Q?EzxVbDet2I7HlFbdfFXBDfs+aVP/Tjy4JoKCIsDaS1uBu3BvK/cd1zTFdL6r?=
 =?us-ascii?Q?Kb7kUCDz068zcey1SRubZ0XNl5ckBisYVInXWYTbB+E/R8ppNYbwhSPBHw6B?=
 =?us-ascii?Q?kR5pswVZ+tG/KaHMc7oIxd440WXfUxauPMAO4q7OJhHVA1T2n/zCZc4Gix5S?=
 =?us-ascii?Q?q7RaBuN0wDrNcPtNxWPIIIbzQdhmgn+XSaRPOjBq3UiB3GkpL2qMpNvUQudr?=
 =?us-ascii?Q?UyObTGti0Bu0HqkENU97XppUjUw2mHqq83dEO2wTNbGcoKTdVncGsm9ipk5n?=
X-MS-Exchange-AntiSpam-MessageData-1: 7A/4htRg46gxoK5eNsHe6USCwWR3MyVB3xc=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9eb8e620-749d-465a-344a-08df5783cc6e
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:39:29.5718
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3dpRjl+iIAl0HE8GSNq0KwajaHh+Hdo05kQNKrkBwUqKYFF/xRNOACISUngMieWYf2qh4BBLs3Wnv11kwtrFJ6wqXxz9IQ/onevgRY9exKY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB7268

Installing the rootfs took about 6 minutes whenever a package changed.
Let dpkg skip fsync with --force-unsafe-io, as the CI rootfs is packed
into an image right away, and drop man from the CI images, whose
man-db trigger rebuilds the manual page index after the installation.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 kas/opt/ci.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kas/opt/ci.yaml b/kas/opt/ci.yaml
index 0e5541a..e5e1909 100644
--- a/kas/opt/ci.yaml
+++ b/kas/opt/ci.yaml
@@ -24,6 +24,9 @@ local_conf_header:
     IMAGE_INSTALL:remove = "expand-on-first-boot"
     IMAGE_FSTYPES = "${@ 'ext4.zst' if d.getVar('MACHINE', True).startswith('qemu') else 'tar.zst' }"
     ZSTD_DEFAULTS = "-T0"
+    # CI rootfs are packed and thrown away: skip fsync in dpkg and the man-db trigger
+    ROOTFS_APT_ARGS:append = " -o Dpkg::Options::=--force-unsafe-io"
+    IMAGE_PREINSTALL:remove = "man"
 
 env:
   AWS_ACCESS_KEY_ID: ${AWS_ACCESS_KEY_ID}
-- 
2.53.0

