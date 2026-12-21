Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853208;
	b=WW1AjHq79mC0ij5jMWkEIA6C9yTNLTve04GgzilwbYXbuvrLXhfLxRFTCs2y9ngk2zmn
	 zavj0/bxSPt1LPucpxaYOJGBuiuG/M23wYy1Ld61i/wOfKe9/zByBWJmw+2k4Xchj/f8f
	 96ow9RHwmXbkJcTs4MCLdRa0SuzKDTvxV5bZeEcW70o/wdceDn7HR0ONqsfea7PO20Ypq
	 StodcxKWKaLyMKFqkA80z+wBKZdXoemEFLfbfQKl2fltBGspORrF8UqZTOkUQsBBcuBAB
	 7MAIB3vSm9225x9tY+J+AUeh+iexk/TVgjwserpncshEFuu2NtvzQpHu3f3GlbZ1uag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7V2jGoQ1BFffRqOeBMH2dh0RgDslpUEHCLk/MNR2w88=;
	b=ixkAvxP3VC9fhe/qgeE6DzgzQS0ntgNFBoaus0cGO+HpnoDTPKX5O5hRlDOjltjyGQG4
	 e+O8jCjlSb6vH1kopi06NJr9sy4bs/MXO8CPIElRvICxgY9/uUwIpQVelo9CbAkv+3FUS
	 4Q4PyZXV7l3qeX2nIyIm3vGY6BJ3yW3hEj5EfThpygOv0Hhds7kZq+l+tTXgIe174R2rm
	 bhTdJXWQW/9AoKFOmkh1NcSZARUo29QWKGKC0Z+7JVOjnrdLEzfIohcmVGCtgi4LsI2KO
	 DREC9RiCYEPoTp6/4xMoUYQ/0pjZyimbGe4LFBgViGCHAk0vfRQJAXygWYJPtgjIqIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUwLCDQp;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB36606A680
	for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 11:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB36606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUwLCDQp
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso327440e87.2
        for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 03:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797853205; x=1798458005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7V2jGoQ1BFffRqOeBMH2dh0RgDslpUEHCLk/MNR2w88=;
        b=nUwLCDQp+leI09ZUfBPTSxp+R0s8xLKvPfKQxY3wsdXUAZgQ4KY7+Wo8c5Okv5KUd2
         6/pTRbzH3DfjiafK5f4ap+w1zKhiBdyTI7xyHGNYMmV6CKF8nAyz3JTD1ctfnp6kuVir
         VXulmax4fzuvj1EF9X26Mj13xbopY3fmVXHFR2kw2a3QOwyN8h/Nj+jHT9Ru5djyAdca
         0DQCaykmmHZxXHX0ECGh9aAPqNICP6OLNhYGtqGrVJ+ZVOZah45zo3Xn6stTeS/0H7tU
         fZk6sdAGsjUTqkcUzCtnTijAAAKfVSBcgiQsRUhxT3Rh6SZHPdFIZXLYA12quUfmL3n5
         gM+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853205; x=1798458005;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7V2jGoQ1BFffRqOeBMH2dh0RgDslpUEHCLk/MNR2w88=;
        b=z4nfd2F9PlQbJHgI0/ZqXEYWBrCLMtpDy9gpKw1WGt+Tljv/3Hv5TUjF1+Xhj3HKMG
         O6XLneVLRqV1Wq3V91Ro4EPdznOuRkxbSL78e+8qgvRpNjj0j8f0zno+j9p4kl4yj7h9
         Ys7UjJFGTnnj6HehZuWwgOeNYI4lRhBOXt65LAFUAqjgif+XXR+lR2zAYz33SSOjEUVk
         qZp38rK7XR8ibh4hNYKnBHpY2DB1g8Dc402f+iqeqgpSu7TaWgSRQZAv1XSqSFIUlIPO
         2XCcYKhiaAPiaRZOL9rE0i0Ie9DAvwsn/r95Lz5biAYrOt4XneQ/OrfYRuPoFAUtzzeX
         YIFQ==
