Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797866701;
	b=g10ub4eeNj7DIE4rk1H1xhEx1+ryDesU/FMXsIOjqaSVbnnIycipErVPyZaDgj2wMZjT
	 Ve44y6F2xcqiFghOhrWdyLd8Fsn5Q00i6poWXutL3Vp4SXYO14lFaTNzYuleVb2dvHvih
	 egkVV70PMnADgk9YJbHl3NitA2IzUCcWQYuuQfA0faTljkx/+8tSKplpuFZgNVbASzMAc
	 EMNQ0qbCVX3YAGGR2Nd+qZnH9uGQRSiGAlirruAqyZH+P9aJNrXEGPhUyYcnKNYNJCW8U
	 /7rLzMPKY0qDs6Nav1rbZ8OFZ+KpYldMsGknHcd+Wu/+myKxtz/4SAKlyX5Ob94XV6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866701;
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
	bh=OK+IRSjYNX3xoq3agsFiVIfqSvSQkB0aTzavl8jup5o=;
	b=I1qlyXuNZLaqaiR1S3KS+K0HAcvGX6Y0F4m96u9omZcMpswaof5O/irHZXe6qGlydMOs
	 J2apR8kuriKVLeutJDXRcjWOd5R1oBCzWiREBIYRK3HkZFmXcW3yiCP8FWHTL/0CTyR+l
	 LxuTr+lxBqPezIaJQ/2yVFcQ8SL15sW9GKDu9nsBRCTJhHnuVCFm1ZfTlDONzxp8EhxwQ
	 +1zf+6O8QdapkPm85Nhicnv71KoEopdOKpVG1yTJlDTXMkRuZ53qmZGWVi8z3D3IwIL3u
	 cup/R3dfI4HlctHwjQomFTCTq3Tupb6NuQRyXZheO0YhEIhZFoVlTKZBjm5Vc0NxTng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=llzS2pEZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.23
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013023.outbound.protection.outlook.com [52.101.72.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2ACA606A31A
	for <xenomai@lists.linux.dev>; Mon, 21 Dec 2026 15:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2ACA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=llzS2pEZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kR6kef8AAt/7/+1YtRZvkERIb7d6DiVFFxC3J3ZumpAZSFmHPFG8DvwCCLJkzlm4KlJ8R0VWWcZs60QjuoCIxOSjYRPLVL4/brBZ5WfZyTG1v7LXfcI19bdKxUlsz7PXV30dmc6ONgB9M8KKbdDQsDzdrrPvKcfbQh/+xLtbCcPQNWP4HQDn/0QRh5y57rts8hFjBb+XQbl7/KnLkq8CYuVt6/KAaYqnB9TCtBpxM+1nEkWkzgKuN15E5Ef/xKfI/KbBwmqBmt0JMCBMTq3vxpoPkc8oyN/mgtVPy0cBjTPO1Mbb23zb1YwcOz2b1O7MIUJ8X//GwoQCBB5tKOpPqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OK+IRSjYNX3xoq3agsFiVIfqSvSQkB0aTzavl8jup5o=;
 b=t0SV6p+mKrZGT0S/3ZDHLE+nIV0aVfw5qyaYIVAk0zSR4uOhWRaahtpXy8rewlYES+y+2gyZRgKOXDuxJ7YYpgpcZmPZC1Yc5r21oLW4103nfETXaW9qTchV4wbRZGCExBw+5y5HzFwYFlkahn3z67Zc+3h+9HP90fzZNPII5fh1g+yLgrDWD09prLCpdkgd1htHKtBdLdQZP2+axD5AChQZH14euk8Yi1YVFtEhgzM/wnjRFcvYQxKFmeWOwi2i0sgeTB+rI/+5WiHEfW3ekqgG5W0sfiGRxhPjIlnp9LkQ0Kbgw/Sogq5JISAj7bnvCOIKIjAvagn6VaKSQYniAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OK+IRSjYNX3xoq3agsFiVIfqSvSQkB0aTzavl8jup5o=;
 b=llzS2pEZkyPu5i3yPkZ5tUJbe7dSpaN+ix1/JfBqbYZYr9cKfTDMqrkb1dQACQbm6sJRDzOR6QJI26MSZPO4XO4ScGVwKam4DSl40AC6FCbzkP5hsqbVLEASasvlVpld1V5Ja6ya1ahT1krHGs8BP3yCd4+IQIBSPKGiCG+LpF8xfEAt0wb6OMtA69t/56dNHQ57UT3zSbZnb7MxCXd4cIu5HpvGh/8ugh9XJszQ8uC76voXWUbE9pNkrY1EY13b60z+b0pXzOLz7eVBj1+n3UY9tUrwg5kJRM6RZia8/ReemS9BcWhCaecO1AVeyFD5egvIip5JHNlk4WzMDBkhrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by GV1PR10MB6442.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:24:57 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:24:57 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [PATCH v4 0/4] Run QEMU tests with LAVA on the GitLab runner
Date: Mon, 21 Dec 2026 16:24:47 +0100
Message-ID: <20261221152451.899315-1-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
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
client-request-id: 88bce1a8-dc67-41c7-8640-42f6be48a22e
request-id: 4e659103-1993-4b1e-aaa5-08df5f76922b
X-MS-Office365-Filtering-Correlation-Id: 4e659103-1993-4b1e-aaa5-08df5f76922b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|55112099003|10067099003|260925022911599003|260925021311599003|261022105027099003|261022113327099003|261022115727099003|260925021911599003|261028144727099003|261021123027099003|261022075727099003|261026140227099003|261026135527099003|261026130827099003|261021121427099003|261021133027099003|261021130227099003|261026121527099003|261102123227099003|261021135927099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	tfq8YUrkeWLq2wCVPtikLppN+4MAKFOEJkbMVzrreHYLiZ0ByKpEfgqCOjfVHvzo8p9LyTmiNwZHNNYj8X/Cl+dsUHmQQyjLgWkPmjoaVhRDIaeLY53RdWSOo1g8uHDdCmITavqAdzG4KIkJTkKhbXxUiCaYhs0fKQpaPRbGTXaSfog3+CmHXy2CHZr3wyoBNv7jcm+WMzIWd9+g18A/7onqDRpkGVVC9ANBGJRsNNKubSedn2o83Omcry2rRNxD3UsEhsezQcNtm6x99qVAShIVrLH4BSc9oLPSq4jSn6eL/IcxViiNcSE7PmrwNNRH0TJHFY8y1fQdKa7BaGP5HwFuEeJ2kFWmhGRoehjuXAdvc01rGOA3wHDUnoKAGcLfnqHN8wLHdqUccSA2tWl5TYNVo35v1jL/wGdn09bRD2t4lJl5GjePu/Sm3xac1pB/6llVHUArJlJRsc5Cs5x57iRNlNje9duYx93bKS0iIHWdeyYUjDXjq7wW9gEQmfKysY2Zqw3GikUtmA71rA6TEqIEiMgHmHvMdghR0DJoJFUJpeWFfO6/crAqEyGcYYMNrPeWv5GHO2P6HBZjdT+c0VK2Myx0gzdO8IC1U64DVPy0c5b8FzkWgywVO9gUMa5U7FCMdAYP/PtklVJO0B90AWoQKfFUbn+XvrskPUmPfoQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(55112099003)(10067099003)(260925022911599003)(260925021311599003)(261022105027099003)(261022113327099003)(261022115727099003)(260925021911599003)(261028144727099003)(261021123027099003)(261022075727099003)(261026140227099003)(261026135527099003)(261026130827099003)(261021121427099003)(261021133027099003)(261021130227099003)(261026121527099003)(261102123227099003)(261021135927099003)(261009223027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gqVTLfBYE2bKPKxOlkUDA7rz5GjafZeii7WtXUAaEScajbiV58XVNjnRiJy1?=
 =?us-ascii?Q?XueKIRrMmdFewmRlDcOFJ0/wgl9un/ldMaB7/oOmjrgCa/fTEgXew1v8Hync?=
 =?us-ascii?Q?/5HZH8O49DnlcGs4GoEM8Q7jney8jJrskI8s0n+UmdZDN1Wy/ECcImEpTZr+?=
 =?us-ascii?Q?Ty8BxcoHgCKcIc8BHfhmv0VJvRBvECvLzBukXIxghSzg5H9AskMLqPika8SC?=
 =?us-ascii?Q?5FB7erUzPKGh6JeZscftoyfx1AwYbvriuEmkmNAkodgYlZigQVcTCqyuisiT?=
 =?us-ascii?Q?8644IRJaCMlrKR3ytsAImMOmjqYqjyoaomhsiMjh8Tw5qiLSPuaxEbUtFjTx?=
 =?us-ascii?Q?exv19UOcXNfZOA1iq7guUTh9FnbyejrU8Qt3DqTEKgI6bZrsotU5uOn0kg0h?=
 =?us-ascii?Q?j9o58CX8fm2ZYrqdNfeJx9ArNqCyFH92j6g4tfRoYsW5e5GiawKalCMATD7M?=
 =?us-ascii?Q?l1pKA6JKUlk0AqdqwxwC6GQrZR+Uu2ReK1aL7sUoMktEeKWNqUVUZx+NpER+?=
 =?us-ascii?Q?6dK4Gl9HrRBw+bXg/lxlBrIBzUVqDc1Dru8DAg0o1veZYRjSVeIlZrrwiV6M?=
 =?us-ascii?Q?lTiSzxqN8LeK2SwGDochmgWTHJaJL+1kSNdN2XGN4uu9CEpgCO/qSN/Lageq?=
 =?us-ascii?Q?uMgGcXpZOq4QD9xcZNC00dMDG0o4I/awuE4CagUMuTO70Gl6BqrpxdOXs4Xi?=
 =?us-ascii?Q?x04VF6g4L3I73rrzNMQBq5jbkXaXe4ZzJNmm0qBNZh0WqKv2hwKsH1IvKOuh?=
 =?us-ascii?Q?+em5JRLNI0xmWn/0bYf8diz3P488YiO4p30G01pqq2+q4rZFv+DEmMtkz/zX?=
 =?us-ascii?Q?dDdLDSdUXTbKxtuAjIVL9GlQw0pq//hFjLeSCNa3Gc+TOxLu+GgeqDJCvd26?=
 =?us-ascii?Q?wd+Gs/wH2PwLosR/hTvheigsLUOUdRCdal1cgnKUihv6XyBWK3V/PO7zYZl9?=
 =?us-ascii?Q?qb6huii8OrkT2AHa7EPIgbixouzfBa40MtYQw/P5TRHuRS9541AAm4HE35OF?=
 =?us-ascii?Q?U1/xjRSVG4qcJawN8eQ8QFUXGWOYLZ0fq8uCv993+HK1AjIQWa1ygTz9Udmw?=
 =?us-ascii?Q?JPiLwgKmoUdDpnMlCDU7tIxVOLDOSmZnpWcswMopK1b5BdFiHdAK4b7AiUYv?=
 =?us-ascii?Q?CHQwfvT0W5JhcAFkjEYwSfpquPiis1U4u1eHTTaFrahCHD0iNnvpO0l6g8KL?=
 =?us-ascii?Q?Wr3MQYVq0kEAf+CB/iwr9oY71ofAmAN2l+WTvKl6L9no/J3ZjO00NmAp8747?=
 =?us-ascii?Q?4sDVr04smQ2xPzfVQCj8xxOKmNEwq6PSS78yHE6uXkuJL3aLliaR819qWZCX?=
 =?us-ascii?Q?oovDJR8yCT50im8E6imyNjgIpfbfNnctnkEnOCPYnOhfyfqDnXS6l17FLLOB?=
 =?us-ascii?Q?/uJwUOdD3M87StOOyWwpUOqKHF/RTOdm1yw8EtoNY/0H03D3B3fbj/STM7En?=
 =?us-ascii?Q?1wKoTyGfvmLy8Yc8AhyuJeQVX1z5K+XpwOJLzMFhaiRZ6DXgiP47aywjkxUm?=
 =?us-ascii?Q?Eu2bqNw6kGb/Mhn6QmfLVIzdmGty4yIiyQRnFQdrLD+R3homWxluRriM//5e?=
 =?us-ascii?Q?p5CQ/XWj+GPfdJmxB+uLYuQeN2nE57Kl6up8n5hKqOvwb6m77q+cwCPuwQiH?=
 =?us-ascii?Q?+GyymQWYrHjl8YIh+X7nCfbeAUMDsonsngj93wKcefaN08PY09UGezo6CaXQ?=
 =?us-ascii?Q?zlyGuVZPbUmTqVsvu9Y1MfAILfNTyY9woRaA0mcOZdw1cYnB/djm3GFccquo?=
 =?us-ascii?Q?UdB305MWDELao3gz+37f+/wXqw0Y8GY=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e659103-1993-4b1e-aaa5-08df5f76922b
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:24:57.4347
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p0j/pVMMsTWPh/7k3lf1DTRXXd+A9jZDCUr31GUmgOoSrDkj/aq4Hg9GzWPjDAYuctvY40qJG9CbR+XAu/gT39wvEIglgV7A4axC/8W/0GY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB6442

The main reason for running the QEMU tests on the CI runner is the
instability of the QEMU jobs on the shared LAVA workers. It also reduces
the time waiting for the workers, as currently only two QEMU instances
are available and the workers have limited hardware resources and are
often busy with other jobs.

The QEMU tests are run with lava-run in the lavacli container on the
CI runner, without LAVA server and worker. The boards still use the
remote LAVA server.

Changes in v4:
    - Rebase to origin/next
    - rename lavacli to lava-ci
    - rename lava-ci-run to lava-qemu-ci-run
    - rename run-local-lava-tests.sh to run-qemu-lava-tests.sh
    - keep .lava-test:* instead of lava-local-test:*

Changes in v3:
    - Rebase to origin/next
    - switch to plain debian and install lava-dispatcher from bpo

Changes in v2:
 - Extend the existing lavacli container instead of adding a second
   lava-ci container, so only one container needs to be maintained and
   built. ci/Dockerfile.lavacli is removed.
 - Drop DEPLOY_URL_OVERRIDE, as suggested by Jan. The optional needs
   of the test jobs, which only existed for it, are dropped as well.
 - Fix typos in the commit messages.

For preliminary results of the patchset see [1].

[1]: https://gitlab.com/Xenomai/xenomai-images/-/pipelines/3153294423/


Quirin Gylstorff (4):
  ci: extend container to run LAVA QEMU jobs on the runner
  scripts: add run-qemu-lava-tests.sh
  ci: run QEMU tests with lava-run on the runner
  ci: use correct sstate location

 .gitlab-ci.yml                      |  6 +--
 ci/Dockerfile.lavacli               | 17 ------
 ci/lava-ci/Dockerfile               | 44 +++++++++++++++
 ci/lava-ci/junit.py                 | 75 ++++++++++++++++++++++++++
 ci/lava-ci/lava-qemu-ci-run         | 83 +++++++++++++++++++++++++++++
 ci/lava-ci/render-device.py         | 45 ++++++++++++++++
 ci/lava-ci/trixie-backports.sources |  5 ++
 ci/lib/gitlab-ci-base.yml           | 26 +++++++--
 scripts/run-qemu-lava-tests.sh      | 52 ++++++++++++++++++
 tests/README.md                     | 42 +++++++++++++--
 10 files changed, 367 insertions(+), 28 deletions(-)
 delete mode 100644 ci/Dockerfile.lavacli
 create mode 100644 ci/lava-ci/Dockerfile
 create mode 100755 ci/lava-ci/junit.py
 create mode 100755 ci/lava-ci/lava-qemu-ci-run
 create mode 100755 ci/lava-ci/render-device.py
 create mode 100644 ci/lava-ci/trixie-backports.sources
 create mode 100755 scripts/run-qemu-lava-tests.sh

-- 
2.56.1

