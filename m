Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796992769;
	b=bQmatD+Ib8sute/xW4LY7j0mpZ4fCbD767Qq45t7x8SHqqlWbNdDF4qEspZTbMnetgQp
	 9uiD0WvSjumwwNvJd1cjzlns029hoW9o7tji6s3ZYouM6r5OtOamHrtcGIn9tt/UL2rGV
	 kGQ/fBEG5dLzU3+HatMSXD5AACtfSevpj5tuZcBeRJCpWfsaAG98nnrKTdg+ANBvaDeP0
	 R6oI0EqNygGbffJQ2+CN1KtNX6H96GvFTSJafmTwY3GEzVHxicwNtVob/Mf2XJ1j54lMI
	 nfGFm4DPylI4cxZgLndzNYuh8lLW26iJkzrlWIX6AP81PMobXuXy1B9UlFJIfqnxrmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992769;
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
	bh=Eu6oZwpaRkL93fwOlCtS0uMkY9sL5NUrzWdcCP22o0Q=;
	b=uWUR0pS7QOWcAetWaI6mkKO7Gs9VaGRzZFNnf0a6fsRnXpfTMTCERh/az9MrKj9y36al
	 O4oJMjjw74t8ib225rJ7+hFy3AzWsSlXKx14P31UZK79yzD7fFybqc1OY1PRU2lXOk0tw
	 g+Mw+YxIH7zYaJbISFma6ve7IpEsUtkGIVaoLExdu4N1+oEUGmQ25iPNqI6ppjnZ7crkq
	 3Twj93vYoNA2o3pXHJv12iH+OEmW5bugU6n0DT7fOkJEUA4q80Or57g1LfjEsB+/5HVs/
	 pwN5RWqOOh1XRmGXHNvwwysOWokUrPyGOAsHRklGPF25wFxv6X8DFync2olUyfLaxAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Jad601cQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.69
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011069.outbound.protection.outlook.com [40.107.130.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2754606A68A
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2754606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Jad601cQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PQDoTeFBMOfCbVEOQaNSob2tDDWN6ZxXtd63zbYYmQP1NFtwyOD+7FFgg6e/+5p+IdlQDzFuEBIfevBoFnEiqpyN5Hjr9rBq0aR8PNB/10lMkjm8mMkOlsJFFuNG6J2Zde747jVIniuZRtBR61d6V8hCD9B94WQvXFBvYmPpJTyrJMXpFqJZBwN8Iul7W6dB7roGlvxHdo6Yq2v7sBTkCanvkFk9TsifUmzSOBRxBHPBe+k8wc9mODFR4UT113IfV5pwu/2fAkA14tyJ7lWlWTh8Euzo2+VVfaz87uW+YMpept4qCTpkG3EG1Rfk39cKTx2NKspoSVoMlww+rDw4Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Eu6oZwpaRkL93fwOlCtS0uMkY9sL5NUrzWdcCP22o0Q=;
 b=Lk4Kk/vVKuSLrg76iw/tamP28UsqkvNyfq/89R+36tI15C9/ABzYWgO+gmJ/cn864YesC3Sk7BJfwOLnxLRZRR3CGfyiyBKERM3gJsW7BqTiltOFHRcaxSSEXYcbFS78D/j0WGdSrlPifn2aduLpl72silHjFI/1Ul7IXpaIMnfFwOivYy4i72ShLNJTZtn89RYFVGfwQxVVHRbzn1/EKA3cnHWtUnF6rmqKD4u7TtUYV/IvEvCAbDdqjOffM/ANL9q5QHMAXR9x6/RfP1pGDueqnC1sEnyMFHyX8He55XRNxqbfBAQwBRZB0XcLA7vVUNqkGWrYH/jZXp7OORKOdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Eu6oZwpaRkL93fwOlCtS0uMkY9sL5NUrzWdcCP22o0Q=;
 b=Jad601cQqZuG8I9aRey6eqUJr+7NharL+SZqfxZb22Jwm9hWMHyaJmHYC5PxbNFB2HYb8zSjE0VdDxmExePHmBtU7INIiGYu1zv6GOMHYln8mhWDht18TBK1yLigOi6TEVSOUwWulITczC/o+pvQENCvoBqzyrybPs0ZtIdISbhGlIixafbjwj7CIODL7LM3xLIb0SWd6coOTZUenxGJwrDkWuywqZ2XpUZhQKBFYlBM9rfo1U9XcKxD69dpbcbLZwtpvgeMwIBhC9MMSzC3d/rlABOy5jSw1VrpsmjehXeikPb+pPQn2znyUVsvvRiyH2IheqtgUjiT22DhrWxxAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by AMDPR10MB992317.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:39:26 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:39:26 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Quirin Gylstorff <quirin.gylstorff@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images 3/7] ci: compress the test images with zstd instead of gzip
