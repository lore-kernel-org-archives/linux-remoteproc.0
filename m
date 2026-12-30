Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798643925;
	b=4ihoaOdgBShbULLFdSwIu/egweqSd1Ns4lYpGxZAMFKz3NVzTlUBWaDyzAALHfAYvTUx
	 zwSln+NVQ+sxrb329R+2Bv/ft3dzcEZcp0Zz20u8q6eFftIKwapG+hPThQntvhGhrFKrH
	 89yEvve2munbA3yE76XXTyyc0B8SV/JpK4Ac5XooYM+jLXOCoQkTYFWxGAX0c6oXkYX4t
	 u+oVXwcJIbzvF2sOrPhqg1d6rPSpZI6g/4a5racwoBe2G6FEl5qIdFSHQq21BeCaOJGdW
	 PFg0A8lOezymy+6hi63DMXVX6D/h+Xv3boAdc3LTwFCEKtKGRlvuxEuqcOek+vEqoTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643925;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=baRuereTQhdZ1v886zqwmzIV1ClGiHZnaQUVuu5L+xY=;
	b=hqdgUsckU9r6dHAVWKR6Vyj1aRPjJUJ3oBV+aFU7s4hxrxohq23AQbl4C86gvkRaCTXG
	 +5sFiGYYSZIDOhRW9LIn6LXaG3ZycZNAL81Pga0vfRpHEhvDgDrkgkyP5qk5e+o+VLjNT
	 1E9j8lvmWvc68dyjSd/dXEhclcPv+CBkC1GT0DKwpY8nNJe1dpjKj99uw+4FGa5Go6mu0
	 iIkBW2qIwetwBIZ9KnBfLELy4nTbM/Ll2M8ToQOVCNXZN3lZc0cKvk9vtDt2X1EWW0adW
	 MyWgItaMH7bEwrhAqDAKs5oMWxy38e0c7HH1Q4p7j9Gv9ZrDXaIaV/oMDtBIuRjaysQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=GxKID8zS;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=cg04W8gP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015FD606A689;
	Wed, 30 Dec 2026 15:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 015FD606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=GxKID8zS;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=cg04W8gP
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1798643924;
	 b=mAH8ocMlUhkIyZIDZRzEm0nmSBGrumO2BJbm9HR4RN+0mpt+lIJfqPImehRQZOJzYr+7ciCEfp
	  76ggTpbRnKQZB/pJdiqWOCAraFWaf+7ydobzbanDVS2nx/rD/ItdyB7F9a2a7e7wuUxRx+leZN
	  wMt42nJSUzRaJJYHVppehbXF4DvfnQoAvHZ26NeRgg6aEX3ChE0YyslaFw1A2gMK0sh5jyRrt8
	  XgIFZsLZ16cYJoIw8QF6htELtNKQT4C1ttMJruPvol1w7Wo2bxhC4/jGAAXNgYA0lVo3+4lHOK
	  WpzZJ/JNquZvUVLI3Be31S8UqJlhsOjsOJBLL/hPocnq0Q==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1798643924;
	bh=XK9LMia7Gcy0EW2vysBN1n/KVOXglp5czNQ7cbDjNDo=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=DgBZa3yxaSARZQB3pkX1FQ+Efw9kT6NxHgl1TmebC8SycPQUujymZn9iNwK1BQPq+Iw4ANj9T6
	  mU3gQamIdk4rzfj4C2acgfq3tHCzwIU+liQYr+M6DH+l/nkZ1kLgFUzISsQQBmdKSdclUcc3kw
	  Lb7MVivcvZhcs42wYNva5BGoU7O6+24OpgwPJyyMvzP7k3ggfXTfA/+ykoZGRQFrUMBVXNPpur
	  6XWYb6uCCJom4iWdGQSjc6n7flS6spCjh94hNKa3y2I+znGGnGKsapohxoTeq0FIqeTCBQlxVJ
	  GsVnq1xRqrnnh26p51b43wG3IgcxEa9q47BH8J5dWQFLCA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=baRuereTQhdZ1v886zqwmzIV1ClGiHZnaQUVuu5L+xY=; b=GxKID8zSmC+/eDtA/b4D4hKXq7
	wPfCahh781+hHS3llficQKnf9b/Mkm07kOgkvELBU5WfyXlXJcEgmIHL9p5/aBGN0C917fRp1s65m
	FlSGXCobdpTsGs147R/4MW/ixuaaqy6eH0kGSb/+AYgauQQrki7fQ6FutnPqIYw/bzc0=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xivRl-00000002KSu-1r3E;
	Wed, 30 Dec 2026 15:18:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=baRuereTQhdZ1v886zqwmzIV1ClGiHZnaQUVuu5L+xY=; b=cg04W8gPTDYc/1jRwdfTIbm08i
	XhQThkXVZPTo4PpZf17IsDSM+1tU8PvuNZj/lYcwJaXN89zw4AmZQqcbWHeMJrvEHstvaq7ZM19ox
	30yEf9GsFfRvvemO8/P+UCuRS8ez6CbeH+AqZTW11bQm3m7orYaujYiyVaMKLv4Nlgu4=;
