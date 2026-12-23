Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013014;
	b=Box+/wL2CpUku8O9Y0hWx86ybyPucWeI+ewCC6i6jAG7/NZDCHYwFDENRvMpQi060kcO
	 AlEPUmsDptnV8bSl225sxLaLZSP4oG5CCQRntz9P+X1Aw33naHsUMaIhOuCoC3ml4fozw
	 imui+F0FJWUU//EiT4bsl2rQJB2pBh86wNUxH31zjV6SwPPmDRpLHAjQO7rmmwhn+OWMw
	 Ri9U8dFnp2AOZXzZGyR/r4P3xnpAbmmezH7if/+NffCLRm+SkwVp3Xnn1pjHn4bdeL1zg
	 xJjf/qbJ5yqnlulfqdzPsRcM6qIO62A1Ts6YCuIOoEPYTrem3BvDBwYOG+P5zqv3BWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8hWxaFZTrUANJXUCUYxdkI8hsIzThAosZy1sGHYoIIE=;
	b=M9gLudUnBJqXbtfXSW9ZpeMcvdN/fhYNjYEKmbQ9MP7esvNmOWf8pV7xVlv3I/doBkXz
	 eadMIJllpYYggfKRcNvrHyM9yp130j8Gh6k2vGbM1YcYcSRCcF/uYFs9zFbWwyqMpQ2r0
	 qqdv7qF3vJxFJECAHshKai5sxmzgMQgd96kdCdPKFCQ3/mmUOfTc6FR6eQfDSO1oBnou0
	 qxbWCuGTB6+AWV4KJRgN3Klzu7TxdPZg8/oaUGN5Od+7DmcqTpO2eiUAJI/EUpv5EFsfm
	 QPh1Ve2zhkaTAAddDULDI7GEE5z5jDAedW/YnBvCZ5Qk4u6v0DCvWztmq5SwN3/hR5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsUnPLf9;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AD2606A337
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 08:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AD2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsUnPLf9
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f156ce1844so901798b3a.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 00:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013014; x=1798617814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8hWxaFZTrUANJXUCUYxdkI8hsIzThAosZy1sGHYoIIE=;
        b=LsUnPLf9BFsGaoP6s6Bc7IukVsiGfBog9xEo6xe6rHqq2W8gEuM7m4m+A7BWapH6gH
         pH1X6r6ZrB1OtT8fYwLqFNYhGLgZ7/Gd52dTvflLHs65YW5KEQxjz8gJIqtCi2BjI4g4
         KTwakowO4d0sZLtpGwMlPDgZkVxON3+5M1vezZS8SlixMT+q/I5SeveCeAm6QQtBkT+3
         oU9AYCO29qy6cSSKNClQPeZWiLlr5kuHBty74LOk8/Iz1pqUmO53m1J7MCgzxfgSkm1G
         Lm1ZhC3Lt2nvbEfkXrSFfOnCIa5NPqe3Q8qZ78QN+RWlqL8J1Ta0nTFCeaag/P8Nvldm
         F/6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013014; x=1798617814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8hWxaFZTrUANJXUCUYxdkI8hsIzThAosZy1sGHYoIIE=;
        b=WJjbmo3P7zxSLMX4USSUAhallJ2Jv3ZHDxLiUDoOgRWZtlxIgEzdIZdTCpQmWIUWYn
         xNXPJHU/sA44ZhwxGgvlDHkXruEhjBTOdHAm/qIj4amuPnEGhxJoA+Mv3vKAwZ4/PwuU
         7ryC8ZNKZH1pDnKt+H41cXvkVsgARYhxaqdFFM+vNmO2U8Q3TddCzMZwyse0vtZT/QY0
         mM1bycBVTp+5jHEJgE2UZsH0AdCBNrgQVuEWuASl4edGpEctrezJ5C0lt8xk862ioyMB
         P48W5C8dYKLxJuOwsqVgWUAAoq69DLT17618kiDTUbcGPxPMWaVgyQHfU5wYoXO+MJ0W
         f3pg==
X-Forwarded-Encrypted: i=1; AL+hErGhBpUdVrMXLsbImjJQpgDbCZL86kVEIpwee7XVt1G618QCI6mAiu2TCOEkmwswqC7yt0stwS+MIkTTjWr99g2N@vger.kernel.org
X-Gm-Message-State: AB4q+uGpTq9jRXQT0abiDG4eoZmlqx+LxEw/LCGV7cU8usELGc9R0J6k
	sjyTWmjk7WOAndJNDZZDRDROtSBSqnfS7Rh2Mnov+IyovYe6i3Dq1qCB
