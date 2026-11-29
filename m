Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974170;
	b=FAaosP4BdHCX0fvLqi6YUfbUgGqt3uQWKCWA4LpHhJMT83RjM2hPTJU9v7u4klu2FWzM
	 6h+dIWdJ+5gEvP5jmwcC5+7/Oa5KZz0bOcCOo6VHFskbhzS9GQTddjZhw+RqbdIupNUb+
	 0CWv7XMxqTmrGBz7ticD6UKQhVQwdZFiMCmpRYdolrAFR5IDD2QIjn+ELSr0neEf9M55J
	 4amYA3JNW4eVwO//CrxJX/kFdxrU123wUgJByJoGZdZSvwqn7V6UckNgIHmzPnbvamp1+
	 0hUHE8n/2ek2unzM7z9tlOJEQM5S1wx3j1KBWNuMfhLbQGWtxt/k9p9+SU0JATfiNtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974170;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:User-Agent:
	 Date:Message-ID:MIME-Version:Content-Type:X-GND-Sasl:X-GND-Score:
	 X-GND-Cause:X-GND-State;
	bh=ufr4gQpUF5R0rdX/nJTq9UKiZyhCRUE5kEghREBI9yg=;
	b=s082rjpgqeWDgOOditf/OwgMni95QzTYb/XU6FInxzzh/H71zRgj4OHxyMUaz36eRxp9
	 7S5zgSNQ7KZPydMTlqAifKMyHCHb92P4oIQQkNOUydB24ZPmH1XMIkTfBdG3d+hCP8K+O
	 JfQ8ftir7Sh94JBG3LZg7Yx+2WjHtKXLc8b4eu07MwO139djlmKWvwnkgK0gD2kz4Fvxh
	 2CV3KV8obCG8xDHiRj1ppoY9rgnus+AuV72ukMLBBpjIJOOQLrsNn8hpTo8OLo3Rg5S3S
	 24fB2ehDGztVXTX35/AtN1sFX2PvEPvcIPLwrCQ7GrTlDAr1GmBDG6MBaa+xe68fu/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=ozIc3OE4;
	arc=none smtp.remote-ip=217.70.183.196
Received: from relay4-d.mail.gandi.net (relay4-d.mail.gandi.net [217.70.183.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E47606A333
	for <xenomai@lists.linux.dev>; Sun, 29 Nov 2026 17:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E47606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=ozIc3OE4
Received: by mail.gandi.net (Postfix) with ESMTPSA id BD5253F5B9;
	Sun, 29 Nov 2026 17:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1795974162;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=ufr4gQpUF5R0rdX/nJTq9UKiZyhCRUE5kEghREBI9yg=;
	b=ozIc3OE4ynNhEEpnvJAeBPifkJHyRnjeKUpmEy0Hlzu9ExtzLsqy/2lB4HKbvSAgtVsiu8
	GwUXknajDSV1ye4M1Op/FA5di/9WP6ka377hAIp+eDFDMeJ9QnlUwv1Lwq5RUAe8Xua3Ev
	u5vOpIbYZ7TiOfcXtQzpz9d47EnB2AHtjSdFJaLkXoF1hMN7ZB/wj8a9lnt1MYvycgM2vl
	YZR57mA/ILN9J1IdOuG8Nj7kEsQg2N10+EDZWttRWMWny+tw/0Us4QUKcylwmBVUPk1TBT
	G0vTZMKvGvDd6Lcm/o0prQAoTNq1G4zfXwH5FGp2/UUNV0xwByPlqOIODt2LzA==
From: Philippe Gerum <rpm@xenomai.org>
To: Jan Kiszka <jan.kiszka@siemens.com>
Cc: xenomai@lists.linux.dev
Subject: [PATCH][dovetail-v6.12.y-cip] Revert "igb: flush current oob pool
 on (re)configure"
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Sun, 29 Nov 2026 18:42:41 +0100
Message-ID: <87v75ffsa6.fsf@2a02-842b-4100-f601-1469-181b-22db-b4d0.rev.sfr.net>
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-GND-Sasl: rpm@xenomai.org
X-GND-Score: -100
X-GND-Cause: dmFkZTEfgx3C/+rmMUeDTZFHYMFz+VTaTr15KKBW/hF+3B81Yxn3Nb0aHdkYL5iujEtjUj0GgptIyWIeu3hJrjREsoRi4L9ICwA7d4DoSWUz8yqldac5OnyxwiLIQLm9Fw6UQ5tBcfI4QmIDJEQ2NG4ilDICj78X2AAp1p/dGovS9FBlsvKmuwtjiQvSUIZ5YmkGm76CGu+3+/FHwKkEVLjdwH4rAkbh0F5yaL/eAsDFwKY/k3uM8ehTeieFlwgTI3dMWES3TTuj3Pnr6Kd94WwmGDx0xjWjD2A8Rv5wya7WL6JwrnfY090OreooaDunNlYq4GaWr7wzZ88OTrkJHQoWjMhtoWxW1kSfqykECNDBtjyjDpFzlams8FczySSYtygG7AMs1wjI6XsK693DIrPsCM7IOSfEGz8PyEqbkJAdLhPX6rI3h4gBYlMLCcOdkQEUWCnZ1hZzYrpXrmUNFNeLjesEs/hl1c8OeLsiTYBScz66lbRNZFUK0/dw00Xdej6nQpoCVfIv7unxI4nl3bKewe5VFNjsrZjQNdzkWDT4I/pXPMZSWkT89qjkRTbHdf/3Q9LBZJCqEEYFUPgFd4NOpbVDX9/AQL59dJJWrF8ugMfm9PQ4hbNCCXOyAdk/Q4mya37u4WbB1BHdgSMmiX17DzbsSWWuB1EazMLG+FJ7IUzbYw
X-GND-State: clean


This reverts commit c56f20697365c1dbc992b4c0e47177871a37a0e7.

Most likely a mismerge causing a double-definition of
igb_destroy_oob_pool().

Signed-off-by: Philippe Gerum <rpm@xenomai.org>
Reported-by: Hannes Diethelm <hannes.diethelm@gmail.com>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 3daa93b5c8c74..0573ef48bed55 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -804,14 +804,6 @@ static void igb_destroy_oob_pool(struct igb_ring *rx_ring)
 	}
 }
 
-static void igb_destroy_oob_pool(struct igb_ring *rx_ring)
-{
-	if (rx_ring->rx_oob_pool) {
-		page_pool_destroy(rx_ring->rx_oob_pool);
-		rx_ring->rx_oob_pool = NULL;
-	}
-}
-
 static void igb_create_oob_pool(struct igb_ring *ring)
 {
 	struct igb_adapter *adapter = netdev_priv(ring->netdev);
-- 
2.56.1

-- 
Philippe.