Date: Fri, 11 Dec 2026 13:39:28 +0100
Message-ID: <20261211123932.568075-4-tobias.schaffner@siemens.com>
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|AMDPR10MB992317:EE_
X-MS-PublicTrafficType: Email
client-request-id: f1c085d5-50ab-4449-853c-7eb7208e23e6
request-id: 9d7e9f12-6d8f-40cd-7b23-08df5783caa8
X-MS-Office365-Filtering-Correlation-Id: 9d7e9f12-6d8f-40cd-7b23-08df5783caa8
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|10070799003|366016|376014|55112099003|56012099006|10067099003|261102123227099003|261026135527099003|261026140227099003|261022115727099003|261022113327099003|261026121527099003|261022075727099003|261026130827099003|261028144727099003|261022105027099003|261021135927099003|261021133027099003|261021130227099003|18002099003|261009223027099003|22082099003|261021123027099003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	DRdxGo8QXlQBt7U+gBD0Np2BWYN28ReI5vRBUH8iAesFW7+CejKaE8cIEEXGlotP2x8WMdAi12/LtwP0CIE6L1D3kWxbdfbz1dUEmIhJKRXqOBfhlxiRXoH/gV8IfKcRdpk89m+3XJo1Pd+sU3xa1PjevGMOFLOy1oKuBL2VlE3dJ/zpv8zYimKEcg1sX6aBNXmVfXwwqjdCmnEt5Bb2n0XAwUmS57IecfgtFwNnHLSghKCUAkxKvhaj6YMMe0nuEc8b+hIbc/uO0VHRfCXoAbLciAIF7iOO62mjOIIyeHtMhjBAMXMunJ3cbRsxsAhvxAySMbZYT6EoMVMAQ5TPUFIcXq+57HGIMtpAJpwZ2QrZU5y9E5E7Jrrz675NxHfqR5JHSJyiZ9iH8Bb3+ySAk3a8ViGREth1MHyFCVxUyq5n5TIIZLQw3CA9vxH7n0dmJy9e8u+yvdrVhCdEf10zFIG9Jagv6KRkhBbWHMw7UqbL6+yDAlXjYJ9G4Zzg0TV+hFNa5FTY2DtqP0ysGUqwxz+dtbnxT5p2V5GyNGdP3CCBuyfdhY7q4o2PtqFBOpw8JOy5GOuLIquotX1P+BrvWumeRZO3nBnAG4yZ60F5Nz4Oa3ZWk7a5vJbznduTkxtp8VbTFovXr19oX2jidGsL5g/q/vZRDN/0N/yblWdTR6o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(10070799003)(366016)(376014)(55112099003)(56012099006)(10067099003)(261102123227099003)(261026135527099003)(261026140227099003)(261022115727099003)(261022113327099003)(261026121527099003)(261022075727099003)(261026130827099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021133027099003)(261021130227099003)(18002099003)(261009223027099003)(22082099003)(261021123027099003)(11063799006)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?P9FhaZYBQgAT4AAXlxb/Ibp8K7E7ZD+JtYEhSrO95wcZUyXWVNQ/VigkP53R?=
 =?us-ascii?Q?JZiNcEFsrwMgx6pEXRr6hQa+vU0FYV7HE5RreC12laVqupgGcgTCy8LhRK2R?=
 =?us-ascii?Q?SJuBnkBRGIODLRrAUed++q+ILTM0sBUxNQGXmBzwgS8/+Cb1HjxldFQqBZwu?=
 =?us-ascii?Q?jB7AR8utiZ/Yk0vUQax6aL15p2J7i05XVygmX6wa2M02vQqz7hRijyUkcMeR?=
 =?us-ascii?Q?uxbcZKM+OgPRQNBgnTU1jdrblCluO0phmXp/LGsMjLeypc+324qAAXINrzJt?=
 =?us-ascii?Q?F1Uy7wVP21Qv6WeNZiVeyDeHod5oDeciwwpXQOHzhSLLE4VQT7z5EC4ulLTq?=
 =?us-ascii?Q?wK6kG+umEEb9xQBxAulxJRunlC+ZUruAW564iFXekBq2yYww2gNNMmG2w4Gr?=
 =?us-ascii?Q?/a9ejKbXwSmbPPaeSod4+ZBvqDFj5VdQrwN/hgLwjlXSypGnlx7ng0lQGnjp?=
 =?us-ascii?Q?Z/73eTbSYik5twGKJY4atyrUfZ+7ZposRG6fyUVp4EEau1Zj4IIKzLPV7KN4?=
 =?us-ascii?Q?jIQJc0JruJmmloEz7IlRmllYossbmnkd7C1P3b0tzD82XzzeuQst2QDdHy1y?=
 =?us-ascii?Q?tatykla8DsEaEedoPHR0ixj7KlR6EEPt045VNTNQF65yv2kEwupN/Xk4buNT?=
 =?us-ascii?Q?AWQA20VNbxlrU1hExprsMlrG1bXGD4invZ+1pq5TkmoJr+z82hwLEtlwo5zD?=
 =?us-ascii?Q?hHR+AO0dt6HZ1qh9zRtF3PQw9Bs2QucpNk41e1QrAs+ulQ6xgnCE7FYT93dD?=
 =?us-ascii?Q?DH5AYS7NVRjTayGqWereyXXbYdedHwLfSq1akWAOzWAaK4fHyHFIhtEI2l9D?=
 =?us-ascii?Q?DVQYbeNJOuKo+zXzIQx61zFnkAeJ35XFfvNBDJsrHiWqoGxMagDxdToTjHV8?=
 =?us-ascii?Q?htz8h3oQ5iTUZkQvXivHHHKX7yjMRLOKYuUFpVc15GvhdmDUHNE0aDm/f3EA?=
 =?us-ascii?Q?Bypp9U2mPpcmRLLW+k+tGNknv4VLlCoUSDseXa70zArjtxvXvXntlMzls6vY?=
 =?us-ascii?Q?jVFV8ltvggZY0J+75/QyfvLk0GAbX1ctP4/w1n2wvByhN90NpW+5SvISqvu3?=
 =?us-ascii?Q?2p9iH6XK3rc9ukBgiBGnFdvdnV7/I09A0KF2ye397akN7bwmoW7f2vxV4/S4?=
 =?us-ascii?Q?KjCgKfxIOs8B4CSqoRujn8mF2u+qB5GKYDqN/aKXdBCL0SFDCq9P0aXaz+l2?=
 =?us-ascii?Q?BrjJBlnUi9ml3LLSrB/8h+7Eg+CjzUzIsDaWLoODkXRmjaTtV7ytqfyePHef?=
 =?us-ascii?Q?FSmV3d9dphwTxKMC0IeBLmkS9AFO8vmMxnMogR4hBqj31PlPgehxf2Rgz31V?=
 =?us-ascii?Q?kweGNrXH6INO67uD1bIbyg5R1LCukAewmTbdCGINMPcBQ7lAvMxCXTOdXqiV?=
 =?us-ascii?Q?2jY8jwFjxtCHtPbfl/sjxsn4w51DWIf7Rpt+m3Zog64j3JBYyFn0x0uSmksb?=
 =?us-ascii?Q?X2oDlnbpQG6ZWZoZZgfKOfsI7R5tdZOGMxXeIawYuukj9cNqEZbZ+XFbm0A7?=
 =?us-ascii?Q?qKImqaFMkvpwWPhh5u7s48o7iWpd2vCrZ5LRWos/SQrUWhFkc9rltPkR/Rq7?=
 =?us-ascii?Q?55qSz5O3lcsq5CEF+Kzjgj9Z4hU30VDAQim43v1r/02m6RyzgCpMTPTeWhlb?=
 =?us-ascii?Q?Fl5KumMNQ9M2WgkEG7OqnQmQrB1CiFnukHsU1OdJNHwi3fx7OTyMqDRGz3AX?=
 =?us-ascii?Q?6gYPYX66pxxmns6FIhjOwiRe5GrwDJje26INxo8jiLjvI+wPYlfCy7Qhg8D7?=
 =?us-ascii?Q?DLyQbglKi7aqtTzfcpeWNvRNgWwOo4Htw2Bo5Z+FHSUOXkpXYsmdYJMMSEn7?=