X-Gm-Gg: AZFdTZeNkZAdyz6tRXp7kWFOL86s9i4kiBMYBtM4HbKDgUGIc1eX035yVZxm+p/YI+r
	EEz/lCtNDZDab+FxGXDuULLbB3wpwYvjjwvt8e7L65J7wIxSuGFyuHmIyq31uwIbERll3SWsCrh
	MniubaZhpvCWj93p3fdToyacbG1L0zWM6SvnuLdKGtv1QoFzDuSbMmMOMsYsgVNyK2YM7/GD36a
	qJ4a33lwS278JNsLN3keWyeWNwdzn9d6Byprwo3WTK5qPwAwDzRe/ja1nKB0v2lQFJ6QoeD0ewo
	bPoZ9aORR63yA6JpTE+LFFtU7p7EEUtx4OKcGrjjyOytDSGILN+KluccoZleXLR/OIUijvnWsj5
	GlXwd3BNFsxA2GUJJhBsr6dQpH+wZjzTLi3WBQhkJ2SJTJ+JNYiPMbuKjfSW9gAy609WwTNCxzP
	TFtGtB/BNCPhUakSBSHgFARYdSFp7OW3j8PO4aoMBTwYxjuurTvbmD2br20XKuxFuJUlaXX40hK
	HMF8ZeMUp5Q6hYDt3I2Muw4sdVBhVrtDDMLf1Of2U8IdsjxKo4d1HXPSHKtOUVZaF9pq+17qCTz
	hVbYmsqZHXpOSt7G/94ywN3d4baq3SnNipaWRTP5Ub4dYDyw9RqkckodSe7d+LW7F354kQ==
X-Received: by 2002:a17:90b:48d0:b0:3b9:bf02:3369 with SMTP id 98e67ed59e1d1-3bbbb46f5f6mr3197018a91.30.1798013013304;
        Wed, 23 Dec 2026 00:03:33 -0800 (PST)
Received: from embedsky001.tail6d6b2f.ts.net ([183.34.142.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm14711391a91.15.2026.12.23.00.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:03:33 -0800 (PST)
From: Yonghao Zhang <hyz3367@gmail.com>
To: mathieu.poirier@linaro.org,
	andersson@kernel.org
Cc: arnaud.pouliquen@foss.st.com,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yonghao Zhang <hyz3367@gmail.com>
Subject: [PATCH v3 2/3] remoteproc: core: Clean up after a failed recovery
Date: Wed, 23 Dec 2026 16:03:18 +0800
Message-Id: <20261223080319.1633948-3-hyz3367@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223080319.1633948-1-hyz3367@gmail.com>
References: <20261223080319.1633948-1-hyz3367@gmail.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In rproc_boot_recovery(), if rproc_stop() succeeds (moving the state to
RPROC_OFFLINE) but request_firmware() or rproc_start() fails, the
resources of the remote processor are not cleaned up, and its power
count is not released. Similarly, in rproc_attach_recovery(), if
__rproc_detach() succeeds (moving the state to RPROC_DETACHED) but
rproc_attach() fails, its power count is still not released. After that,
rproc_shutdown() or rproc_detach() returns -EINVAL, and rproc_boot()
returns 0 without starting anything because the power count is greater
than zero, leaving the remote processor stuck.

Like __rproc_shutdown(), clean up the resources in the failure path of
rproc_boot_recovery(). In rproc_trigger_recovery(), print an error
message when recovery fails, and reset the power count to 0 if the
remote processor is in RPROC_OFFLINE or RPROC_DETACHED state. If it is
still in RPROC_CRASHED state, keep the power count so users can stop or
recover it.

Fixes: 7e83cab824a8 ("remoteproc: Modify recovery path to use rproc_{start,stop}()")
Fixes: ba194232edc0 ("remoteproc: Support attach recovery after rproc crash")
Tested-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
---
 drivers/remoteproc/remoteproc_core.c | 34 +++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index dc09a1ee79bc..1abe640ea3a2 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -1816,7 +1816,7 @@ static int rproc_boot_recovery(struct rproc *rproc)
 	ret = request_firmware(&firmware_p, rproc->firmware, dev);
 	if (ret < 0) {
 		dev_err(dev, "request_firmware failed: %d\n", ret);
-		return ret;
+		goto clean_up_resources;
 	}
 
 	/* boot the remote processor up again */
@@ -1824,6 +1824,23 @@ static int rproc_boot_recovery(struct rproc *rproc)
 
 	release_firmware(firmware_p);
 
+	if (ret < 0)
+		goto clean_up_resources;
+
+	return 0;
+
+clean_up_resources:
+	/*
+	 * The remote processor is already stopped, so clean up
+	 * all acquired resources.
+	 */
+	rproc_resource_cleanup(rproc);
+	/* release HW resources if needed */
+	rproc_unprepare_device(rproc);
+	rproc_disable_iommu(rproc);
+	kfree(rproc->cached_table);
+	rproc->cached_table = NULL;
+	rproc->table_ptr = NULL;
 	return ret;
 }
 
@@ -1864,6 +1881,21 @@ int rproc_trigger_recovery(struct rproc *rproc)
 	else
 		ret = rproc_boot_recovery(rproc);
 
+	if (ret) {
+		dev_err(dev, "failed to recover %s: %d\n", rproc->name, ret);
+
+		/*
+		 * If the remote processor is offline or detached, neither
+		 * rproc_shutdown() nor rproc_detach() can release its power
+		 * count, so reset it to 0 to allow booting it again.  If it
+		 * is still crashed, keep the count so users can stop or
+		 * recover it.
+		 */
+		if (rproc->state == RPROC_OFFLINE ||
+		    rproc->state == RPROC_DETACHED)
+			atomic_set(&rproc->power, 0);
+	}
+
 unlock_mutex:
 	mutex_unlock(&rproc->lock);
 	return ret;
-- 
2.34.1

