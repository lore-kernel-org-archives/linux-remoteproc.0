Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317519;
	b=LB8X6zBzQik4YCn2pXUmA0tva8IKFgLc2Jaj30Gdg5yf+k1/9xWatvP7oLIAy9ut9nPo
	 fI7K0HNGov1PopG8umUv0qOU9A7UVrzbQQyFWah9sKIawRKGpO51QH+CGAVJ/n0fganrW
	 nRM7OCh8rKOTBXgIYcu7Pe+qGkfEP5ChhaIFsKzCijk6Psjrk3wI+vVuptxJP4KpCaJzb
	 CItjjxadOhbCxR3Zhc+cqDyfAkswj7regIFVdERHGPsuwk6ZBSo9zrbaJLZd1g4qiMnbB
	 ZJVzKVdnt+kbOeVpYdTZ+2m6NU/Y1xGh23ugWabBEPSrP7SFFdFVBz4R1gV4h9MQFHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8k9jb5slS6WH8xTGlGiWBbU/I78QhzzuP29dmcBeJbY=;
	b=NpvQS7oC7Zt4ldWWXoCT5LYmVk6HtVvmniSSivFOyx9H0KcGxhZaftQKipel2Hsh72aB
	 cI1/umU34Y20BUwdpxCGuXT2pV+vBseumxogYiGFYIh1PtxGzk3xu16Dfk5lqz+jZxl/a
	 31OhfiVBJ0XCPOHJPsKGpbPjorSC2ueONBB0oToe8bP+q66VC3fzvkM9Sr6Zwt6F/oxKB
	 lEh2B/G1xZCKsYCBRNr8UnKkmZEpJFej2vShu6RzbrY/6kNBaVsbdvpDjfJxLn8JZzAao
	 zoWd9ATDRJ2Tb1Ims0f/K7OrQUUQz/wWTTVoBEZ6BnELGzbwAjOdERbP1Yo7wz1cyxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZVP47f5;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876D5606A32D
	for <linux-remoteproc@vger.kernel.org>; Thu,  3 Dec 2026 17:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876D5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZVP47f5
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso8689318e87.1
        for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 09:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317518; x=1796922318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8k9jb5slS6WH8xTGlGiWBbU/I78QhzzuP29dmcBeJbY=;
        b=mZVP47f5MdShNaC0O6g2A+rDZDWZFIg8ovw2cxDPnChD7yTm4qX0w7RAN6GGizUxv9
         sQAnphSbWTDhYVrqoAsORkzjOpA5mxjd6aVxKem8as6ujr1QjFjCebDazyZONKsezCYr
         oMnHgiHt/0XszHkbnUJJHm2u+HX5fNAky6I4lKK1/uhXQNyahZY8lMyTHiy7wateb69y
         UNaZz/q2/t6+1Kr+r0zwoKWfUcyHf8F1f46gRoX3Nx15kEJtptRm4ScMWwqc8MY6/J/B
         HCQSC9mB4bZoH3V2RJs8J7Pj28+DW0QjqZvoekAI6/PJo54c/cYJhrp8q5TdM2guK0GM
         lyUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317518; x=1796922318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8k9jb5slS6WH8xTGlGiWBbU/I78QhzzuP29dmcBeJbY=;
        b=qdfrjQkMv1AcXTVhlhufprGzPECpsW+grYkameQx+gf/G1KvjHVmjuNUYxMel3I485
         9lDl//0IyQY0X5TurxkXh4ET0xciZR3Jfv0NY9FEibzC3fZedsDloX3zddJLiZkun59z
         YWf5SRtNfcn/LVidUAC6ci7EP4OMcmrjOmpsulkKC9QbD04xhllW1U1Hn0nwUndBqUzT
         rL691leeB5EA+CaU/UC09cACsENRRT7NqZEPQ/jzXDgr1G21GL1a2zQ/qPxrtczam0Gx
         wlEmhzDTXbMcDiH9uVHA2ktxG7KwE4CvnW8eCKxBuHhZ3V5kB6DOVIihCbI9bB5YvOF/
         64EQ==
X-Gm-Message-State: APuU4Z/KMxi96Rd9n/hsfEEOa4WpVcOw+Hq29wTMmAmg/5thZt4FD875
	VNhMNe3dPCaNFyRnhn5q4/XjPcqKCP/rcF7m7cjCCxTlsKubv+eoBfgX
