Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679226;
	b=JNoIrAEfaatJQuAEbDry1HHaT2SOWal+inKtYPquW4w2pDPT0Kz71abxhIuXKh4cAriP
	 Y8TLB8YLWSpmMPkhyIzyKuwte3ADzTg1C2cRiO/ENvWt7VrVN7z1/EE2KzOZHGTEPDA4r
	 iNxbaiOw3k4TXJWTjt2J3HpGWp8qVMf1LA9PeI8gPm/Gszz95wsxcs/Cy4EdBx8A8w2jK
	 CLF7zeSgvTrHCkV/bs326tDBE1tuLIT1yZqMs99EPK8wjDuLvov8NeqNT1ZiDn+vCAgd4
	 Xh6IJ1HVG9DvoMiCitzWXYA/5RefWCNhlVgd6qNj7S0Apu0l6Fc20JJE9ziKxBwRqug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=FuMdgnLFtHJS2nN1Rwk92TDWraeYjSEJsN4rxPXBqh8=;
	b=jTmQr5nU1YCqkxxcPNTCj72lqygoTPVkzgi7gMN4H0MRUG6o4HTZ2X0qprbrN02nBJkH
	 1/Av5+Jwd1JHEJXyMB94Fc2aUSjHbBTenWHfl/oZzKn3NUb1WAd/Axobmb/qv7voyvsET
	 YakbzcdSRC5i7dJHHK/loxrteglSbGvYcffQ23x1Nx/8PiBzMO5o54tdlFN8qkct9Ghq0
	 h4j3/WuYLOp2598LTbiSsnjNy71Pfl3M9YAd4toWNyEAsqA0MCYb6bGaT2utU9vrnEiD6
	 O+BE+J4LWS05b7bXTjmrYC24z2964K1oPvzo3v1dnlP1s+GGa82XNu+IE68kjkqDr1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="jZ/2RXuy";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC8A606A336
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 21:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC8A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jZ/2RXuy
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386d1859e1cso249997eec.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 13:33:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679225; x=1797284025; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FuMdgnLFtHJS2nN1Rwk92TDWraeYjSEJsN4rxPXBqh8=;
        b=jZ/2RXuy3MBRNa/cT+D4q+VInSLxQES2z9r/ha8q35ZiX3YS6GDSW+1g/5PDKfk84w
         Q0iurYAJy2+O9IhsafvEpvJC61JTvkFyUe7DkmZt1ntQ9k/3nZWD2YpfkBFVbVOtwa07
         AAVG3+5SMM5pQ+LFbs0Ti7ZS0Q4Vxp2aayqhBxSAExehVe/NLUJc7kAt+8LvNBS9R2c+
         1lxMfZ95JO2LNGU6lg9pFCRRBC0KRPcVfaxzOIXxEumh8W9y+0EnT3cwAR+Rv9jW7zWs
         jmnMj2IykwXuNQX/RkQFrVEPEOQXlnZMda+C9KGGLD+QiKUq5UTRCZyh3y3PC2yAGI2i
         zVWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679225; x=1797284025;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FuMdgnLFtHJS2nN1Rwk92TDWraeYjSEJsN4rxPXBqh8=;
        b=sDbdGAPHROtwiuWAcrnWr6Ivb3brwoBkKKQwV0oYabqcytEwdrVGkObWO0AnwvIO1V
         PVUSo97xmVjn2iujs7Vx4vTrDOtRTxMFB66azvgkL/+A3ElwcDij1d+odPwoJIMCA7YO
         4bpNruJ6a4YBpJQ1ljaHbH7CJq+fsOS/TxTDbOGJMQK0M7rNyvYTQ8b53lGBzAZV77H+
         F3ki/lttsnLerKKxIJG3F9xCy+VcIvLxb9u946A9Yg5c1dndzUWlKahOwX5ux39PwdrA
         nip1Er7iq8YUNtvQU67mCcpz443GT1BaA59SPChLqQH3rYBS+d30hSLKYB0yZ9K9MXQj
         pU5w==
X-Gm-Message-State: APuU4Z9FGe5DM7pkLJlMEAa2EQqOJDTMHIw6czKGoAuzuLIMITN8okVW
	oAqUJBq2XuSeG/n77CHp0mk1nt3qbxbIA4tLyLtSRVlXmY51JxUVsUvrgQn1piJmv3NNVvGpVo8
	w2nY09Ko=
