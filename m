Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796992766;
	b=IQquBLqOJt1bojpSW7QX7CNYUGwTCEup9X44GW4QHQdUgWVZCsFLbFm7/tmg3hfuID30
	 4FFR9Goo685kn3LPAdqsMJkvH/ANL58zZQLmXgZg4mVO4hgvl+JBAYJpi4UIqNej6KSHt
	 UGNy1xd/ZDOsypaY4khbO0Jpto10j5ulhFyOavGhWAS6KAo9/qr9MElHsdRq4a1GUpNvz
	 cqDtY4dHfWBwf0ZGwvQrAWQmZUM9sYvV1/ei29JphPTHD0Imzf2sTxr95YWykHGNSN6N2
	 1/1O1e+MXkWMfg1ldqIJWkrrPQXTH4AtfAoO4kU7SwMFQLBcNsrrabmEGUtl8bUdCUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992766;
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
	bh=IPh9sOaIQeSOK0Oe3hXzo5+xnKlWGIS0gYbFI9FqPJU=;
	b=YTEMI/MrRfAE1XpQWzkdXyrntIP4fgNEYF7Za85Qi0/sxluKDG+CLwQpIa4w7UeGzmRt
	 2TkeR8gfEmji8cAL9YY5UN4zmPOS8BUP5kWjhS2kdVREbkKywm4jKP2LRGm6yKrTdvL8l
	 EZNDGjuvH9Hxcnf+yp34cVdf2oUpDEoBMG4SmZwVaofau1nOYRf4R+65AXGND4AEsV+0r
	 T4/LVNToCfIRZkdFDA6vVjM8cOU3y8HfTTKX/0ne6xG5JAoGCa3uaAtm0eTkDCL5E9nNR
	 qQ/o5A6JDG7/9t2Iw9jZoJoKe/NPas+hED5Cjc9YRsw/QGcb/Oy1LfQvtrfQmdLPHrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=JxanQvF0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.60
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011060.outbound.protection.outlook.com [52.101.65.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C14606A68E
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C14606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=JxanQvF0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OhTr/In/3ojbc/EntHWxeo+6lL0oJzDZ4L6pEtqFs59oQKW3DjcL/K7rKRXmxdLsOT9NLq4eEOnhI200AULUR/QB24fjc9wAGlCoQ84CTpp57rvLlW466LSmptWJwM6yNDiuaSuFnlsMoiHq/oB4dMCM6vq1caUo5dmlyrRLo+6glbkvrQALpQYKdrI2pjFgqmqoSod+xuKlNM7km03saMhaxx6o1GVaurC9oz6kMIIbqWnNCAlnq+YmJMo2wuHUJa/KaTcRJFzXc/QaFH2PgLMXTlDZUcVAzXkFw5xby/aoRYJCwv4C0rtuOdcuNvh1ads9VJWUsldf6JG23rMy8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IPh9sOaIQeSOK0Oe3hXzo5+xnKlWGIS0gYbFI9FqPJU=;
 b=ddgOgyw5BVI0Upqh8GVbQzrzubt0Kv4WlNg6D/8cq608fDgZ8ZLN+f6jwRj4sneYOU4p5knIJDVnMAzQvbN+uZn73owIgbmdqHHfp2bZUSKyMOJUN7V5iIAp2PMTJMdzYTX6IohUU6aoGipaX7niY7M1OcV/2iQgsCLQw31g1LOZ7ox5sWswgGUlx04Li384W9E63Ky9dVVJAO4/ay0rN+8aPjhikJd5QQne99UFXU91mCJUqRwWySbtdYkzQzjH5k2Xxlbpt/LQtuIUT55sKl7zywCbsIC3ZOvVcNKSM9vH1lEAwNL4bJd/tk4AtqEHY8CXgaRzAPj+6skm9e1DQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IPh9sOaIQeSOK0Oe3hXzo5+xnKlWGIS0gYbFI9FqPJU=;
 b=JxanQvF0M1jykJcWg65wO5jnCA3XSVk/Odfrfx5xlXLqZXXgbjh3UjqUChAhbUZCcqC0cSNdii6jXn/+6z+nirDzrJ0UPzMI+IDIj/4Acs8906ao9DPh2m3p84CE0ptLPGo886Uv98I38CLqLRzYjLoYw0YjKa9mpWnZVDoiv1t/CvIGl6LwClemdUdVWv/ztB0430Cu9pb8CAx0iPwjMgBWlzAEXRQlxJG4BYPKlrzrEetXz25LvS1PdfX8ZJAIkas1s+ETn8LfKDSH0tZoawyUYICuIV6JuDUiJTQIcRGt4sdbzl24xY2lbeTGorRpvX8gC/xtzpbmgkF2laCsGw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by PA4PR10MB5660.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:39:17 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:39:17 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Quirin Gylstorff <quirin.gylstorff@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images 0/7] speed up the CI builds