X-Forwarded-Encrypted: i=1; AL+hErFmHpCCjOww+9QG6Da7sxGyE3f5QkdTHrhCDL/i+gjphFdYlckgXXKQt1CvPcF15X4ADtutR+2SfgwY/Z/GPxgv@vger.kernel.org
X-Gm-Message-State: AB4q+uEyB0iLq09CUTmhf7eOaui7q4EQ0C/q+CyP8BLRGJLPtkmX1m42
	6B3lI3EIbeNo38c8l1OL9jdklHOQM5UoEOgGjpTCNWe77wWWSgWUPEv2
X-Gm-Gg: AZFdTZcQSLVxaamwb/JIwopCys7Tv6Kwkudu2nMEX3oZUZL7wbVkjaudcUGv4Az4o5u
	GoQeWQDU/MFsewxHCIshRaAVe+RLqx259GnnoCU5oDhZ7qgeWx0DJIfYhaqH+Nu4Lsc05NVit7W
	vE3tLiM0QCq810TUGI/jU+aDu+7xxuJj7zT74OpAiTu2Ab2pdMlAxqKDF37yPCIARv8n8kswrDi
	2aqIWN7vxKTRX/+RHvxnujC0W/2wOZTPzu2rNKpEIxXOG0QSoCPIEpDjiUU0cdObGvo0nRChxBU
	KlhtOzbtfMhU129sx4+tGquiVwFEhgJpez0rYo+zFRL+Mnig5xNvvMgzvdjA76dF47dz0MCmdJs
	Ot36nxMI+ldLg83r1ckhpoebuYGmDI7JmdKN/j9paDjTCMWPyf86joQetIaeqDW8kSDXJH4+vvS
	AtTz5EPtF/8mVsTtga+Oh5Wm8Vhc9cSRGXECyD/8XUIZKOLXKjzHeEzmoFMBgtQRtObWpMaMOxX
	ggCpiEv4OHEnersCfxrb0Ogn22vLvorLWXI8Ja1djadN+CK6YWSCQXT+KGi8zjsGX9lKElKExSj
	oZ8RLmAPfJ8/xoWnyGcc8kkATf+l+0Luzu2iGV0dEF90fO7+DAIi/rdUP5/Nbk98MrP1hXuB5Fk
	E+vW/M5bGUyNLPE5SsWXU4JwoWFTJgTdVbsVz6QlF4kmoRfrRHliGaIAwNbFjj59V/syf/jI1CF
	kLJrzi+UnDSvOeWqZkU1ytJBpKt6Xz82pDaJzFCXWdEyNGPl4tXazX
X-Received: by 2002:a05:6512:3e0e:b0:5c5:6d5d:39b4 with SMTP id 2adb3069b0e04-5c580a7f79amr1294544e87.49.1797853204288;
        Mon, 21 Dec 2026 03:40:04 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c594b5c4b4sm412742e87.18.2026.12.21.03.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:40:04 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Stephan Gerhold <stephan.gerhold@linaro.org>,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v3] rpmsg: glink: set up the endpoint before sending the open-ack
Date: Mon, 21 Dec 2026 13:39:59 +0200
Message-ID: <20261221113959.3366424-1-gabin278@gmail.com>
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

Set the callback, its device and its private data before we send the
open-ack, both when the remote opened the channel and when we did. The
endpoint ops are still set only after the open has succeeded, as
before. If opening fails, the three are cleared again. SMD already does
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
Changes in v3:
- keep setting the endpoint ops only after the open has succeeded, as
  before; only the callback, its device and its private data are set
  early (suggested by Stephan Gerhold)

Changes in v2:
- clear the whole endpoint when opening fails, not only the callback
  (found by the review at sashiko.dev)
- rebased on rpmsg-next

v1: https://lore.kernel.org/r/20261203170512.3597156-1-gabin278@gmail.com/
v2: https://lore.kernel.org/r/20261217144223.1402454-1-gabin278@gmail.com/

