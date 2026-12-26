Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798318387;
	b=VNHkncI7w9OKCE6+HfasFO8zeSSYt9Rbs4TnBE3rePvwqYfvnnZNYjZloukQi89XOktG
	 DFEQBMl5CSF3lO3DkhMgUjGJknn2SY1464uAmn61asO0rAY1uTlS3kYL23qg7YpnJa+zM
	 sw+7d/aBTNk9/l50xmkWnMyzAxA3JInkbo3BlKwrhK2ebxcqZg48+ytKr+Ewv9dt/95gy
	 lYZAKBN884519w1Oxox3TUSEjmYKcSLJzK0/9C7zXfjZbQ+ImknEJRJgAwTWU+jwhSwRE
	 gQVfzsQIa8/KCpUUzXCIkyoFsRNX4JRoYDolq+7boi0SFoRO32vEKMY6fiJtMh5nxpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318387;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WNpnXFX7gKF1H8KI7e/yn8tehlumijgA4V1Np2HLhzA=;
	b=lUZfxTratRllthAFKFvbc63+qUEvBbNHczyuMJek9fkA6dNn46/I/g5FcFkmXatJhRiN
	 7Q5AaSY60JmDMVsxWBc4lt5t0gyCNiHlQHZlZJyZEmy0JBPJjfaq5fJ74YuBeQeq2s7+j
	 eYfvNa+bB7cAAnaxT/Bw0IisRGamUjul6alEXO/lGIZoRlwPr3/qAuYJGWFlRdhQj3Nu1
	 uEDn2dNOE/uL1GkBstCYNn95fhgaGl0CXilYUXrjrmYnCgCb4VnklpBsM4AKC7Msc5xpe
	 4b+K7bJrVfZZXrVUSzEHaFVXw1qxyzP6hsxSYH1Is/7I8d0ELUi5S9ez7X1OYkRjObg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJhfD7GE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4719A606A31A;
	Sat, 26 Dec 2026 20:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJhfD7GE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798318386;
	b=D7UdAel5kIZFw8hNq4FfzbqI9r+w/s2t1NLRMO15g57aw8YJedfNkHKbEdPTq14AmDC+
	 BbsVcwErotvJPk0H7D4VHNkEjQfkApCQR8jrW/dmdocDo9eBGkkTQe0EX85RLpIJIJP/r
	 Lk8I/feuuirYBPLmluGRI3JkRb//hD4LL2CKI/LC3WnkVcYI1rEGD4JzclyJwYeJuWywe
	 JfxATby0IjPcE5TRbw+UkDPwZCgBgQp/5TSEMk29bRPthfQjQ0rHEKtZl75DmGoamr63I
	 VuZ8R9L8WKr3IdH61W/ExCZzAAw4ph2F64wIzzOYH4oH1bZROVr2SUIOBdQELUe7mFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798318386;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WNpnXFX7gKF1H8KI7e/yn8tehlumijgA4V1Np2HLhzA=;
	b=VNB8B+x+Mr54I9cl/rwboHCB3BO5g1WT8+lcNcksm15DVTl0OAXWLuzikaJs2TW6lZxA
	 /utDwUPiPn2+b2J6c2cQcwS4SO+JObCRSAa4fOw6N4fnha895CcwWBtpHttr+Q7iFkyBZ
	 xhziRmL29txHOd3NkKPZxAo1kXRK2Fan2Ru0wzMya30n54nEnvvlAUITPVHPG76/jqF4o
	 DpS3SobLQk5oiKu7GvT1EFnxDlM6y3nD0d2Zbd4/+D7Zl908NPu2TKR08h9eYxGV32/df
	 wB2AG7/3L+buw0AAopYVaUru8vOoCzS9iG8895/ktc2/rlJHYFwcypjXvlS3gPf3iUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F8571F000D9;
	Sat, 26 Dec 2026 20:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798318386;
	bh=WNpnXFX7gKF1H8KI7e/yn8tehlumijgA4V1Np2HLhzA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MJhfD7GEBX2eywEkr9EbXKseXcwpYpqj2bnXFp8idGbjIkK7hZhuAb8TToo8lCnsC
	 n8Bb1tyrBVUhiBSvuqvh60wS7hUU2xm39dnzK26jdeakjwA2tw7Xoi2wMrRwMJqCho
	 LyQk+P/rI9gWfif6ugLnI/iafIjIeYvTCPLs7iRdaWSw5CCXYmqprdo6ylrXzUlvoe
	 SIa2dHssiWax4QQIOg3EUY37Sf7CkgYGieMl3bGxL8GFC/k2PnnnLk7WSEMsDSpJq7
	 HiJZM0dVvksORXWHdkFtEamIjQ//JZkrJHzpVfNaydqvjgcMjv6NRDJkX8fujiHvc3
	 +Cj2Q1PzFmlkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C885457E66;
	Sat, 26 Dec 2026 20:53:05 +0000 (UTC)
From: Vladlen Grachev via B4 Relay <devnull+webholt.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 20:53:01 +0000
Subject: [PATCH] remoteproc: qcom: Report a running remoteproc to new SSR
 notifiers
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
Message-Id: <20261226-op3t-ssr-replay-v1-1-7e0496107225@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgO1RQevIg7FphqQWhIRRXp3i
 +Mb/n9BSZgUxuYFoYuVj1TRtQ0sm08rIYdqsMYOnbUDHtmdqCoolHf/oFkc9dE4H6KBWmWhyPd
 /nOZSPr5bCjBhAAAA