Received: from [87.15.232.140] (port=64769 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xivRg-00000000IDe-2H79;
	Wed, 30 Dec 2026 15:18:32 +0000
From: Francesco Valla <francesco@valla.it>
Date: Wed, 30 Dec 2026 16:18:23 +0100
Subject: [PATCH 2/2] remoteproc: imx_rproc: always use non-blocking
 mailboxes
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
Message-Id: <20261230-imx-mailbox-byvalue-v1-2-91fa9742d547@valla.it>
References: <20261230-imx-mailbox-byvalue-v1-0-91fa9742d547@valla.it>
In-Reply-To: <20261230-imx-mailbox-byvalue-v1-0-91fa9742d547@valla.it>
To: Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Ming Qian <ming.qian@nxp.com>, 
 Zhou Peng <eagle.zhou@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Shijie Qin <shijie.qin@nxp.com>, Hans Verkuil <hverkuil@kernel.org>, 
 Andrew Davis <afd@ti.com>, Beleswar Padhi <b-padhi@ti.com>
Cc: Peter van der Perk <peter.vanderperk@nxp.com>, 
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
 linux-remoteproc@vger.kernel.org, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6154; i=francesco@valla.it;
 h=from:subject:message-id; bh=XK9LMia7Gcy0EW2vysBN1n/KVOXglp5czNQ7cbDjNDo=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmmCsdk+nSz5JaEOCxz3iuqfme/guCM6i+3L+5aK8697
 tOZpqXLO0pZGMS4GGTFFFlC1t24t2eu+be0DYyPYOawMoEMYeDiFICJNGUyMhz0vmX31fJW/FFT
 5ai5Bo8WPpzidWctC7/KbrWPs++zCFQx/I/K3qQzQ+tDXkZFj3+5XuTPidM+tLNs1XW+JVqRuPX
 4FS4A
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 160d615a1a1f012fc2bfc27223207fc8
X-AntiAbuse: ID - 160d615a1a1f012fc2bfc27223207fc8
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xivRl-00000002KSu-1r3E-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Blocking mailboxes may lead to sleep during the kick operation. This is
fine for current usecases, but prevents introducing support for some
virtio devices (e.g.: virtio-can) that kick their virtqueues with
spinlock(s) held.

Align with the behavior of all the other remoteproc drivers that use a
mailbox to perform the kick (i.e.: omap, st, stm32, ti_k3_*, xlnx_r5)
and move to a non-blocking mailbox here as well.

As a side effect of this modification, the close-reopen action performed
on the mailbox for the i.MX7ULP during restart and shutdown can now be
dropped, since the mailbox is now always non-blocking.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/remoteproc/imx_rproc.c | 64 +++++++++++-------------------------------
 drivers/remoteproc/imx_rproc.h |  1 -
 2 files changed, 17 insertions(+), 48 deletions(-)

diff --git a/drivers/remoteproc/imx_rproc.c b/drivers/remoteproc/imx_rproc.c
index 6668390826ee..d00dcdc850d2 100644
--- a/drivers/remoteproc/imx_rproc.c
+++ b/drivers/remoteproc/imx_rproc.c
@@ -21,7 +21,6 @@
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
-#include <linux/reboot.h>
 #include <linux/regmap.h>
 #include <linux/remoteproc.h>
 #include <linux/scmi_imx_protocol.h>
@@ -97,7 +96,7 @@ struct imx_rproc_mem {
 /* Linux has permission to handle the Logical Machine of remote cores */
 #define IMX_RPROC_FLAGS_SM_LMM_CTRL	BIT(0)
 
-static int imx_rproc_xtr_mbox_init(struct rproc *rproc, bool tx_block);
+static int imx_rproc_xtr_mbox_init(struct rproc *rproc);
 static void imx_rproc_free_mbox(void *data);
 
 /* Forward declarations for platform operations */
@@ -442,7 +441,7 @@ static int imx_rproc_start(struct rproc *rproc)
 	struct device *dev = priv->dev;
 	int ret;
 
-	ret = imx_rproc_xtr_mbox_init(rproc, true);
+	ret = imx_rproc_xtr_mbox_init(rproc);
 	if (ret)
 		return ret;
 
@@ -728,13 +727,21 @@ static void imx_rproc_kick(struct rproc *rproc, int vqid)
 	 */
 	err = mbox_send_message(priv->tx_ch, imx_mu_to_message(vqid << 16));
 	if (err < 0)
-		dev_err(priv->dev, "%s: failed (%d, err:%d)\n",
-			__func__, vqid, err);
+		dev_err_ratelimited(priv->dev,
+				    "failed to send kick for vqid %d: %d\n",
+				    vqid, err);
+}
+
+static void imx_rproc_kick_tx_done(struct mbox_client *cl, void *msg, int ret)
+{
+	if (ret)
+		dev_err_ratelimited(cl->dev, "failed to kick vqid %u: %d\n",
+				    imx_mu_from_message(msg) >> 16, ret);
 }
 
 static int imx_rproc_attach(struct rproc *rproc)
 {
-	return imx_rproc_xtr_mbox_init(rproc, true);
+	return imx_rproc_xtr_mbox_init(rproc);
 }
 
 static int imx_rproc_scu_api_detach(struct rproc *rproc)
@@ -895,7 +902,7 @@ static void imx_rproc_rx_callback(struct mbox_client *cl, void *msg)
 	idr_for_each(&rproc->notifyids, imx_rproc_notified_idr_cb, rproc);
 }
 