X-MS-Exchange-AntiSpam-MessageData-1: loRjEvNWLMGXCZgg6d04+snPUgzKQZOchWU=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d7e9f12-6d8f-40cd-7b23-08df5783caa8
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:39:26.5669
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vJi4RBVzqpqmsn+OMdO9CscApElvC8QfV3OghFIm+wqc2Tp0lQB23O+c4Mw7ryE7DJgb9vTM01E7vEln8DlecyGHW7On2QaLPmlK0SCkKWw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR10MB992317

The CI images were compressed with gzip -9, which runs on one core and
took about 90 s per build job. Build them as tar.zst and ext4.zst with
zstd -T0 instead, which takes a few seconds and gives slightly smaller
files. The LAVA jobs download them with compression: zstd, which LAVA
supports with the zstd package lava-dispatcher depends on.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 kas/opt/ci.yaml                             | 3 ++-
 scripts/deploy_to_aws.sh                    | 6 +++---
 tests/jobs/xenomai-beagle-bone-black.yml    | 4 ++--
 tests/jobs/xenomai-hikey.yml                | 4 ++--
 tests/jobs/xenomai-qemu-amd64.yml           | 4 ++--
 tests/jobs/xenomai-qemu-arm64.yml           | 4 ++--
 tests/jobs/xenomai-qemu-armhf.yml           | 4 ++--
 tests/jobs/xenomai-qemu-riscv64.yml         | 4 ++--
 tests/jobs/xenomai-rpi4.yml                 | 4 ++--
 tests/jobs/xenomai-starfive-visionfive2.yml | 4 ++--
 tests/jobs/xenomai-x86-64-efi.yml           | 4 ++--
 11 files changed, 23 insertions(+), 22 deletions(-)

