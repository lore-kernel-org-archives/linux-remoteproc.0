Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013012;
	b=IACNGb+O2I2530lTJPoeMS1hkdMJg+cn/4lvqCeZWJwStniN7u71HjtpGl+Lni3BBDWq
	 afCX1xtrXWykblV53JaGt6vPq3dLGl/oILnXp0imz47FWSZWAw+ju5rbQzhvpGmmW/+Ay
	 vqbzSWE1IiD7oKYBdpwopQDgx9PNElBQ85rIf3sqZAxuSb3PN80HG6zrCnkpGkoccZHaR
	 Q4UWd1Vd/PGFq4yNyrYXeKajjg0d4QzvuusEh6/Mo+DviLBWnw3r1LmWz9/jEOj7lWHAs
	 Qk3uJltGP8GlSaPnyHbiedUDmlZgJTtSiRxFTRGvGmaGBkhH8UoC5qww9daufmahLkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=59lqXngxX3rknA6J7eyiyHtVmaUVYZ20q4nIijtUEto=;
	b=Uxnnm67ASegPGlWhKohqE1tKqxQB0dLZ3gA0L38nH4GOqemdsv03k/qL/xE2KdltjmM2
	 LDeQ0N62b4DvVco6yZ7Q3wd+wT1nYfEX1dyRt3QT1tzn9j26MDKgCj8xYkgmQs/TjZzAX
	 bpyDXFSoopMtuVbidG8QY7sHjY/w1Df6HgXAd5C5zNev4AXJ+a9xFxVc8C0FlIXleK0Da
	 r4Ia1VuKwat6cidPnYjYMvXeM9kpKx6HMfxE3GiY3q1hbwNW2UZkHNKRLSOED4ysnWP/n
	 Kw3crkyprBKuJUQlJr6ZTLJqKw/RZzfEV9AGq+hHwYZdg5HLKVCYv/JNeEoSjTQIZSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIZOjCKJ;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3D7606A33A
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 08:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB3D7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIZOjCKJ
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so636128a91.2
        for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 00:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013011; x=1798617811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=59lqXngxX3rknA6J7eyiyHtVmaUVYZ20q4nIijtUEto=;
        b=fIZOjCKJIYX8yqhrISV8pMN1NOkNyBDICvQijGGyMkMHnskg1htszqwNAcx1FC38VT
         esUBGj+xtMz7myFJ+KpEXZbxXPyzU3W4Ku5Ng5HS1J9ig6bkSYcPQdIjixlU31MNe3R9
         yFG9tBHz12T3K5RzZBM8jDZksyKLL1e84L0Alq5aUuWkG8nAIbQMXDrNpjx/cENAh9JY
         b8j3jzzUd1SVTHaKLk2zqdMIIzRghEzu4wZJPb1I43/tzzMMBET8U3hFpu6vhKAm/7vv
         ema4BaF7F9u9leZPXDUu1aS/oMuUJ6DvzB2AJ1+HtEKNcvP/B31o1kgAUD3UWrOFIWkv
         j+OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013011; x=1798617811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=59lqXngxX3rknA6J7eyiyHtVmaUVYZ20q4nIijtUEto=;
        b=oob42kb1T61qqIEJx4ppiWpof3THAUOi9cjTuoQKe2dIIfrsftmslDC/UU+DUTXK7v
         Bg3t7KteqkI9hs7Jlaj7Ux4Mlxxc/5FF/sj9ePD/LucQUGQE/v25xH8IEa1RA81x+COy
         qpvb04tyMYhqM2WctESEW12P6huXZE7Dkmhkp9Aa4u/YpcJAZDu1oiYHkpOnL+WjxfZa
         vYRuuGv6LU2czOpOwOQnCsKvgoonH33ghIUmOEg10aOO3rkndtzuqc/yU6Pc6m243D0z
         r4rBc6MgFIjknQosk7zCDcE771Fyx58dJmHLUCuYOkuvAy952rT5wPDb3FgJAKdzyywB
         uVeA==
