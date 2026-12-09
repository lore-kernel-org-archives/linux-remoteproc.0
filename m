Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799400;
	b=pvDmGOJKMGVQ1BwcSuOkCifYcylNa7YXXz74m23dYgwC59cWaDK+Q0CVPSwFYxJknarm
	 XSKbdAAxDzRBd7hDcOEK/9/xx3LAs409U6/ofvCXSTOLpqXu8idknTrT2di3MdY85wTsl
	 3O2zzrQk4TzGYXN0BH+MZ0WIIRcauGuRcxHBl9NYN+ke/qOonI6QycYs0Droo/Hq+OxJ/
	 qYg4t4O9J5wVh9DvRmArcGpEa+4+Q747yPxAmCoyC89GKO5CMbbvQ3zqCapGwwOYYmsTX
	 WN78Bw38oczTjWKiWkUMtfGEpQVewYPYE50U1W9iwO7yj12elZHWBmmyMBd0BG/jyUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799400;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=ws02ioiaJ4ADY+JWy5NUnVSxHYNqfBzDNc3ectoFT4Y=;
	b=Zb9CO+WBVyynE9Wr9/QEXe4rFlqUyq8fHa4zpzCP4LAYswHv9g0xVdohAZoYOR55+iua
	 3N92RkMN+sKMes3vNTmpm+Wqcj3z1wV0qqdNp1QlVaeNzEs6i17HdrfaWXipAsy6Gyz/z
	 MKZBU0JiNakZaxSVXoK/ndGDutydiIq0l7zfyk+y7lnWhHafSc00qgY5PNNCtEohD9S73
	 g/5nvnNZUkK7M16Nn22YbIVXkLd2pHIWlCcg4eJw+Bw9hpRdkAVN9NG0jcikzPbO8cBuQ
	 YQfnxx29Qj9kb/yfiZUqVVPeBkbZKWNy+Jh7bcJsEY5kc48YiSjSCR27U8pbru3I4PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrispinetinega.com;
	spf=pass smtp.mailfrom=chrispinetinega.com;
	dkim=pass header.d=chrispinetinega.com header.i=@chrispinetinega.com header.a=rsa-sha256 header.s=default header.b=TR5p0Id5;
	arc=none smtp.remote-ip=198.54.127.154