-static int imx_rproc_xtr_mbox_init(struct rproc *rproc, bool tx_block)
+static int imx_rproc_xtr_mbox_init(struct rproc *rproc)
 {
 	struct imx_rproc *priv = rproc->priv;
 	struct device *dev = priv->dev;
@@ -918,10 +925,10 @@ static int imx_rproc_xtr_mbox_init(struct rproc *rproc, bool tx_block)
 
 	cl = &priv->cl;
 	cl->dev = dev;
-	cl->tx_block = tx_block;
-	cl->tx_tout = 100;
+	cl->tx_block = false;
 	cl->knows_txdone = false;
 	cl->rx_callback = imx_rproc_rx_callback;
+	cl->tx_done = imx_rproc_kick_tx_done;
 
 	priv->tx_ch = mbox_request_channel_byname(cl, "tx");
 	if (IS_ERR(priv->tx_ch))
@@ -1247,22 +1254,6 @@ static int imx_rproc_detect_mode(struct imx_rproc *priv)
 	return priv->ops->detect_mode(priv->rproc);
 }
 
-static int imx_rproc_sys_off_handler(struct sys_off_data *data)
-{
-	struct rproc *rproc = data->cb_data;
-	int ret;
-
-	imx_rproc_free_mbox(rproc);
-
-	ret = imx_rproc_xtr_mbox_init(rproc, false);
-	if (ret) {
-		dev_err(&rproc->dev, "Failed to request non-blocking mbox\n");
-		return NOTIFY_BAD;
-	}
-
-	return NOTIFY_DONE;
-}
-
 static int imx_rproc_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1291,7 +1282,7 @@ static int imx_rproc_probe(struct platform_device *pdev)
 
 	dev_set_drvdata(dev, rproc);
 
-	ret = imx_rproc_xtr_mbox_init(rproc, true);
+	ret = imx_rproc_xtr_mbox_init(rproc);
 	if (ret)
 		return ret;
 
@@ -1321,26 +1312,6 @@ static int imx_rproc_probe(struct platform_device *pdev)
 	if (rproc->state != RPROC_DETACHED)
 		rproc->auto_boot = of_property_read_bool(np, "fsl,auto-boot");
 
-	if (dcfg->flags & IMX_RPROC_NEED_SYSTEM_OFF) {
-		/*
-		 * setup mailbox to non-blocking mode in
-		 * [SYS_OFF_MODE_POWER_OFF_PREPARE, SYS_OFF_MODE_RESTART_PREPARE]
-		 * phase before invoking [SYS_OFF_MODE_POWER_OFF, SYS_OFF_MODE_RESTART]
-		 * atomic chain, see kernel/reboot.c.
-		 */
-		ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_POWER_OFF_PREPARE,
-						    SYS_OFF_PRIO_DEFAULT,
-						    imx_rproc_sys_off_handler, rproc);
-		if (ret)
-			return dev_err_probe(dev, ret, "register power off handler failure\n");
-
-		ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_RESTART_PREPARE,
-						    SYS_OFF_PRIO_DEFAULT,
-						    imx_rproc_sys_off_handler, rproc);
-		if (ret)
-			return dev_err_probe(dev, ret, "register restart handler failure\n");
-	}
-
 	pm_runtime_enable(dev);
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret)
@@ -1453,7 +1424,6 @@ static const struct imx_rproc_dcfg imx_rproc_cfg_imx8ulp = {
 static const struct imx_rproc_dcfg imx_rproc_cfg_imx7ulp = {
 	.att		= imx_rproc_att_imx7ulp,
 	.att_size	= ARRAY_SIZE(imx_rproc_att_imx7ulp),
-	.flags		= IMX_RPROC_NEED_SYSTEM_OFF,
 };
 
 static const struct imx_rproc_dcfg imx_rproc_cfg_imx7d = {
diff --git a/drivers/remoteproc/imx_rproc.h b/drivers/remoteproc/imx_rproc.h
index 0d7d48352a10..9a1400d0d081 100644
--- a/drivers/remoteproc/imx_rproc.h
+++ b/drivers/remoteproc/imx_rproc.h
@@ -16,7 +16,6 @@ struct imx_rproc_att {
 };
 
 /* dcfg flags */
-#define IMX_RPROC_NEED_SYSTEM_OFF	BIT(0)
 #define IMX_RPROC_NEED_CLKS		BIT(1)
 
 struct imx_rproc_plat_ops {

-- 
2.98.0

