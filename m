Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278976;
	b=x8aTF8Io6by6YdY7+t0pxURjxfl5mCLPfDIVWWl6h0AwxfZXshj3v+uaL1+fnV2js9Go
	 Q9jcNyFdTZib4IO8z1At9i+d5LD+2WuMJcHSy6Q52WmuLxYUpeef8IQUDZ44Me7euNdNx
	 mS+naRNIqitUB5aVKTDR/ETXG06RYdlBlLxaLUduI77aE729Kg/ECMj6kClKIFKfoOuVW
	 QFrs9H5CfhNapvAIXrdb2xARv5TkWbw+fiLfQumz/Pr1Imr9Tnl/w/bI8jG3jM501nFxu
	 YqgroNKGtcOruPXKr1y8SFFJC81k7YTY90RxKWyonlWznDx8zhrI+aF/nEWESGeXUYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278976;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-Flowmailer-Platform:
	 Feedback-ID;
	bh=6Z77egPLQoxwF3FisvyRWnNnVEIq9pxZ+wPiLYVAFLk=;
	b=EmNXT84QF40T612SeoR2pquuAdaQJzGoY72DreqeCzGOWPto2AdNv4sY84xqwjfb1QjD
	 PanLUbb+vrVB1UOXUyyW0Wp3H61L9Y+UnYCAQNAIp42q5Q7D78Z4VJWgaL+Xcw+r3KrKV
	 xBfhBWU8uFmVFQ+5MA+0nZMi84mOFmGq9jedAuNvQwI5gB7kONnXmdmKJYBVmCjgVYviX
	 wroYMVdAJq1JnOG6gXmEz5q+cD8MdC/IiEufr7eRlGc8LZpM3KCPkcB/OqVPS33AfPezs
	 Qx3qfHxZ0Os3Z1syvRGEf4rPJTZ1S6n6dDatA6A4fM2iBc8hnbeQJ44YQmWxxdsT94g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b="c5joML/+";
	arc=none smtp.remote-ip=185.136.65.228
Received: from mta-65-228.siemens.flowmailer.net (mta-65-228.siemens.flowmailer.net [185.136.65.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5599C606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5599C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=c5joML/+
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id 202612030622478fc88c66b40002076c
        for <xenomai@lists.linux.dev>;
        Thu, 03 Dec 2026 07:22:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=jan.kiszka@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=6Z77egPLQoxwF3FisvyRWnNnVEIq9pxZ+wPiLYVAFLk=;
 b=c5joML/+/xOjqHJ4eIE9wS9b0pUzrc2OQPBKZEuso7oUwnFIyGc5gVEvcJRsWSCw8o/eGX
 GzaC3ojeoGq/DpI9nDWtDABpYuXBl8uxBIgcjVPSZZd8bcx0SXCcnHe0gBW8HAs81EGpAuGI
 nIlIfn3OuohwDuyFtKoAmeO2WSID+SMrF2Y3xVTrLYdXF6oVqhXCnkDdDbdUaVkrxuuyfChf
 Y710a6L83Wq+YGaYm3zH5ygkDtIQiayDr2ls+rECc8mvYPoun/NC3YxE6PCkJ7zY3DLCh0Ny
 grM/YmcCRzREL3fEdW7H+pmlPGHPC1bAcDIoSl4pmWRJrRNb+97N/O3g==;
From: Jan Kiszka <jan.kiszka@siemens.com>
To: xenomai@lists.linux.dev
Subject: [xenomai-images][PATCH 0/6] 3.1 retirement, head selection fixes, xenomai 4 fixes, download fix
Date: Thu,  3 Dec 2026 07:22:40 +0100
Message-ID: <cover.1796278966.git.jan.kiszka@siemens.com>
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-294854:519-21489:flowmailer

Most notably is likely the retirement of Xenomai 3.1.x support. Its
branch is not getting any further updates, so we can reduce our matrix,
specifically on changes to xenomai-images itself. We are keeping 4.19
kernel support as 3.2.x is covering it still.

See patches for further details.

Jan

Jan Kiszka (6):
  Drop Xenomai 3.1 support
  linux-xenomai: Improve search for latest branches/releases
  linux-xenomai, libevl: Update to latest releases
  kas: Fix xenomai-4 version selection for linux-head
  libevl: Account for new POSIX libraries
  u-boot-starfive-visionfive2: Use new U-Boot gitlab for downloads

 .gitlab-ci.yml                                |  6 ------
 Kconfig                                       | 13 ++----------
 ci/trigger/evl.yml                            |  4 ++--
 ci/xenomai_3_1_x.yml                          | 18 ----------------
 conf/distro/include/xenomai-version.inc       | 18 ++++++----------
 kas/opt/linux-head.yaml                       |  3 ++-
 kas/opt/xenomai-3.1.x-head.yaml               | 21 -------------------
 kas/opt/xenomai-3.1.x.yaml                    | 21 -------------------
 .../u-boot-starfive-visionfive2_2025.07.bb    |  2 +-
 recipes-core/images/demo-image.bb             |  6 ++----
 .../linux/linux-xenomai-3_latest.bb           |  4 ++--
 recipes-kernel/linux/linux-xenomai-4_6.12.bb  |  2 +-
 recipes-kernel/linux/linux-xenomai-4_6.18.bb  |  2 +-
 .../linux/linux-xenomai-4_latest.bb           |  8 +++----
 .../libevl/files/debian/libevl.install        |  4 ++--
 .../libevl/{libevl_59.bb => libevl_62.bb}     |  0
 recipes-xenomai/xenomai/xenomai_3.1.7.bb      | 17 ---------------
 .../xenomai/xenomai_stable-3.1.x.bb           |  1 -
 18 files changed, 25 insertions(+), 125 deletions(-)
 delete mode 100644 ci/xenomai_3_1_x.yml
 delete mode 100644 kas/opt/xenomai-3.1.x-head.yaml
 delete mode 100644 kas/opt/xenomai-3.1.x.yaml
 rename recipes-xenomai/libevl/{libevl_59.bb => libevl_62.bb} (100%)
 delete mode 100644 recipes-xenomai/xenomai/xenomai_3.1.7.bb
 delete mode 120000 recipes-xenomai/xenomai/xenomai_stable-3.1.x.bb

-- 
2.47.3