X-Gm-Gg: AZFdTZfBftuTtkxzKaIBHqH18+fMXVqU7UMNuNhD7iTxOsvZezkqTo33efkaBbMHHkl
	98gzLOl1dzs0vys53tcNqNSRQHmYM/7pv2uEhMuOd0gPXdRzBp1BXgbXteOg0mPfvWBC3xEfWDQ
	CSEdxXXvdT+P/Kq8mzNwxd8pne62FUA5omPPMh/a5Rpgu8MzVtRIe5HtKqF5ch7Q53UA3qNYm1c
	zEkjGIf9BfuJiX5/vVOooEvbbVLBN/MclQ8RXv8D37s3/VpLqS0vLKgf25D9i69/R9UXjYhow2q
	6Pqem1HwMItGB0BPj1PTNkMFBWZF1uKOhKhuicA1eHd7bzXs8A4A+ccD2wrgOD5kWJNONznIzcC
	7ybLXjNAJtxQNKkldZAY8D+dRuKLDRYmZNiHs8vHrB8Nf1iTwtIOgGolx1FwMI7kCkk4upNwkK7
	8WJJvzxjlnjtzbUGjak+Q8QlBGSamfw0Fy2/LCg5hM9vnn3X6fZM6+UsS4iZyvj8ca6STG6tzwm
	pkuNBVZu1NyN7r7tpSmuAo61li8+oZCDhGBypIS8lR9BC6DLCQfQSx34I+3e6m+IfP44IPCnxYJ
	9SOd0WkRU8GDj7LwUTSyvYZ5ibzxTKUqpLK2NF0aVgP6i6SIOzGBY69cqpb5zoEJ4U8DKvcUPug
	aNkKqi9cgHcWWQtyllfHhgenM4sUAO6s1WNA/MMI5FuPwrLMoF+KhpxO79LkrmEbYFw3o8ul8yk
	AMDhRWh0jJwr3hGdk9NOcEoB614ZmQAY8=
X-Received: by 2002:a05:6512:3087:b0:5c1:4974:c159 with SMTP id 2adb3069b0e04-5c1bc8cc90cmr14470295e87.55.1796317517462;
        Thu, 03 Dec 2026 09:05:17 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd081f29sm10671655e87.84.2026.12.03.09.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:05:17 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] rpmsg: glink: set up the endpoint before sending the open-ack
Date: Thu,  3 Dec 2026 19:05:12 +0200
Message-ID: <20261203170512.3597156-1-gabin278@gmail.com>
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

qcom_glink_create_ept() opens the channel first and sets the endpoint
callback only after that. The remote can send data as soon as it has
our open-ack, but the callback is set only when qcom_glink_create_ept()
runs again after its wait for the remote's open-ack.
qcom_glink_rx_data() drops every packet that arrives before that,
without any message.

This breaks qrtr-smd when it is loaded on demand. The modem sends its
QRTR HELLO right after the channel is open. If the HELLO is dropped, the
modem never learns about our services and crashes 40 seconds later. On
a Redmi Note 5 Pro (sdm636) it happened on 1 of 20 boots:

  16.874579  we send the open-ack and our open request
  16.874846  the modem's open-ack arrives
  16.875049  the HELLO arrives, ept.cb is still NULL, dropped
  16.875062  qcom_glink_create_ept() returns
  56.881829  qcom-q6v5-mss: fatal error without message

Set up the endpoint before we send the open-ack, both when the remote
opened the channel and when we did. If opening fails, clear the
callback again, as qcom_glink_destroy_ept() does. SMD already does
things in this order.

The callback can now run before the driver's probe. That could already
happen in the short time between create_ept() and probe, and it is
normal on SMD. Of the drivers that use GLINK channels, qrtr-smd,
fastrpc, qcom_sysmon, rpmsg_char and rpmsg_wwan_ctrl handle it.
pmic_glink, pmic_pdcharger_ulog, apr/gpr, smd-rpm and qcom_glink_ssr
don't, but as far as I know their remotes only send something after
we have asked for it, so nothing reaches them before probe. No GLINK
remote is known to offer an rpmsg-tty channel.

qrtr-smd can also drop a packet that arrives during its probe; that is
fixed in a separate patch.

Fixes: b4f8e52b89f6 ("rpmsg: Introduce Qualcomm RPM glink driver")
Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
The same HELLO can also be lost in qrtr-smd while it probes. That is
fixed in "net: qrtr: smd: hold packets that arrive before probe has
finished", sent to netdev at the same time. The two patches don't
depend on each other.

Tested on a Redmi Note 5 Pro (sdm636), 7.3-based kernel, qrtr-smd
loaded by udev when the modem opens IPCRTR. A kprobe counted packets
that qcom_glink_rx_data() got for a channel without a callback: 0 in
114 boots with this patch. Without it, 1 of 20 normal boots lost
the HELLO this way (the trace above). With this patch but without the
qrtr-smd fix, the HELLO was still lost later, in qrtr-smd: 9 of 16
boots with udevd held off its CPU during probe (test only), 4 of 4
with a 50 ms delay in probe. With both patches: 0 of 52 boots bad.

Not tested: a full mainline kernel. GLINK only on sdm636 (the modem
and ADSP edges).

Who is affected: this window needs the channel's driver to be probed
from udev while the remote sends right away, as qrtr-smd and the modem
do when qrtr-smd is a module and the modem opens the first IPCRTR
channel. With the ADSP booting by itself, the ADSP opened IPCRTR 1.5 s
before the modem on all 13 boots; qrtr-smd was loaded for the ADSP's
channel and the modem's channel was probed later in the GLINK worker.
The ADSP sent its HELLO about 42 ms after it opened IPCRTR, long after
qcom_glink_create_ept() had returned (8-16 ms).

 drivers/rpmsg/qcom_glink_native.c | 49 +++++++++++++++++++++++--------
 1 file changed, 37 insertions(+), 12 deletions(-)