Packets that rpmsg_char gets during a failed open are dropped since
e4a3ce840f78 ("rpmsg: char: Drop messages that arrive while the device
is closed"). rpmsg_wwan_ctrl can keep such packets in the same way; that
gets its own small fix in the wwan core.

The same HELLO can also be lost in qrtr-smd while it probes. That fix,
"net: qrtr: smd: hold packets that arrive before probe has finished",
was applied to net-next:
https://lore.kernel.org/r/20261210112606.345505-1-gabin278@gmail.com/
The two patches don't depend on each other.

Tested on a Redmi Note 5 Pro (sdm636), 7.3-based kernel, qrtr-smd
loaded by udev when the modem opens IPCRTR. A kprobe counted packets
that qcom_glink_rx_data() got for a channel without a callback: 0 in
114 boots with v1. Without it, 1 of 20 normal boots lost the HELLO
this way (the trace above). With v1 but without the qrtr-smd fix, the
HELLO was still lost later, in qrtr-smd: 9 of 16 boots with udevd held
off its CPU during probe (test only), 4 of 4 with a 50 ms delay in
probe. With both patches: 0 of 52 boots bad. With Stephan Gerhold's
qrtr-smd fix instead and without this patch, 1 of 5 boots with udevd
held off its CPU still lost the HELLO in GLINK.
With v2: 0 such packets in 12 boots. With the open made to fail after
the open-ack (test only), v1 sent a second CLOSE on remove, v2 none.
With v3: 0 such packets in 11 boots. With the open made to fail (test
only), no second CLOSE on remove, and when a second endpoint on a
channel in use fails to open, the first one keeps its ops.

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

 drivers/rpmsg/qcom_glink_native.c | 45 ++++++++++++++++++++++++++-----
 1 file changed, 38 insertions(+), 7 deletions(-)

diff --git a/drivers/rpmsg/qcom_glink_native.c b/drivers/rpmsg/qcom_glink_native.c
index 55793fc18293..bc153a5eb8a8 100644
--- a/drivers/rpmsg/qcom_glink_native.c
+++ b/drivers/rpmsg/qcom_glink_native.c
@@ -1241,9 +1241,37 @@ void qcom_glink_native_rx(struct qcom_glink *glink)
 }
 EXPORT_SYMBOL(qcom_glink_native_rx);
 
+/*
+ * The remote may send data on the channel once it has received our
+ * open-ack, possibly before qcom_glink_create_ept() has returned. Set the
+ * callback, its device and its private data before the open-ack is sent,
+ * so that such a packet is not dropped for lack of a callback.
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
+	spin_unlock_irqrestore(&channel->recv_lock, flags);
+}
+
+/* Undo qcom_glink_set_ept() when opening the channel fails */
+static void qcom_glink_clear_ept(struct glink_channel *channel)
+{
+	qcom_glink_set_ept(channel, NULL, NULL, NULL);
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
@@ -1265,6 +1293,7 @@ static struct glink_channel *qcom_glink_create_local(struct qcom_glink *glink,
 	if (!ret)
 		goto err_timeout;
 
+	qcom_glink_set_ept(channel, rpdev, cb, priv);
 	qcom_glink_send_open_ack(glink, channel);
 
 	return channel;
@@ -1286,10 +1315,13 @@ static struct glink_channel *qcom_glink_create_local(struct qcom_glink *glink,
 
 /* Remote initiated rpmsg_create_ept */
 static int qcom_glink_create_remote(struct qcom_glink *glink,
-				    struct glink_channel *channel)
+				    struct glink_channel *channel,
+				    struct rpmsg_device *rpdev,
+				    rpmsg_rx_cb_t cb, void *priv)
 {
 	int ret;
 
+	qcom_glink_set_ept(channel, rpdev, cb, priv);
 	qcom_glink_send_open_ack(glink, channel);
 
 	ret = qcom_glink_send_open_req(glink, channel);
@@ -1305,6 +1337,8 @@ static int qcom_glink_create_remote(struct qcom_glink *glink,
 	return 0;
 
 close_link:
+	qcom_glink_clear_ept(channel);
+
 	/*
 	 * Send a close request to "undo" our open-ack. The close-ack will
 	 * release qcom_glink_send_open_req() reference and the last reference
@@ -1339,19 +1373,16 @@ static struct rpmsg_endpoint *qcom_glink_create_ept(struct rpmsg_device *rpdev,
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
 
 	ept = &channel->ept;
-	ept->rpdev = rpdev;
-	ept->cb = cb;
-	ept->priv = priv;
 	ept->ops = &glink_endpoint_ops;
 
 	return ept;

base-commit: e4a3ce840f78363d281bf1ff4da1961b63b58bd1
-- 
2.53.0