Date: Fri, 11 Dec 2026 13:39:25 +0100
Message-ID: <20261211123932.568075-1-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|PA4PR10MB5660:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8dc129b3-3f56-4a2a-b6f3-18d7fd44fdc0
request-id: 3248a709-261b-43ef-f9ba-08df5783c51f
X-MS-Office365-Filtering-Correlation-Id: 3248a709-261b-43ef-f9ba-08df5783c51f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|11063799006|6133799003|18002099003|55112099003|261022105027099003|261102123227099003|261022115727099003|56012099006|261022075727099003|261026121527099003|10067099003|261021121427099003|261028144727099003|261026140227099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	BFZyLVtd3eIQvt65T7dL3oLE35irKYoILBtAJrKf8KKsYh2+rjF0W+7uC9rVjq1NjMVUnmP59cGVH++hlVxGDxLp0RXJMRaDNjTgfX2K9bKRRoQnDMXWXMU8+O9r1lHzjLOyb0F0WD+VXbhQ3u/PgbEb/Q2RnYjU+LsjDk6+4+8xi1Xz+9Bm3HTZLfsedWFOMsxGora9VL32XRtVgjauCZNtBynR3kPMltUOYm9B0HazM2xpzkuavX3F7jxAudhXp30/2HOkmiuN+ZsKdNR6fn96g+NJ7TB3lgVfSUHLVRG+nJ5DY5vzhCz06NOsqsR6U7kPKMjmDsa6kbOoFu0EpaXFz04WQ4u3q3ZcxXStZwLIC5YyEF61hkrn1FaPmPu/bKiRCXoSIHrAfM8y+aJUepJ/iyc6xyAyBxlXCMC14cok9rXWqO46vJh+nUmS0G5mf5KOOMmCyyUkFNK2XdlS4Ju7UCaK82MHJ1PwzQZ2Xwar+RoFC9ukkal8Be99OWOZIBAihFq/sZrx3mYhFLKG8aeNNs6Sd8bqi4/xuFTEpeLhV56M5gw+ADOSylzFb6Tvg4K6pj3iJEDYe+OIA7sjQcab7fTdLyliCwonwfUwrQYSECT0VDgB2VzMHLGna17PwgBnKdyUFhmNiiR9z9yoX7P6c9S8LY76LcCPkahMg7w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(11063799006)(6133799003)(18002099003)(55112099003)(261022105027099003)(261102123227099003)(261022115727099003)(56012099006)(261022075727099003)(261026121527099003)(10067099003)(261021121427099003)(261028144727099003)(261026140227099003)(261009223027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IpjJuWDSQvoLBzPCe5hRU5SFcGNvWG89hU+xRqsjPsZvwF63GdJ/SfKA0Euc?=
 =?us-ascii?Q?jmEKAVaW6hdMWtgp5YQYyYB0fhZtc5aX3BtfiLPU0M1jr5EKMzZyztrdS5tz?=
 =?us-ascii?Q?TVHFyOFESr2BMUn5WiA8Icm7HXHP3MD2/T2kUSMNCVx5LDEEz2UwLg0VCnao?=
 =?us-ascii?Q?ozl98jEl0O98HAXxgDfXMswAdJliPokmDPdEAFphS4chEIa7+yqvMsJ7EEKG?=
 =?us-ascii?Q?6CjiErx5eOf9Dtge7/EaO0hB8TWH9dJ8LLN8t6zeT28MRDY0N68OERRdNmPU?=
 =?us-ascii?Q?UlFglx0OW7AJvODY5qboZwX1uaOtgfn19hikN673WIzw4hn6Pr1Gf58y1LLo?=
 =?us-ascii?Q?ciX3WYUcsHYb+LWIXE6wTX6x/LYD+Qi131ZzVQ6zBrh+7PEY/oPH5cRyroxr?=
 =?us-ascii?Q?ehlkq7ZlWjVEdRPl/VJ2OdzZ5PYS0+XnkO2y7B61s48sBFAjeaYRGDc885wd?=
 =?us-ascii?Q?LZ5E6PFmTkBylgSw9tITXRPd7pYTnJu/akZECaVAat1If02K2evbVVj/grR2?=
 =?us-ascii?Q?/ic1UDHd7XAmY6GwXG+AQJiNwXONWT5SVPav3a7WjFqZllrkA554h6aeYbjy?=
 =?us-ascii?Q?bGD4AvMZGh1u+GrKmGp/H8dcOQY7kdyq28lOVboPXn4+3IAv1shQ58hpRsgU?=
 =?us-ascii?Q?t+XwywqAdYAT4q5XksTJ1yqzoK+jngd8A1aneLUA01wpKj+FTbPlGoc5DNdY?=
 =?us-ascii?Q?xiCb517uD/ka5GxCXR9qt2rC6PxVD0tN291PWPVVta7mN/SANGL0jbVq73wC?=
 =?us-ascii?Q?ALm4SS8Ovz2aucdjfypd+gMAo1AcQ1vsLqyBYwEnYGpZFGmoFDlPYqO5kgrY?=
 =?us-ascii?Q?8oOAoZrgsXSFSxfXqlcpIIHIoR6/v/4Chjb2UcrwdhwNYZyUms3cGX3by/ba?=
 =?us-ascii?Q?PztH4rdMcNBLwEkRMR6ki1Vs5qL48uf741FD1lUCeMYAcZHyJWUn//hmepHC?=
 =?us-ascii?Q?Km2bVCgpt/oKYYrBrFYoP3rdWR+cqA5rI8zlU+Dk5CPi2ykXD5H8svnUB611?=
 =?us-ascii?Q?e6q/05mjkFdOkUJulR2jCnwNQdBdUzItongk89FIVI99EMkD/F/RIeMfy9EO?=
 =?us-ascii?Q?sFoHcpJj+7xQRJ0vy3OqDmKA/Kz5de9Thp9UX8Mv2c06KsIYn9XO1k+te9Gp?=
 =?us-ascii?Q?ED5/5iulAXLtk44Br4jGsk4kLJ+ypz5QLaEaurIfFKLYO3aeMQZznppqSvz8?=
 =?us-ascii?Q?4zMqyEHzicGvWouDd8ZG1h33FTZnV1PZTXkty8jrCvcMrQqwg4MUHpyFJfI/?=
 =?us-ascii?Q?XYQIl7YhKCyxj16mCihWaV5zFD3eiQbQwlRLXCGOdIVodIvAtNtsiiFyLmoV?=
 =?us-ascii?Q?9RriYNq2MZVFZLTU+Vm8UvZPjKD8Iy3UOIE+bcaSbUjN2QkPlq5JUhK1VWuu?=
 =?us-ascii?Q?P77DbckVaCF8ZTU9OGqHkgD3Qr5VLgXDqZIZLUmayiQJz5LZ1v/MPesVDTc9?=
 =?us-ascii?Q?cPlWvmdYihOd5l2vQcxzLdEyyVQ/DmRPijgmmWRdrQcZfnBGs8DmguU1E9S5?=
 =?us-ascii?Q?VCBZKUH9rYbM1Q9Lz4y0MrvoE7VI9YpzCEJ5SAxRtYvYsgvlgODVYMRG3C2S?=
 =?us-ascii?Q?mfSGRopFEf0lRvsmpNW7cdYPIfoXBkY58lT6tm5IdHsrsspiId/ZNvw4Yzbq?=
 =?us-ascii?Q?skqqgGyGU6/vgqbhckx3/5dA5pNhxpUD182mzOb3feY07TPdf9d1rg5/4PkV?=
 =?us-ascii?Q?KOqigbe3ZAuKVCAVwHdbqeJhiObVd6OW53QdGj0YQxRAmjFpR3nV8IYgPXHb?=
 =?us-ascii?Q?LVNYtVIFZO7fPdwYxaOdVBJbfUPUx5blcQJ+Act2ILc28P2+XWm0hm3GDF1t?=
X-MS-Exchange-AntiSpam-MessageData-1: nMQrpL32NIr/znjdIgXad1hqqHeGKVFhf/Q=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3248a709-261b-43ef-f9ba-08df5783c51f
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:39:17.4152
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 72Fz+pZmZNlfr+K0MeGVa8Z9K69zEg86so/t5aY62+eS0Tt6SpEIO8iUuiHwawiJGrjdRHVSdE2tj4mvYb+ME2WfzKgKYyRvGxhEYNhI+YU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR10MB5660

Hi all,

this series cuts the time of the CI build jobs. On our runners, a
rebuild of an unchanged state took 14 minutes and a cold build 49.
Most of that was spent outside of the build itself:

 * three full listings of the remote sstate cache per job (~3 min each)
 * one aws process per sstate object (~20-30 s each)
 * gzip -9 of the image (1:30)
 * the kernel compile after every new commit, as ccache was lost with
   each job

Patches 1 and 2 drop the sstate listings from the build jobs: the
statistics only come with SSTATE_DEBUG, and the cleanup moves into its
own pipeline (ONLY_RUN=sstate-clean), which should be scheduled nightly.

Patch 3 compresses the test images with multi-threaded zstd. LAVA
supports it, and lava-dispatcher depends on zstd. In a local test,
gzip -9 took 524 s on a 5.8 GB tar, zstd -T0 7 s, with a 6% smaller
result.

Patch 4 skips fsync in dpkg and the man pages in the CI images to speed
up the rootfs preperations in the ci build.

Patch 5 reads the sstate cache through the existing CloudFront
distribution instead of aws, so builds without AWS credentials can use
it as well. Uploads still go to s3://.

Patches 6 and 7 keep the ccache of each build job in the S3 cache, next
to the downloads. Doing this per arch does not really pay off so I decided
do it per job which brings great improvements even with the limit to 2 GB
Still this comes at the price of 2GB of ccache per Job which results in a
maximum of ~170 GiB of space used on aws as well as generated traffic in
this order of magnitude of download/upload for a full pipeline.
Feel free to drop this if this will get to expensive.

Note that patch 4 changes the sstate hash of all rootfs, so the first
pipeline after it rebuilds everything once.

Tested with internal runners.

Best,
Tobias

Tobias Schaffner (7):
  ci: print the sstate statistics only with SSTATE_DEBUG
  ci: clean the remote sstate cache in a separate pipeline
  ci: compress the test images with zstd instead of gzip
  ci: speed up the rootfs installation of the CI images
  ci: read the sstate cache over https
  scripts: s3-cache: take the cache name and directory as arguments
  ci: keep the ccache of each build job in the S3 cache

 .gitlab-ci.yml                              |  8 +++++
 ci/lib/gitlab-ci-base.yml                   | 17 +++++-----
 ci/sstate_clean.yml                         | 25 +++++++++++++++
 kas/opt/ci.yaml                             |  8 ++++-
 scripts/deploy_to_aws.sh                    |  6 ++--
 scripts/run-lava-tests.sh                   |  2 +-
 scripts/s3-cache.sh                         | 35 +++++++++++----------
 tests/README.md                             |  3 ++
 tests/jobs/xenomai-beagle-bone-black.yml    |  4 +--
 tests/jobs/xenomai-hikey.yml                |  4 +--
 tests/jobs/xenomai-qemu-amd64.yml           |  4 +--
 tests/jobs/xenomai-qemu-arm64.yml           |  4 +--
 tests/jobs/xenomai-qemu-armhf.yml           |  4 +--
 tests/jobs/xenomai-qemu-riscv64.yml         |  4 +--
 tests/jobs/xenomai-rpi4.yml                 |  4 +--
 tests/jobs/xenomai-starfive-visionfive2.yml |  4 +--
 tests/jobs/xenomai-x86-64-efi.yml           |  4 +--
 17 files changed, 94 insertions(+), 46 deletions(-)
 create mode 100644 ci/sstate_clean.yml

-- 
2.53.0