diff --git a/drivers/rpmsg/qcom_glink_native.c b/drivers/rpmsg/qcom_glink_native.c
index f848ab461..553fe156b 100644
--- a/drivers/rpmsg/qcom_glink_native.c
+++ b/drivers/rpmsg/qcom_glink_native.c
@@ -1241,9 +1241,32 @@ void qcom_glink_native_rx(struct qcom_glink *glink)
 }
 EXPORT_SYMBOL(qcom_glink_native_rx);
 
+/*
+ * The remote may send data on the channel once it has received our
+ * open-ack, possibly before qcom_glink_create_ept() has returned. Set up
+ * the endpoint before the open-ack is sent, so that such a packet is not
+ * dropped for lack of a callback.
+ */
+static void qcom_glink_set_ept(struct glink_channel *channel,
+			       struct rpmsg_device *rpdev,
+			       rpmsg_rx_cb_t cb, void *priv)
+{
+	struct rpmsg_endpoint *ept = &channel->ept;
+	unsigned long flags;
+
+	spin_lock_irqsave(&channel->recv_lock, flags);
+	ept->rpdev = rpdev;
+	ept->cb = cb;
+	ept->priv = priv;
+	ept->ops = &glink_endpoint_ops;
+	spin_unlock_irqrestore(&channel->recv_lock, flags);
+}
+
 /* Locally initiated rpmsg_create_ept */
 static struct glink_channel *qcom_glink_create_local(struct qcom_glink *glink,
-						     const char *name)
+						     const char *name,
+						     struct rpmsg_device *rpdev,
+						     rpmsg_rx_cb_t cb, void *priv)
 {
 	struct glink_channel *channel;
 	int ret;
@@ -1265,6 +1288,7 @@ static struct glink_channel *qcom_glink_create_local(struct qcom_glink *glink,
 	if (!ret)
 		goto err_timeout;
 
+	qcom_glink_set_ept(channel, rpdev, cb, priv);
 	qcom_glink_send_open_ack(glink, channel);
 
 	return channel;
@@ -1286,10 +1310,14 @@ static struct glink_channel *qcom_glink_create_local(struct qcom_glink *glink,
 
 /* Remote initiated rpmsg_create_ept */
 static int qcom_glink_create_remote(struct qcom_glink *glink,
-				    struct glink_channel *channel)
+				    struct glink_channel *channel,
+				    struct rpmsg_device *rpdev,
+				    rpmsg_rx_cb_t cb, void *priv)
 {
+	unsigned long flags;
 	int ret;
 
+	qcom_glink_set_ept(channel, rpdev, cb, priv);
 	qcom_glink_send_open_ack(glink, channel);
 
 	ret = qcom_glink_send_open_req(glink, channel);
@@ -1305,6 +1333,10 @@ static int qcom_glink_create_remote(struct qcom_glink *glink,
 	return 0;
 
 close_link:
+	spin_lock_irqsave(&channel->recv_lock, flags);
+	channel->ept.cb = NULL;
+	spin_unlock_irqrestore(&channel->recv_lock, flags);
+
 	/*
 	 * Send a close request to "undo" our open-ack. The close-ack will
 	 * release qcom_glink_send_open_req() reference and the last reference
@@ -1325,7 +1357,6 @@ static struct rpmsg_endpoint *qcom_glink_create_ept(struct rpmsg_device *rpdev,
 	struct glink_channel *parent = to_glink_channel(rpdev->ept);
 	struct glink_channel *channel;
 	struct qcom_glink *glink = parent->glink;
-	struct rpmsg_endpoint *ept;
 	const char *name = chinfo.name;
 	int cid;
 	int ret;
@@ -1339,22 +1370,16 @@ static struct rpmsg_endpoint *qcom_glink_create_ept(struct rpmsg_device *rpdev,
 	spin_unlock_irqrestore(&glink->idr_lock, flags);
 
 	if (!channel) {
-		channel = qcom_glink_create_local(glink, name);
+		channel = qcom_glink_create_local(glink, name, rpdev, cb, priv);
 		if (IS_ERR(channel))
 			return NULL;
 	} else {
-		ret = qcom_glink_create_remote(glink, channel);
+		ret = qcom_glink_create_remote(glink, channel, rpdev, cb, priv);
 		if (ret)
 			return NULL;
 	}
 
-	ept = &channel->ept;
-	ept->rpdev = rpdev;
-	ept->cb = cb;
-	ept->priv = priv;
-	ept->ops = &glink_endpoint_ops;
-
-	return ept;
+	return &channel->ept;
 }
 
 static int qcom_glink_announce_create(struct rpmsg_device *rpdev)

base-commit: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
-- 
2.53.0