diff --git a/kas/opt/ci.yaml b/kas/opt/ci.yaml
index e1466a0..0e5541a 100644
--- a/kas/opt/ci.yaml
+++ b/kas/opt/ci.yaml
@@ -22,7 +22,8 @@ local_conf_header:
     IMAGE_INSTALL += "customizations-ci"
     IMAGE_INSTALL:remove = "sshd-regen-keys"
     IMAGE_INSTALL:remove = "expand-on-first-boot"
-    IMAGE_FSTYPES = "${@ 'ext4.gz' if d.getVar('MACHINE', True).startswith('qemu') else 'tar.gz' }"
+    IMAGE_FSTYPES = "${@ 'ext4.zst' if d.getVar('MACHINE', True).startswith('qemu') else 'tar.zst' }"
+    ZSTD_DEFAULTS = "-T0"
 
 env:
   AWS_ACCESS_KEY_ID: ${AWS_ACCESS_KEY_ID}
diff --git a/scripts/deploy_to_aws.sh b/scripts/deploy_to_aws.sh
index 6c9d8dd..497779d 100755
--- a/scripts/deploy_to_aws.sh
+++ b/scripts/deploy_to_aws.sh
@@ -46,10 +46,10 @@ if [ -f "${initrd}" ]; then
 fi
 
 # ROOTFS
-if ! ls "${images_dir}/${target}/${isar_base_name}".*.gz ; then
-    gzip "${images_dir}/${target}/${isar_base_name}.*"
+if ! ls "${images_dir}/${target}/${isar_base_name}".*.zst ; then
+    zstd -q --rm -T0 "${images_dir}/${target}/${isar_base_name}.*"
 fi
-image=$(ls "${images_dir}/${target}/${isar_base_name}".*.gz)
+image=$(ls "${images_dir}/${target}/${isar_base_name}".*.zst)
 aws s3 cp "${image}" "${deploy_dir}/$(basename "${image}")"
 
 # DTB
diff --git a/tests/jobs/xenomai-beagle-bone-black.yml b/tests/jobs/xenomai-beagle-bone-black.yml
index b7a95bc..c80938d 100644
--- a/tests/jobs/xenomai-beagle-bone-black.yml
+++ b/tests/jobs/xenomai-beagle-bone-black.yml
@@ -37,8 +37,8 @@ actions:
     dtb:
       url: ${DEPLOY_URL}/am335x-boneblack.dtb
     nfsrootfs:
-      url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.tar.gz
-      compression: gz
+      url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.tar.zst
+      compression: zstd
 # BOOT_BLOCK
 - boot:
     failure_retry: 3
diff --git a/tests/jobs/xenomai-hikey.yml b/tests/jobs/xenomai-hikey.yml
index 27beb07..0df3e5f 100644
--- a/tests/jobs/xenomai-hikey.yml
+++ b/tests/jobs/xenomai-hikey.yml
@@ -36,8 +36,8 @@ actions:
     dtb:
       url: ${DEPLOY_URL}/hi6220-hikey.dtb
     nfsrootfs:
-      url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.tar.gz
-      compression: gz
+      url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.tar.zst
+      compression: zstd
 #  BOOT_BLOCK
 - boot:
     failure_retry: 3