Received: from out-2z4y-a154.jellyfish.systems (out-2z4y-a154.jellyfish.systems [198.54.127.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FABE606A33F
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 06:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FABE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chrispinetinega.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrispinetinega.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chrispinetinega.com header.i=@chrispinetinega.com header.a=rsa-sha256 header.s=default header.b=TR5p0Id5
Received: from mail.privateemail.com (unknown [62.8.90.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.privateemail.com (Postfix) with ESMTPSA id 4jkmpG1gtrz8sWQ;
	Wed, 09 Dec 2026 06:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chrispinetinega.com;
	s=default; t=1796799384;
	bh=ws02ioiaJ4ADY+JWy5NUnVSxHYNqfBzDNc3ectoFT4Y=;
	h=From:To:Cc:Subject:Date:From;
	b=TR5p0Id5nDeVkXfFzGpwsj3A1u58DkK6Hqc3+I7pp7U2jVRRgvZtB9fZxQj+w456r
	 fCorZMgYIXm8gnGoohtufZj4ay6Ux7C5NrNMIKYkgSq1Rq1JXworUR6NTP3JLIAJ0E
	 cta5YCZykMYGLS8H4vy9wwdg1EBJdzkQMUsZeXe9RfgR0buWEfh0JpwEkyPZAiKBuL
	 H4NJrbZpf/4TgHtMLEKbWUfS4iTUhZATrJ26uXY0VCu/3k2eQ2ivPURujTyojGiPPQ
	 CL2Ccb2Iowz9CfGFuyoxTKTdqY2CDnfM40x5QRbe3aUELwLM1j+F0kZZ86RjJaVNxR
	 Oe3cLPg9XECpw==
From: Chrispine Tinega <dev@chrispinetinega.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chrispine Tinega <dev@chrispinetinega.com>
Subject: [PATCH v3] rpmsg: char: Drop messages that arrive while the device is closed
Date: Wed,  9 Dec 2026 09:55:51 +0300
Message-ID: <20261209065551.1292545-1-dev@chrispinetinega.com>
X-Mailer: git-send-email 2.53.0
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
X-Envelope-From: dev@chrispinetinega.com

A char device bound to an rpmsg channel reuses the channel's default
endpoint, and that endpoint stays bound when the last file is closed.
rpmsg_ept_cb() keeps running and appends an skb to eptdev->queue for
every message, with no limit. The queue is purged only on release, so
nothing frees it while the device stays closed.

An endpoint created through RPMSG_CREATE_EPT_IOCTL does not have this
problem: it is destroyed on release, and messages sent to it while the
device is closed are dropped by the bus.

On a TI AM62x whose M4F core sends about four 64-byte messages a
second, kernel memory that cannot be reclaimed grew by 2.2 MB in the
10 minutes the reading process was stopped, about 850 bytes a message.
At that rate a reader that is down for a day holds about 320 MB.

Drop messages while eptdev->ept is NULL, as the bus already does for an
endpoint that does not exist. This also drops a message that a
transport delivers from inside rpmsg_create_ept(), before
rpmsg_eptdev_open() sets eptdev->ept, which was queued until now. The
device is not open yet at that point.

Hold eptdev->queue_lock (irqsave) around the check and enqueue in
rpmsg_ept_cb() and around updates to eptdev->ept, and purge the queue
in rpmsg_eptdev_release() before releasing eptdev->ept_lock. This
prevents an in-flight callback from enqueuing an skb after release has
purged the queue, and prevents a concurrent open from racing with the
purge. Release already discards whatever the last reader left unread,
so delivery across a close is not something a reader can depend on
today.

Fixes: bc69d1066569 ("rpmsg: char: Introduce the "rpmsg-raw" channel")
Signed-off-by: Chrispine Tinega <dev@chrispinetinega.com>
---
Changes in v3:
- Drop the eptdev->default_ept condition, as Mathieu asked: check
  eptdev->ept alone. A message that a transport delivers from inside
  rpmsg_create_ept(), before rpmsg_eptdev_open() sets eptdev->ept, is
  now dropped on a non-default endpoint too, where v2 still queued it.
- Reword the comment in rpmsg_ept_cb() and the commit message to match.

v2: https://lore.kernel.org/all/20261123191453.1172967-1-dev@chrispinetinega.com/
v1: https://lore.kernel.org/all/20261115110040.363306-1-dev@chrispinetinega.com/

 drivers/rpmsg/rpmsg_char.c | 32 +++++++++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/drivers/rpmsg/rpmsg_char.c b/drivers/rpmsg/rpmsg_char.c
index d8868faacdc3..fb03adac5fd8 100644
--- a/drivers/rpmsg/rpmsg_char.c
+++ b/drivers/rpmsg/rpmsg_char.c
@@ -77,6 +77,7 @@ struct rpmsg_eptdev {
 int rpmsg_chrdev_eptdev_destroy(struct device *dev, void *data)
 {
 	struct rpmsg_eptdev *eptdev = dev_to_eptdev(dev);
+	unsigned long flags;
 
 	mutex_lock(&eptdev->ept_lock);
 	if (!eptdev->rpdev) {
@@ -89,7 +90,9 @@ int rpmsg_chrdev_eptdev_destroy(struct device *dev, void *data)
 		/* The default endpoint is released by the rpmsg core */
 		if (!eptdev->default_ept)
 			rpmsg_destroy_ept(eptdev->ept);
+		spin_lock_irqsave(&eptdev->queue_lock, flags);
 		eptdev->ept = NULL;
+		spin_unlock_irqrestore(&eptdev->queue_lock, flags);
 	}
 	mutex_unlock(&eptdev->ept_lock);
 
@@ -108,19 +111,32 @@ static int rpmsg_ept_cb(struct rpmsg_device *rpdev, void *buf, int len,
 {
 	struct rpmsg_eptdev *eptdev = priv;
 	struct sk_buff *skb;
+	unsigned long flags;
 
 	if (!eptdev)
 		return 0;
 
+	spin_lock_irqsave(&eptdev->queue_lock, flags);
+	/*
+	 * No file has the endpoint open. A channel's default endpoint stays
+	 * bound while the device is closed, so this callback keeps running,
+	 * and queuing now would grow the queue without limit until the device
+	 * is opened again. Drop the message.
+	 */
+	if (!eptdev->ept) {
+		spin_unlock_irqrestore(&eptdev->queue_lock, flags);
+		return 0;
+	}
+
 	skb = alloc_skb(len, GFP_ATOMIC);
-	if (!skb)
+	if (!skb) {
+		spin_unlock_irqrestore(&eptdev->queue_lock, flags);
 		return -ENOMEM;
+	}
 
 	skb_put_data(skb, buf, len);
-
-	spin_lock(&eptdev->queue_lock);
 	skb_queue_tail(&eptdev->queue, skb);
-	spin_unlock(&eptdev->queue_lock);
+	spin_unlock_irqrestore(&eptdev->queue_lock, flags);
 
 	/* wake up any blocking processes, waiting for new data */
 	wake_up_interruptible(&eptdev->readq);
@@ -149,6 +165,7 @@ static int rpmsg_eptdev_open(struct inode *inode, struct file *filp)
 	struct rpmsg_endpoint *ept;
 	struct rpmsg_device *rpdev = eptdev->rpdev;
 	struct device *dev = &eptdev->dev;
+	unsigned long flags;
 
 	mutex_lock(&eptdev->ept_lock);
 	if (eptdev->ept) {
@@ -180,7 +197,9 @@ static int rpmsg_eptdev_open(struct inode *inode, struct file *filp)
 	}
 
 	ept->flow_cb = rpmsg_ept_flow_cb;
+	spin_lock_irqsave(&eptdev->queue_lock, flags);
 	eptdev->ept = ept;
+	spin_unlock_irqrestore(&eptdev->queue_lock, flags);
 	filp->private_data = eptdev;
 	mutex_unlock(&eptdev->ept_lock);
 
@@ -191,19 +210,22 @@ static int rpmsg_eptdev_release(struct inode *inode, struct file *filp)
 {
 	struct rpmsg_eptdev *eptdev = cdev_to_eptdev(inode->i_cdev);
 	struct device *dev = &eptdev->dev;
+	unsigned long flags;
 
 	/* Close the endpoint, if it's not already destroyed by the parent */
 	mutex_lock(&eptdev->ept_lock);
 	if (eptdev->ept) {
 		if (!eptdev->default_ept)
 			rpmsg_destroy_ept(eptdev->ept);
+		spin_lock_irqsave(&eptdev->queue_lock, flags);
 		eptdev->ept = NULL;
+		spin_unlock_irqrestore(&eptdev->queue_lock, flags);
 	}
-	mutex_unlock(&eptdev->ept_lock);
 	eptdev->remote_flow_updated = false;
 
 	/* Discard all SKBs */
 	skb_queue_purge(&eptdev->queue);
+	mutex_unlock(&eptdev->ept_lock);
 
 	put_device(dev);
 

base-commit: 965089d20d55154ccb9949dc6a8dc0e40ced067e
-- 
2.53.0