X-Forwarded-Encrypted: i=1; AL+hErHKdAeqFXwXCKs8GkVW8N7Z6OPixsbcSF28mnJ5hmI93l7YhXbaJrp/zpNKrCujLpadbuJBU0YiSdnpknGktT1c@vger.kernel.org
X-Gm-Message-State: AB4q+uG3AChrRwYnPuSxFdNFkRZu1V5lxXJgmqF12PlnTSA5CD5jCDkY
	H+McQsIYhuiE1jfNa9ZV+rMsNOCaWpXXR1xFBq4Xyf2PC1OaMMAU2ZnC
X-Gm-Gg: AZFdTZf/zXJ6w889kzU1QK8DsTi6/CtSM0EbJCQfawDGkEhqcEm5YpwHDiUbrc2U9Rd
	ZBEQFpgr8+nrZYF6FUfkPrwHNZrLB7qgkP2OpGqb95j/O1PcRah5f+14CwdiQzoKZEwd+0I/Ant
	WC97XxN4uN2Rhh+ZOel5T76UQjIeKFvjUjTsy9Xm9Ugpub+DCzM/HL8QNNT8ljJ5EqlwYo1QVD7
	ChgK1vnDHkhsni5O8tI6S5fYSok8AcZf62F5BZIjKjXbkIn6TA6sURmdnmaoWZTuziOG8toddSG
	ANvFYZKdXEJlgAzNiR3JiWsroZTG6LnZXf8C4aJn9ltgwNItZ2dpVst8ejRDulxdwqiKP+M76FS
	TCpZAC5kx+tgwmpJ28x0WZPUbHDbvSZ/r1eBK1swAdf5mlsQSdrt4EXJbdGiEstZ8/LpAq663jF
	i8ojllUsxB8V40jBwXEldFmo3qqTMBUFfmQ1PiEWrXV+GwG8yELg3Jl6bOoTx+qcImJ83aVrD2q
	+tHRCCf3f2Ps6nE7xE9xB8So0p+9sEMGH04FePF9EsHZleAr3kfVREIDZwx00X8TpBkoRNNHZfz
	nP3U5TuymzlI5vIW5hKEf7TfSnriFP/QcvPFYPo01TEtKg7nr8gkeS4/ZjEImtJT3WtJ0g==
X-Received: by 2002:a17:90b:3bcb:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3bbbb7d1171mr4240534a91.67.1798013010922;
        Wed, 23 Dec 2026 00:03:30 -0800 (PST)
Received: from embedsky001.tail6d6b2f.ts.net ([183.34.142.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm14711391a91.15.2026.12.23.00.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:03:30 -0800 (PST)
From: Yonghao Zhang <hyz3367@gmail.com>
To: mathieu.poirier@linaro.org,
	andersson@kernel.org
Cc: arnaud.pouliquen@foss.st.com,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yonghao Zhang <hyz3367@gmail.com>
Subject: [PATCH v3 1/3] remoteproc: core: Guard against a missing stop() in __rproc_attach()
Date: Wed, 23 Dec 2026 16:03:17 +0800
Message-Id: <20261223080319.1633948-2-hyz3367@gmail.com>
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

When rproc_attach_device() succeeds but rproc_start_subdevices() fails,
->stop() is called directly to shut down the remoteproc. But an
attach-only implementation (such as k3-r5 IPC-only mode) has no
->stop(), which causes a NULL pointer dereference.

Check if ->stop() exists before calling it, and jump to
unprepare_subdevices directly if it is NULL.

Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
---
 drivers/remoteproc/remoteproc_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 34214ad12c11..dc09a1ee79bc 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -1374,7 +1374,9 @@ static int __rproc_attach(struct rproc *rproc)
 	if (ret) {
 		dev_err(dev, "failed to probe subdevices for %s: %d\n",
 			rproc->name, ret);
-		goto stop_rproc;
+		if (rproc->ops->stop)
+			goto stop_rproc;
+		goto unprepare_subdevices;
 	}
 
 	rproc->state = RPROC_ATTACHED;
-- 
2.34.1