diff --git a/tests/jobs/xenomai-qemu-amd64.yml b/tests/jobs/xenomai-qemu-amd64.yml
index cc09205..3c67fa1 100644
--- a/tests/jobs/xenomai-qemu-amd64.yml
+++ b/tests/jobs/xenomai-qemu-amd64.yml
@@ -53,8 +53,8 @@ actions:
         url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}-initrd.img
       rootfs:
         image_arg: -drive file={rootfs},discard=unmap,if=none,id=disk,format=raw
-        url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.ext4.gz
-        compression: gz
+        url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.ext4.zst
+        compression: zstd
 # BOOT_BLOCK
 - boot:
     timeout:
diff --git a/tests/jobs/xenomai-qemu-arm64.yml b/tests/jobs/xenomai-qemu-arm64.yml
index 50eb1ac..274463a 100644
--- a/tests/jobs/xenomai-qemu-arm64.yml
+++ b/tests/jobs/xenomai-qemu-arm64.yml
@@ -56,8 +56,8 @@ actions:
         url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}-initrd.img
       rootfs:
         image_arg: -drive file={rootfs},discard=unmap,if=none,id=disk,format=raw
-        url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.ext4.gz
-        compression: gz
+        url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.ext4.zst
+        compression: zstd
 # BOOT_BLOCK
 - boot:
     timeout:
diff --git a/tests/jobs/xenomai-qemu-armhf.yml b/tests/jobs/xenomai-qemu-armhf.yml
index 0bfed71..5f8d8ae 100644
--- a/tests/jobs/xenomai-qemu-armhf.yml
+++ b/tests/jobs/xenomai-qemu-armhf.yml
@@ -53,8 +53,8 @@ actions:
         url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}-initrd.img
       rootfs:
         image_arg: -drive file={rootfs},discard=unmap,if=none,id=disk,format=raw
-        url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.ext4.gz
-        compression: gz
+        url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.ext4.zst
+        compression: zstd
 # BOOT_BLOCK
 - boot:
     timeout:
diff --git a/tests/jobs/xenomai-qemu-riscv64.yml b/tests/jobs/xenomai-qemu-riscv64.yml
index 4d10c1e..11b0035 100644
--- a/tests/jobs/xenomai-qemu-riscv64.yml
+++ b/tests/jobs/xenomai-qemu-riscv64.yml
@@ -59,8 +59,8 @@ actions:
         url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}-initrd.img
       rootfs:
         image_arg: -drive file={rootfs},discard=unmap,if=none,id=disk,format=raw
-        url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.ext4.gz
-        compression: gz
+        url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.ext4.zst
+        compression: zstd
 # BOOT_BLOCK
 - boot:
     timeout:
diff --git a/tests/jobs/xenomai-rpi4.yml b/tests/jobs/xenomai-rpi4.yml
index 4074825..30d18e5 100644
--- a/tests/jobs/xenomai-rpi4.yml
+++ b/tests/jobs/xenomai-rpi4.yml
@@ -36,8 +36,8 @@ actions:
     dtb:
       url: ${DEPLOY_URL}/bcm2711-rpi-4-b.dtb
     nfsrootfs:
-      url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.tar.gz
-      compression: gz
+      url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.tar.zst
+      compression: zstd
 #  BOOT_BLOCK
 - boot:
     failure_retry: 3
diff --git a/tests/jobs/xenomai-starfive-visionfive2.yml b/tests/jobs/xenomai-starfive-visionfive2.yml
index 7f8b515..bf9a9ec 100644
--- a/tests/jobs/xenomai-starfive-visionfive2.yml
+++ b/tests/jobs/xenomai-starfive-visionfive2.yml
@@ -38,8 +38,8 @@ actions:
     dtb:
       url: ${DEPLOY_URL}/jh7110-starfive-visionfive-2-v1.2a.dtb
     nfsrootfs:
-      url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.tar.gz
-      compression: gz
+      url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.tar.zst
+      compression: zstd
 #  BOOT_BLOCK
 - boot:
     failure_retry: 3
diff --git a/tests/jobs/xenomai-x86-64-efi.yml b/tests/jobs/xenomai-x86-64-efi.yml
index 0014429..ce73b44 100644
--- a/tests/jobs/xenomai-x86-64-efi.yml
+++ b/tests/jobs/xenomai-x86-64-efi.yml
@@ -37,8 +37,8 @@ actions:
       url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}-initrd.img
       compression: gz
     nfsrootfs:
-      url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.tar.gz
-      compression: gz
+      url: ${DEPLOY_URL}/${ISAR_IMAGE}-${ISAR_DISTRIBUTION}-${TARGET}.tar.zst
+      compression: zstd
 # BOOT_BLOCK
 - boot:
     failure_retry: 3
-- 
2.53.0

