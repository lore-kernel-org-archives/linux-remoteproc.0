Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798467771;
	b=Zlbpr1oyaqSw8l9JTxZsFlbE8N+oMjsFbuyqSwyCD3fEi4rcIB9DnYsf1YM4fQt/PFr5
	 rKBokAjPtLYWEg3lMeYb+1jiDclhMyWFi2UxOFq7TcjKvCYz9uRckN93fp8iR8nU+uuiQ
	 1Sz8SYUjgErkejIAkr5+LkL/fA1M58LZYF3mmcYi0743K6HHoHVVC6Ln7TUKb3xBx1RZI
	 l3T3gXmgFTSNMTNM1k2+k0/uyE3n3KxKoklxciqvu4zJlke3fLz+zMBMxDe2aFp4j6W/L
	 Nyr4NxFyc8Yd/bwFnLZCiL0WXb9w1SP6jBQwIAYI2GDc6sCfJFHVSMc7cqXsoSfGYXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467771;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+D751tTnQl9YAI2ISxQ5MCD/wHv3kPWFHYmZ8XFP3ic=;
	b=CRj2gYT+pQhc6J0mdsp48j5jU9oZ1oweLd4F8oTglKnapA3BfsoblSV/SHGSzGFJsfgG
	 +o2DK9szrEVNyyiHW63cR8qfsmLwW3ghwrozLYyg0GNR5CVbwGeFA1Lt1fO4vbAsi/x6j
	 rXj8gXKA6NP5gY+MGVO5RNN7PYZxMROR1jP7XESxUCDL2xrNymES3jaS7e3nRgYZkMFjX
	 lXyF9zWPqSQFdc1ldC3fKsBPzlmD+ReiS99WozVt1kjnGAJMBQWZmnSORRv/YKPM1mSBo
	 XGBrbgMWsxQTLMwerAcD19nIa8z6HJxjUxSb/LUxAeImx/ftUiWB8RRDeJr+lAZV6tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liHs1nU0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB4C606A69B;
	Mon, 28 Dec 2026 14:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liHs1nU0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798467771;
	b=tCWM+fkbPe62MUZz/cKkxTGVN5oEuFt0FALrjCT9BILrVE4Sv/tnfh1xE4pVrQw9GEQf
	 xZWM75iuQQ5PC6V9Ky7QtrRlxF//ygfFZhM0TaGSWDfsOiKX39YUHASCXbMfDjF9+Thlh
	 hLUiT5f66rgiQVPRW12CfrxWw31imWVQtgAkY3/16pOPydk3HZb4gA+xKlhnUpEGo9Zzr
	 /wIArIkJawaqEGtjkugEXC1cPJsvYFHC+duhJuPcByJPK04srvNjxWgb0dU5XG3kesQ4s
	 Piihq8GuwiUxnwWmrkHnZizI9qpK04nBiiV0SfLGiDUvkhWTQTrzVotlm0PtyEwHByQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798467771;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+D751tTnQl9YAI2ISxQ5MCD/wHv3kPWFHYmZ8XFP3ic=;
	b=GM/7uBk8s1mYjsbHzBkNf/NhDMkhe06KCrez1XsWEwVGGmkPCWxX7XXgvho6PXEtohJB
	 zqTRljtOp9XrTETEwoBZKz398CqQvD1yMb2J/4uGQ9A1+rJZWf1jZcK2DOnnmYYhojjfd
	 g25fzxrqRu1o2mJ1ETLyagXJ99Dg9tuRvvB2LAsemm3kVSW8jPber6bztbmJEgthyqfg7
	 lwII+BNekMUigW3KMgk1zTmu2szFrQyYhoKxmY0IfuTVEcI4y6No6475wgk0MKU8Fhu8z
	 BwsFSHGB2qkxvBUvuMo2aWAUkO7KpgoG5Qjf8VC4DrbD+woFBBohKhgBhqKGLG96Omw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D828A1F000DD;
	Mon, 28 Dec 2026 14:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467771;
	bh=+D751tTnQl9YAI2ISxQ5MCD/wHv3kPWFHYmZ8XFP3ic=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=liHs1nU0FADmoNsydEYdUQC1U4clafVUGGBZkResiKIuRxCFlCibfWbCfT9W1lKwc
	 2/6hXKkm0ukT6WrgG5JXQGjd6P1qzZ+IWBHXsv+bbz5TFdltaT57ZFkMapurHkm31m
	 aAnCd3tOb5v1QWeMB3zgILQVfyGOSWEAUx1YtBPoabqJki5ajs3HOXZ23ZkcnVYOIY
	 ukD+D5eXfLLU//r9CKCsYgMnxUCeIMCsj5K3XMHPt+C+V0Xf3HPdmjj2IVLoPZbW02
	 PKJG8Lc9jcevas3of4Q7fBCKH5TBVSCOx0pf/SVZZEtVSrYVt8VDRUecells2jh19I
	 A2Ay+vZfOcCHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 655EE58387;
	Mon, 28 Dec 2026 14:22:50 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 28 Dec 2026 15:22:51 +0100
Subject: [PATCH 3/4] rpmsg: qcom_smd: Make the packet size unsigned
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-smd-rx-fixes-send-v1-3-fe09cb9bc14d@atlr-engineering.com>
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
In-Reply-To: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Stephan Gerhold <stephan@gerhold.net>, 
 Olivier Pinard <olivierpinard92@gmail.com>, 
 linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798467768; l=845;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=03FU7ExtRSqh/jcBxXOG30sNv+KJnoE/Uy+A4MFK328=;
 b=UlrACKdnKGyyW8QNYKutrxmx/hYvK15OB9P2grpKnqaNjr9SA/sbi6UM9iVbYbTk0fg53QXO7
 fZHZJWVy3V8AknUN9gPw28uwg34g4JfZ/t6d/dqZbvQJAmo2CuUV4X3
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

A size of 2 GiB or more in a packet header becomes negative and passes
the check that the whole packet has arrived. The driver then copies too
much data or gives the callback a negative length.

Seen on a Fairphone 2 by changing the size in a received header, never
with a real packet.

Fixes: 53e2822e56c7 ("rpmsg: Introduce Qualcomm SMD backend")
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
 drivers/rpmsg/qcom_smd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
index e86a15e7a51c..08c889321b23 100644
--- a/drivers/rpmsg/qcom_smd.c
+++ b/drivers/rpmsg/qcom_smd.c
@@ -221,7 +221,7 @@ struct qcom_smd_channel {
 
 	spinlock_t recv_lock;
 
-	int pkt_size;
+	unsigned int pkt_size;
 
 	void *drvdata;
 

-- 
2.43.0