X-Gm-Gg: AZFdTZeN1I/NllMpOTXphbhDKdH5NlMSFWp8hIJaIvOvF95vMncXDGb94UbjZIJZquA
	Fc3a4U4IJixOnNTH9bhBv/pwNuMsver0L91gcm6U5N0c0sFwEXtvjRB91X9XFJ0/X4XmIAURtIt
	lYQ1FeoQAEptsb0S5Crg87I1XKXNFG6I/LJJhDnim5a67VHBjAtrVtyqL/i8vzbiYrb0VZFU77e
	ntnTn30IHNUsskEP/Re/CJQXDZ86648tFdO34Qm9ptb0TctEZK7wTNUGen0ASfOPLPoLHuyi115
	DWCJlAg7v1/qUSrhkAt5L8CDByrOGGjWVYx7sq6d6lB3LyHay4A7Xn+KcTnKV49h8htHVjhy35y
	Lh0AeyZ2bi/CKBJe8j12WRGGooPK2eWm1sBOkv9lOCDuvMfTCirxbb+hUdoXABH7iE+d0x0CRvy
	Q4Gql8ZKhtLzB6OrGsBNwOTij6gWf8y7uH/RrteTtKrWy3pFhTvU9+BLaYZ7Rynk/SdSkG5BHwp
	6kEFEvBW2w1HkFl1EnNl6n5r5bLf51mn/eTJBLd26Kv6/gc7X+1VV3wkRqv1MrfhOMCJSufhMuT
	+t2dkHWuo7u3OslpXZkmwXOXn54ufnFxcuV2MpYyHsAZh2OcVB5/CJyDsv9IgxXyera6UznTdQC
	p/7C5/ZcUGU/RGwSX/ZlvL7YmFLFyy1ipiOozxiwHUC3WrtmA
X-Received: by 2002:a05:7300:430a:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-389abf83f66mr911609eec.13.1796679225356;
        Mon, 07 Dec 2026 13:33:45 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm52705263eec.21.2026.12.07.13.33.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:44 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:45 -0700
Subject: [PATCH] rpmsg: char: Honor IOCB_NOWAIT on endpoint devices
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-nowait-rpmsg-v1-1-c50a57a7e92c@kernel.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDVpu9ByFbFQBiNR0vGXiLsrl
 t/ivQsYAyFDkVwQcCem2UeoNIFmqH2Pgtpo0FJnSksj/HzUtIqwTNwL62wusVXOdApisgTs6Px
 2ZfWbNzdis74PuO8HXDqAo3AAAAA=
X-Change-ID: 20261207-nowait-rpmsg-8b890ed1b7f1
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org, Jens Axboe <axboe@kernel.dk>
X-Mailer: b4 0.15.2

Treat IOCB_NOWAIT like O_NONBLOCK for endpoint reads and writes, and
set FMODE_NOWAIT on the endpoint file.

A blocking write holds ept_lock while it waits for a tx buffer, so a
nonblocking write could sleep just as long waiting for the lock. Use a
trylock for nonblocking writes and fail with -EAGAIN if it's taken. That
includes O_NONBLOCK writes.

Cc: Bjorn Andersson <andersson@kernel.org>
Cc: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/rpmsg/rpmsg_char.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/rpmsg/rpmsg_char.c b/drivers/rpmsg/rpmsg_char.c
index 550fda217da4..9f65c8b45850 100644
--- a/drivers/rpmsg/rpmsg_char.c
+++ b/drivers/rpmsg/rpmsg_char.c
@@ -182,6 +182,7 @@ static int rpmsg_eptdev_open(struct inode *inode, struct file *filp)
 	ept->flow_cb = rpmsg_ept_flow_cb;
 	eptdev->ept = ept;
 	filp->private_data = eptdev;
+	filp->f_mode |= FMODE_NOWAIT;
 	mutex_unlock(&eptdev->ept_lock);
 
 	return 0;
@@ -227,7 +228,8 @@ static ssize_t rpmsg_eptdev_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (skb_queue_empty(&eptdev->queue)) {
 		spin_unlock_irqrestore(&eptdev->queue_lock, flags);
 
-		if (filp->f_flags & O_NONBLOCK)
+		if (filp->f_flags & O_NONBLOCK ||
+		    iocb->ki_flags & IOCB_NOWAIT)
 			return -EAGAIN;
 
 		/* Wait until we get data or the endpoint goes away */
@@ -263,6 +265,8 @@ static ssize_t rpmsg_eptdev_write_iter(struct kiocb *iocb,
 	struct file *filp = iocb->ki_filp;
 	struct rpmsg_eptdev *eptdev = filp->private_data;
 	size_t len = iov_iter_count(from);
+	bool nonblock = filp->f_flags & O_NONBLOCK ||
+			iocb->ki_flags & IOCB_NOWAIT;
 	void *kbuf;
 	int ret;
 
@@ -275,7 +279,13 @@ static ssize_t rpmsg_eptdev_write_iter(struct kiocb *iocb,
 		goto free_kbuf;
 	}
 
-	if (mutex_lock_interruptible(&eptdev->ept_lock)) {
+	/* a blocking writer holds ept_lock while waiting for a tx buffer */
+	if (nonblock) {
+		if (!mutex_trylock(&eptdev->ept_lock)) {
+			ret = -EAGAIN;
+			goto free_kbuf;
+		}
+	} else if (mutex_lock_interruptible(&eptdev->ept_lock)) {
 		ret = -ERESTARTSYS;
 		goto free_kbuf;
 	}
@@ -285,7 +295,7 @@ static ssize_t rpmsg_eptdev_write_iter(struct kiocb *iocb,
 		goto unlock_eptdev;
 	}
 
-	if (filp->f_flags & O_NONBLOCK) {
+	if (nonblock) {
 		ret = rpmsg_trysendto(eptdev->ept, kbuf, len, eptdev->chinfo.dst);
 		if (ret == -ENOMEM)
 			ret = -EAGAIN;

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-rpmsg-8b890ed1b7f1

Best regards,
--  
Jens Axboe