X-Change-ID: 20261226-op3t-ssr-replay-0c3e5f03adf0
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yassine Oudjana <y.oudjana@protonmail.com>, 
 Vladlen Grachev <webholt@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798318385; l=3927;
 i=webholt@gmail.com; s=20261029; h=from:subject:message-id;
 bh=42kTrrm/79ayy/QYKgzyew/kbILFn5mux6XU0ZR9Bl0=;
 b=GG/GZA8L4HFrmuNeQwwK1QD+xnfXG1RWc5B/r8MpAsM5P4YH5BQG/M17svqWxEU6pgL73IVOX
 2/sLwfVpgABAGVly81nPRp9q3sd6zYmmCiYMLeJpXXKbo6BMFk0ExoW
X-Developer-Key: i=webholt@gmail.com; a=ed25519;
 pk=8kq937AiLEx3pRQ9J+BUXm28cQqT4RyMTPY5dyb04kc=
X-Endpoint-Received: by B4 Relay for webholt@gmail.com/20261029 with
 auth_id=1356
X-Original-From: Vladlen Grachev <webholt@gmail.com>
Reply-To: webholt@gmail.com
Content-Transfer-Encoding: 7bit

From: Vladlen Grachev <webholt@gmail.com>

qcom-ngd-ctrl registers an SSR notifier for the ADSP and brings up the
SLIMbus controller only on QCOM_SSR_AFTER_POWERUP. If the ADSP was
already running when the driver probed, for instance because the driver
is a module loaded later, the event has already been sent and SLIMbus
never comes up. On the OnePlus 3T this leaves the sound card waiting for
the WCD9335 codec forever.

Keep track of whether the remoteproc is running and, if it is, send
QCOM_SSR_AFTER_POWERUP to a notifier when it is registered. A lock keeps
the state and the registration in order with the events. Other events
are not replayed: the other users handle QCOM_SSR_AFTER_POWERUP only by
logging it or by waiting for it, as qcom-ngd-ctrl does.

Link: https://lore.kernel.org/all/20220510144219.806391-2-y.oudjana@protonmail.com/
Fixes: a899d324863a3 ("slimbus: qcom-ngd-ctrl: add Sub System Restart support")
Suggested-by: Yassine Oudjana <y.oudjana@protonmail.com>
Signed-off-by: Vladlen Grachev <webholt@gmail.com>
---
This is a rework of Yassine's patch from 2022 (Link above), which got no
replies. It replayed the last event of any kind, with NULL data and
without locking, so a new notifier could get QCOM_SSR_BEFORE_POWERUP for
a remoteproc that was never started, and drivers that read the data on
QCOM_SSR_BEFORE_SHUTDOWN would dereference NULL. This version replays
only QCOM_SSR_AFTER_POWERUP, with the real data, under a lock.
---
 drivers/remoteproc/qcom_common.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..552df1d458de 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -86,6 +86,9 @@ struct qcom_ssr_subsystem {
 	const char *name;
 	struct srcu_notifier_head notifier_list;
 	struct list_head list;
+	/* serializes the running state with notifier registration */
+	struct mutex lock;
+	bool running;
 };
 
 static LIST_HEAD(qcom_ssr_subsystem_list);
@@ -396,6 +399,7 @@ static struct qcom_ssr_subsystem *qcom_ssr_get_subsys(const char *name)
 	}
 	info->name = kstrdup_const(name, GFP_KERNEL);
 	srcu_init_notifier_head(&info->notifier_list);
+	mutex_init(&info->lock);
 
 	/* Add to global notification list */
 	list_add_tail(&info->list, &qcom_ssr_subsystem_list);
@@ -425,8 +429,23 @@ void *qcom_register_ssr_notifier(const char *name, struct notifier_block *nb)
 	if (IS_ERR(info))
 		return info;
 
+	mutex_lock(&info->lock);
 	srcu_notifier_chain_register(&info->notifier_list, nb);
 
+	/*
+	 * If the remoteproc is already running, the notifier has missed the
+	 * QCOM_SSR_AFTER_POWERUP event: report it now.
+	 */
+	if (info->running) {
+		struct qcom_ssr_notify_data data = {
+			.name = info->name,
+			.crashed = false,
+		};
+
+		nb->notifier_call(nb, QCOM_SSR_AFTER_POWERUP, &data);
+	}
+	mutex_unlock(&info->lock);
+
 	return &info->notifier_list;
 }
 EXPORT_SYMBOL_GPL(qcom_register_ssr_notifier);
@@ -468,8 +487,11 @@ static int ssr_notify_start(struct rproc_subdev *subdev)
 		.crashed = false,
 	};
 
+	mutex_lock(&ssr->info->lock);
+	ssr->info->running = true;
 	srcu_notifier_call_chain(&ssr->info->notifier_list,
 				 QCOM_SSR_AFTER_POWERUP, &data);
+	mutex_unlock(&ssr->info->lock);
 	return 0;
 }
 
@@ -481,8 +503,11 @@ static void ssr_notify_stop(struct rproc_subdev *subdev, bool crashed)
 		.crashed = crashed,
 	};
 
+	mutex_lock(&ssr->info->lock);
+	ssr->info->running = false;
 	srcu_notifier_call_chain(&ssr->info->notifier_list,
 				 QCOM_SSR_BEFORE_SHUTDOWN, &data);
+	mutex_unlock(&ssr->info->lock);
 }
 
 static void ssr_notify_unprepare(struct rproc_subdev *subdev)

---
base-commit: 3badde97ca403d15d9289d15fd3b731a954417a5
change-id: 20261226-op3t-ssr-replay-0c3e5f03adf0

Best regards,
-- 
Vladlen Grachev <webholt@gmail.com>


